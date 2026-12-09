<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <meta charset="UTF-8">
    <title>Xử Lý Đơn Hàng & Loa Thu Ngân - Green Mart</title>
    <!-- Các CSS, Style hoặc thư viện hiện có của trang xử lý đơn hàng giữ nguyên ở đây -->
    <style>
        /* CSS mẫu hệ thống của nhóm */
        body { font-family: Arial, sans-serif; background: #f4f6f8; margin: 0; padding: 20px; }
        /* Thêm một box nhỏ hiển thị trạng thái loa góc màn hình để dễ theo dõi nếu cần */
        #sepayStatusBox { position: fixed; bottom: 20px; right: 20px; background: #2c3e50; color: #fff; padding: 10px 15px; border-radius: 8px; font-size: 13px; z-index: 9999; box-shadow: 0 4px 10px rgba(0,0,0,0.2); }
    </style>
</head>
<body>

    <!-- ================= GIAO DIỆN CHÍNH CỦA TRANG XỬ LÝ ĐƠN HÀNG ================= -->
    <!-- (Giữ nguyên toàn bộ phần HTML/Layout xử lý đơn hàng, danh sách đơn chờ duyệt của nhóm ở đây) -->

    <!-- Khung nhỏ hiển thị trạng thái kết nối loa thu ngân ngầm -->
    <div id="sepayStatusBox">
        🔊 <b>Loa SePay:</b> <span id="speakerState">Đang lắng nghe giao dịch... (Click để kích hoạt)</span>
    </div>

    <!-- ================= SCRIPT XỬ LÝ ÂM THANH & CHECK GIAO DỊCH NGẦM ================= -->
    <script>
        // Cờ kiểm tra mở khóa âm thanh trình duyệt
        let audioUnlocked = false;
        let speakerStateEl = document.getElementById('speakerState');

        // Lắng nghe cú click đầu tiên bất kỳ trên trang để mở khóa Audio Context
        window.addEventListener('click', function() {
            if (!audioUnlocked) {
                audioUnlocked = true;
                if ('speechSynthesis' in window) {
                    let silentUtter = new SpeechSynthesisUtterance("");
                    window.speechSynthesis.speak(silentUtter);
                    if(speakerStateEl) speakerStateEl.innerText = "Đang hoạt động (Sẵn sàng đọc tiền)";
                    console.log("Đã kích hoạt quyền phát âm thanh thành công!");
                }
            }
        }, { once: true });

        // Hàm chuyển số tiền thành chữ tiếng Việt rõ ràng cho loa phát
        function numberToVietnameseWords(amount) {
            if (!amount || isNaN(amount) || amount <= 0) return "không đồng";
            let chuSo = ["không", "một", "hai", "ba", "bốn", "năm", "sáu", "bảy", "tám", "chín"];
            
            function docBlock3So(num, isFull) {
                let tram = Math.floor(num / 100);
                let chuc = Math.floor((num % 100) / 10);
                let donVi = num % 10;
                let result = "";
                if (tram > 0 || isFull) {
                    result += chuSo[tram] + " trăm ";
                    if (chuc === 0 && donVi > 0) result += "lẻ ";
                }
                if (chuc > 1) {
                    result += chuSo[chuc] + " mươi ";
                    if (donVi === 1) result += "mốt ";
                    else if (donVi === 5) result += "lăm ";
                    else if (donVi > 0) result += chuSo[donVi] + " ";
                } else if (chuc === 1) {
                    result += "mười ";
                    if (donVi === 5) result += "lăm ";
                    else if (donVi > 0) result += chuSo[donVi] + " ";
                } else if (chuc === 0 && donVi > 0 && (tram > 0 || isFull)) {
                    result += chuSo[donVi] + " ";
                }
                return result;
            }

            let trieu = Math.floor(amount / 1000000);
            let nghin = Math.floor((amount % 1000000) / 1000);
            let tram = amount % 1000;
            let res = "";

            if (trieu > 0) res += docBlock3So(trieu, true) + "triệu ";
            if (nghin > 0) {
                if (trieu > 0) res += docBlock3So(nghin, true) + "nghìn ";
                else res += docBlock3So(nghin, false) + "nghìn ";
            }
            if (tram > 0) {
                if (trieu > 0 || nghin > 0) {
                    if (tram < 100) res += "lẻ ";
                    res += docBlock3So(tram, true) + "";
                } else {
                    res += docBlock3So(tram, false) + "";
                }
            }
            return res.trim() + " đồng";
        }

        // Hàm tích hợp Web Speech API đọc văn bản tiếng Việt
        function speak(text) {
            if ('speechSynthesis' in window) {
                window.speechSynthesis.cancel();
                let utterance = new SpeechSynthesisUtterance(text);
                utterance.lang = 'vi-VN';
                utterance.rate = 1.0;
                
                let voices = window.speechSynthesis.getVoices();
                let viVoice = voices.find(v => v.lang === 'vi-VN' && (v.name.toLowerCase().includes('female') || v.name.toLowerCase().includes('hoai') || v.name.toLowerCase().includes('linh') || v.name.toLowerCase().includes('google')));
                if (!viVoice) viVoice = voices.find(v => v.lang === 'vi-VN' || v.lang.startsWith('vi'));
                if (viVoice) utterance.voice = viVoice;
                
                window.speechSynthesis.speak(utterance);
            }
        }

        // Đảm bảo load trước danh sách giọng đọc của trình duyệt
        if ('speechSynthesis' in window) {
            window.speechSynthesis.onvoiceschanged = function() {
                window.speechSynthesis.getVoices();
            };
        }

        let lastTransactionId = 0;
        let isFirstCheck = true;

        // Tự động kiểm tra giao dịch mới mỗi 3 giây ngay trên trang Xử lý đơn hàng
        setInterval(function() {
            fetch('${pageContext.request.contextPath}/check-latest-transaction')
                .then(res => res.json())
                .then(data => {
                    if (data.transactionId && data.transactionId > 0) {
                        if (isFirstCheck) {
                            lastTransactionId = data.transactionId;
                            isFirstCheck = false;
                        } else if (data.transactionId > lastTransactionId) {
                            lastTransactionId = data.transactionId;
                            
                            let amountVal = Number(data.amount);
                            let customerName = data.customerName || "Võ Thiên Phúc"; 
                            let productName = data.productName || "cà rốt";
                            let quantity = data.quantity || 1;
                            let rawOrderId = data.orderId ? data.orderId : "N/A";

                            let cleanOrderId = rawOrderId;
                            let parts = rawOrderId.split(/\s+/);
                            for (let p of parts) {
                                if (p.toUpperCase().includes("DH")) {
                                    cleanOrderId = p;
                                    break;
                                }
                            }

                            // Phát loa đọc thông báo cho nhân viên nghe ngay khi đang ở trang xử lý đơn hàng
                            let moneyInWords = numberToVietnameseWords(amountVal);
                            let speakText = "Đã nhận " + moneyInWords + " từ " + customerName + ". Mã đơn: " + cleanOrderId + ". Mua " + quantity + " " + productName;
                            speak(speakText);
                        }
                    }
                })
                .catch(err => console.log('Đang chờ đồng bộ giao dịch tại trang xử lý đơn...'));
        }, 3000);
    </script>

</body>
</html>