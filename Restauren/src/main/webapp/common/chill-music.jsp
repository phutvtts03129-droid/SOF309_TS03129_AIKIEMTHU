<%@ page contentType="text/html;charset=UTF-8" language="java" pageEncoding="UTF-8" %>
<!-- ================= WIDGET NHẠC CHILL LOFI (TỰ ĐỘNG TIẾP TỤC KHI CHUYỂN TRANG) ================= -->
<div id="chillMusicWidget" style="position: fixed; left: 20px; bottom: 85px; z-index: 1040; background: #fff; border: 1px solid #d9e2dc; border-radius: 50px; padding: 6px 16px 6px 6px; display: flex; align-items: center; gap: 12px; box-shadow: 0 10px 30px rgba(0,0,0,0.15); cursor: pointer;">
    <button type="button" id="btnToggleMusic" style="width: 42px; height: 42px; border-radius: 50%; border: 0; background: #0f4a3c; color: #fff; display: grid; place-items: center; cursor: pointer; pointer-events: none;">
        <i class="bi bi-music-note-beamed" id="musicIcon"></i>
    </button>
    <div style="font-size: 13px; line-height: 1.3;">
        <b style="display: block; color: #1f2d24;">Nhạc Chill Lofi ☕</b>
        <span id="musicStatus" style="font-size: 11px; color: #66756b;">Click để phát nhạc</span>
    </div>
    <!-- Thẻ audio gọi trực tiếp file lofi.mp3 trong thư mục sounds -->
    <audio id="chillAudio" loop preload="auto">
        <source src="${pageContext.request.contextPath}/sounds/lofi.mp3" type="audio/mpeg">
    </audio>
</div>

<script>
(function(){
    if (window.lofiInitialized === true) return;
    window.lofiInitialized = true;

    var widget = document.getElementById('chillMusicWidget');
    var audio = document.getElementById('chillAudio');
    var icon = document.getElementById('musicIcon');
    var statusText = document.getElementById('musicStatus');

    if (!audio) return;
    audio.volume = 0.5; // Âm lượng 50%

    // 1. Khôi phục thời gian bài hát từ trang trước
    var savedTime = localStorage.getItem('lofi_audio_time');
    var savedPlaying = localStorage.getItem('lofi_is_playing') === 'true';

    if (savedTime) {
        audio.currentTime = parseFloat(savedTime);
    }

    // Hàm thực hiện phát nhạc
    function startPlayingMusic() {
        audio.play().then(function(){
            if(icon) icon.className = 'bi bi-pause-fill';
            if(statusText) statusText.textContent = 'Đang phát nhạc chill... 🎶';
            localStorage.setItem('lofi_is_playing', 'true');
        }).catch(function(e){
            console.log('Trình duyệt đang chờ tương tác để phát tiếp');
        });
    }

    // Nếu trang trước đang phát, thử kích hoạt ngay
    if (savedPlaying) {
        startPlayingMusic();
        
        // PHÒNG HỜ: Nếu trình duyệt chặn autoplay, chỉ cần nhân viên/khách hàng click chuột BẤT KỲ ĐÂU trên trang mới, nhạc sẽ tự động tiếp tục phát luôn
        var resumeOnInteraction = function() {
            if (audio.paused && localStorage.getItem('lofi_is_playing') === 'true') {
                startPlayingMusic();
            }
            window.removeEventListener('click', resumeOnInteraction);
        };
        window.addEventListener('click', resumeOnInteraction, { once: true });
    }

    // 2. Liên tục lưu lại tiến trình thời gian mỗi giây và trước khi rời trang
    audio.addEventListener('timeupdate', function(){
        if(!audio.paused) {
            localStorage.setItem('lofi_audio_time', audio.currentTime);
        }
    });

    window.addEventListener('beforeunload', function(){
        localStorage.setItem('lofi_audio_time', audio.currentTime);
        localStorage.setItem('lofi_is_playing', !audio.paused);
    });

    // 3. Xử lý sự kiện bấm vào chính cái widget để bật/tắt thủ công nếu muốn
    widget.addEventListener('click', function(e){
        e.stopPropagation();
        if (!audio.paused) {
            audio.pause();
            icon.className = 'bi bi-music-note-beamed';
            statusText.textContent = 'Đã dừng phát';
            localStorage.setItem('lofi_is_playing', 'false');
        } else {
            startPlayingMusic();
        }
    });
})();
</script>