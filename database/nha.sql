USE [master]
GO
/****** Object:  Database [nha]    Script Date: 12/8/2026 9:33:22 AM ******/
CREATE DATABASE [nha]

ALTER DATABASE [nha] SET COMPATIBILITY_LEVEL = 160
GO
IF (1 = FULLTEXTSERVICEPROPERTY('IsFullTextInstalled'))
begin
EXEC [nha].[dbo].[sp_fulltext_database] @action = 'enable'
end
GO
ALTER DATABASE [nha] SET ANSI_NULL_DEFAULT OFF 
GO
ALTER DATABASE [nha] SET ANSI_NULLS OFF 
GO
ALTER DATABASE [nha] SET ANSI_PADDING OFF 
GO
ALTER DATABASE [nha] SET ANSI_WARNINGS OFF 
GO
ALTER DATABASE [nha] SET ARITHABORT OFF 
GO
ALTER DATABASE [nha] SET AUTO_CLOSE OFF 
GO
ALTER DATABASE [nha] SET AUTO_SHRINK OFF 
GO
ALTER DATABASE [nha] SET AUTO_UPDATE_STATISTICS ON 
GO
ALTER DATABASE [nha] SET CURSOR_CLOSE_ON_COMMIT OFF 
GO
ALTER DATABASE [nha] SET CURSOR_DEFAULT  GLOBAL 
GO
ALTER DATABASE [nha] SET CONCAT_NULL_YIELDS_NULL OFF 
GO
ALTER DATABASE [nha] SET NUMERIC_ROUNDABORT OFF 
GO
ALTER DATABASE [nha] SET QUOTED_IDENTIFIER OFF 
GO
ALTER DATABASE [nha] SET RECURSIVE_TRIGGERS OFF 
GO
ALTER DATABASE [nha] SET  ENABLE_BROKER 
GO
ALTER DATABASE [nha] SET AUTO_UPDATE_STATISTICS_ASYNC OFF 
GO
ALTER DATABASE [nha] SET DATE_CORRELATION_OPTIMIZATION OFF 
GO
ALTER DATABASE [nha] SET TRUSTWORTHY OFF 
GO
ALTER DATABASE [nha] SET ALLOW_SNAPSHOT_ISOLATION OFF 
GO
ALTER DATABASE [nha] SET PARAMETERIZATION SIMPLE 
GO
ALTER DATABASE [nha] SET READ_COMMITTED_SNAPSHOT OFF 
GO
ALTER DATABASE [nha] SET HONOR_BROKER_PRIORITY OFF 
GO
ALTER DATABASE [nha] SET RECOVERY FULL 
GO
ALTER DATABASE [nha] SET  MULTI_USER 
GO
ALTER DATABASE [nha] SET PAGE_VERIFY CHECKSUM  
GO
ALTER DATABASE [nha] SET DB_CHAINING OFF 
GO
ALTER DATABASE [nha] SET FILESTREAM( NON_TRANSACTED_ACCESS = OFF ) 
GO
ALTER DATABASE [nha] SET TARGET_RECOVERY_TIME = 60 SECONDS 
GO
ALTER DATABASE [nha] SET DELAYED_DURABILITY = DISABLED 
GO
ALTER DATABASE [nha] SET ACCELERATED_DATABASE_RECOVERY = OFF  
GO
EXEC sys.sp_db_vardecimal_storage_format N'nha', N'ON'
GO
ALTER DATABASE [nha] SET QUERY_STORE = ON
GO
ALTER DATABASE [nha] SET QUERY_STORE (OPERATION_MODE = READ_WRITE, CLEANUP_POLICY = (STALE_QUERY_THRESHOLD_DAYS = 30), DATA_FLUSH_INTERVAL_SECONDS = 900, INTERVAL_LENGTH_MINUTES = 60, MAX_STORAGE_SIZE_MB = 1000, QUERY_CAPTURE_MODE = AUTO, SIZE_BASED_CLEANUP_MODE = AUTO, MAX_PLANS_PER_QUERY = 200, WAIT_STATS_CAPTURE_MODE = ON)
GO
USE [nha]
GO
/****** Object:  Table [dbo].[ADmin]    Script Date: 12/8/2026 9:33:23 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[ADmin](
	[MaAdmin] [int] IDENTITY(1,1) NOT NULL,
	[CapBac] [nvarchar](50) NULL,
	[Email] [varchar](100) NULL,
	[SDT] [varchar](15) NULL,
	[NgayTao] [datetime] NULL,
	[TrangThai] [bit] NULL,
	[MaTK] [int] NULL,
PRIMARY KEY CLUSTERED 
(
	[MaAdmin] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[cash_flow]    Script Date: 12/8/2026 9:33:23 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[cash_flow](
	[transaction_id] [int] IDENTITY(1,1) NOT NULL,
	[order_id] [int] NULL,
	[transaction_type] [varchar](10) NULL,
	[amount] [decimal](18, 2) NOT NULL,
	[payment_method] [varchar](50) NULL,
	[reference_code] [varchar](100) NULL,
	[description] [nvarchar](max) NULL,
	[customer_name] [nvarchar](255) NULL,
	[product_name] [nvarchar](255) NULL,
	[quantity] [int] NULL,
	[product_code] [varchar](50) NULL,
	[transaction_date] [datetime] NULL,
PRIMARY KEY CLUSTERED 
(
	[transaction_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[ChiTietDonHang]    Script Date: 12/8/2026 9:33:23 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[ChiTietDonHang](
	[id] [int] IDENTITY(1,1) NOT NULL,
	[don_hang_id] [int] NOT NULL,
	[san_pham_id] [int] NULL,
	[ten_san_pham] [nvarchar](255) NOT NULL,
	[don_gia] [decimal](18, 0) NOT NULL,
	[so_luong] [int] NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[ChiTietPhieuKho]    Script Date: 12/8/2026 9:33:23 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[ChiTietPhieuKho](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[MaPhieu] [int] NOT NULL,
	[MaSanPham] [int] NOT NULL,
	[SoLuong] [int] NOT NULL,
	[DonGia] [decimal](18, 2) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Customer]    Script Date: 12/8/2026 9:33:23 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Customer](
	[MaKhachHang] [int] IDENTITY(1,1) NOT NULL,
	[HoTen] [nvarchar](100) NOT NULL,
	[SoDienThoai] [varchar](15) NULL,
	[Email] [varchar](100) NULL,
	[DiaChi] [nvarchar](255) NULL,
	[NgaySinh] [date] NULL,
	[GioiTinh] [nvarchar](10) NULL,
	[DiemTichLuy] [int] NULL,
	[NgayDangKy] [datetime] NULL,
	[TrangThai] [bit] NULL,
	[MaTK] [int] NULL,
PRIMARY KEY CLUSTERED 
(
	[MaKhachHang] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[DangKyNhanUuDai]    Script Date: 12/8/2026 9:33:23 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[DangKyNhanUuDai](
	[id] [int] IDENTITY(1,1) NOT NULL,
	[email] [varchar](255) NOT NULL,
	[ma_giam_gia] [varchar](50) NOT NULL,
	[phan_tram_giam] [int] NOT NULL,
	[ngay_dang_ky] [datetime] NOT NULL,
	[trang_thai] [bit] NOT NULL,
	[email_da_gui] [bit] NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[DanhMuc]    Script Date: 12/8/2026 9:33:23 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[DanhMuc](
	[id] [int] IDENTITY(1,1) NOT NULL,
	[ma_danhmuc] [varchar](50) NOT NULL,
	[ten_danhmuc] [nvarchar](100) NOT NULL,
	[icon] [nvarchar](100) NULL,
	[hinh_anh] [nvarchar](500) NULL,
	[mota] [nvarchar](500) NULL,
	[thu_tu] [int] NULL,
	[trang_thai] [bit] NULL,
	[ngay_tao] [datetime] NULL,
PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[DonHang]    Script Date: 12/8/2026 9:33:23 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[DonHang](
	[id] [int] IDENTITY(1,1) NOT NULL,
	[ma_don] [varchar](30) NOT NULL,
	[khach_hang_id] [int] NULL,
	[nhan_vien_id] [int] NULL,
	[ten_nguoi_nhan] [nvarchar](100) NOT NULL,
	[sdt] [varchar](20) NOT NULL,
	[dia_chi] [nvarchar](300) NOT NULL,
	[ghi_chu] [nvarchar](500) NULL,
	[phuong_thuc_tt] [nvarchar](50) NOT NULL,
	[tong_tien] [decimal](18, 0) NOT NULL,
	[trang_thai] [nvarchar](30) NOT NULL,
	[ngay_dat] [datetime] NOT NULL,
	[ngay_xu_ly] [datetime] NULL,
	[vi_do] [float] NULL,
	[kinh_do] [float] NULL,
	[khoang_cach_km] [decimal](8, 1) NULL,
	[thoi_gian_phut] [int] NULL,
	[xuat_hoa_don] [int] NULL,
PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Employee]    Script Date: 12/8/2026 9:33:23 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Employee](
	[user_id] [int] NOT NULL,
	[fullname] [nvarchar](100) NOT NULL,
	[username] [varchar](50) NOT NULL,
	[email] [varchar](100) NOT NULL,
	[salary] [decimal](18, 2) NOT NULL,
	[san_pham_da_ban] [int] NOT NULL,
	[so_don_da_xu_ly] [int] NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[user_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[GioHang]    Script Date: 12/8/2026 9:33:23 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[GioHang](
	[id] [int] IDENTITY(1,1) NOT NULL,
	[user_id] [int] NOT NULL,
	[san_pham_id] [int] NOT NULL,
	[so_luong] [int] NOT NULL,
	[ngay_them] [datetime] NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[inventory_transactions]    Script Date: 12/8/2026 9:33:23 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[inventory_transactions](
	[id] [int] IDENTITY(1,1) NOT NULL,
	[transaction_type] [varchar](20) NOT NULL,
	[supplier_id] [int] NULL,
	[product_name] [nvarchar](255) NOT NULL,
	[quantity] [int] NOT NULL,
	[unit_price] [decimal](18, 2) NOT NULL,
	[total_amount] [decimal](18, 2) NOT NULL,
	[order_id] [int] NULL,
	[transaction_date] [datetime] NULL,
PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[KhuyenMai]    Script Date: 12/8/2026 9:33:23 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[KhuyenMai](
	[MaKhuyenMai] [int] IDENTITY(1,1) NOT NULL,
	[TenKhuyenMai] [nvarchar](150) NOT NULL,
	[MaCode] [varchar](50) NOT NULL,
	[NgayBD] [datetime] NOT NULL,
	[NgayKT] [datetime] NOT NULL,
	[PhanTramGiam] [decimal](5, 2) NULL,
	[GiamToiDa] [decimal](18, 2) NULL,
	[DieuKienApDung] [nvarchar](255) NULL,
	[TrangThai] [nvarchar](50) NULL,
PRIMARY KEY CLUSTERED 
(
	[MaKhuyenMai] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[NhaCungCap]    Script Date: 12/8/2026 9:33:23 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[NhaCungCap](
	[MNCC] [int] IDENTITY(1,1) NOT NULL,
	[TenNCC] [nvarchar](150) NOT NULL,
	[DiaChi] [nvarchar](255) NULL,
	[Email] [varchar](100) NULL,
	[Masothue] [varchar](50) NULL,
	[SoDienThoai] [varchar](15) NULL,
	[NguoiLienHe] [nvarchar](100) NULL,
	[Website] [varchar](100) NULL,
	[GhiChu] [nvarchar](255) NULL,
	[TrangThaiHoatDong] [bit] NULL,
PRIMARY KEY CLUSTERED 
(
	[MNCC] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[NhanVien]    Script Date: 12/8/2026 9:33:23 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[NhanVien](
	[MaNV] [int] IDENTITY(1,1) NOT NULL,
	[TenNhanVien] [nvarchar](100) NOT NULL,
	[GioiTinh] [nvarchar](10) NULL,
	[NgaySinh] [date] NULL,
	[SoDienThoai] [varchar](15) NULL,
	[Email] [varchar](100) NULL,
	[DiaChi] [nvarchar](255) NULL,
	[CCCD] [varchar](12) NULL,
	[NgayVaoLam] [date] NULL,
	[MucLuong] [decimal](18, 2) NULL,
	[MaQL] [int] NULL,
	[TrangThai] [nvarchar](50) NULL,
	[MaTK] [int] NULL,
PRIMARY KEY CLUSTERED 
(
	[MaNV] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[NhapKho]    Script Date: 12/8/2026 9:33:23 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[NhapKho](
	[MaNhapKho] [int] IDENTITY(1,1) NOT NULL,
	[MaPhieuNhap] [int] NOT NULL,
	[NgayNhapKho] [datetime] NULL,
	[GhiChu] [nvarchar](255) NULL,
	[NguoiNhan] [nvarchar](100) NULL,
	[TrangThai] [nvarchar](50) NULL,
	[MaKho] [int] NULL,
PRIMARY KEY CLUSTERED 
(
	[MaNhapKho] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[PhieuKho]    Script Date: 12/8/2026 9:33:23 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[PhieuKho](
	[MaPhieu] [int] IDENTITY(1,1) NOT NULL,
	[LoaiPhieu] [varchar](10) NOT NULL,
	[NhaVuon] [nvarchar](150) NULL,
	[NgayTao] [datetime] NOT NULL,
	[NguoiThucHien] [nvarchar](100) NULL,
	[GhiChu] [nvarchar](255) NULL,
PRIMARY KEY CLUSTERED 
(
	[MaPhieu] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[PhieuNhap]    Script Date: 12/8/2026 9:33:23 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[PhieuNhap](
	[MaPhieuNhap] [int] IDENTITY(1,1) NOT NULL,
	[NgayNhap] [datetime] NULL,
	[TongTien] [decimal](18, 2) NULL,
	[GhiChu] [nvarchar](255) NULL,
	[TrangThai] [nvarchar](50) NULL,
	[MaNV] [int] NOT NULL,
	[MNCC] [int] NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[MaPhieuNhap] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[PhieuXuat]    Script Date: 12/8/2026 9:33:23 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[PhieuXuat](
	[MaPhieuXuat] [int] IDENTITY(1,1) NOT NULL,
	[NgayXuat] [datetime] NULL,
	[TongTien] [decimal](18, 2) NULL,
	[DiaChi] [nvarchar](255) NULL,
	[GhiChu] [nvarchar](255) NULL,
	[MaNV] [int] NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[MaPhieuXuat] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[SanPham]    Script Date: 12/8/2026 9:33:23 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[SanPham](
	[id] [int] IDENTITY(1,1) NOT NULL,
	[ten] [nvarchar](255) NOT NULL,
	[gia] [decimal](18, 0) NOT NULL,
	[gia_goc] [decimal](18, 0) NULL,
	[so_luong] [int] NOT NULL,
	[don_vi_tinh] [nvarchar](50) NULL,
	[hinh_anh] [nvarchar](500) NULL,
	[mota_ngan] [nvarchar](500) NULL,
	[mota_chitiet] [nvarchar](max) NULL,
	[xuat_xu] [nvarchar](150) NULL,
	[trang_thai] [bit] NULL,
	[noi_bat] [bit] NULL,
	[danh_muc_id] [int] NULL,
	[ngay_tao] [datetime] NULL,
	[da_ban] [int] NOT NULL,
	[khuyen_mai] [int] NULL,
	[them_tu_admin] [bit] NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Slide]    Script Date: 12/8/2026 9:33:23 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Slide](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[TieuDe] [nvarchar](200) NOT NULL,
	[TieuDePhu] [nvarchar](200) NULL,
	[Badge] [nvarchar](100) NULL,
	[MoTa] [nvarchar](500) NULL,
	[DacDiem] [nvarchar](500) NULL,
	[IconNoi] [nvarchar](200) NULL,
	[ViTri] [varchar](10) NOT NULL,
	[NutChu] [nvarchar](50) NULL,
	[NutLink] [nvarchar](200) NULL,
	[ThuTu] [int] NOT NULL,
	[HienThi] [bit] NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[TaiKhoan]    Script Date: 12/8/2026 9:33:23 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[TaiKhoan](
	[MaTK] [int] IDENTITY(1,1) NOT NULL,
	[TenDangNhap] [varchar](50) NOT NULL,
	[MatKhau] [varchar](255) NOT NULL,
	[NgayTao] [datetime] NULL,
	[EmailXacNhan] [bit] NULL,
	[MaVaiTro] [int] NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[MaTK] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Users]    Script Date: 12/8/2026 9:33:23 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Users](
	[id] [int] IDENTITY(1,1) NOT NULL,
	[fullname] [nvarchar](100) NOT NULL,
	[username] [varchar](50) NOT NULL,
	[email] [varchar](100) NOT NULL,
	[password] [varchar](255) NOT NULL,
	[role] [varchar](20) NOT NULL,
	[salary] [decimal](18, 2) NULL,
	[status] [bit] NULL,
	[created_at] [datetime] NULL,
PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[VaiTro]    Script Date: 12/8/2026 9:33:23 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[VaiTro](
	[MaVaiTro] [int] IDENTITY(1,1) NOT NULL,
	[TenVaiTro] [nvarchar](50) NOT NULL,
	[MoTa] [nvarchar](255) NULL,
PRIMARY KEY CLUSTERED 
(
	[MaVaiTro] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[VideoTikTok]    Script Date: 12/8/2026 9:33:23 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[VideoTikTok](
	[id] [int] IDENTITY(1,1) NOT NULL,
	[tieuDe] [nvarchar](200) NULL,
	[linkVideo] [nvarchar](500) NOT NULL,
	[trangThai] [bit] NULL,
	[ngayTao] [datetime] NULL,
PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[YeuThichKhachHang]    Script Date: 12/8/2026 9:33:23 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[YeuThichKhachHang](
	[MaYeuThich] [int] IDENTITY(1,1) NOT NULL,
	[MaKhachHang] [int] NOT NULL,
	[MaSP] [int] NOT NULL,
	[NgayThem] [datetime] NULL,
PRIMARY KEY CLUSTERED 
(
	[MaYeuThich] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
SET IDENTITY_INSERT [dbo].[cash_flow] ON 

INSERT [dbo].[cash_flow] ([transaction_id], [order_id], [transaction_type], [amount], [payment_method], [reference_code], [description], [customer_name], [product_name], [quantity], [product_code], [transaction_date]) VALUES (1, 1794455074, N'IN', CAST(10000.00 AS Decimal(18, 2)), N'BANK_TRANSFER', N'TEST1794455074', N'SEPAY TEST WEBHOOK', N'Khách hàng nông sản', N'Nông sản sạch', 1, NULL, CAST(N'2026-11-12T10:44:40.163' AS DateTime))
INSERT [dbo].[cash_flow] ([transaction_id], [order_id], [transaction_type], [amount], [payment_method], [reference_code], [description], [customer_name], [product_name], [quantity], [product_code], [transaction_date]) VALUES (2, 24046, N'IN', CAST(10000.00 AS Decimal(18, 2)), N'BANK_TRANSFER', N'DH24046', N'DH24046  Mua 1 Dau Tay New Zealand Da Lat  10000d', N'Khách hàng nông sản', N'Nông sản sạch', 1, NULL, CAST(N'2026-11-12T10:49:53.513' AS DateTime))
INSERT [dbo].[cash_flow] ([transaction_id], [order_id], [transaction_type], [amount], [payment_method], [reference_code], [description], [customer_name], [product_name], [quantity], [product_code], [transaction_date]) VALUES (3, 28870, N'IN', CAST(10000.00 AS Decimal(18, 2)), N'BANK_TRANSFER', N'DH28870', N'DH28870  Mua 1 Dau Tay New Zealand Da Lat  10000d', N'Khách hàng nông sản', N'Nông sản sạch', 1, NULL, CAST(N'2026-11-12T10:51:40.547' AS DateTime))
INSERT [dbo].[cash_flow] ([transaction_id], [order_id], [transaction_type], [amount], [payment_method], [reference_code], [description], [customer_name], [product_name], [quantity], [product_code], [transaction_date]) VALUES (4, 57719, N'IN', CAST(10000.00 AS Decimal(18, 2)), N'BANK_TRANSFER', N'DH57719', N'DH57719  Mua 1 Dau Tay New Zealand Da Lat  10000d', N'Khách hàng nông sản', N'Nông sản sạch', 1, NULL, CAST(N'2026-11-12T10:53:04.433' AS DateTime))
INSERT [dbo].[cash_flow] ([transaction_id], [order_id], [transaction_type], [amount], [payment_method], [reference_code], [description], [customer_name], [product_name], [quantity], [product_code], [transaction_date]) VALUES (5, NULL, N'IN', CAST(30000.00 AS Decimal(18, 2)), N'BANK_TRANSFER', N'FT26316093384414', N'QABJVA7688  APPMB1 1  VO THIEN PHUC thanh toan', N'Khách hàng nông sản', N'Nông sản sạch', 1, NULL, CAST(N'2026-11-12T10:53:41.987' AS DateTime))
INSERT [dbo].[cash_flow] ([transaction_id], [order_id], [transaction_type], [amount], [payment_method], [reference_code], [description], [customer_name], [product_name], [quantity], [product_code], [transaction_date]) VALUES (6, 1794493406, N'IN', CAST(10000.00 AS Decimal(18, 2)), N'BANK_TRANSFER', N'TEST1794493406', N'SEPAY TEST WEBHOOK', N'Khách hàng nông sản', N'Nông sản sạch', 1, NULL, CAST(N'2026-11-12T21:23:32.750' AS DateTime))
INSERT [dbo].[cash_flow] ([transaction_id], [order_id], [transaction_type], [amount], [payment_method], [reference_code], [description], [customer_name], [product_name], [quantity], [product_code], [transaction_date]) VALUES (7, 1794493422, N'IN', CAST(10000.00 AS Decimal(18, 2)), N'BANK_TRANSFER', N'TEST1794493422', N'SEPAY TEST WEBHOOK', N'Khách hàng nông sản', N'Nông sản sạch', 1, NULL, CAST(N'2026-11-12T21:23:48.563' AS DateTime))
INSERT [dbo].[cash_flow] ([transaction_id], [order_id], [transaction_type], [amount], [payment_method], [reference_code], [description], [customer_name], [product_name], [quantity], [product_code], [transaction_date]) VALUES (8, 1794493467, N'IN', CAST(10000.00 AS Decimal(18, 2)), N'BANK_TRANSFER', N'TEST1794493467', N'SEPAY TEST WEBHOOK', N'Khách hàng nông sản', N'Nông sản sạch', 1, NULL, CAST(N'2026-11-12T21:24:33.010' AS DateTime))
INSERT [dbo].[cash_flow] ([transaction_id], [order_id], [transaction_type], [amount], [payment_method], [reference_code], [description], [customer_name], [product_name], [quantity], [product_code], [transaction_date]) VALUES (9, 1794493614, N'IN', CAST(10000.00 AS Decimal(18, 2)), N'BANK_TRANSFER', N'TEST1794493614', N'SEPAY TEST WEBHOOK', N'Khách hàng nông sản', N'Nông sản sạch', 1, NULL, CAST(N'2026-11-12T21:27:00.890' AS DateTime))
INSERT [dbo].[cash_flow] ([transaction_id], [order_id], [transaction_type], [amount], [payment_method], [reference_code], [description], [customer_name], [product_name], [quantity], [product_code], [transaction_date]) VALUES (10, 1794494425, N'IN', CAST(10000.00 AS Decimal(18, 2)), N'BANK_TRANSFER', N'TEST1794494425', N'SEPAY TEST WEBHOOK', N'Khách hàng nông sản', N'Nông sản sạch', 1, NULL, CAST(N'2026-11-12T21:40:31.560' AS DateTime))
INSERT [dbo].[cash_flow] ([transaction_id], [order_id], [transaction_type], [amount], [payment_method], [reference_code], [description], [customer_name], [product_name], [quantity], [product_code], [transaction_date]) VALUES (11, 1794494621, N'IN', CAST(10000.00 AS Decimal(18, 2)), N'BANK_TRANSFER', N'TEST1794494621', N'SEPAY TEST WEBHOOK', N'Khách hàng nông sản', N'Nông sản sạch', 1, NULL, CAST(N'2026-11-12T21:43:47.353' AS DateTime))
INSERT [dbo].[cash_flow] ([transaction_id], [order_id], [transaction_type], [amount], [payment_method], [reference_code], [description], [customer_name], [product_name], [quantity], [product_code], [transaction_date]) VALUES (12, 1794494634, N'IN', CAST(10000.00 AS Decimal(18, 2)), N'BANK_TRANSFER', N'TEST1794494634', N'SEPAY TEST WEBHOOK', N'Khách hàng nông sản', N'Nông sản sạch', 1, NULL, CAST(N'2026-11-12T21:43:59.737' AS DateTime))
INSERT [dbo].[cash_flow] ([transaction_id], [order_id], [transaction_type], [amount], [payment_method], [reference_code], [description], [customer_name], [product_name], [quantity], [product_code], [transaction_date]) VALUES (13, 1794494645, N'IN', CAST(10000.00 AS Decimal(18, 2)), N'BANK_TRANSFER', N'TEST1794494645', N'SEPAY TEST WEBHOOK', N'Khách hàng nông sản', N'Nông sản sạch', 1, NULL, CAST(N'2026-11-12T21:44:11.483' AS DateTime))
INSERT [dbo].[cash_flow] ([transaction_id], [order_id], [transaction_type], [amount], [payment_method], [reference_code], [description], [customer_name], [product_name], [quantity], [product_code], [transaction_date]) VALUES (14, 1794495860, N'IN', CAST(10000.00 AS Decimal(18, 2)), N'BANK_TRANSFER', N'TEST1794495860', N'SEPAY TEST WEBHOOK', N'Khách hàng nông sản', N'Nông sản sạch', 1, NULL, CAST(N'2026-11-12T22:04:26.673' AS DateTime))
INSERT [dbo].[cash_flow] ([transaction_id], [order_id], [transaction_type], [amount], [payment_method], [reference_code], [description], [customer_name], [product_name], [quantity], [product_code], [transaction_date]) VALUES (15, 1794495877, N'IN', CAST(10000.00 AS Decimal(18, 2)), N'BANK_TRANSFER', N'TEST1794495877', N'SEPAY TEST WEBHOOK', N'Khách hàng nông sản', N'Nông sản sạch', 1, NULL, CAST(N'2026-11-12T22:04:42.997' AS DateTime))
INSERT [dbo].[cash_flow] ([transaction_id], [order_id], [transaction_type], [amount], [payment_method], [reference_code], [description], [customer_name], [product_name], [quantity], [product_code], [transaction_date]) VALUES (16, 1794496074, N'IN', CAST(10000.00 AS Decimal(18, 2)), N'BANK_TRANSFER', N'TEST1794496074', N'SEPAY TEST WEBHOOK', N'Khách hàng nông sản', N'Nông sản sạch', 1, NULL, CAST(N'2026-11-12T22:08:00.470' AS DateTime))
INSERT [dbo].[cash_flow] ([transaction_id], [order_id], [transaction_type], [amount], [payment_method], [reference_code], [description], [customer_name], [product_name], [quantity], [product_code], [transaction_date]) VALUES (17, 1794496507, N'IN', CAST(10000.00 AS Decimal(18, 2)), N'BANK_TRANSFER', N'TEST1794496507', N'SEPAY TEST WEBHOOK', N'Khách hàng nông sản', N'Nông sản sạch', 1, NULL, CAST(N'2026-11-12T22:15:13.450' AS DateTime))
INSERT [dbo].[cash_flow] ([transaction_id], [order_id], [transaction_type], [amount], [payment_method], [reference_code], [description], [customer_name], [product_name], [quantity], [product_code], [transaction_date]) VALUES (18, 1794496549, N'IN', CAST(10000.00 AS Decimal(18, 2)), N'BANK_TRANSFER', N'TEST1794496549', N'SEPAY TEST WEBHOOK', N'Khách hàng nông sản', N'Nông sản sạch', 1, NULL, CAST(N'2026-11-12T22:15:55.090' AS DateTime))
INSERT [dbo].[cash_flow] ([transaction_id], [order_id], [transaction_type], [amount], [payment_method], [reference_code], [description], [customer_name], [product_name], [quantity], [product_code], [transaction_date]) VALUES (19, 1794496705, N'IN', CAST(10000.00 AS Decimal(18, 2)), N'BANK_TRANSFER', N'TEST1794496705', N'SEPAY TEST WEBHOOK', N'Khách hàng nông sản', N'Nông sản sạch', 1, NULL, CAST(N'2026-11-12T22:18:31.323' AS DateTime))
INSERT [dbo].[cash_flow] ([transaction_id], [order_id], [transaction_type], [amount], [payment_method], [reference_code], [description], [customer_name], [product_name], [quantity], [product_code], [transaction_date]) VALUES (20, 1794496854, N'IN', CAST(10000.00 AS Decimal(18, 2)), N'BANK_TRANSFER', N'TEST1794496854', N'SEPAY TEST WEBHOOK', N'Khách hàng nông sản', N'Nông sản sạch', 1, NULL, CAST(N'2026-11-12T22:21:00.263' AS DateTime))
INSERT [dbo].[cash_flow] ([transaction_id], [order_id], [transaction_type], [amount], [payment_method], [reference_code], [description], [customer_name], [product_name], [quantity], [product_code], [transaction_date]) VALUES (21, NULL, N'IN', CAST(100000.00 AS Decimal(18, 2)), N'BANK_TRANSFER', N'FT26317026064288', N'QABJVA7688  APPMB1 1  Vo Thien Phuc chuyen khoan nhanh qua Zalo', N'Khách hàng nông sản', N'Nông sản sạch', 1, NULL, CAST(N'2026-11-13T11:04:08.000' AS DateTime))
INSERT [dbo].[cash_flow] ([transaction_id], [order_id], [transaction_type], [amount], [payment_method], [reference_code], [description], [customer_name], [product_name], [quantity], [product_code], [transaction_date]) VALUES (22, NULL, N'IN', CAST(10000.00 AS Decimal(18, 2)), N'BANK_TRANSFER', N'FT26318105720305', N'PHZVPAY VIETTEL TOPUP 0333895379 I5BL00F6VC23.BP1', N'Khách hàng nông sản', N'Nông sản sạch', 1, NULL, CAST(N'2026-11-14T08:47:48.387' AS DateTime))
INSERT [dbo].[cash_flow] ([transaction_id], [order_id], [transaction_type], [amount], [payment_method], [reference_code], [description], [customer_name], [product_name], [quantity], [product_code], [transaction_date]) VALUES (23, 1794627135, N'IN', CAST(10000.00 AS Decimal(18, 2)), N'BANK_TRANSFER', N'TEST1794627135', N'SEPAY TEST WEBHOOK', N'Khách hàng nông sản', N'Nông sản sạch', 1, NULL, CAST(N'2026-11-14T10:32:15.870' AS DateTime))
INSERT [dbo].[cash_flow] ([transaction_id], [order_id], [transaction_type], [amount], [payment_method], [reference_code], [description], [customer_name], [product_name], [quantity], [product_code], [transaction_date]) VALUES (24, 1794627160, N'IN', CAST(10000.00 AS Decimal(18, 2)), N'BANK_TRANSFER', N'TEST1794627160', N'SEPAY TEST WEBHOOK', N'Khách hàng nông sản', N'Nông sản sạch', 1, NULL, CAST(N'2026-11-14T10:32:40.610' AS DateTime))
INSERT [dbo].[cash_flow] ([transaction_id], [order_id], [transaction_type], [amount], [payment_method], [reference_code], [description], [customer_name], [product_name], [quantity], [product_code], [transaction_date]) VALUES (25, 1794627178, N'IN', CAST(10000.00 AS Decimal(18, 2)), N'BANK_TRANSFER', N'TEST1794627178', N'SEPAY TEST WEBHOOK', N'Khách hàng nông sản', N'Nông sản sạch', 1, NULL, CAST(N'2026-11-14T10:32:58.727' AS DateTime))
INSERT [dbo].[cash_flow] ([transaction_id], [order_id], [transaction_type], [amount], [payment_method], [reference_code], [description], [customer_name], [product_name], [quantity], [product_code], [transaction_date]) VALUES (26, 1794627269, N'IN', CAST(10000.00 AS Decimal(18, 2)), N'BANK_TRANSFER', N'TEST1794627269', N'SEPAY TEST WEBHOOK', N'Khách hàng nông sản', N'Nông sản sạch', 1, NULL, CAST(N'2026-11-14T10:34:29.347' AS DateTime))
INSERT [dbo].[cash_flow] ([transaction_id], [order_id], [transaction_type], [amount], [payment_method], [reference_code], [description], [customer_name], [product_name], [quantity], [product_code], [transaction_date]) VALUES (27, 1794627292, N'IN', CAST(10000.00 AS Decimal(18, 2)), N'BANK_TRANSFER', N'TEST1794627292', N'SEPAY TEST WEBHOOK', N'Khách hàng nông sản', N'Nông sản sạch', 1, NULL, CAST(N'2026-11-14T10:34:53.100' AS DateTime))
INSERT [dbo].[cash_flow] ([transaction_id], [order_id], [transaction_type], [amount], [payment_method], [reference_code], [description], [customer_name], [product_name], [quantity], [product_code], [transaction_date]) VALUES (28, 1794666095, N'IN', CAST(10000.00 AS Decimal(18, 2)), N'BANK_TRANSFER', N'TEST1794666095', N'SEPAY TEST WEBHOOK', N'Khách hàng nông sản', N'Nông sản sạch', 1, NULL, CAST(N'2026-11-14T21:21:36.237' AS DateTime))
INSERT [dbo].[cash_flow] ([transaction_id], [order_id], [transaction_type], [amount], [payment_method], [reference_code], [description], [customer_name], [product_name], [quantity], [product_code], [transaction_date]) VALUES (29, 74528, N'IN', CAST(10000.00 AS Decimal(18, 2)), N'BANK_TRANSFER', N'DH74528', N'IBFT DH74528 Mua 1 Dau Tay New Zealand Da Lat 10000d W2B1U2BC\/472082', N'Khách hàng nông sản', N'Nông sản sạch', 1, NULL, CAST(N'2026-11-14T21:24:02.573' AS DateTime))
INSERT [dbo].[cash_flow] ([transaction_id], [order_id], [transaction_type], [amount], [payment_method], [reference_code], [description], [customer_name], [product_name], [quantity], [product_code], [transaction_date]) VALUES (30, 1794668131, N'IN', CAST(10000.00 AS Decimal(18, 2)), N'BANK_TRANSFER', N'TEST1794668131', N'SEPAY TEST WEBHOOK', N'Khách hàng nông sản', N'Nông sản sạch', 1, NULL, CAST(N'2026-11-14T21:55:32.237' AS DateTime))
INSERT [dbo].[cash_flow] ([transaction_id], [order_id], [transaction_type], [amount], [payment_method], [reference_code], [description], [customer_name], [product_name], [quantity], [product_code], [transaction_date]) VALUES (31, 1794669077, N'IN', CAST(10000.00 AS Decimal(18, 2)), N'BANK_TRANSFER', N'TEST1794669077', N'SEPAY TEST WEBHOOK', N'Khách hàng nông sản', N'Nông sản sạch', 1, NULL, CAST(N'2026-11-14T22:11:17.393' AS DateTime))
INSERT [dbo].[cash_flow] ([transaction_id], [order_id], [transaction_type], [amount], [payment_method], [reference_code], [description], [customer_name], [product_name], [quantity], [product_code], [transaction_date]) VALUES (32, 1794669332, N'IN', CAST(10000.00 AS Decimal(18, 2)), N'BANK_TRANSFER', N'TEST1794669332', N'SEPAY TEST WEBHOOK', N'Khách hàng nông sản', N'Nông sản sạch', 1, NULL, CAST(N'2026-11-14T22:15:33.060' AS DateTime))
INSERT [dbo].[cash_flow] ([transaction_id], [order_id], [transaction_type], [amount], [payment_method], [reference_code], [description], [customer_name], [product_name], [quantity], [product_code], [transaction_date]) VALUES (33, 1794669345, N'IN', CAST(10000.00 AS Decimal(18, 2)), N'BANK_TRANSFER', N'TEST1794669345', N'SEPAY TEST WEBHOOK', N'Khách hàng nông sản', N'Nông sản sạch', 1, NULL, CAST(N'2026-11-14T22:15:45.733' AS DateTime))
INSERT [dbo].[cash_flow] ([transaction_id], [order_id], [transaction_type], [amount], [payment_method], [reference_code], [description], [customer_name], [product_name], [quantity], [product_code], [transaction_date]) VALUES (34, 1794669355, N'IN', CAST(10000.00 AS Decimal(18, 2)), N'BANK_TRANSFER', N'TEST1794669355', N'SEPAY TEST WEBHOOK', N'Khách hàng nông sản', N'Nông sản sạch', 1, NULL, CAST(N'2026-11-14T22:15:55.387' AS DateTime))
INSERT [dbo].[cash_flow] ([transaction_id], [order_id], [transaction_type], [amount], [payment_method], [reference_code], [description], [customer_name], [product_name], [quantity], [product_code], [transaction_date]) VALUES (35, 1794669979, N'IN', CAST(10000.00 AS Decimal(18, 2)), N'BANK_TRANSFER', N'TEST1794669979', N'SEPAY TEST WEBHOOK', N'Khách hàng nông sản', N'Nông sản sạch', 1, NULL, CAST(N'2026-11-14T22:26:20.190' AS DateTime))
INSERT [dbo].[cash_flow] ([transaction_id], [order_id], [transaction_type], [amount], [payment_method], [reference_code], [description], [customer_name], [product_name], [quantity], [product_code], [transaction_date]) VALUES (36, 1794670332, N'IN', CAST(10000.00 AS Decimal(18, 2)), N'BANK_TRANSFER', N'TEST1794670332', N'SEPAY TEST WEBHOOK', N'Khách hàng nông sản', N'Nông sản sạch', 1, NULL, CAST(N'2026-11-14T22:32:12.957' AS DateTime))
INSERT [dbo].[cash_flow] ([transaction_id], [order_id], [transaction_type], [amount], [payment_method], [reference_code], [description], [customer_name], [product_name], [quantity], [product_code], [transaction_date]) VALUES (37, 1794670341, N'IN', CAST(10000.00 AS Decimal(18, 2)), N'BANK_TRANSFER', N'TEST1794670341', N'SEPAY TEST WEBHOOK', N'Khách hàng nông sản', N'Nông sản sạch', 1, NULL, CAST(N'2026-11-14T22:32:21.563' AS DateTime))
INSERT [dbo].[cash_flow] ([transaction_id], [order_id], [transaction_type], [amount], [payment_method], [reference_code], [description], [customer_name], [product_name], [quantity], [product_code], [transaction_date]) VALUES (38, 1794670644, N'IN', CAST(10000.00 AS Decimal(18, 2)), N'BANK_TRANSFER', N'TEST1794670644', N'SEPAY TEST WEBHOOK', N'Khách hàng nông sản', N'Nông sản sạch', 1, NULL, CAST(N'2026-11-14T22:37:24.920' AS DateTime))
INSERT [dbo].[cash_flow] ([transaction_id], [order_id], [transaction_type], [amount], [payment_method], [reference_code], [description], [customer_name], [product_name], [quantity], [product_code], [transaction_date]) VALUES (39, 1794670762, N'IN', CAST(10000.00 AS Decimal(18, 2)), N'BANK_TRANSFER', N'TEST1794670762', N'SEPAY TEST WEBHOOK', N'Khách hàng nông sản', N'Nông sản sạch', 1, NULL, CAST(N'2026-11-14T22:39:22.963' AS DateTime))
INSERT [dbo].[cash_flow] ([transaction_id], [order_id], [transaction_type], [amount], [payment_method], [reference_code], [description], [customer_name], [product_name], [quantity], [product_code], [transaction_date]) VALUES (40, 1794670997, N'IN', CAST(10000.00 AS Decimal(18, 2)), N'BANK_TRANSFER', N'TEST1794670997', N'SEPAY TEST WEBHOOK', N'Khách hàng nông sản', N'Nông sản sạch', 1, NULL, CAST(N'2026-11-14T22:43:17.453' AS DateTime))
INSERT [dbo].[cash_flow] ([transaction_id], [order_id], [transaction_type], [amount], [payment_method], [reference_code], [description], [customer_name], [product_name], [quantity], [product_code], [transaction_date]) VALUES (41, 1794671007, N'IN', CAST(10000.00 AS Decimal(18, 2)), N'BANK_TRANSFER', N'TEST1794671007', N'SEPAY TEST WEBHOOK', N'Khách hàng nông sản', N'Nông sản sạch', 1, NULL, CAST(N'2026-11-14T22:43:28.057' AS DateTime))
INSERT [dbo].[cash_flow] ([transaction_id], [order_id], [transaction_type], [amount], [payment_method], [reference_code], [description], [customer_name], [product_name], [quantity], [product_code], [transaction_date]) VALUES (42, 1794671023, N'IN', CAST(10000.00 AS Decimal(18, 2)), N'BANK_TRANSFER', N'TEST1794671023', N'SEPAY TEST WEBHOOK', N'Khách hàng nông sản', N'Nông sản sạch', 1, NULL, CAST(N'2026-11-14T22:43:43.463' AS DateTime))
INSERT [dbo].[cash_flow] ([transaction_id], [order_id], [transaction_type], [amount], [payment_method], [reference_code], [description], [customer_name], [product_name], [quantity], [product_code], [transaction_date]) VALUES (43, 1794671034, N'IN', CAST(10000.00 AS Decimal(18, 2)), N'BANK_TRANSFER', N'TEST1794671034', N'SEPAY TEST WEBHOOK', N'Khách hàng nông sản', N'Nông sản sạch', 1, NULL, CAST(N'2026-11-14T22:43:54.400' AS DateTime))
INSERT [dbo].[cash_flow] ([transaction_id], [order_id], [transaction_type], [amount], [payment_method], [reference_code], [description], [customer_name], [product_name], [quantity], [product_code], [transaction_date]) VALUES (44, 1794671256, N'IN', CAST(10000.00 AS Decimal(18, 2)), N'BANK_TRANSFER', N'TEST1794671256', N'SEPAY TEST WEBHOOK', N'Khách hàng nông sản', N'Nông sản sạch', 1, NULL, CAST(N'2026-11-14T22:47:36.573' AS DateTime))
INSERT [dbo].[cash_flow] ([transaction_id], [order_id], [transaction_type], [amount], [payment_method], [reference_code], [description], [customer_name], [product_name], [quantity], [product_code], [transaction_date]) VALUES (45, 1794671268, N'IN', CAST(10000.00 AS Decimal(18, 2)), N'BANK_TRANSFER', N'TEST1794671268', N'SEPAY TEST WEBHOOK', N'Khách hàng nông sản', N'Nông sản sạch', 1, NULL, CAST(N'2026-11-14T22:47:49.120' AS DateTime))
INSERT [dbo].[cash_flow] ([transaction_id], [order_id], [transaction_type], [amount], [payment_method], [reference_code], [description], [customer_name], [product_name], [quantity], [product_code], [transaction_date]) VALUES (46, 1794672097, N'IN', CAST(10000.00 AS Decimal(18, 2)), N'BANK_TRANSFER', N'TEST1794672097', N'SEPAY TEST WEBHOOK', N'Khách hàng nông sản', N'Nông sản sạch', 1, NULL, CAST(N'2026-11-14T23:01:37.653' AS DateTime))
INSERT [dbo].[cash_flow] ([transaction_id], [order_id], [transaction_type], [amount], [payment_method], [reference_code], [description], [customer_name], [product_name], [quantity], [product_code], [transaction_date]) VALUES (1028, 1794753196, N'IN', CAST(10000.00 AS Decimal(18, 2)), N'BANK_TRANSFER', N'TEST1794753196', N'SEPAY TEST WEBHOOK', N'Khách hàng nông sản', N'Nông sản sạch', 1, NULL, CAST(N'2026-11-15T21:33:18.507' AS DateTime))
INSERT [dbo].[cash_flow] ([transaction_id], [order_id], [transaction_type], [amount], [payment_method], [reference_code], [description], [customer_name], [product_name], [quantity], [product_code], [transaction_date]) VALUES (1029, 1794754712, N'IN', CAST(10000.00 AS Decimal(18, 2)), N'BANK_TRANSFER', N'TEST1794754712', N'SEPAY TEST WEBHOOK', N'Khách hàng nông sản', N'Nông sản sạch', 1, NULL, CAST(N'2026-11-15T21:58:34.027' AS DateTime))
INSERT [dbo].[cash_flow] ([transaction_id], [order_id], [transaction_type], [amount], [payment_method], [reference_code], [description], [customer_name], [product_name], [quantity], [product_code], [transaction_date]) VALUES (1030, 84299, N'IN', CAST(10000.00 AS Decimal(18, 2)), N'BANK_TRANSFER', N'DH84299', N'IBFT DH84299 Mua 1 Dau Tay New Zealand Da Lat 10000d W2BX2SMG\/461212', N'Khách hàng nông sản', N'Nông sản sạch', 1, NULL, CAST(N'2026-11-22T21:42:32.213' AS DateTime))
SET IDENTITY_INSERT [dbo].[cash_flow] OFF
GO
SET IDENTITY_INSERT [dbo].[ChiTietDonHang] ON 

INSERT [dbo].[ChiTietDonHang] ([id], [don_hang_id], [san_pham_id], [ten_san_pham], [don_gia], [so_luong]) VALUES (1, 1, 1, N'Súp Lơ Xanh Hữu Cơ (Broccoli)', CAST(38000 AS Decimal(18, 0)), 2)
INSERT [dbo].[ChiTietDonHang] ([id], [don_hang_id], [san_pham_id], [ten_san_pham], [don_gia], [so_luong]) VALUES (2, 1, 5, N'Súp Lơ Xanh Hữu Cơ (Broccoli)', CAST(38000 AS Decimal(18, 0)), 1)
INSERT [dbo].[ChiTietDonHang] ([id], [don_hang_id], [san_pham_id], [ten_san_pham], [don_gia], [so_luong]) VALUES (3, 2, 6, N'Cà Rốt Baby Đà Lạt', CAST(32000 AS Decimal(18, 0)), 2)
INSERT [dbo].[ChiTietDonHang] ([id], [don_hang_id], [san_pham_id], [ten_san_pham], [don_gia], [so_luong]) VALUES (4, 2, 12, N'Nấm Hương Khô Rừng Tây Bắc', CAST(115000 AS Decimal(18, 0)), 1)
INSERT [dbo].[ChiTietDonHang] ([id], [don_hang_id], [san_pham_id], [ten_san_pham], [don_gia], [so_luong]) VALUES (5, 2, 10, N'Xoài Cát Hòa Lộc Tiền Giang', CAST(90000 AS Decimal(18, 0)), 1)
INSERT [dbo].[ChiTietDonHang] ([id], [don_hang_id], [san_pham_id], [ten_san_pham], [don_gia], [so_luong]) VALUES (6, 3, 3, N'Ớt Chuông Đà Lạt Ba Màu', CAST(55000 AS Decimal(18, 0)), 3)
INSERT [dbo].[ChiTietDonHang] ([id], [don_hang_id], [san_pham_id], [ten_san_pham], [don_gia], [so_luong]) VALUES (7, 3, 11, N'Nấm Đùi Gà Tươi Hữu Cơ', CAST(42000 AS Decimal(18, 0)), 2)
INSERT [dbo].[ChiTietDonHang] ([id], [don_hang_id], [san_pham_id], [ten_san_pham], [don_gia], [so_luong]) VALUES (8, 4, 13, N'Hạt Điều Rang Muối Vỏ Lụa A+', CAST(135000 AS Decimal(18, 0)), 1)
INSERT [dbo].[ChiTietDonHang] ([id], [don_hang_id], [san_pham_id], [ten_san_pham], [don_gia], [so_luong]) VALUES (9, 5, 9, N'Dâu Tây New Zealand Đà Lạt', CAST(160000 AS Decimal(18, 0)), 1)
INSERT [dbo].[ChiTietDonHang] ([id], [don_hang_id], [san_pham_id], [ten_san_pham], [don_gia], [so_luong]) VALUES (10, 6, 9, N'Dâu Tây New Zealand Đà Lạt', CAST(160000 AS Decimal(18, 0)), 1)
INSERT [dbo].[ChiTietDonHang] ([id], [don_hang_id], [san_pham_id], [ten_san_pham], [don_gia], [so_luong]) VALUES (11, 7, 9, N'Dâu Tây New Zealand Đà Lạt', CAST(160000 AS Decimal(18, 0)), 1)
INSERT [dbo].[ChiTietDonHang] ([id], [don_hang_id], [san_pham_id], [ten_san_pham], [don_gia], [so_luong]) VALUES (1009, 1005, 9, N'Dâu Tây New Zealand Đà Lạt', CAST(10000 AS Decimal(18, 0)), 1)
INSERT [dbo].[ChiTietDonHang] ([id], [don_hang_id], [san_pham_id], [ten_san_pham], [don_gia], [so_luong]) VALUES (1010, 1006, 9, N'Dâu Tây New Zealand Đà Lạt', CAST(10000 AS Decimal(18, 0)), 1)
INSERT [dbo].[ChiTietDonHang] ([id], [don_hang_id], [san_pham_id], [ten_san_pham], [don_gia], [so_luong]) VALUES (1011, 1007, 9, N'Dâu Tây New Zealand Đà Lạt', CAST(10000 AS Decimal(18, 0)), 1)
INSERT [dbo].[ChiTietDonHang] ([id], [don_hang_id], [san_pham_id], [ten_san_pham], [don_gia], [so_luong]) VALUES (1012, 1008, 9, N'Dâu Tây New Zealand Đà Lạt', CAST(10000 AS Decimal(18, 0)), 1)
INSERT [dbo].[ChiTietDonHang] ([id], [don_hang_id], [san_pham_id], [ten_san_pham], [don_gia], [so_luong]) VALUES (1013, 1009, 9, N'Dâu Tây New Zealand Đà Lạt', CAST(10000 AS Decimal(18, 0)), 1)
INSERT [dbo].[ChiTietDonHang] ([id], [don_hang_id], [san_pham_id], [ten_san_pham], [don_gia], [so_luong]) VALUES (1014, 1010, 13, N'Hạt Điều Rang Muối Vỏ Lụa A+', CAST(135000 AS Decimal(18, 0)), 1)
INSERT [dbo].[ChiTietDonHang] ([id], [don_hang_id], [san_pham_id], [ten_san_pham], [don_gia], [so_luong]) VALUES (1015, 1011, 13, N'Hạt Điều Rang Muối Vỏ Lụa A+', CAST(135000 AS Decimal(18, 0)), 1)
INSERT [dbo].[ChiTietDonHang] ([id], [don_hang_id], [san_pham_id], [ten_san_pham], [don_gia], [so_luong]) VALUES (1016, 1012, 9, N'Dâu Tây New Zealand Đà Lạt', CAST(10000 AS Decimal(18, 0)), 1)
INSERT [dbo].[ChiTietDonHang] ([id], [don_hang_id], [san_pham_id], [ten_san_pham], [don_gia], [so_luong]) VALUES (1017, 1013, 13, N'Hạt Điều Rang Muối Vỏ Lụa A+', CAST(135000 AS Decimal(18, 0)), 1)
INSERT [dbo].[ChiTietDonHang] ([id], [don_hang_id], [san_pham_id], [ten_san_pham], [don_gia], [so_luong]) VALUES (1019, 1015, 1, N'Súp Lơ Xanh Hữu Cơ (Broccoli)', CAST(38000 AS Decimal(18, 0)), 1)
INSERT [dbo].[ChiTietDonHang] ([id], [don_hang_id], [san_pham_id], [ten_san_pham], [don_gia], [so_luong]) VALUES (1020, 1016, 1, N'Súp Lơ Xanh Hữu Cơ (Broccoli)', CAST(38000 AS Decimal(18, 0)), 1)
INSERT [dbo].[ChiTietDonHang] ([id], [don_hang_id], [san_pham_id], [ten_san_pham], [don_gia], [so_luong]) VALUES (1021, 1017, 9, N'Dâu Tây New Zealand Đà Lạt', CAST(10000 AS Decimal(18, 0)), 1)
INSERT [dbo].[ChiTietDonHang] ([id], [don_hang_id], [san_pham_id], [ten_san_pham], [don_gia], [so_luong]) VALUES (1022, 1018, 1, N'Súp Lơ Xanh Hữu Cơ (Broccoli)', CAST(38000 AS Decimal(18, 0)), 1)
INSERT [dbo].[ChiTietDonHang] ([id], [don_hang_id], [san_pham_id], [ten_san_pham], [don_gia], [so_luong]) VALUES (1023, 1019, 1, N'Súp Lơ Xanh Hữu Cơ (Broccoli)', CAST(38000 AS Decimal(18, 0)), 1)
INSERT [dbo].[ChiTietDonHang] ([id], [don_hang_id], [san_pham_id], [ten_san_pham], [don_gia], [so_luong]) VALUES (1024, 1020, 1, N'Súp Lơ Xanh Hữu Cơ (Broccoli)', CAST(38000 AS Decimal(18, 0)), 1)
INSERT [dbo].[ChiTietDonHang] ([id], [don_hang_id], [san_pham_id], [ten_san_pham], [don_gia], [so_luong]) VALUES (1025, 1021, 1, N'Súp Lơ Xanh Hữu Cơ (Broccoli)', CAST(38000 AS Decimal(18, 0)), 1)
INSERT [dbo].[ChiTietDonHang] ([id], [don_hang_id], [san_pham_id], [ten_san_pham], [don_gia], [so_luong]) VALUES (1026, 1022, 1, N'Súp Lơ Xanh Hữu Cơ (Broccoli)', CAST(38000 AS Decimal(18, 0)), 1)
INSERT [dbo].[ChiTietDonHang] ([id], [don_hang_id], [san_pham_id], [ten_san_pham], [don_gia], [so_luong]) VALUES (1027, 1023, 1, N'Súp Lơ Xanh Hữu Cơ (Broccoli)', CAST(38000 AS Decimal(18, 0)), 1)
INSERT [dbo].[ChiTietDonHang] ([id], [don_hang_id], [san_pham_id], [ten_san_pham], [don_gia], [so_luong]) VALUES (1028, 1024, 1, N'Súp Lơ Xanh Hữu Cơ (Broccoli)', CAST(38000 AS Decimal(18, 0)), 1)
INSERT [dbo].[ChiTietDonHang] ([id], [don_hang_id], [san_pham_id], [ten_san_pham], [don_gia], [so_luong]) VALUES (1029, 1025, 1, N'Súp Lơ Xanh Hữu Cơ (Broccoli)', CAST(38000 AS Decimal(18, 0)), 1)
INSERT [dbo].[ChiTietDonHang] ([id], [don_hang_id], [san_pham_id], [ten_san_pham], [don_gia], [so_luong]) VALUES (1030, 1026, 1, N'Súp Lơ Xanh Hữu Cơ (Broccoli)', CAST(38000 AS Decimal(18, 0)), 1)
INSERT [dbo].[ChiTietDonHang] ([id], [don_hang_id], [san_pham_id], [ten_san_pham], [don_gia], [so_luong]) VALUES (1031, 1027, 1, N'Súp Lơ Xanh Hữu Cơ (Broccoli)', CAST(38000 AS Decimal(18, 0)), 1)
INSERT [dbo].[ChiTietDonHang] ([id], [don_hang_id], [san_pham_id], [ten_san_pham], [don_gia], [so_luong]) VALUES (1032, 1028, 1, N'Súp Lơ Xanh Hữu Cơ (Broccoli)', CAST(38000 AS Decimal(18, 0)), 1)
INSERT [dbo].[ChiTietDonHang] ([id], [don_hang_id], [san_pham_id], [ten_san_pham], [don_gia], [so_luong]) VALUES (1033, 1029, 1, N'Súp Lơ Xanh Hữu Cơ (Broccoli)', CAST(38000 AS Decimal(18, 0)), 1)
INSERT [dbo].[ChiTietDonHang] ([id], [don_hang_id], [san_pham_id], [ten_san_pham], [don_gia], [so_luong]) VALUES (1034, 1030, 1, N'Súp Lơ Xanh Hữu Cơ (Broccoli)', CAST(38000 AS Decimal(18, 0)), 1)
INSERT [dbo].[ChiTietDonHang] ([id], [don_hang_id], [san_pham_id], [ten_san_pham], [don_gia], [so_luong]) VALUES (1035, 1031, 1, N'Súp Lơ Xanh Hữu Cơ (Broccoli)', CAST(38000 AS Decimal(18, 0)), 1)
INSERT [dbo].[ChiTietDonHang] ([id], [don_hang_id], [san_pham_id], [ten_san_pham], [don_gia], [so_luong]) VALUES (1036, 1032, 9, N'Dâu Tây New Zealand Đà Lạt', CAST(10000 AS Decimal(18, 0)), 1)
INSERT [dbo].[ChiTietDonHang] ([id], [don_hang_id], [san_pham_id], [ten_san_pham], [don_gia], [so_luong]) VALUES (1037, 1033, 9, N'Dâu Tây New Zealand Đà Lạt', CAST(10000 AS Decimal(18, 0)), 1)
INSERT [dbo].[ChiTietDonHang] ([id], [don_hang_id], [san_pham_id], [ten_san_pham], [don_gia], [so_luong]) VALUES (1038, 1034, 1, N'Súp Lơ Xanh Hữu Cơ (Broccoli)', CAST(38000 AS Decimal(18, 0)), 1)
INSERT [dbo].[ChiTietDonHang] ([id], [don_hang_id], [san_pham_id], [ten_san_pham], [don_gia], [so_luong]) VALUES (2016, 2012, 1, N'Súp Lơ Xanh Hữu Cơ (Broccoli)', CAST(38000 AS Decimal(18, 0)), 1)
INSERT [dbo].[ChiTietDonHang] ([id], [don_hang_id], [san_pham_id], [ten_san_pham], [don_gia], [so_luong]) VALUES (2017, 2013, 1, N'Súp Lơ Xanh Hữu Cơ (Broccoli)', CAST(38000 AS Decimal(18, 0)), 1)
INSERT [dbo].[ChiTietDonHang] ([id], [don_hang_id], [san_pham_id], [ten_san_pham], [don_gia], [so_luong]) VALUES (2018, 2014, 1, N'Súp Lơ Xanh Hữu Cơ (Broccoli)', CAST(38000 AS Decimal(18, 0)), 1)
INSERT [dbo].[ChiTietDonHang] ([id], [don_hang_id], [san_pham_id], [ten_san_pham], [don_gia], [so_luong]) VALUES (2019, 2015, 15, N'Mật Ong Rừng Hoa Cà Phê Nguyên Chất', CAST(145000 AS Decimal(18, 0)), 1)
INSERT [dbo].[ChiTietDonHang] ([id], [don_hang_id], [san_pham_id], [ten_san_pham], [don_gia], [so_luong]) VALUES (2020, 2016, 1, N'Súp Lơ Xanh Hữu Cơ (Broccoli)', CAST(38000 AS Decimal(18, 0)), 1)
INSERT [dbo].[ChiTietDonHang] ([id], [don_hang_id], [san_pham_id], [ten_san_pham], [don_gia], [so_luong]) VALUES (2021, 2017, 13, N'Hạt Điều Rang Muối Vỏ Lụa A+', CAST(135000 AS Decimal(18, 0)), 1)
INSERT [dbo].[ChiTietDonHang] ([id], [don_hang_id], [san_pham_id], [ten_san_pham], [don_gia], [so_luong]) VALUES (2022, 2018, NULL, N'AutoSP 5688ba', CAST(45000 AS Decimal(18, 0)), 1)
INSERT [dbo].[ChiTietDonHang] ([id], [don_hang_id], [san_pham_id], [ten_san_pham], [don_gia], [so_luong]) VALUES (2023, 2019, NULL, N'AutoSP 3fbf67', CAST(45000 AS Decimal(18, 0)), 1)
INSERT [dbo].[ChiTietDonHang] ([id], [don_hang_id], [san_pham_id], [ten_san_pham], [don_gia], [so_luong]) VALUES (2024, 2020, NULL, N'AutoSP 6a7396', CAST(45000 AS Decimal(18, 0)), 1)
INSERT [dbo].[ChiTietDonHang] ([id], [don_hang_id], [san_pham_id], [ten_san_pham], [don_gia], [so_luong]) VALUES (2025, 2021, NULL, N'AutoSP 73579e', CAST(45000 AS Decimal(18, 0)), 1)
INSERT [dbo].[ChiTietDonHang] ([id], [don_hang_id], [san_pham_id], [ten_san_pham], [don_gia], [so_luong]) VALUES (2026, 2022, NULL, N'AutoSP 3b5283', CAST(45000 AS Decimal(18, 0)), 1)
INSERT [dbo].[ChiTietDonHang] ([id], [don_hang_id], [san_pham_id], [ten_san_pham], [don_gia], [so_luong]) VALUES (2027, 2023, NULL, N'AutoSP 3b5283', CAST(45000 AS Decimal(18, 0)), 1)
INSERT [dbo].[ChiTietDonHang] ([id], [don_hang_id], [san_pham_id], [ten_san_pham], [don_gia], [so_luong]) VALUES (2028, 2024, NULL, N'AutoSP d78a06', CAST(45000 AS Decimal(18, 0)), 1)
INSERT [dbo].[ChiTietDonHang] ([id], [don_hang_id], [san_pham_id], [ten_san_pham], [don_gia], [so_luong]) VALUES (2029, 2025, NULL, N'AutoSP c95d5b', CAST(45000 AS Decimal(18, 0)), 1)
INSERT [dbo].[ChiTietDonHang] ([id], [don_hang_id], [san_pham_id], [ten_san_pham], [don_gia], [so_luong]) VALUES (2030, 2026, NULL, N'AutoSP a99724', CAST(45000 AS Decimal(18, 0)), 1)
INSERT [dbo].[ChiTietDonHang] ([id], [don_hang_id], [san_pham_id], [ten_san_pham], [don_gia], [so_luong]) VALUES (2031, 2027, NULL, N'AutoSP 2c3690', CAST(45000 AS Decimal(18, 0)), 1)
INSERT [dbo].[ChiTietDonHang] ([id], [don_hang_id], [san_pham_id], [ten_san_pham], [don_gia], [so_luong]) VALUES (2032, 2028, NULL, N'AutoSP 557c99', CAST(45000 AS Decimal(18, 0)), 1)
INSERT [dbo].[ChiTietDonHang] ([id], [don_hang_id], [san_pham_id], [ten_san_pham], [don_gia], [so_luong]) VALUES (2033, 2029, NULL, N'AutoSP 557c99', CAST(45000 AS Decimal(18, 0)), 1)
INSERT [dbo].[ChiTietDonHang] ([id], [don_hang_id], [san_pham_id], [ten_san_pham], [don_gia], [so_luong]) VALUES (2034, 2030, 4, N'Cà Chua Cherry Đỏ Đà Lạt', CAST(45000 AS Decimal(18, 0)), 1)
INSERT [dbo].[ChiTietDonHang] ([id], [don_hang_id], [san_pham_id], [ten_san_pham], [don_gia], [so_luong]) VALUES (2035, 2031, 1, N'Súp Lơ Xanh Hữu Cơ (Broccoli)', CAST(38000 AS Decimal(18, 0)), 1)
INSERT [dbo].[ChiTietDonHang] ([id], [don_hang_id], [san_pham_id], [ten_san_pham], [don_gia], [so_luong]) VALUES (2036, 2032, 0, N'Cà Chua Cherry Đỏ Đà Lạt', CAST(45000 AS Decimal(18, 0)), 1)
INSERT [dbo].[ChiTietDonHang] ([id], [don_hang_id], [san_pham_id], [ten_san_pham], [don_gia], [so_luong]) VALUES (2037, 2033, 5, N'Súp Lơ Xanh Hữu Cơ (Broccoli)', CAST(38000 AS Decimal(18, 0)), 1)
INSERT [dbo].[ChiTietDonHang] ([id], [don_hang_id], [san_pham_id], [ten_san_pham], [don_gia], [so_luong]) VALUES (2038, 2034, 1, N'Súp Lơ Xanh Hữu Cơ (Broccoli)', CAST(38000 AS Decimal(18, 0)), 1)
INSERT [dbo].[ChiTietDonHang] ([id], [don_hang_id], [san_pham_id], [ten_san_pham], [don_gia], [so_luong]) VALUES (2039, 2035, 1, N'Súp Lơ Xanh Hữu Cơ (Broccoli)', CAST(38000 AS Decimal(18, 0)), 1)
INSERT [dbo].[ChiTietDonHang] ([id], [don_hang_id], [san_pham_id], [ten_san_pham], [don_gia], [so_luong]) VALUES (2040, 2036, 1, N'Súp Lơ Xanh Hữu Cơ (Broccoli)', CAST(38000 AS Decimal(18, 0)), 1)
INSERT [dbo].[ChiTietDonHang] ([id], [don_hang_id], [san_pham_id], [ten_san_pham], [don_gia], [so_luong]) VALUES (2041, 2037, 1, N'Súp Lơ Xanh Hữu Cơ (Broccoli)', CAST(38000 AS Decimal(18, 0)), 1)
INSERT [dbo].[ChiTietDonHang] ([id], [don_hang_id], [san_pham_id], [ten_san_pham], [don_gia], [so_luong]) VALUES (2042, 2038, 1, N'Súp Lơ Xanh Hữu Cơ (Broccoli)', CAST(38000 AS Decimal(18, 0)), 1)
INSERT [dbo].[ChiTietDonHang] ([id], [don_hang_id], [san_pham_id], [ten_san_pham], [don_gia], [so_luong]) VALUES (2043, 2039, 1, N'Súp Lơ Xanh Hữu Cơ (Broccoli)', CAST(38000 AS Decimal(18, 0)), 1)
SET IDENTITY_INSERT [dbo].[ChiTietDonHang] OFF
GO
SET IDENTITY_INSERT [dbo].[ChiTietPhieuKho] ON 

INSERT [dbo].[ChiTietPhieuKho] ([Id], [MaPhieu], [MaSanPham], [SoLuong], [DonGia]) VALUES (1, 1, 0, 25, CAST(34000.00 AS Decimal(18, 2)))
INSERT [dbo].[ChiTietPhieuKho] ([Id], [MaPhieu], [MaSanPham], [SoLuong], [DonGia]) VALUES (2, 2, 1, 20, CAST(29000.00 AS Decimal(18, 2)))
INSERT [dbo].[ChiTietPhieuKho] ([Id], [MaPhieu], [MaSanPham], [SoLuong], [DonGia]) VALUES (3, 3, 2, 30, CAST(24000.00 AS Decimal(18, 2)))
INSERT [dbo].[ChiTietPhieuKho] ([Id], [MaPhieu], [MaSanPham], [SoLuong], [DonGia]) VALUES (4, 4, 3, 18, CAST(42000.00 AS Decimal(18, 2)))
INSERT [dbo].[ChiTietPhieuKho] ([Id], [MaPhieu], [MaSanPham], [SoLuong], [DonGia]) VALUES (5, 5, 8, 12, CAST(68000.00 AS Decimal(18, 2)))
INSERT [dbo].[ChiTietPhieuKho] ([Id], [MaPhieu], [MaSanPham], [SoLuong], [DonGia]) VALUES (6, 6, 9, 16, CAST(95000.00 AS Decimal(18, 2)))
INSERT [dbo].[ChiTietPhieuKho] ([Id], [MaPhieu], [MaSanPham], [SoLuong], [DonGia]) VALUES (7, 7, 0, 5, CAST(45000.00 AS Decimal(18, 2)))
INSERT [dbo].[ChiTietPhieuKho] ([Id], [MaPhieu], [MaSanPham], [SoLuong], [DonGia]) VALUES (8, 8, 17, 10, CAST(10.00 AS Decimal(18, 2)))
INSERT [dbo].[ChiTietPhieuKho] ([Id], [MaPhieu], [MaSanPham], [SoLuong], [DonGia]) VALUES (9, 9, 17, 10, CAST(10.00 AS Decimal(18, 2)))
INSERT [dbo].[ChiTietPhieuKho] ([Id], [MaPhieu], [MaSanPham], [SoLuong], [DonGia]) VALUES (10, 10, 17, 10, CAST(10.00 AS Decimal(18, 2)))
INSERT [dbo].[ChiTietPhieuKho] ([Id], [MaPhieu], [MaSanPham], [SoLuong], [DonGia]) VALUES (11, 11, 15, 1, CAST(145000.00 AS Decimal(18, 2)))
INSERT [dbo].[ChiTietPhieuKho] ([Id], [MaPhieu], [MaSanPham], [SoLuong], [DonGia]) VALUES (12, 12, 1, 1, CAST(38000.00 AS Decimal(18, 2)))
INSERT [dbo].[ChiTietPhieuKho] ([Id], [MaPhieu], [MaSanPham], [SoLuong], [DonGia]) VALUES (13, 13, 13, 1, CAST(135000.00 AS Decimal(18, 2)))
INSERT [dbo].[ChiTietPhieuKho] ([Id], [MaPhieu], [MaSanPham], [SoLuong], [DonGia]) VALUES (14, 14, 21, 1, CAST(45000.00 AS Decimal(18, 2)))
INSERT [dbo].[ChiTietPhieuKho] ([Id], [MaPhieu], [MaSanPham], [SoLuong], [DonGia]) VALUES (15, 15, 22, 1, CAST(45000.00 AS Decimal(18, 2)))
INSERT [dbo].[ChiTietPhieuKho] ([Id], [MaPhieu], [MaSanPham], [SoLuong], [DonGia]) VALUES (16, 16, 23, 1, CAST(45000.00 AS Decimal(18, 2)))
INSERT [dbo].[ChiTietPhieuKho] ([Id], [MaPhieu], [MaSanPham], [SoLuong], [DonGia]) VALUES (17, 17, 24, 1, CAST(45000.00 AS Decimal(18, 2)))
INSERT [dbo].[ChiTietPhieuKho] ([Id], [MaPhieu], [MaSanPham], [SoLuong], [DonGia]) VALUES (18, 18, 28, 1, CAST(45000.00 AS Decimal(18, 2)))
INSERT [dbo].[ChiTietPhieuKho] ([Id], [MaPhieu], [MaSanPham], [SoLuong], [DonGia]) VALUES (19, 19, 28, 1, CAST(45000.00 AS Decimal(18, 2)))
INSERT [dbo].[ChiTietPhieuKho] ([Id], [MaPhieu], [MaSanPham], [SoLuong], [DonGia]) VALUES (20, 20, 37, 1, CAST(45000.00 AS Decimal(18, 2)))
INSERT [dbo].[ChiTietPhieuKho] ([Id], [MaPhieu], [MaSanPham], [SoLuong], [DonGia]) VALUES (21, 21, 39, 1, CAST(45000.00 AS Decimal(18, 2)))
INSERT [dbo].[ChiTietPhieuKho] ([Id], [MaPhieu], [MaSanPham], [SoLuong], [DonGia]) VALUES (22, 22, 40, 1, CAST(45000.00 AS Decimal(18, 2)))
INSERT [dbo].[ChiTietPhieuKho] ([Id], [MaPhieu], [MaSanPham], [SoLuong], [DonGia]) VALUES (23, 23, 41, 1, CAST(45000.00 AS Decimal(18, 2)))
INSERT [dbo].[ChiTietPhieuKho] ([Id], [MaPhieu], [MaSanPham], [SoLuong], [DonGia]) VALUES (24, 24, 44, 1, CAST(45000.00 AS Decimal(18, 2)))
INSERT [dbo].[ChiTietPhieuKho] ([Id], [MaPhieu], [MaSanPham], [SoLuong], [DonGia]) VALUES (25, 25, 44, 1, CAST(45000.00 AS Decimal(18, 2)))
INSERT [dbo].[ChiTietPhieuKho] ([Id], [MaPhieu], [MaSanPham], [SoLuong], [DonGia]) VALUES (26, 26, 4, 1, CAST(45000.00 AS Decimal(18, 2)))
INSERT [dbo].[ChiTietPhieuKho] ([Id], [MaPhieu], [MaSanPham], [SoLuong], [DonGia]) VALUES (27, 27, 1, 1, CAST(38000.00 AS Decimal(18, 2)))
INSERT [dbo].[ChiTietPhieuKho] ([Id], [MaPhieu], [MaSanPham], [SoLuong], [DonGia]) VALUES (28, 28, 0, 1, CAST(45000.00 AS Decimal(18, 2)))
INSERT [dbo].[ChiTietPhieuKho] ([Id], [MaPhieu], [MaSanPham], [SoLuong], [DonGia]) VALUES (29, 29, 5, 1, CAST(38000.00 AS Decimal(18, 2)))
INSERT [dbo].[ChiTietPhieuKho] ([Id], [MaPhieu], [MaSanPham], [SoLuong], [DonGia]) VALUES (30, 30, 1, 1, CAST(38000.00 AS Decimal(18, 2)))
INSERT [dbo].[ChiTietPhieuKho] ([Id], [MaPhieu], [MaSanPham], [SoLuong], [DonGia]) VALUES (31, 31, 1, 1, CAST(38000.00 AS Decimal(18, 2)))
INSERT [dbo].[ChiTietPhieuKho] ([Id], [MaPhieu], [MaSanPham], [SoLuong], [DonGia]) VALUES (32, 32, 1, 1, CAST(38000.00 AS Decimal(18, 2)))
INSERT [dbo].[ChiTietPhieuKho] ([Id], [MaPhieu], [MaSanPham], [SoLuong], [DonGia]) VALUES (33, 33, 1, 1, CAST(38000.00 AS Decimal(18, 2)))
INSERT [dbo].[ChiTietPhieuKho] ([Id], [MaPhieu], [MaSanPham], [SoLuong], [DonGia]) VALUES (34, 34, 1, 1, CAST(38000.00 AS Decimal(18, 2)))
INSERT [dbo].[ChiTietPhieuKho] ([Id], [MaPhieu], [MaSanPham], [SoLuong], [DonGia]) VALUES (35, 35, 1, 1, CAST(38000.00 AS Decimal(18, 2)))
SET IDENTITY_INSERT [dbo].[ChiTietPhieuKho] OFF
GO
SET IDENTITY_INSERT [dbo].[DangKyNhanUuDai] ON 

INSERT [dbo].[DangKyNhanUuDai] ([id], [email], [ma_giam_gia], [phan_tram_giam], [ngay_dang_ky], [trang_thai], [email_da_gui]) VALUES (1, N'anpmts03188@gmail.com', N'NONGSAN10', 10, CAST(N'2026-11-19T08:44:43.750' AS DateTime), 1, 1)
INSERT [dbo].[DangKyNhanUuDai] ([id], [email], [ma_giam_gia], [phan_tram_giam], [ngay_dang_ky], [trang_thai], [email_da_gui]) VALUES (2, N'duynhbts003090@gmail.com', N'NONGSAN10', 10, CAST(N'2026-11-19T09:17:47.777' AS DateTime), 1, 1)
INSERT [dbo].[DangKyNhanUuDai] ([id], [email], [ma_giam_gia], [phan_tram_giam], [ngay_dang_ky], [trang_thai], [email_da_gui]) VALUES (3, N'vo9892285@gmail.com', N'NONGSAN10', 10, CAST(N'2026-11-22T21:33:37.100' AS DateTime), 1, 1)
INSERT [dbo].[DangKyNhanUuDai] ([id], [email], [ma_giam_gia], [phan_tram_giam], [ngay_dang_ky], [trang_thai], [email_da_gui]) VALUES (4, N'phucvtts03105@gmail.com', N'NONGSAN10', 10, CAST(N'2026-11-22T21:34:41.767' AS DateTime), 1, 1)
INSERT [dbo].[DangKyNhanUuDai] ([id], [email], [ma_giam_gia], [phan_tram_giam], [ngay_dang_ky], [trang_thai], [email_da_gui]) VALUES (5, N'phuccon822009@gmail.com', N'NONGSAN10', 10, CAST(N'2026-11-22T21:38:35.930' AS DateTime), 1, 1)
INSERT [dbo].[DangKyNhanUuDai] ([id], [email], [ma_giam_gia], [phan_tram_giam], [ngay_dang_ky], [trang_thai], [email_da_gui]) VALUES (6, N'huydtgts03177@gmail.com', N'NONGSAN10', 10, CAST(N'2026-11-25T09:28:15.210' AS DateTime), 1, 1)
INSERT [dbo].[DangKyNhanUuDai] ([id], [email], [ma_giam_gia], [phan_tram_giam], [ngay_dang_ky], [trang_thai], [email_da_gui]) VALUES (7, N'tester01@gmail.com', N'NONGSAN10', 10, CAST(N'2026-11-29T12:27:40.570' AS DateTime), 1, 0)
INSERT [dbo].[DangKyNhanUuDai] ([id], [email], [ma_giam_gia], [phan_tram_giam], [ngay_dang_ky], [trang_thai], [email_da_gui]) VALUES (8, N'tester02@gmail.com', N'NONGSAN10', 10, CAST(N'2026-11-29T12:27:51.787' AS DateTime), 1, 0)
INSERT [dbo].[DangKyNhanUuDai] ([id], [email], [ma_giam_gia], [phan_tram_giam], [ngay_dang_ky], [trang_thai], [email_da_gui]) VALUES (9, N'phu584671@gmail.com', N'NONGSAN10', 10, CAST(N'2026-11-29T12:30:08.277' AS DateTime), 1, 0)
INSERT [dbo].[DangKyNhanUuDai] ([id], [email], [ma_giam_gia], [phan_tram_giam], [ngay_dang_ky], [trang_thai], [email_da_gui]) VALUES (10, N'phu3465@gmail.com', N'NONGSAN10', 10, CAST(N'2026-11-29T12:30:46.133' AS DateTime), 1, 0)
INSERT [dbo].[DangKyNhanUuDai] ([id], [email], [ma_giam_gia], [phan_tram_giam], [ngay_dang_ky], [trang_thai], [email_da_gui]) VALUES (11, N'phutvtts03129@gmail.com', N'NONGSAN10', 10, CAST(N'2026-11-29T12:31:41.587' AS DateTime), 1, 0)
INSERT [dbo].[DangKyNhanUuDai] ([id], [email], [ma_giam_gia], [phan_tram_giam], [ngay_dang_ky], [trang_thai], [email_da_gui]) VALUES (12, N'tester01_1795930763490@gmail.com', N'NONGSAN10', 10, CAST(N'2026-11-29T12:39:31.277' AS DateTime), 1, 0)
INSERT [dbo].[DangKyNhanUuDai] ([id], [email], [ma_giam_gia], [phan_tram_giam], [ngay_dang_ky], [trang_thai], [email_da_gui]) VALUES (13, N'tester02_1795930763495@gmail.com', N'NONGSAN10', 10, CAST(N'2026-11-29T12:39:44.343' AS DateTime), 1, 0)
INSERT [dbo].[DangKyNhanUuDai] ([id], [email], [ma_giam_gia], [phan_tram_giam], [ngay_dang_ky], [trang_thai], [email_da_gui]) VALUES (14, N'tester01_1796475072233@gmail.com', N'NONGSAN10', 10, CAST(N'2026-12-05T19:51:18.433' AS DateTime), 1, 0)
INSERT [dbo].[DangKyNhanUuDai] ([id], [email], [ma_giam_gia], [phan_tram_giam], [ngay_dang_ky], [trang_thai], [email_da_gui]) VALUES (15, N'tester02_1796475072246@gmail.com', N'NONGSAN10', 10, CAST(N'2026-12-05T19:51:28.950' AS DateTime), 1, 0)
INSERT [dbo].[DangKyNhanUuDai] ([id], [email], [ma_giam_gia], [phan_tram_giam], [ngay_dang_ky], [trang_thai], [email_da_gui]) VALUES (16, N'tester01_1796607075498@gmail.com', N'NONGSAN10', 10, CAST(N'2026-12-07T08:31:23.267' AS DateTime), 1, 0)
INSERT [dbo].[DangKyNhanUuDai] ([id], [email], [ma_giam_gia], [phan_tram_giam], [ngay_dang_ky], [trang_thai], [email_da_gui]) VALUES (17, N'tester02_1796607075501@gmail.com', N'NONGSAN10', 10, CAST(N'2026-12-07T08:31:33.027' AS DateTime), 1, 0)
INSERT [dbo].[DangKyNhanUuDai] ([id], [email], [ma_giam_gia], [phan_tram_giam], [ngay_dang_ky], [trang_thai], [email_da_gui]) VALUES (18, N'tester01_1796652870450@gmail.com', N'NONGSAN10', 10, CAST(N'2026-12-07T21:14:38.183' AS DateTime), 1, 0)
INSERT [dbo].[DangKyNhanUuDai] ([id], [email], [ma_giam_gia], [phan_tram_giam], [ngay_dang_ky], [trang_thai], [email_da_gui]) VALUES (19, N'tester02_1796652870455@gmail.com', N'NONGSAN10', 10, CAST(N'2026-12-07T21:14:50.750' AS DateTime), 1, 0)
INSERT [dbo].[DangKyNhanUuDai] ([id], [email], [ma_giam_gia], [phan_tram_giam], [ngay_dang_ky], [trang_thai], [email_da_gui]) VALUES (20, N'tester01_1796657014897@gmail.com', N'NONGSAN10', 10, CAST(N'2026-12-07T22:23:42.453' AS DateTime), 1, 0)
INSERT [dbo].[DangKyNhanUuDai] ([id], [email], [ma_giam_gia], [phan_tram_giam], [ngay_dang_ky], [trang_thai], [email_da_gui]) VALUES (21, N'tester02_1796657014901@gmail.com', N'NONGSAN10', 10, CAST(N'2026-12-07T22:23:55.370' AS DateTime), 1, 0)
SET IDENTITY_INSERT [dbo].[DangKyNhanUuDai] OFF
GO
SET IDENTITY_INSERT [dbo].[DanhMuc] ON 

INSERT [dbo].[DanhMuc] ([id], [ma_danhmuc], [ten_danhmuc], [icon], [hinh_anh], [mota], [thu_tu], [trang_thai], [ngay_tao]) VALUES (0, N'rau-cu-huu-co', N'Rau Củ Hữu Cơ', N'fa-solid fa-carrot', N'https://images.unsplash.com/photo-1540420773420-3366772f4999?w=500', N'Rau củ sạch chuẩn VietGAP', 1, 1, CAST(N'2026-11-10T09:50:01.223' AS DateTime))
INSERT [dbo].[DanhMuc] ([id], [ma_danhmuc], [ten_danhmuc], [icon], [hinh_anh], [mota], [thu_tu], [trang_thai], [ngay_tao]) VALUES (1, N'trai-cay-dac-san', N'Trái Cây Đặc Sản', N'fa-solid fa-apple-whole', N'https://images.unsplash.com/photo-1619566636858-adf3ef46400b?w=500', N'Trái cây tươi đặc sản theo mùa', 2, 1, CAST(N'2026-11-10T09:50:01.227' AS DateTime))
INSERT [dbo].[DanhMuc] ([id], [ma_danhmuc], [ten_danhmuc], [icon], [hinh_anh], [mota], [thu_tu], [trang_thai], [ngay_tao]) VALUES (2, N'nam-tuoi-cac-loai', N'Nấm Tươi & Nấm Khô', N'fa-solid fa-leaf', N'https://images.unsplash.com/photo-1504544750208-dc0358e63f7f?w=500', N'Nấm tươi thu hoạch trong ngày', 3, 1, CAST(N'2026-11-10T09:50:01.230' AS DateTime))
INSERT [dbo].[DanhMuc] ([id], [ma_danhmuc], [ten_danhmuc], [icon], [hinh_anh], [mota], [thu_tu], [trang_thai], [ngay_tao]) VALUES (3, N'ngu-coc-hat-dinh-duong', N'Ngũ Cốc & Hạt', N'fa-solid fa-wheat-awn', N'https://images.unsplash.com/photo-1586201375761-83865001e31c?w=500', N'Gạo lứt và hạt dinh dưỡng', 4, 1, CAST(N'2026-11-10T09:50:01.230' AS DateTime))
INSERT [dbo].[DanhMuc] ([id], [ma_danhmuc], [ten_danhmuc], [icon], [hinh_anh], [mota], [thu_tu], [trang_thai], [ngay_tao]) VALUES (4, N'nong-san-say-kho', N'Nông Sản Chế Biến', N'fa-solid fa-box-open', N'https://images.unsplash.com/photo-1599785209707-a456fc1337bb?w=500', N'Mật ong, trái cây sấy dẻo', 5, 1, CAST(N'2026-11-10T09:50:01.230' AS DateTime))
INSERT [dbo].[DanhMuc] ([id], [ma_danhmuc], [ten_danhmuc], [icon], [hinh_anh], [mota], [thu_tu], [trang_thai], [ngay_tao]) VALUES (5, N'gia-vi-nong-nghiep', N'Gia Vị Tự Nhiên', N'fa-solid fa-pepper-hot', N'https://images.unsplash.com/photo-1596040033229-a9821ebd058d?w=500', N'Tiêu, ớt, tỏi tự nhiên', 6, 1, CAST(N'2026-11-10T09:50:01.230' AS DateTime))
SET IDENTITY_INSERT [dbo].[DanhMuc] OFF
GO
SET IDENTITY_INSERT [dbo].[DonHang] ON 

INSERT [dbo].[DonHang] ([id], [ma_don], [khach_hang_id], [nhan_vien_id], [ten_nguoi_nhan], [sdt], [dia_chi], [ghi_chu], [phuong_thuc_tt], [tong_tien], [trang_thai], [ngay_dat], [ngay_xu_ly], [vi_do], [kinh_do], [khoang_cach_km], [thoi_gian_phut], [xuat_hoa_don]) VALUES (1, N'DH20261105-0001', 15, 4, N'Võ Thanh Tú', N'0901234567', N'12 Nguyễn Huệ, Quận 1, TP.HCM', NULL, N'COD', CAST(114000 AS Decimal(18, 0)), N'Đã xử lý', CAST(N'2026-11-10T09:55:23.297' AS DateTime), CAST(N'2026-11-10T09:59:03.017' AS DateTime), NULL, NULL, NULL, NULL, NULL)
INSERT [dbo].[DonHang] ([id], [ma_don], [khach_hang_id], [nhan_vien_id], [ten_nguoi_nhan], [sdt], [dia_chi], [ghi_chu], [phuong_thuc_tt], [tong_tien], [trang_thai], [ngay_dat], [ngay_xu_ly], [vi_do], [kinh_do], [khoang_cach_km], [thoi_gian_phut], [xuat_hoa_don]) VALUES (2, N'DH20261105-0002', 16, 4, N'Dương Gia Huy', N'0912345678', N'45 Lê Lợi, Thủ Đức, TP.HCM', NULL, N'Chuyển khoản', CAST(269000 AS Decimal(18, 0)), N'Đã xử lý', CAST(N'2026-11-10T09:55:23.307' AS DateTime), CAST(N'2026-11-10T09:59:05.200' AS DateTime), NULL, NULL, NULL, NULL, NULL)
INSERT [dbo].[DonHang] ([id], [ma_don], [khach_hang_id], [nhan_vien_id], [ten_nguoi_nhan], [sdt], [dia_chi], [ghi_chu], [phuong_thuc_tt], [tong_tien], [trang_thai], [ngay_dat], [ngay_xu_ly], [vi_do], [kinh_do], [khoang_cach_km], [thoi_gian_phut], [xuat_hoa_don]) VALUES (3, N'DH20261105-0003', 17, 4, N'Hồ Bích Trâm', N'0987000111', N'8 Trần Hưng Đạo, Bình Thạnh, TP.HCM', N'Giao giờ hành chính', N'COD', CAST(249000 AS Decimal(18, 0)), N'Đã xử lý', CAST(N'2026-11-10T09:55:23.310' AS DateTime), CAST(N'2026-11-10T09:59:07.830' AS DateTime), NULL, NULL, NULL, NULL, NULL)
INSERT [dbo].[DonHang] ([id], [ma_don], [khach_hang_id], [nhan_vien_id], [ten_nguoi_nhan], [sdt], [dia_chi], [ghi_chu], [phuong_thuc_tt], [tong_tien], [trang_thai], [ngay_dat], [ngay_xu_ly], [vi_do], [kinh_do], [khoang_cach_km], [thoi_gian_phut], [xuat_hoa_don]) VALUES (4, N'DH20261110-0004', 16, 4, N'Dương Gia Huy', N'0847646349', N'Khu phố Đồng, Phường Phước Tân, Đồng Nai, Thành phố Đồng Nai, 76132', N'hghdbdbf', N'BANKING', CAST(135000 AS Decimal(18, 0)), N'Đã xử lý', CAST(N'2026-11-10T10:01:53.503' AS DateTime), CAST(N'2026-11-10T21:03:51.507' AS DateTime), 10.874809, 106.89952, CAST(34.3 AS Decimal(8, 1)), 39, NULL)
INSERT [dbo].[DonHang] ([id], [ma_don], [khach_hang_id], [nhan_vien_id], [ten_nguoi_nhan], [sdt], [dia_chi], [ghi_chu], [phuong_thuc_tt], [tong_tien], [trang_thai], [ngay_dat], [ngay_xu_ly], [vi_do], [kinh_do], [khoang_cach_km], [thoi_gian_phut], [xuat_hoa_don]) VALUES (5, N'DH20261110-0005', 31, 4, N'Võ Thiện Phúc', N'0964558936', N'Hương lộ 1, Khu phố Cây Xoài, Phường Gò Dầu, Phường Gia Lộc, Tỉnh Tây Ninh', NULL, N'COD', CAST(160000 AS Decimal(18, 0)), N'Đã xử lý', CAST(N'2026-11-10T21:02:24.800' AS DateTime), CAST(N'2026-11-10T21:03:26.623' AS DateTime), 11.095197, 106.292809, CAST(61.4 AS Decimal(8, 1)), 58, NULL)
INSERT [dbo].[DonHang] ([id], [ma_don], [khach_hang_id], [nhan_vien_id], [ten_nguoi_nhan], [sdt], [dia_chi], [ghi_chu], [phuong_thuc_tt], [tong_tien], [trang_thai], [ngay_dat], [ngay_xu_ly], [vi_do], [kinh_do], [khoang_cach_km], [thoi_gian_phut], [xuat_hoa_don]) VALUES (6, N'DH20261110-0006', 4, 4, N'Võ Thiện Phúc', N'0964558936', N'Hương lộ 1, Khu phố Cây Xoài, Phường Gò Dầu, Phường Gia Lộc, Tỉnh Tây Ninh', NULL, N'COD', CAST(160000 AS Decimal(18, 0)), N'Đã xử lý', CAST(N'2026-11-10T21:03:43.133' AS DateTime), CAST(N'2026-11-10T21:03:53.450' AS DateTime), 11.095197, 106.292809, CAST(61.4 AS Decimal(8, 1)), 58, NULL)
INSERT [dbo].[DonHang] ([id], [ma_don], [khach_hang_id], [nhan_vien_id], [ten_nguoi_nhan], [sdt], [dia_chi], [ghi_chu], [phuong_thuc_tt], [tong_tien], [trang_thai], [ngay_dat], [ngay_xu_ly], [vi_do], [kinh_do], [khoang_cach_km], [thoi_gian_phut], [xuat_hoa_don]) VALUES (7, N'DH20261110-0007', 4, 4, N'Võ Thiện Phúc', N'0964558936', N'Hương lộ 1, Khu phố Cây Xoài, Phường Gò Dầu, Phường Gia Lộc, Tỉnh Tây Ninh', NULL, N'COD', CAST(160000 AS Decimal(18, 0)), N'Đã xử lý', CAST(N'2026-11-10T21:04:11.393' AS DateTime), CAST(N'2026-11-10T21:04:21.257' AS DateTime), 11.095197, 106.292809, CAST(61.4 AS Decimal(8, 1)), 58, NULL)
INSERT [dbo].[DonHang] ([id], [ma_don], [khach_hang_id], [nhan_vien_id], [ten_nguoi_nhan], [sdt], [dia_chi], [ghi_chu], [phuong_thuc_tt], [tong_tien], [trang_thai], [ngay_dat], [ngay_xu_ly], [vi_do], [kinh_do], [khoang_cach_km], [thoi_gian_phut], [xuat_hoa_don]) VALUES (1005, N'DH20261111-1005', 1, 4, N'Đào Thị Hằng', N'0778694152', N'Xã Vĩnh Lộc, Thành phố Hồ Chí Minh, 71823, Việt Nam', NULL, N'BANKING', CAST(10000 AS Decimal(18, 0)), N'Đã xử lý', CAST(N'2026-11-11T20:49:51.887' AS DateTime), CAST(N'2026-11-12T07:12:27.847' AS DateTime), 10.819553, 106.550681, CAST(19.7 AS Decimal(8, 1)), 26, 1)
INSERT [dbo].[DonHang] ([id], [ma_don], [khach_hang_id], [nhan_vien_id], [ten_nguoi_nhan], [sdt], [dia_chi], [ghi_chu], [phuong_thuc_tt], [tong_tien], [trang_thai], [ngay_dat], [ngay_xu_ly], [vi_do], [kinh_do], [khoang_cach_km], [thoi_gian_phut], [xuat_hoa_don]) VALUES (1006, N'DH20261112-1006', 4, 4, N'Võ Thiện Phúc', N'0764558936', N'đường vào FPT-IS HCM, Khu phố 4, Phường Tân Thuận, Thành phố Hồ Chí Minh, 72917, Việt Nam', N'lựa shipper nào đẹp zai ', N'BANKING', CAST(10000 AS Decimal(18, 0)), N'Đã xử lý', CAST(N'2026-11-12T07:12:47.340' AS DateTime), CAST(N'2026-11-12T07:12:57.610' AS DateTime), 10.767452, 106.74723, CAST(8.5 AS Decimal(8, 1)), 15, 1)
INSERT [dbo].[DonHang] ([id], [ma_don], [khach_hang_id], [nhan_vien_id], [ten_nguoi_nhan], [sdt], [dia_chi], [ghi_chu], [phuong_thuc_tt], [tong_tien], [trang_thai], [ngay_dat], [ngay_xu_ly], [vi_do], [kinh_do], [khoang_cach_km], [thoi_gian_phut], [xuat_hoa_don]) VALUES (1007, N'DH20261112-1007', 31, 4, N'Võ Thiện Phúc', N'0987654321', N'Phường Tân Phú, Thành phố Hồ Chí Minh, 72017, Việt Nam', NULL, N'COD', CAST(10000 AS Decimal(18, 0)), N'Đã xử lý', CAST(N'2026-11-12T07:17:04.073' AS DateTime), CAST(N'2026-11-12T07:17:36.067' AS DateTime), 10.776189, 106.638414, CAST(8.4 AS Decimal(8, 1)), 11, 0)
INSERT [dbo].[DonHang] ([id], [ma_don], [khach_hang_id], [nhan_vien_id], [ten_nguoi_nhan], [sdt], [dia_chi], [ghi_chu], [phuong_thuc_tt], [tong_tien], [trang_thai], [ngay_dat], [ngay_xu_ly], [vi_do], [kinh_do], [khoang_cach_km], [thoi_gian_phut], [xuat_hoa_don]) VALUES (1008, N'DH20261112-1008', 1031, 4, N'thienphu', N'0985735476', N'Hẻm 1423 Tỉnh lộ 10, Khu phố 15, Phường Tân Tạo, Thành phố Hồ Chí Minh, 71915, Việt Nam', N'call', N'BANKING', CAST(10000 AS Decimal(18, 0)), N'Đã xử lý', CAST(N'2026-11-12T10:50:08.463' AS DateTime), CAST(N'2026-11-12T10:50:17.673' AS DateTime), 10.756458, 106.585949, CAST(14.6 AS Decimal(8, 1)), 16, 0)
INSERT [dbo].[DonHang] ([id], [ma_don], [khach_hang_id], [nhan_vien_id], [ten_nguoi_nhan], [sdt], [dia_chi], [ghi_chu], [phuong_thuc_tt], [tong_tien], [trang_thai], [ngay_dat], [ngay_xu_ly], [vi_do], [kinh_do], [khoang_cach_km], [thoi_gian_phut], [xuat_hoa_don]) VALUES (1009, N'DH20261112-1009', 1031, 4, N'thienphu', N'0987654321', N'Xã Mỹ Tịnh An, Tỉnh Đồng Tháp, Việt Nam', NULL, N'BANKING', CAST(10000 AS Decimal(18, 0)), N'Đã hủy', CAST(N'2026-11-12T10:51:44.957' AS DateTime), CAST(N'2026-11-12T10:52:42.157' AS DateTime), 10.458731, 106.403918, CAST(63.5 AS Decimal(8, 1)), 54, 0)
INSERT [dbo].[DonHang] ([id], [ma_don], [khach_hang_id], [nhan_vien_id], [ten_nguoi_nhan], [sdt], [dia_chi], [ghi_chu], [phuong_thuc_tt], [tong_tien], [trang_thai], [ngay_dat], [ngay_xu_ly], [vi_do], [kinh_do], [khoang_cach_km], [thoi_gian_phut], [xuat_hoa_don]) VALUES (1010, N'DH20261112-1010', 31, 4, N'Võ Thiện Phúc', N'0987654321', N'Thành phố Tây Ninh, Phường Tân Ninh, Tỉnh Tây Ninh, 84060, Việt Nam', NULL, N'COD', CAST(135000 AS Decimal(18, 0)), N'Đã xử lý', CAST(N'2026-11-12T21:30:15.493' AS DateTime), CAST(N'2026-11-12T21:30:40.513' AS DateTime), 11.313655, 106.096697, CAST(115.7 AS Decimal(8, 1)), 278, 0)
INSERT [dbo].[DonHang] ([id], [ma_don], [khach_hang_id], [nhan_vien_id], [ten_nguoi_nhan], [sdt], [dia_chi], [ghi_chu], [phuong_thuc_tt], [tong_tien], [trang_thai], [ngay_dat], [ngay_xu_ly], [vi_do], [kinh_do], [khoang_cach_km], [thoi_gian_phut], [xuat_hoa_don]) VALUES (1011, N'DH20261112-1011', 31, 4, N'Võ Thiện Phúc', N'0987654321', N'Cà Mau, Phường Tân Thành, Tỉnh Cà Mau, 98100, Việt Nam', NULL, N'COD', CAST(135000 AS Decimal(18, 0)), N'Đã hủy', CAST(N'2026-11-12T22:54:28.623' AS DateTime), CAST(N'2026-11-14T07:09:32.087' AS DateTime), 9.1762, 105.150841, CAST(299.9 AS Decimal(8, 1)), 227, 1)
INSERT [dbo].[DonHang] ([id], [ma_don], [khach_hang_id], [nhan_vien_id], [ten_nguoi_nhan], [sdt], [dia_chi], [ghi_chu], [phuong_thuc_tt], [tong_tien], [trang_thai], [ngay_dat], [ngay_xu_ly], [vi_do], [kinh_do], [khoang_cach_km], [thoi_gian_phut], [xuat_hoa_don]) VALUES (1012, N'DH20261114-1012', 31, 4, N'Võ Thiện Phúc', N'0764558936', N'Xã Vĩnh Lộc, Thành phố Hồ Chí Minh, 71823, Việt Nam', NULL, N'BANKING', CAST(10000 AS Decimal(18, 0)), N'Đã xử lý', CAST(N'2026-11-14T21:24:51.633' AS DateTime), CAST(N'2026-11-14T21:25:16.957' AS DateTime), 10.819553, 106.550681, CAST(19.7 AS Decimal(8, 1)), 26, 1)
INSERT [dbo].[DonHang] ([id], [ma_don], [khach_hang_id], [nhan_vien_id], [ten_nguoi_nhan], [sdt], [dia_chi], [ghi_chu], [phuong_thuc_tt], [tong_tien], [trang_thai], [ngay_dat], [ngay_xu_ly], [vi_do], [kinh_do], [khoang_cach_km], [thoi_gian_phut], [xuat_hoa_don]) VALUES (1013, N'DH20261114-1013', 31, 4, N'Võ Thiện Phúc', N'0987654321', N'Tỉnh Bình Dương, Việt Nam', NULL, N'BANKING', CAST(135000 AS Decimal(18, 0)), N'Đã hủy', CAST(N'2026-11-14T21:36:42.477' AS DateTime), CAST(N'2026-11-14T23:04:01.090' AS DateTime), 11.182616, 106.673818, CAST(58.8 AS Decimal(8, 1)), 55, 0)
INSERT [dbo].[DonHang] ([id], [ma_don], [khach_hang_id], [nhan_vien_id], [ten_nguoi_nhan], [sdt], [dia_chi], [ghi_chu], [phuong_thuc_tt], [tong_tien], [trang_thai], [ngay_dat], [ngay_xu_ly], [vi_do], [kinh_do], [khoang_cach_km], [thoi_gian_phut], [xuat_hoa_don]) VALUES (1015, N'DH20261114-1015', 1, 4, N'Khách hàng SePay', N'0900000000', N'Giao theo yêu cầu chuyển khoản SePay', N'Tự động tạo đơn từ SePay - Ref: TEST1794668131', N'BANKING', CAST(38000 AS Decimal(18, 0)), N'Đã hủy', CAST(N'2026-11-14T21:55:32.277' AS DateTime), CAST(N'2026-11-14T23:04:04.510' AS DateTime), NULL, NULL, NULL, NULL, 1)
INSERT [dbo].[DonHang] ([id], [ma_don], [khach_hang_id], [nhan_vien_id], [ten_nguoi_nhan], [sdt], [dia_chi], [ghi_chu], [phuong_thuc_tt], [tong_tien], [trang_thai], [ngay_dat], [ngay_xu_ly], [vi_do], [kinh_do], [khoang_cach_km], [thoi_gian_phut], [xuat_hoa_don]) VALUES (1016, N'DH20261114-1016', 1, 4, N'Khách hàng SePay', N'0900000000', N'Giao theo yêu cầu chuyển khoản SePay', N'Tự động tạo đơn từ SePay - Ref: TEST1794669077', N'BANKING', CAST(38000 AS Decimal(18, 0)), N'Đã hủy', CAST(N'2026-11-14T22:11:17.483' AS DateTime), CAST(N'2026-11-14T23:04:17.947' AS DateTime), NULL, NULL, NULL, NULL, 1)
INSERT [dbo].[DonHang] ([id], [ma_don], [khach_hang_id], [nhan_vien_id], [ten_nguoi_nhan], [sdt], [dia_chi], [ghi_chu], [phuong_thuc_tt], [tong_tien], [trang_thai], [ngay_dat], [ngay_xu_ly], [vi_do], [kinh_do], [khoang_cach_km], [thoi_gian_phut], [xuat_hoa_don]) VALUES (1017, N'DH20261114-1017', 4, 4, N'thienphu', N'0987654321', N'Phường Bình Tân, Thành phố Hồ Chí Minh, 71916, Việt Nam', NULL, N'BANKING', CAST(10000 AS Decimal(18, 0)), N'Đã hủy', CAST(N'2026-11-14T22:14:08.437' AS DateTime), CAST(N'2026-11-14T23:04:20.003' AS DateTime), 10.793665, 106.589771, CAST(14.7 AS Decimal(8, 1)), 19, 0)
INSERT [dbo].[DonHang] ([id], [ma_don], [khach_hang_id], [nhan_vien_id], [ten_nguoi_nhan], [sdt], [dia_chi], [ghi_chu], [phuong_thuc_tt], [tong_tien], [trang_thai], [ngay_dat], [ngay_xu_ly], [vi_do], [kinh_do], [khoang_cach_km], [thoi_gian_phut], [xuat_hoa_don]) VALUES (1018, N'DH20261114-1018', 1, 4, N'Khách hàng SePay', N'0900000000', N'Giao theo yêu cầu chuyển khoản SePay', N'Tự động tạo đơn từ SePay - Ref: TEST1794669332', N'BANKING', CAST(38000 AS Decimal(18, 0)), N'Đã hủy', CAST(N'2026-11-14T22:15:33.107' AS DateTime), CAST(N'2026-11-14T23:04:25.397' AS DateTime), NULL, NULL, NULL, NULL, 1)
INSERT [dbo].[DonHang] ([id], [ma_don], [khach_hang_id], [nhan_vien_id], [ten_nguoi_nhan], [sdt], [dia_chi], [ghi_chu], [phuong_thuc_tt], [tong_tien], [trang_thai], [ngay_dat], [ngay_xu_ly], [vi_do], [kinh_do], [khoang_cach_km], [thoi_gian_phut], [xuat_hoa_don]) VALUES (1019, N'DH20261114-1019', 1, 4, N'Khách hàng SePay', N'0900000000', N'Giao theo yêu cầu chuyển khoản SePay', N'Tự động tạo đơn từ SePay - Ref: TEST1794669345', N'BANKING', CAST(38000 AS Decimal(18, 0)), N'Đã hủy', CAST(N'2026-11-14T22:15:45.803' AS DateTime), CAST(N'2026-11-14T23:04:28.700' AS DateTime), NULL, NULL, NULL, NULL, 1)
INSERT [dbo].[DonHang] ([id], [ma_don], [khach_hang_id], [nhan_vien_id], [ten_nguoi_nhan], [sdt], [dia_chi], [ghi_chu], [phuong_thuc_tt], [tong_tien], [trang_thai], [ngay_dat], [ngay_xu_ly], [vi_do], [kinh_do], [khoang_cach_km], [thoi_gian_phut], [xuat_hoa_don]) VALUES (1020, N'DH20261114-1020', 1, 4, N'Khách hàng SePay', N'0900000000', N'Giao theo yêu cầu chuyển khoản SePay', N'Tự động tạo đơn từ SePay - Ref: TEST1794669355', N'BANKING', CAST(38000 AS Decimal(18, 0)), N'Đã hủy', CAST(N'2026-11-14T22:15:55.450' AS DateTime), CAST(N'2026-11-14T23:04:30.557' AS DateTime), NULL, NULL, NULL, NULL, 1)
INSERT [dbo].[DonHang] ([id], [ma_don], [khach_hang_id], [nhan_vien_id], [ten_nguoi_nhan], [sdt], [dia_chi], [ghi_chu], [phuong_thuc_tt], [tong_tien], [trang_thai], [ngay_dat], [ngay_xu_ly], [vi_do], [kinh_do], [khoang_cach_km], [thoi_gian_phut], [xuat_hoa_don]) VALUES (1021, N'DH20261114-1021', 1, 4, N'Khách hàng SePay', N'0900000000', N'Giao theo yêu cầu chuyển khoản SePay', N'Tự động tạo đơn từ SePay - Ref: TEST1794669979', N'BANKING', CAST(38000 AS Decimal(18, 0)), N'Đã hủy', CAST(N'2026-11-14T22:26:20.237' AS DateTime), CAST(N'2026-11-14T23:04:36.533' AS DateTime), NULL, NULL, NULL, NULL, 1)
INSERT [dbo].[DonHang] ([id], [ma_don], [khach_hang_id], [nhan_vien_id], [ten_nguoi_nhan], [sdt], [dia_chi], [ghi_chu], [phuong_thuc_tt], [tong_tien], [trang_thai], [ngay_dat], [ngay_xu_ly], [vi_do], [kinh_do], [khoang_cach_km], [thoi_gian_phut], [xuat_hoa_don]) VALUES (1022, N'DH20261114-1022', 1, 4, N'Khách hàng SePay', N'0900000000', N'Giao theo yêu cầu chuyển khoản SePay', N'Tự động tạo đơn từ SePay - Ref: TEST1794670332', N'BANKING', CAST(38000 AS Decimal(18, 0)), N'Đã hủy', CAST(N'2026-11-14T22:32:13.013' AS DateTime), CAST(N'2026-11-14T23:04:34.350' AS DateTime), NULL, NULL, NULL, NULL, 1)
INSERT [dbo].[DonHang] ([id], [ma_don], [khach_hang_id], [nhan_vien_id], [ten_nguoi_nhan], [sdt], [dia_chi], [ghi_chu], [phuong_thuc_tt], [tong_tien], [trang_thai], [ngay_dat], [ngay_xu_ly], [vi_do], [kinh_do], [khoang_cach_km], [thoi_gian_phut], [xuat_hoa_don]) VALUES (1023, N'DH20261114-1023', 1, 4, N'Khách hàng SePay', N'0900000000', N'Giao theo yêu cầu chuyển khoản SePay', N'Tự động tạo đơn từ SePay - Ref: TEST1794670341', N'BANKING', CAST(38000 AS Decimal(18, 0)), N'Đã hủy', CAST(N'2026-11-14T22:32:21.620' AS DateTime), CAST(N'2026-11-14T23:04:38.963' AS DateTime), NULL, NULL, NULL, NULL, 1)
INSERT [dbo].[DonHang] ([id], [ma_don], [khach_hang_id], [nhan_vien_id], [ten_nguoi_nhan], [sdt], [dia_chi], [ghi_chu], [phuong_thuc_tt], [tong_tien], [trang_thai], [ngay_dat], [ngay_xu_ly], [vi_do], [kinh_do], [khoang_cach_km], [thoi_gian_phut], [xuat_hoa_don]) VALUES (1024, N'DH20261114-1024', 1, 4, N'Khách hàng SePay', N'0900000000', N'Giao theo yêu cầu chuyển khoản SePay', N'Tự động tạo đơn từ SePay - Ref: TEST1794670644', N'BANKING', CAST(38000 AS Decimal(18, 0)), N'Đã hủy', CAST(N'2026-11-14T22:37:24.983' AS DateTime), CAST(N'2026-11-14T23:04:40.773' AS DateTime), NULL, NULL, NULL, NULL, 1)
INSERT [dbo].[DonHang] ([id], [ma_don], [khach_hang_id], [nhan_vien_id], [ten_nguoi_nhan], [sdt], [dia_chi], [ghi_chu], [phuong_thuc_tt], [tong_tien], [trang_thai], [ngay_dat], [ngay_xu_ly], [vi_do], [kinh_do], [khoang_cach_km], [thoi_gian_phut], [xuat_hoa_don]) VALUES (1025, N'DH20261114-1025', 1, 4, N'Khách hàng SePay', N'0900000000', N'Giao theo yêu cầu chuyển khoản SePay', N'Tự động tạo đơn từ SePay - Ref: TEST1794670762', N'BANKING', CAST(38000 AS Decimal(18, 0)), N'Đã hủy', CAST(N'2026-11-14T22:39:23.030' AS DateTime), CAST(N'2026-11-14T23:04:43.567' AS DateTime), NULL, NULL, NULL, NULL, 1)
INSERT [dbo].[DonHang] ([id], [ma_don], [khach_hang_id], [nhan_vien_id], [ten_nguoi_nhan], [sdt], [dia_chi], [ghi_chu], [phuong_thuc_tt], [tong_tien], [trang_thai], [ngay_dat], [ngay_xu_ly], [vi_do], [kinh_do], [khoang_cach_km], [thoi_gian_phut], [xuat_hoa_don]) VALUES (1026, N'DH20261114-1026', 1, 4, N'Khách hàng SePay', N'0900000000', N'Giao theo yêu cầu chuyển khoản SePay', N'Tự động tạo đơn từ SePay - Ref: TEST1794670997', N'BANKING', CAST(38000 AS Decimal(18, 0)), N'Đã xử lý', CAST(N'2026-11-14T22:43:17.510' AS DateTime), CAST(N'2026-11-14T23:04:46.150' AS DateTime), NULL, NULL, NULL, NULL, 1)
INSERT [dbo].[DonHang] ([id], [ma_don], [khach_hang_id], [nhan_vien_id], [ten_nguoi_nhan], [sdt], [dia_chi], [ghi_chu], [phuong_thuc_tt], [tong_tien], [trang_thai], [ngay_dat], [ngay_xu_ly], [vi_do], [kinh_do], [khoang_cach_km], [thoi_gian_phut], [xuat_hoa_don]) VALUES (1027, N'DH20261114-1027', 1, 4, N'Khách hàng SePay', N'0900000000', N'Giao theo yêu cầu chuyển khoản SePay', N'Tự động tạo đơn từ SePay - Ref: TEST1794671007', N'BANKING', CAST(38000 AS Decimal(18, 0)), N'Đã xử lý', CAST(N'2026-11-14T22:43:28.100' AS DateTime), CAST(N'2026-11-14T23:04:48.800' AS DateTime), NULL, NULL, NULL, NULL, 1)
INSERT [dbo].[DonHang] ([id], [ma_don], [khach_hang_id], [nhan_vien_id], [ten_nguoi_nhan], [sdt], [dia_chi], [ghi_chu], [phuong_thuc_tt], [tong_tien], [trang_thai], [ngay_dat], [ngay_xu_ly], [vi_do], [kinh_do], [khoang_cach_km], [thoi_gian_phut], [xuat_hoa_don]) VALUES (1028, N'DH20261114-1028', 1, 4, N'Khách hàng SePay', N'0900000000', N'Giao theo yêu cầu chuyển khoản SePay', N'Tự động tạo đơn từ SePay - Ref: TEST1794671023', N'BANKING', CAST(38000 AS Decimal(18, 0)), N'Đã xử lý', CAST(N'2026-11-14T22:43:43.513' AS DateTime), CAST(N'2026-11-22T21:43:45.150' AS DateTime), NULL, NULL, NULL, NULL, 1)
INSERT [dbo].[DonHang] ([id], [ma_don], [khach_hang_id], [nhan_vien_id], [ten_nguoi_nhan], [sdt], [dia_chi], [ghi_chu], [phuong_thuc_tt], [tong_tien], [trang_thai], [ngay_dat], [ngay_xu_ly], [vi_do], [kinh_do], [khoang_cach_km], [thoi_gian_phut], [xuat_hoa_don]) VALUES (1029, N'DH20261114-1029', 1, 4, N'Khách hàng SePay', N'0900000000', N'Giao theo yêu cầu chuyển khoản SePay', N'Tự động tạo đơn từ SePay - Ref: TEST1794671034', N'BANKING', CAST(38000 AS Decimal(18, 0)), N'Đã xử lý', CAST(N'2026-11-14T22:43:54.467' AS DateTime), CAST(N'2026-11-22T21:43:47.597' AS DateTime), NULL, NULL, NULL, NULL, 1)
INSERT [dbo].[DonHang] ([id], [ma_don], [khach_hang_id], [nhan_vien_id], [ten_nguoi_nhan], [sdt], [dia_chi], [ghi_chu], [phuong_thuc_tt], [tong_tien], [trang_thai], [ngay_dat], [ngay_xu_ly], [vi_do], [kinh_do], [khoang_cach_km], [thoi_gian_phut], [xuat_hoa_don]) VALUES (1030, N'DH20261114-1030', 1, 4, N'Khách hàng SePay', N'0900000000', N'Giao theo yêu cầu chuyển khoản SePay', N'Tự động tạo đơn từ SePay - Ref: TEST1794671256', N'BANKING', CAST(38000 AS Decimal(18, 0)), N'Đã xử lý', CAST(N'2026-11-14T22:47:36.640' AS DateTime), CAST(N'2026-11-22T21:43:49.700' AS DateTime), NULL, NULL, NULL, NULL, 1)
INSERT [dbo].[DonHang] ([id], [ma_don], [khach_hang_id], [nhan_vien_id], [ten_nguoi_nhan], [sdt], [dia_chi], [ghi_chu], [phuong_thuc_tt], [tong_tien], [trang_thai], [ngay_dat], [ngay_xu_ly], [vi_do], [kinh_do], [khoang_cach_km], [thoi_gian_phut], [xuat_hoa_don]) VALUES (1031, N'DH20261114-1031', 1, 4, N'Khách hàng SePay', N'0900000000', N'Giao theo yêu cầu chuyển khoản SePay', N'Tự động tạo đơn từ SePay - Ref: TEST1794671268', N'BANKING', CAST(38000 AS Decimal(18, 0)), N'Đã xử lý', CAST(N'2026-11-14T22:47:49.183' AS DateTime), CAST(N'2026-11-22T21:43:51.920' AS DateTime), NULL, NULL, NULL, NULL, 1)
INSERT [dbo].[DonHang] ([id], [ma_don], [khach_hang_id], [nhan_vien_id], [ten_nguoi_nhan], [sdt], [dia_chi], [ghi_chu], [phuong_thuc_tt], [tong_tien], [trang_thai], [ngay_dat], [ngay_xu_ly], [vi_do], [kinh_do], [khoang_cach_km], [thoi_gian_phut], [xuat_hoa_don]) VALUES (1032, N'DH20261114-1032', 1031, 4, N'thienphu', N'0987654321', N'Khách sạn, Phường Sơn Trà, Thành phố Đà Nẵng, 50414, Việt Nam', NULL, N'BANKING', CAST(10000 AS Decimal(18, 0)), N'Đã xử lý', CAST(N'2026-11-14T22:48:46.080' AS DateTime), CAST(N'2026-11-22T21:43:54.197' AS DateTime), 16.091552, 108.230997, CAST(865.7 AS Decimal(8, 1)), 654, 1)
INSERT [dbo].[DonHang] ([id], [ma_don], [khach_hang_id], [nhan_vien_id], [ten_nguoi_nhan], [sdt], [dia_chi], [ghi_chu], [phuong_thuc_tt], [tong_tien], [trang_thai], [ngay_dat], [ngay_xu_ly], [vi_do], [kinh_do], [khoang_cach_km], [thoi_gian_phut], [xuat_hoa_don]) VALUES (1033, N'DH20261114-1033', 1031, 4, N'thienphu', N'0987654321', N'Ấp Bình Thạnh, Xã Bình Khánh, Thành phố Hồ Chí Minh, 73310, Việt Nam', NULL, N'BANKING', CAST(10000 AS Decimal(18, 0)), N'Đã xử lý', CAST(N'2026-11-14T23:00:30.190' AS DateTime), CAST(N'2026-11-22T21:43:56.050' AS DateTime), 10.617817, 106.775243, CAST(25.1 AS Decimal(8, 1)), 49, 1)
INSERT [dbo].[DonHang] ([id], [ma_don], [khach_hang_id], [nhan_vien_id], [ten_nguoi_nhan], [sdt], [dia_chi], [ghi_chu], [phuong_thuc_tt], [tong_tien], [trang_thai], [ngay_dat], [ngay_xu_ly], [vi_do], [kinh_do], [khoang_cach_km], [thoi_gian_phut], [xuat_hoa_don]) VALUES (1034, N'DH20261114-1034', 1, 4, N'Khách hàng SePay', N'0900000000', N'Giao theo yêu cầu chuyển khoản SePay', N'Tự động tạo đơn từ SePay - Ref: TEST1794672097', N'BANKING', CAST(38000 AS Decimal(18, 0)), N'Đã xử lý', CAST(N'2026-11-14T23:01:37.700' AS DateTime), CAST(N'2026-11-22T21:43:58.553' AS DateTime), NULL, NULL, NULL, NULL, 1)
INSERT [dbo].[DonHang] ([id], [ma_don], [khach_hang_id], [nhan_vien_id], [ten_nguoi_nhan], [sdt], [dia_chi], [ghi_chu], [phuong_thuc_tt], [tong_tien], [trang_thai], [ngay_dat], [ngay_xu_ly], [vi_do], [kinh_do], [khoang_cach_km], [thoi_gian_phut], [xuat_hoa_don]) VALUES (2012, N'DH20261115-2012', 1, 4, N'Khách hàng SePay', N'0900000000', N'Giao theo yêu cầu chuyển khoản SePay', N'Tự động tạo đơn từ SePay - Ref: TEST1794753196', N'BANKING', CAST(38000 AS Decimal(18, 0)), N'Đã xử lý', CAST(N'2026-11-15T21:33:18.560' AS DateTime), CAST(N'2026-11-22T21:44:00.697' AS DateTime), NULL, NULL, NULL, NULL, 1)
INSERT [dbo].[DonHang] ([id], [ma_don], [khach_hang_id], [nhan_vien_id], [ten_nguoi_nhan], [sdt], [dia_chi], [ghi_chu], [phuong_thuc_tt], [tong_tien], [trang_thai], [ngay_dat], [ngay_xu_ly], [vi_do], [kinh_do], [khoang_cach_km], [thoi_gian_phut], [xuat_hoa_don]) VALUES (2013, N'DH20261115-2013', 1, 1, N'Khách hàng SePay', N'0900000000', N'Giao theo yêu cầu chuyển khoản SePay', N'Tự động tạo đơn từ SePay - Ref: TEST1794754712', N'BANKING', CAST(38000 AS Decimal(18, 0)), N'Đã xử lý', CAST(N'2026-11-15T21:58:34.063' AS DateTime), CAST(N'2026-11-22T21:45:05.550' AS DateTime), NULL, NULL, NULL, NULL, 1)
INSERT [dbo].[DonHang] ([id], [ma_don], [khach_hang_id], [nhan_vien_id], [ten_nguoi_nhan], [sdt], [dia_chi], [ghi_chu], [phuong_thuc_tt], [tong_tien], [trang_thai], [ngay_dat], [ngay_xu_ly], [vi_do], [kinh_do], [khoang_cach_km], [thoi_gian_phut], [xuat_hoa_don]) VALUES (2014, N'DH20261122-2014', 1, 1, N'Khách hàng SePay', N'0900000000', N'Giao theo yêu cầu chuyển khoản SePay', N'Tự động tạo đơn từ SePay - Ref: FT26327753430300', N'BANKING', CAST(38000 AS Decimal(18, 0)), N'Đã xử lý', CAST(N'2026-11-22T21:42:32.253' AS DateTime), CAST(N'2026-11-22T21:45:07.877' AS DateTime), NULL, NULL, NULL, NULL, 1)
INSERT [dbo].[DonHang] ([id], [ma_don], [khach_hang_id], [nhan_vien_id], [ten_nguoi_nhan], [sdt], [dia_chi], [ghi_chu], [phuong_thuc_tt], [tong_tien], [trang_thai], [ngay_dat], [ngay_xu_ly], [vi_do], [kinh_do], [khoang_cach_km], [thoi_gian_phut], [xuat_hoa_don]) VALUES (2015, N'DH20261125-2015', 1033, 4, N'Đặng Trần Gia Huy', N'0378429017', N'Hẻm 37/23 Hồ Văn Long, Khu phố 5, Phường Bình Tân, Thành phố Hồ Chí Minh, 71914, Việt Nam', NULL, N'COD', CAST(145000 AS Decimal(18, 0)), N'Đã xử lý', CAST(N'2026-11-25T09:24:26.377' AS DateTime), CAST(N'2026-11-25T09:24:39.057' AS DateTime), 10.817533, 106.598479, CAST(14.1 AS Decimal(8, 1)), 19, 0)
INSERT [dbo].[DonHang] ([id], [ma_don], [khach_hang_id], [nhan_vien_id], [ten_nguoi_nhan], [sdt], [dia_chi], [ghi_chu], [phuong_thuc_tt], [tong_tien], [trang_thai], [ngay_dat], [ngay_xu_ly], [vi_do], [kinh_do], [khoang_cach_km], [thoi_gian_phut], [xuat_hoa_don]) VALUES (2016, N'DH20261126-2016', 1034, 4, N'LE MINH DUC ANH', N'0968198371', N'Xã Bình Hưng, Thành phố Hồ Chí Minh, 71813, Việt Nam', NULL, N'COD', CAST(38000 AS Decimal(18, 0)), N'Đã xử lý', CAST(N'2026-11-26T10:38:51.480' AS DateTime), CAST(N'2026-11-26T11:07:53.587' AS DateTime), 10.719308, 106.655522, CAST(17.0 AS Decimal(8, 1)), 17, 0)
INSERT [dbo].[DonHang] ([id], [ma_don], [khach_hang_id], [nhan_vien_id], [ten_nguoi_nhan], [sdt], [dia_chi], [ghi_chu], [phuong_thuc_tt], [tong_tien], [trang_thai], [ngay_dat], [ngay_xu_ly], [vi_do], [kinh_do], [khoang_cach_km], [thoi_gian_phut], [xuat_hoa_don]) VALUES (2017, N'DH20261128-2017', 1031, 4, N'thienphu', N'0908594988', N'Tỉnh Lộ 10, Ấp 5, Xã Bình Lợi, Thành phố Hồ Chí Minh, Việt Nam', NULL, N'COD', CAST(135000 AS Decimal(18, 0)), N'Đã xử lý', CAST(N'2026-11-28T19:28:05.260' AS DateTime), CAST(N'2026-12-06T13:43:34.617' AS DateTime), 10.783915, 106.524907, CAST(21.9 AS Decimal(8, 1)), 24, 0)
INSERT [dbo].[DonHang] ([id], [ma_don], [khach_hang_id], [nhan_vien_id], [ten_nguoi_nhan], [sdt], [dia_chi], [ghi_chu], [phuong_thuc_tt], [tong_tien], [trang_thai], [ngay_dat], [ngay_xu_ly], [vi_do], [kinh_do], [khoang_cach_km], [thoi_gian_phut], [xuat_hoa_don]) VALUES (2018, N'DH20261130-2018', 15, 4, N'Võ Thanh Tú', N'0912345678', N'123 Nguyễn Huệ, Quận 1', NULL, N'COD', CAST(45000 AS Decimal(18, 0)), N'Đã xử lý', CAST(N'2026-11-30T10:03:24.527' AS DateTime), CAST(N'2026-12-06T20:32:42.610' AS DateTime), 10.765697, 106.704798, CAST(1.4 AS Decimal(8, 1)), 3, 0)
INSERT [dbo].[DonHang] ([id], [ma_don], [khach_hang_id], [nhan_vien_id], [ten_nguoi_nhan], [sdt], [dia_chi], [ghi_chu], [phuong_thuc_tt], [tong_tien], [trang_thai], [ngay_dat], [ngay_xu_ly], [vi_do], [kinh_do], [khoang_cach_km], [thoi_gian_phut], [xuat_hoa_don]) VALUES (2019, N'DH20261130-2019', 15, 4, N'Võ Thanh Tú', N'0912345678', N'123 Nguyễn Huệ, Quận 1', NULL, N'COD', CAST(45000 AS Decimal(18, 0)), N'Đã xử lý', CAST(N'2026-11-30T10:03:41.757' AS DateTime), CAST(N'2026-12-06T20:35:10.247' AS DateTime), 10.765697, 106.704798, CAST(1.4 AS Decimal(8, 1)), 3, 0)
INSERT [dbo].[DonHang] ([id], [ma_don], [khach_hang_id], [nhan_vien_id], [ten_nguoi_nhan], [sdt], [dia_chi], [ghi_chu], [phuong_thuc_tt], [tong_tien], [trang_thai], [ngay_dat], [ngay_xu_ly], [vi_do], [kinh_do], [khoang_cach_km], [thoi_gian_phut], [xuat_hoa_don]) VALUES (2020, N'DH20261130-2020', 15, 4, N'Võ Thanh Tú', N'0912345678', N'123 Nguyễn Huệ, Quận 1', NULL, N'COD', CAST(45000 AS Decimal(18, 0)), N'Đã xử lý', CAST(N'2026-11-30T10:04:01.407' AS DateTime), CAST(N'2026-12-06T20:36:26.573' AS DateTime), 10.765697, 106.704798, CAST(2.3 AS Decimal(8, 1)), 4, 0)
INSERT [dbo].[DonHang] ([id], [ma_don], [khach_hang_id], [nhan_vien_id], [ten_nguoi_nhan], [sdt], [dia_chi], [ghi_chu], [phuong_thuc_tt], [tong_tien], [trang_thai], [ngay_dat], [ngay_xu_ly], [vi_do], [kinh_do], [khoang_cach_km], [thoi_gian_phut], [xuat_hoa_don]) VALUES (2021, N'DH20261130-2021', 15, 4, N'Võ Thanh Tú', N'0912345678', N'123 Nguyễn Huệ, Quận 1', NULL, N'COD', CAST(45000 AS Decimal(18, 0)), N'Đã xử lý', CAST(N'2026-11-30T10:04:23.727' AS DateTime), CAST(N'2026-12-06T20:37:18.297' AS DateTime), 10.765697, 106.704798, CAST(1.4 AS Decimal(8, 1)), 3, 0)
INSERT [dbo].[DonHang] ([id], [ma_don], [khach_hang_id], [nhan_vien_id], [ten_nguoi_nhan], [sdt], [dia_chi], [ghi_chu], [phuong_thuc_tt], [tong_tien], [trang_thai], [ngay_dat], [ngay_xu_ly], [vi_do], [kinh_do], [khoang_cach_km], [thoi_gian_phut], [xuat_hoa_don]) VALUES (2022, N'DH20261130-2022', 15, 4, N'Võ Thanh Tú', N'0912345678', N'123 Nguyễn Huệ, Quận 1', NULL, N'COD', CAST(45000 AS Decimal(18, 0)), N'Đã xử lý', CAST(N'2026-11-30T10:05:31.430' AS DateTime), CAST(N'2026-12-06T20:40:30.417' AS DateTime), 10.765697, 106.704798, CAST(1.4 AS Decimal(8, 1)), 3, 0)
INSERT [dbo].[DonHang] ([id], [ma_don], [khach_hang_id], [nhan_vien_id], [ten_nguoi_nhan], [sdt], [dia_chi], [ghi_chu], [phuong_thuc_tt], [tong_tien], [trang_thai], [ngay_dat], [ngay_xu_ly], [vi_do], [kinh_do], [khoang_cach_km], [thoi_gian_phut], [xuat_hoa_don]) VALUES (2023, N'DH20261130-2023', 15, 4, N'Võ Thanh Tú', N'0912345678', N'79, Đường Đoàn Như Hài, Phường Xóm Chiếu, Thành phố Hồ Chí Minh, 72823, Việt Nam', NULL, N'COD', CAST(45000 AS Decimal(18, 0)), N'Đã xử lý', CAST(N'2026-11-30T10:05:37.847' AS DateTime), CAST(N'2026-12-06T20:52:35.127' AS DateTime), 10.765697, 106.704798, CAST(1.4 AS Decimal(8, 1)), 3, 0)
INSERT [dbo].[DonHang] ([id], [ma_don], [khach_hang_id], [nhan_vien_id], [ten_nguoi_nhan], [sdt], [dia_chi], [ghi_chu], [phuong_thuc_tt], [tong_tien], [trang_thai], [ngay_dat], [ngay_xu_ly], [vi_do], [kinh_do], [khoang_cach_km], [thoi_gian_phut], [xuat_hoa_don]) VALUES (2024, N'DH20261130-2024', 15, 4, N'Võ Thanh Tú', N'0912345678', N'123 Nguyễn Huệ, Quận 1', NULL, N'COD', CAST(45000 AS Decimal(18, 0)), N'Đã xử lý', CAST(N'2026-11-30T10:07:49.067' AS DateTime), CAST(N'2026-12-06T20:53:47.523' AS DateTime), 10.765697, 106.704798, CAST(1.4 AS Decimal(8, 1)), 3, 0)
INSERT [dbo].[DonHang] ([id], [ma_don], [khach_hang_id], [nhan_vien_id], [ten_nguoi_nhan], [sdt], [dia_chi], [ghi_chu], [phuong_thuc_tt], [tong_tien], [trang_thai], [ngay_dat], [ngay_xu_ly], [vi_do], [kinh_do], [khoang_cach_km], [thoi_gian_phut], [xuat_hoa_don]) VALUES (2025, N'DH20261130-2025', 15, 4, N'Võ Thanh Tú', N'0912345678', N'123 Nguyễn Huệ, Quận 1', NULL, N'COD', CAST(45000 AS Decimal(18, 0)), N'Đã xử lý', CAST(N'2026-11-30T10:08:28.957' AS DateTime), CAST(N'2026-12-06T21:03:14.127' AS DateTime), 10.765697, 106.704798, CAST(1.4 AS Decimal(8, 1)), 3, 0)
INSERT [dbo].[DonHang] ([id], [ma_don], [khach_hang_id], [nhan_vien_id], [ten_nguoi_nhan], [sdt], [dia_chi], [ghi_chu], [phuong_thuc_tt], [tong_tien], [trang_thai], [ngay_dat], [ngay_xu_ly], [vi_do], [kinh_do], [khoang_cach_km], [thoi_gian_phut], [xuat_hoa_don]) VALUES (2026, N'DH20261130-2026', 15, 4, N'Võ Thanh Tú', N'0912345678', N'123 Nguyễn Huệ, Quận 1', NULL, N'COD', CAST(45000 AS Decimal(18, 0)), N'Đã xử lý', CAST(N'2026-11-30T10:09:07.660' AS DateTime), CAST(N'2026-12-06T21:04:50.913' AS DateTime), 10.765697, 106.704798, CAST(1.4 AS Decimal(8, 1)), 3, 0)
INSERT [dbo].[DonHang] ([id], [ma_don], [khach_hang_id], [nhan_vien_id], [ten_nguoi_nhan], [sdt], [dia_chi], [ghi_chu], [phuong_thuc_tt], [tong_tien], [trang_thai], [ngay_dat], [ngay_xu_ly], [vi_do], [kinh_do], [khoang_cach_km], [thoi_gian_phut], [xuat_hoa_don]) VALUES (2027, N'DH20261130-2027', 15, NULL, N'Võ Thanh Tú', N'0912345678', N'79, Đường Đoàn Như Hài, Phường Xóm Chiếu, Thành phố Hồ Chí Minh, 72823, Việt Nam', NULL, N'COD', CAST(45000 AS Decimal(18, 0)), N'Chờ xử lý', CAST(N'2026-11-30T10:09:36.983' AS DateTime), NULL, 10.765697, 106.704798, CAST(1.4 AS Decimal(8, 1)), 3, 0)
INSERT [dbo].[DonHang] ([id], [ma_don], [khach_hang_id], [nhan_vien_id], [ten_nguoi_nhan], [sdt], [dia_chi], [ghi_chu], [phuong_thuc_tt], [tong_tien], [trang_thai], [ngay_dat], [ngay_xu_ly], [vi_do], [kinh_do], [khoang_cach_km], [thoi_gian_phut], [xuat_hoa_don]) VALUES (2028, N'DH20261130-2028', 15, NULL, N'Võ Thanh Tú', N'0912345678', N'123 Nguyễn Huệ, Quận 1', NULL, N'COD', CAST(45000 AS Decimal(18, 0)), N'Chờ xử lý', CAST(N'2026-11-30T10:11:21.840' AS DateTime), NULL, 10.765697, 106.704798, CAST(1.4 AS Decimal(8, 1)), 3, 0)
INSERT [dbo].[DonHang] ([id], [ma_don], [khach_hang_id], [nhan_vien_id], [ten_nguoi_nhan], [sdt], [dia_chi], [ghi_chu], [phuong_thuc_tt], [tong_tien], [trang_thai], [ngay_dat], [ngay_xu_ly], [vi_do], [kinh_do], [khoang_cach_km], [thoi_gian_phut], [xuat_hoa_don]) VALUES (2029, N'DH20261130-2029', 15, NULL, N'Võ Thanh Tú', N'0912345678', N'123 Nguyễn Huệ, Quận 1', NULL, N'COD', CAST(45000 AS Decimal(18, 0)), N'Chờ xử lý', CAST(N'2026-11-30T10:11:29.053' AS DateTime), NULL, 10.765697, 106.704798, CAST(1.4 AS Decimal(8, 1)), 3, 0)
INSERT [dbo].[DonHang] ([id], [ma_don], [khach_hang_id], [nhan_vien_id], [ten_nguoi_nhan], [sdt], [dia_chi], [ghi_chu], [phuong_thuc_tt], [tong_tien], [trang_thai], [ngay_dat], [ngay_xu_ly], [vi_do], [kinh_do], [khoang_cach_km], [thoi_gian_phut], [xuat_hoa_don]) VALUES (2030, N'DH20261206-2030', 1031, NULL, N'thienphu', N'0333895379', N'Tỉnh Thanh Hóa, Việt Nam', NULL, N'COD', CAST(45000 AS Decimal(18, 0)), N'Chờ xử lý', CAST(N'2026-12-06T20:54:23.963' AS DateTime), NULL, 19.978157, 105.481611, CAST(1376.8 AS Decimal(8, 1)), 1038, 0)
INSERT [dbo].[DonHang] ([id], [ma_don], [khach_hang_id], [nhan_vien_id], [ten_nguoi_nhan], [sdt], [dia_chi], [ghi_chu], [phuong_thuc_tt], [tong_tien], [trang_thai], [ngay_dat], [ngay_xu_ly], [vi_do], [kinh_do], [khoang_cach_km], [thoi_gian_phut], [xuat_hoa_don]) VALUES (2031, N'DH20261206-2031', 1031, NULL, N'thienphu', N'0333895379', N'Thành phố Cần Thơ, Việt Nam', NULL, N'COD', CAST(38000 AS Decimal(18, 0)), N'Chờ xử lý', CAST(N'2026-12-06T20:54:36.893' AS DateTime), NULL, 10.036205, 105.787266, CAST(171.0 AS Decimal(8, 1)), 136, 0)
INSERT [dbo].[DonHang] ([id], [ma_don], [khach_hang_id], [nhan_vien_id], [ten_nguoi_nhan], [sdt], [dia_chi], [ghi_chu], [phuong_thuc_tt], [tong_tien], [trang_thai], [ngay_dat], [ngay_xu_ly], [vi_do], [kinh_do], [khoang_cach_km], [thoi_gian_phut], [xuat_hoa_don]) VALUES (2032, N'DH20261206-2032', 1031, NULL, N'thienphu', N'0333895379', N'Hà Tĩnh, Tỉnh Hà Tĩnh, 45100, Việt Nam', NULL, N'COD', CAST(45000 AS Decimal(18, 0)), N'Chờ xử lý', CAST(N'2026-12-06T20:54:54.683' AS DateTime), NULL, 18.34285, 105.897779, CAST(1192.2 AS Decimal(8, 1)), 906, 0)
INSERT [dbo].[DonHang] ([id], [ma_don], [khach_hang_id], [nhan_vien_id], [ten_nguoi_nhan], [sdt], [dia_chi], [ghi_chu], [phuong_thuc_tt], [tong_tien], [trang_thai], [ngay_dat], [ngay_xu_ly], [vi_do], [kinh_do], [khoang_cach_km], [thoi_gian_phut], [xuat_hoa_don]) VALUES (2033, N'DH20261206-2033', 1031, NULL, N'thienphu', N'0333895379', N'Tỉnh Hưng Yên, Việt Nam', NULL, N'COD', CAST(38000 AS Decimal(18, 0)), N'Chờ xử lý', CAST(N'2026-12-06T20:55:12.773' AS DateTime), NULL, 20.606585, 106.284347, CAST(1480.3 AS Decimal(8, 1)), 1120, 0)
INSERT [dbo].[DonHang] ([id], [ma_don], [khach_hang_id], [nhan_vien_id], [ten_nguoi_nhan], [sdt], [dia_chi], [ghi_chu], [phuong_thuc_tt], [tong_tien], [trang_thai], [ngay_dat], [ngay_xu_ly], [vi_do], [kinh_do], [khoang_cach_km], [thoi_gian_phut], [xuat_hoa_don]) VALUES (2034, N'DH20261206-2034', 15, NULL, N'Võ Thanh Tú', N'0912345678', N'123 Nguyen Hue, Quan 1, TP.HCM', NULL, N'COD', CAST(38000 AS Decimal(18, 0)), N'Chờ xử lý', CAST(N'2026-12-06T20:57:58.317' AS DateTime), NULL, 10.760638, 106.716814, CAST(3.2 AS Decimal(8, 1)), 8, 0)
INSERT [dbo].[DonHang] ([id], [ma_don], [khach_hang_id], [nhan_vien_id], [ten_nguoi_nhan], [sdt], [dia_chi], [ghi_chu], [phuong_thuc_tt], [tong_tien], [trang_thai], [ngay_dat], [ngay_xu_ly], [vi_do], [kinh_do], [khoang_cach_km], [thoi_gian_phut], [xuat_hoa_don]) VALUES (2035, N'DH20261206-2035', 15, NULL, N'Võ Thanh Tú', N'0912345678', N'Bến Thương Khẩu, Cảng Sài Gòn Khánh Hội, Phường Xóm Chiếu, Thành phố Hồ Chí Minh, 72823, Việt Nam', NULL, N'COD', CAST(38000 AS Decimal(18, 0)), N'Chờ xử lý', CAST(N'2026-12-06T21:00:47.283' AS DateTime), NULL, 10.760638, 106.716814, CAST(3.2 AS Decimal(8, 1)), 8, 0)
INSERT [dbo].[DonHang] ([id], [ma_don], [khach_hang_id], [nhan_vien_id], [ten_nguoi_nhan], [sdt], [dia_chi], [ghi_chu], [phuong_thuc_tt], [tong_tien], [trang_thai], [ngay_dat], [ngay_xu_ly], [vi_do], [kinh_do], [khoang_cach_km], [thoi_gian_phut], [xuat_hoa_don]) VALUES (2036, N'DH20261206-2036', 15, NULL, N'Võ Thanh Tú', N'0912345678', N'Bến Thương Khẩu, Cảng Sài Gòn Khánh Hội, Phường Xóm Chiếu, Thành phố Hồ Chí Minh, 72823, Việt Nam123 Nguyen Hue, Quan 1, TP.HCM', NULL, N'COD', CAST(38000 AS Decimal(18, 0)), N'Chờ xử lý', CAST(N'2026-12-06T21:07:12.343' AS DateTime), NULL, 10.760638, 106.716814, CAST(3.2 AS Decimal(8, 1)), 8, 0)
INSERT [dbo].[DonHang] ([id], [ma_don], [khach_hang_id], [nhan_vien_id], [ten_nguoi_nhan], [sdt], [dia_chi], [ghi_chu], [phuong_thuc_tt], [tong_tien], [trang_thai], [ngay_dat], [ngay_xu_ly], [vi_do], [kinh_do], [khoang_cach_km], [thoi_gian_phut], [xuat_hoa_don]) VALUES (2037, N'DH20261206-2037', 15, NULL, N'Võ Thanh Tú', N'0912345678', N'Bến Thương Khẩu, Cảng Sài Gòn Khánh Hội, Phường Xóm Chiếu, Thành phố Hồ Chí Minh, 72823, Việt Nam', NULL, N'COD', CAST(38000 AS Decimal(18, 0)), N'Chờ xử lý', CAST(N'2026-12-06T21:09:20.467' AS DateTime), NULL, 10.760638, 106.716814, CAST(3.2 AS Decimal(8, 1)), 8, 0)
INSERT [dbo].[DonHang] ([id], [ma_don], [khach_hang_id], [nhan_vien_id], [ten_nguoi_nhan], [sdt], [dia_chi], [ghi_chu], [phuong_thuc_tt], [tong_tien], [trang_thai], [ngay_dat], [ngay_xu_ly], [vi_do], [kinh_do], [khoang_cach_km], [thoi_gian_phut], [xuat_hoa_don]) VALUES (2038, N'DH20261207-2038', 15, NULL, N'Võ Thanh Tú', N'0912345678', N'123 Nguyen Hue, Quan 1, TP.HCM', NULL, N'COD', CAST(38000 AS Decimal(18, 0)), N'Chờ xử lý', CAST(N'2026-12-07T21:25:18.800' AS DateTime), NULL, 10.760638, 106.716814, CAST(3.2 AS Decimal(8, 1)), 8, 0)
INSERT [dbo].[DonHang] ([id], [ma_don], [khach_hang_id], [nhan_vien_id], [ten_nguoi_nhan], [sdt], [dia_chi], [ghi_chu], [phuong_thuc_tt], [tong_tien], [trang_thai], [ngay_dat], [ngay_xu_ly], [vi_do], [kinh_do], [khoang_cach_km], [thoi_gian_phut], [xuat_hoa_don]) VALUES (2039, N'DH20261207-2039', 15, NULL, N'Võ Thanh Tú', N'0912345678', N'456 Le Loi, Quan 1, TP.HCM', NULL, N'COD', CAST(38000 AS Decimal(18, 0)), N'Chờ xử lý', CAST(N'2026-12-07T21:26:04.867' AS DateTime), NULL, 10.758951, 106.718531, CAST(3.5 AS Decimal(8, 1)), 8, 0)
SET IDENTITY_INSERT [dbo].[DonHang] OFF
GO
INSERT [dbo].[Employee] ([user_id], [fullname], [username], [email], [salary], [san_pham_da_ban], [so_don_da_xu_ly]) VALUES (1, N'Nguyễn Quản Trị', N'admin', N'admin@gmail.com', CAST(35000000.00 AS Decimal(18, 2)), 2, 2)
INSERT [dbo].[Employee] ([user_id], [fullname], [username], [email], [salary], [san_pham_da_ban], [so_don_da_xu_ly]) VALUES (4, N'Phạm Văn Nam', N'nam_dev', N'nampv@company.com', CAST(18500000.00 AS Decimal(18, 2)), 34, 25)
INSERT [dbo].[Employee] ([user_id], [fullname], [username], [email], [salary], [san_pham_da_ban], [so_don_da_xu_ly]) VALUES (5, N'Đỗ Thị Mai', N'mai_tester', N'maidt@company.com', CAST(14000000.00 AS Decimal(18, 2)), 0, 0)
INSERT [dbo].[Employee] ([user_id], [fullname], [username], [email], [salary], [san_pham_da_ban], [so_don_da_xu_ly]) VALUES (6, N'Vũ Đức Thắng', N'thang_backend', N'thangvd@company.com', CAST(22000000.00 AS Decimal(18, 2)), 0, 0)
INSERT [dbo].[Employee] ([user_id], [fullname], [username], [email], [salary], [san_pham_da_ban], [so_don_da_xu_ly]) VALUES (7, N'Hoàng Yến Nhi', N'nhi_frontend', N'nhihy@company.com', CAST(16000000.00 AS Decimal(18, 2)), 0, 0)
INSERT [dbo].[Employee] ([user_id], [fullname], [username], [email], [salary], [san_pham_da_ban], [so_don_da_xu_ly]) VALUES (8, N'Bùi Quốc Anh', N'anh_sale', N'anhbq@company.com', CAST(12000000.00 AS Decimal(18, 2)), 0, 0)
INSERT [dbo].[Employee] ([user_id], [fullname], [username], [email], [salary], [san_pham_da_ban], [so_don_da_xu_ly]) VALUES (9, N'Ngô Thu Thảo', N'thao_hr', N'thaont@company.com', CAST(15000000.00 AS Decimal(18, 2)), 0, 0)
INSERT [dbo].[Employee] ([user_id], [fullname], [username], [email], [salary], [san_pham_da_ban], [so_don_da_xu_ly]) VALUES (10, N'Đinh Quang Hải', N'hai_support', N'haidq@company.com', CAST(10500000.00 AS Decimal(18, 2)), 0, 0)
INSERT [dbo].[Employee] ([user_id], [fullname], [username], [email], [salary], [san_pham_da_ban], [so_don_da_xu_ly]) VALUES (11, N'Lý Tuấn Kiệt', N'kiet_designer', N'kietlt@company.com', CAST(17000000.00 AS Decimal(18, 2)), 0, 0)
INSERT [dbo].[Employee] ([user_id], [fullname], [username], [email], [salary], [san_pham_da_ban], [so_don_da_xu_ly]) VALUES (12, N'Trương Hồng Phượng', N'phuong_accountant', N'phuongth@company.com', CAST(13500000.00 AS Decimal(18, 2)), 0, 0)
INSERT [dbo].[Employee] ([user_id], [fullname], [username], [email], [salary], [san_pham_da_ban], [so_don_da_xu_ly]) VALUES (13, N'Đặng Hữu Phúc', N'phuc_intern', N'phucdh@company.com', CAST(5000000.00 AS Decimal(18, 2)), 0, 0)
INSERT [dbo].[Employee] ([user_id], [fullname], [username], [email], [salary], [san_pham_da_ban], [so_don_da_xu_ly]) VALUES (14, N'Phan Thanh Tùng', N'tung_old_emp', N'tungpt@company.com', CAST(11000000.00 AS Decimal(18, 2)), 0, 0)
GO
SET IDENTITY_INSERT [dbo].[inventory_transactions] ON 

INSERT [dbo].[inventory_transactions] ([id], [transaction_type], [supplier_id], [product_name], [quantity], [unit_price], [total_amount], [order_id], [transaction_date]) VALUES (1, N'EXPORT', NULL, N'Súp Lơ Xanh Hữu Cơ (Broccoli)', 1, CAST(38000.00 AS Decimal(18, 2)), CAST(38000.00 AS Decimal(18, 2)), 1015, CAST(N'2026-11-14T21:55:32.300' AS DateTime))
INSERT [dbo].[inventory_transactions] ([id], [transaction_type], [supplier_id], [product_name], [quantity], [unit_price], [total_amount], [order_id], [transaction_date]) VALUES (2, N'EXPORT', NULL, N'Súp Lơ Xanh Hữu Cơ (Broccoli)', 1, CAST(38000.00 AS Decimal(18, 2)), CAST(38000.00 AS Decimal(18, 2)), 1016, CAST(N'2026-11-14T22:11:17.513' AS DateTime))
INSERT [dbo].[inventory_transactions] ([id], [transaction_type], [supplier_id], [product_name], [quantity], [unit_price], [total_amount], [order_id], [transaction_date]) VALUES (3, N'EXPORT', NULL, N'Dâu Tây New Zealand Đà Lạt', 1, CAST(10000.00 AS Decimal(18, 2)), CAST(10000.00 AS Decimal(18, 2)), 1017, CAST(N'2026-11-14T22:14:08.467' AS DateTime))
INSERT [dbo].[inventory_transactions] ([id], [transaction_type], [supplier_id], [product_name], [quantity], [unit_price], [total_amount], [order_id], [transaction_date]) VALUES (4, N'EXPORT', NULL, N'Súp Lơ Xanh Hữu Cơ (Broccoli)', 1, CAST(38000.00 AS Decimal(18, 2)), CAST(38000.00 AS Decimal(18, 2)), 1018, CAST(N'2026-11-14T22:15:33.127' AS DateTime))
INSERT [dbo].[inventory_transactions] ([id], [transaction_type], [supplier_id], [product_name], [quantity], [unit_price], [total_amount], [order_id], [transaction_date]) VALUES (5, N'EXPORT', NULL, N'Súp Lơ Xanh Hữu Cơ (Broccoli)', 1, CAST(38000.00 AS Decimal(18, 2)), CAST(38000.00 AS Decimal(18, 2)), 1019, CAST(N'2026-11-14T22:15:45.867' AS DateTime))
INSERT [dbo].[inventory_transactions] ([id], [transaction_type], [supplier_id], [product_name], [quantity], [unit_price], [total_amount], [order_id], [transaction_date]) VALUES (6, N'EXPORT', NULL, N'Súp Lơ Xanh Hữu Cơ (Broccoli)', 1, CAST(38000.00 AS Decimal(18, 2)), CAST(38000.00 AS Decimal(18, 2)), 1020, CAST(N'2026-11-14T22:15:55.453' AS DateTime))
INSERT [dbo].[inventory_transactions] ([id], [transaction_type], [supplier_id], [product_name], [quantity], [unit_price], [total_amount], [order_id], [transaction_date]) VALUES (7, N'EXPORT', NULL, N'Súp Lơ Xanh Hữu Cơ (Broccoli)', 1, CAST(38000.00 AS Decimal(18, 2)), CAST(38000.00 AS Decimal(18, 2)), 1021, CAST(N'2026-11-14T22:26:20.303' AS DateTime))
INSERT [dbo].[inventory_transactions] ([id], [transaction_type], [supplier_id], [product_name], [quantity], [unit_price], [total_amount], [order_id], [transaction_date]) VALUES (8, N'EXPORT', NULL, N'Súp Lơ Xanh Hữu Cơ (Broccoli)', 1, CAST(38000.00 AS Decimal(18, 2)), CAST(38000.00 AS Decimal(18, 2)), 1022, CAST(N'2026-11-14T22:32:13.050' AS DateTime))
INSERT [dbo].[inventory_transactions] ([id], [transaction_type], [supplier_id], [product_name], [quantity], [unit_price], [total_amount], [order_id], [transaction_date]) VALUES (9, N'EXPORT', NULL, N'Súp Lơ Xanh Hữu Cơ (Broccoli)', 1, CAST(38000.00 AS Decimal(18, 2)), CAST(38000.00 AS Decimal(18, 2)), 1023, CAST(N'2026-11-14T22:32:21.643' AS DateTime))
INSERT [dbo].[inventory_transactions] ([id], [transaction_type], [supplier_id], [product_name], [quantity], [unit_price], [total_amount], [order_id], [transaction_date]) VALUES (10, N'EXPORT', NULL, N'Súp Lơ Xanh Hữu Cơ (Broccoli)', 1, CAST(38000.00 AS Decimal(18, 2)), CAST(38000.00 AS Decimal(18, 2)), 1024, CAST(N'2026-11-14T22:37:25.010' AS DateTime))
INSERT [dbo].[inventory_transactions] ([id], [transaction_type], [supplier_id], [product_name], [quantity], [unit_price], [total_amount], [order_id], [transaction_date]) VALUES (11, N'EXPORT', NULL, N'Súp Lơ Xanh Hữu Cơ (Broccoli)', 1, CAST(38000.00 AS Decimal(18, 2)), CAST(38000.00 AS Decimal(18, 2)), 1025, CAST(N'2026-11-14T22:39:23.053' AS DateTime))
INSERT [dbo].[inventory_transactions] ([id], [transaction_type], [supplier_id], [product_name], [quantity], [unit_price], [total_amount], [order_id], [transaction_date]) VALUES (12, N'EXPORT', NULL, N'Súp Lơ Xanh Hữu Cơ (Broccoli)', 1, CAST(38000.00 AS Decimal(18, 2)), CAST(38000.00 AS Decimal(18, 2)), 1026, CAST(N'2026-11-14T22:43:17.533' AS DateTime))
INSERT [dbo].[inventory_transactions] ([id], [transaction_type], [supplier_id], [product_name], [quantity], [unit_price], [total_amount], [order_id], [transaction_date]) VALUES (13, N'EXPORT', NULL, N'Súp Lơ Xanh Hữu Cơ (Broccoli)', 1, CAST(38000.00 AS Decimal(18, 2)), CAST(38000.00 AS Decimal(18, 2)), 1027, CAST(N'2026-11-14T22:43:28.113' AS DateTime))
INSERT [dbo].[inventory_transactions] ([id], [transaction_type], [supplier_id], [product_name], [quantity], [unit_price], [total_amount], [order_id], [transaction_date]) VALUES (14, N'EXPORT', NULL, N'Súp Lơ Xanh Hữu Cơ (Broccoli)', 1, CAST(38000.00 AS Decimal(18, 2)), CAST(38000.00 AS Decimal(18, 2)), 1028, CAST(N'2026-11-14T22:43:43.520' AS DateTime))
INSERT [dbo].[inventory_transactions] ([id], [transaction_type], [supplier_id], [product_name], [quantity], [unit_price], [total_amount], [order_id], [transaction_date]) VALUES (15, N'EXPORT', NULL, N'Súp Lơ Xanh Hữu Cơ (Broccoli)', 1, CAST(38000.00 AS Decimal(18, 2)), CAST(38000.00 AS Decimal(18, 2)), 1029, CAST(N'2026-11-14T22:43:54.470' AS DateTime))
INSERT [dbo].[inventory_transactions] ([id], [transaction_type], [supplier_id], [product_name], [quantity], [unit_price], [total_amount], [order_id], [transaction_date]) VALUES (16, N'EXPORT', NULL, N'Súp Lơ Xanh Hữu Cơ (Broccoli)', 1, CAST(38000.00 AS Decimal(18, 2)), CAST(38000.00 AS Decimal(18, 2)), 1030, CAST(N'2026-11-14T22:47:36.667' AS DateTime))
INSERT [dbo].[inventory_transactions] ([id], [transaction_type], [supplier_id], [product_name], [quantity], [unit_price], [total_amount], [order_id], [transaction_date]) VALUES (17, N'EXPORT', NULL, N'Súp Lơ Xanh Hữu Cơ (Broccoli)', 1, CAST(38000.00 AS Decimal(18, 2)), CAST(38000.00 AS Decimal(18, 2)), 1031, CAST(N'2026-11-14T22:47:49.213' AS DateTime))
INSERT [dbo].[inventory_transactions] ([id], [transaction_type], [supplier_id], [product_name], [quantity], [unit_price], [total_amount], [order_id], [transaction_date]) VALUES (18, N'EXPORT', NULL, N'Dâu Tây New Zealand Đà Lạt', 1, CAST(10000.00 AS Decimal(18, 2)), CAST(10000.00 AS Decimal(18, 2)), 1032, CAST(N'2026-11-14T22:48:46.110' AS DateTime))
INSERT [dbo].[inventory_transactions] ([id], [transaction_type], [supplier_id], [product_name], [quantity], [unit_price], [total_amount], [order_id], [transaction_date]) VALUES (19, N'EXPORT', NULL, N'Dâu Tây New Zealand Đà Lạt', 1, CAST(10000.00 AS Decimal(18, 2)), CAST(10000.00 AS Decimal(18, 2)), 1033, CAST(N'2026-11-14T23:00:30.213' AS DateTime))
INSERT [dbo].[inventory_transactions] ([id], [transaction_type], [supplier_id], [product_name], [quantity], [unit_price], [total_amount], [order_id], [transaction_date]) VALUES (20, N'EXPORT', NULL, N'Súp Lơ Xanh Hữu Cơ (Broccoli)', 1, CAST(38000.00 AS Decimal(18, 2)), CAST(38000.00 AS Decimal(18, 2)), 1034, CAST(N'2026-11-14T23:01:37.723' AS DateTime))
INSERT [dbo].[inventory_transactions] ([id], [transaction_type], [supplier_id], [product_name], [quantity], [unit_price], [total_amount], [order_id], [transaction_date]) VALUES (1002, N'EXPORT', NULL, N'Súp Lơ Xanh Hữu Cơ (Broccoli)', 1, CAST(38000.00 AS Decimal(18, 2)), CAST(38000.00 AS Decimal(18, 2)), 2012, CAST(N'2026-11-15T21:33:18.587' AS DateTime))
INSERT [dbo].[inventory_transactions] ([id], [transaction_type], [supplier_id], [product_name], [quantity], [unit_price], [total_amount], [order_id], [transaction_date]) VALUES (1003, N'EXPORT', NULL, N'Súp Lơ Xanh Hữu Cơ (Broccoli)', 1, CAST(38000.00 AS Decimal(18, 2)), CAST(38000.00 AS Decimal(18, 2)), 2013, CAST(N'2026-11-15T21:58:34.080' AS DateTime))
INSERT [dbo].[inventory_transactions] ([id], [transaction_type], [supplier_id], [product_name], [quantity], [unit_price], [total_amount], [order_id], [transaction_date]) VALUES (1004, N'EXPORT', NULL, N'Súp Lơ Xanh Hữu Cơ (Broccoli)', 1, CAST(38000.00 AS Decimal(18, 2)), CAST(38000.00 AS Decimal(18, 2)), 2014, CAST(N'2026-11-22T21:42:32.280' AS DateTime))
INSERT [dbo].[inventory_transactions] ([id], [transaction_type], [supplier_id], [product_name], [quantity], [unit_price], [total_amount], [order_id], [transaction_date]) VALUES (1005, N'EXPORT', NULL, N'Mật Ong Rừng Hoa Cà Phê Nguyên Chất', 1, CAST(145000.00 AS Decimal(18, 2)), CAST(145000.00 AS Decimal(18, 2)), 2015, CAST(N'2026-11-25T09:24:26.410' AS DateTime))
INSERT [dbo].[inventory_transactions] ([id], [transaction_type], [supplier_id], [product_name], [quantity], [unit_price], [total_amount], [order_id], [transaction_date]) VALUES (1006, N'EXPORT', NULL, N'Súp Lơ Xanh Hữu Cơ (Broccoli)', 1, CAST(38000.00 AS Decimal(18, 2)), CAST(38000.00 AS Decimal(18, 2)), 2016, CAST(N'2026-11-26T10:38:51.530' AS DateTime))
INSERT [dbo].[inventory_transactions] ([id], [transaction_type], [supplier_id], [product_name], [quantity], [unit_price], [total_amount], [order_id], [transaction_date]) VALUES (1007, N'EXPORT', NULL, N'Hạt Điều Rang Muối Vỏ Lụa A+', 1, CAST(135000.00 AS Decimal(18, 2)), CAST(135000.00 AS Decimal(18, 2)), 2017, CAST(N'2026-11-28T19:28:05.307' AS DateTime))
INSERT [dbo].[inventory_transactions] ([id], [transaction_type], [supplier_id], [product_name], [quantity], [unit_price], [total_amount], [order_id], [transaction_date]) VALUES (1008, N'EXPORT', NULL, N'AutoSP 5688ba', 1, CAST(45000.00 AS Decimal(18, 2)), CAST(45000.00 AS Decimal(18, 2)), 2018, CAST(N'2026-11-30T10:03:24.607' AS DateTime))
INSERT [dbo].[inventory_transactions] ([id], [transaction_type], [supplier_id], [product_name], [quantity], [unit_price], [total_amount], [order_id], [transaction_date]) VALUES (1009, N'EXPORT', NULL, N'AutoSP 3fbf67', 1, CAST(45000.00 AS Decimal(18, 2)), CAST(45000.00 AS Decimal(18, 2)), 2019, CAST(N'2026-11-30T10:03:41.773' AS DateTime))
INSERT [dbo].[inventory_transactions] ([id], [transaction_type], [supplier_id], [product_name], [quantity], [unit_price], [total_amount], [order_id], [transaction_date]) VALUES (1010, N'EXPORT', NULL, N'AutoSP 6a7396', 1, CAST(45000.00 AS Decimal(18, 2)), CAST(45000.00 AS Decimal(18, 2)), 2020, CAST(N'2026-11-30T10:04:01.817' AS DateTime))
INSERT [dbo].[inventory_transactions] ([id], [transaction_type], [supplier_id], [product_name], [quantity], [unit_price], [total_amount], [order_id], [transaction_date]) VALUES (1011, N'EXPORT', NULL, N'AutoSP 73579e', 1, CAST(45000.00 AS Decimal(18, 2)), CAST(45000.00 AS Decimal(18, 2)), 2021, CAST(N'2026-11-30T10:04:23.747' AS DateTime))
INSERT [dbo].[inventory_transactions] ([id], [transaction_type], [supplier_id], [product_name], [quantity], [unit_price], [total_amount], [order_id], [transaction_date]) VALUES (1012, N'EXPORT', NULL, N'AutoSP 3b5283', 1, CAST(45000.00 AS Decimal(18, 2)), CAST(45000.00 AS Decimal(18, 2)), 2022, CAST(N'2026-11-30T10:05:31.473' AS DateTime))
INSERT [dbo].[inventory_transactions] ([id], [transaction_type], [supplier_id], [product_name], [quantity], [unit_price], [total_amount], [order_id], [transaction_date]) VALUES (1013, N'EXPORT', NULL, N'AutoSP 3b5283', 1, CAST(45000.00 AS Decimal(18, 2)), CAST(45000.00 AS Decimal(18, 2)), 2023, CAST(N'2026-11-30T10:05:37.860' AS DateTime))
INSERT [dbo].[inventory_transactions] ([id], [transaction_type], [supplier_id], [product_name], [quantity], [unit_price], [total_amount], [order_id], [transaction_date]) VALUES (1014, N'EXPORT', NULL, N'AutoSP d78a06', 1, CAST(45000.00 AS Decimal(18, 2)), CAST(45000.00 AS Decimal(18, 2)), 2024, CAST(N'2026-11-30T10:07:49.097' AS DateTime))
INSERT [dbo].[inventory_transactions] ([id], [transaction_type], [supplier_id], [product_name], [quantity], [unit_price], [total_amount], [order_id], [transaction_date]) VALUES (1015, N'EXPORT', NULL, N'AutoSP c95d5b', 1, CAST(45000.00 AS Decimal(18, 2)), CAST(45000.00 AS Decimal(18, 2)), 2025, CAST(N'2026-11-30T10:08:28.980' AS DateTime))
INSERT [dbo].[inventory_transactions] ([id], [transaction_type], [supplier_id], [product_name], [quantity], [unit_price], [total_amount], [order_id], [transaction_date]) VALUES (1016, N'EXPORT', NULL, N'AutoSP a99724', 1, CAST(45000.00 AS Decimal(18, 2)), CAST(45000.00 AS Decimal(18, 2)), 2026, CAST(N'2026-11-30T10:09:07.683' AS DateTime))
INSERT [dbo].[inventory_transactions] ([id], [transaction_type], [supplier_id], [product_name], [quantity], [unit_price], [total_amount], [order_id], [transaction_date]) VALUES (1017, N'EXPORT', NULL, N'AutoSP 2c3690', 1, CAST(45000.00 AS Decimal(18, 2)), CAST(45000.00 AS Decimal(18, 2)), 2027, CAST(N'2026-11-30T10:09:37.133' AS DateTime))
INSERT [dbo].[inventory_transactions] ([id], [transaction_type], [supplier_id], [product_name], [quantity], [unit_price], [total_amount], [order_id], [transaction_date]) VALUES (1018, N'EXPORT', NULL, N'AutoSP 557c99', 1, CAST(45000.00 AS Decimal(18, 2)), CAST(45000.00 AS Decimal(18, 2)), 2028, CAST(N'2026-11-30T10:11:21.857' AS DateTime))
INSERT [dbo].[inventory_transactions] ([id], [transaction_type], [supplier_id], [product_name], [quantity], [unit_price], [total_amount], [order_id], [transaction_date]) VALUES (1019, N'EXPORT', NULL, N'AutoSP 557c99', 1, CAST(45000.00 AS Decimal(18, 2)), CAST(45000.00 AS Decimal(18, 2)), 2029, CAST(N'2026-11-30T10:11:29.103' AS DateTime))
INSERT [dbo].[inventory_transactions] ([id], [transaction_type], [supplier_id], [product_name], [quantity], [unit_price], [total_amount], [order_id], [transaction_date]) VALUES (1020, N'EXPORT', NULL, N'Cà Chua Cherry Đỏ Đà Lạt', 1, CAST(45000.00 AS Decimal(18, 2)), CAST(45000.00 AS Decimal(18, 2)), 2030, CAST(N'2026-12-06T20:54:23.990' AS DateTime))
INSERT [dbo].[inventory_transactions] ([id], [transaction_type], [supplier_id], [product_name], [quantity], [unit_price], [total_amount], [order_id], [transaction_date]) VALUES (1021, N'EXPORT', NULL, N'Súp Lơ Xanh Hữu Cơ (Broccoli)', 1, CAST(38000.00 AS Decimal(18, 2)), CAST(38000.00 AS Decimal(18, 2)), 2031, CAST(N'2026-12-06T20:54:36.907' AS DateTime))
INSERT [dbo].[inventory_transactions] ([id], [transaction_type], [supplier_id], [product_name], [quantity], [unit_price], [total_amount], [order_id], [transaction_date]) VALUES (1022, N'EXPORT', NULL, N'Cà Chua Cherry Đỏ Đà Lạt', 1, CAST(45000.00 AS Decimal(18, 2)), CAST(45000.00 AS Decimal(18, 2)), 2032, CAST(N'2026-12-06T20:54:54.697' AS DateTime))
INSERT [dbo].[inventory_transactions] ([id], [transaction_type], [supplier_id], [product_name], [quantity], [unit_price], [total_amount], [order_id], [transaction_date]) VALUES (1023, N'EXPORT', NULL, N'Súp Lơ Xanh Hữu Cơ (Broccoli)', 1, CAST(38000.00 AS Decimal(18, 2)), CAST(38000.00 AS Decimal(18, 2)), 2033, CAST(N'2026-12-06T20:55:12.780' AS DateTime))
INSERT [dbo].[inventory_transactions] ([id], [transaction_type], [supplier_id], [product_name], [quantity], [unit_price], [total_amount], [order_id], [transaction_date]) VALUES (1024, N'EXPORT', NULL, N'Súp Lơ Xanh Hữu Cơ (Broccoli)', 1, CAST(38000.00 AS Decimal(18, 2)), CAST(38000.00 AS Decimal(18, 2)), 2034, CAST(N'2026-12-06T20:57:58.330' AS DateTime))
INSERT [dbo].[inventory_transactions] ([id], [transaction_type], [supplier_id], [product_name], [quantity], [unit_price], [total_amount], [order_id], [transaction_date]) VALUES (1025, N'EXPORT', NULL, N'Súp Lơ Xanh Hữu Cơ (Broccoli)', 1, CAST(38000.00 AS Decimal(18, 2)), CAST(38000.00 AS Decimal(18, 2)), 2035, CAST(N'2026-12-06T21:00:47.300' AS DateTime))
INSERT [dbo].[inventory_transactions] ([id], [transaction_type], [supplier_id], [product_name], [quantity], [unit_price], [total_amount], [order_id], [transaction_date]) VALUES (1026, N'EXPORT', NULL, N'Súp Lơ Xanh Hữu Cơ (Broccoli)', 1, CAST(38000.00 AS Decimal(18, 2)), CAST(38000.00 AS Decimal(18, 2)), 2036, CAST(N'2026-12-06T21:07:12.360' AS DateTime))
INSERT [dbo].[inventory_transactions] ([id], [transaction_type], [supplier_id], [product_name], [quantity], [unit_price], [total_amount], [order_id], [transaction_date]) VALUES (1027, N'EXPORT', NULL, N'Súp Lơ Xanh Hữu Cơ (Broccoli)', 1, CAST(38000.00 AS Decimal(18, 2)), CAST(38000.00 AS Decimal(18, 2)), 2037, CAST(N'2026-12-06T21:09:20.480' AS DateTime))
INSERT [dbo].[inventory_transactions] ([id], [transaction_type], [supplier_id], [product_name], [quantity], [unit_price], [total_amount], [order_id], [transaction_date]) VALUES (1028, N'EXPORT', NULL, N'Súp Lơ Xanh Hữu Cơ (Broccoli)', 1, CAST(38000.00 AS Decimal(18, 2)), CAST(38000.00 AS Decimal(18, 2)), 2038, CAST(N'2026-12-07T21:25:18.830' AS DateTime))
INSERT [dbo].[inventory_transactions] ([id], [transaction_type], [supplier_id], [product_name], [quantity], [unit_price], [total_amount], [order_id], [transaction_date]) VALUES (1029, N'EXPORT', NULL, N'Súp Lơ Xanh Hữu Cơ (Broccoli)', 1, CAST(38000.00 AS Decimal(18, 2)), CAST(38000.00 AS Decimal(18, 2)), 2039, CAST(N'2026-12-07T21:26:04.917' AS DateTime))
SET IDENTITY_INSERT [dbo].[inventory_transactions] OFF
GO
SET IDENTITY_INSERT [dbo].[PhieuKho] ON 

INSERT [dbo].[PhieuKho] ([MaPhieu], [LoaiPhieu], [NhaVuon], [NgayTao], [NguoiThucHien], [GhiChu]) VALUES (1, N'NHAP', N'Nhà vườn Cầu Đất Farm - Đà Lạt', CAST(N'2026-11-18T10:41:03.313' AS DateTime), N'Thủ kho', N'Nhập lô cà chua cherry nhà kính')
INSERT [dbo].[PhieuKho] ([MaPhieu], [LoaiPhieu], [NhaVuon], [NgayTao], [NguoiThucHien], [GhiChu]) VALUES (2, N'NHAP', N'Nhà vườn Hữu Cơ Tà Nung - Lâm Đồng', CAST(N'2026-11-18T14:41:03.313' AS DateTime), N'Thủ kho', N'Nhập súp lơ xanh thu hoạch sáng')
INSERT [dbo].[PhieuKho] ([MaPhieu], [LoaiPhieu], [NhaVuon], [NgayTao], [NguoiThucHien], [GhiChu]) VALUES (3, N'NHAP', N'HTX Rau Củ Đơn Dương - Lâm Đồng', CAST(N'2026-11-18T18:41:03.313' AS DateTime), N'Thủ kho', N'Nhập cà rốt baby túi 500g')
INSERT [dbo].[PhieuKho] ([MaPhieu], [LoaiPhieu], [NhaVuon], [NgayTao], [NguoiThucHien], [GhiChu]) VALUES (4, N'NHAP', N'Trang Trại Ớt Chuông LangBiang', CAST(N'2026-11-18T22:41:03.313' AS DateTime), N'Thủ kho', N'Nhập ớt chuông ba màu loại 1')
INSERT [dbo].[PhieuKho] ([MaPhieu], [LoaiPhieu], [NhaVuon], [NgayTao], [NguoiThucHien], [GhiChu]) VALUES (5, N'NHAP', N'Vườn Bơ Di Linh - Lâm Đồng', CAST(N'2026-11-19T02:41:03.313' AS DateTime), N'Thủ kho', N'Nhập bơ sáp 034 Tây Nguyên')
INSERT [dbo].[PhieuKho] ([MaPhieu], [LoaiPhieu], [NhaVuon], [NgayTao], [NguoiThucHien], [GhiChu]) VALUES (6, N'NHAP', N'Nhà Vườn Dâu Thủy Canh Xuân Thọ', CAST(N'2026-11-19T05:41:03.313' AS DateTime), N'Thủ kho', N'Nhập dâu tây New Zealand giữ lạnh')
INSERT [dbo].[PhieuKho] ([MaPhieu], [LoaiPhieu], [NhaVuon], [NgayTao], [NguoiThucHien], [GhiChu]) VALUES (7, N'XUAT', NULL, CAST(N'2026-11-19T08:41:03.313' AS DateTime), N'Nhân viên kho', N'Xuất kho giao đơn hàng cửa hàng')
INSERT [dbo].[PhieuKho] ([MaPhieu], [LoaiPhieu], [NhaVuon], [NgayTao], [NguoiThucHien], [GhiChu]) VALUES (8, N'NHAP', NULL, CAST(N'2026-11-19T10:44:33.520' AS DateTime), N'admin', N'')
INSERT [dbo].[PhieuKho] ([MaPhieu], [LoaiPhieu], [NhaVuon], [NgayTao], [NguoiThucHien], [GhiChu]) VALUES (9, N'NHAP', NULL, CAST(N'2026-11-19T10:45:39.597' AS DateTime), N'admin', N'')
INSERT [dbo].[PhieuKho] ([MaPhieu], [LoaiPhieu], [NhaVuon], [NgayTao], [NguoiThucHien], [GhiChu]) VALUES (10, N'NHAP', NULL, CAST(N'2026-11-19T10:53:33.453' AS DateTime), N'thủ kho ', N'')
INSERT [dbo].[PhieuKho] ([MaPhieu], [LoaiPhieu], [NhaVuon], [NgayTao], [NguoiThucHien], [GhiChu]) VALUES (11, N'XUAT', NULL, CAST(N'2026-11-25T09:24:26.437' AS DateTime), N'Hệ thống đơn hàng', N'Xuất tự động cho đơn DH20261125-2015')
INSERT [dbo].[PhieuKho] ([MaPhieu], [LoaiPhieu], [NhaVuon], [NgayTao], [NguoiThucHien], [GhiChu]) VALUES (12, N'XUAT', NULL, CAST(N'2026-11-26T10:38:51.557' AS DateTime), N'Hệ thống đơn hàng', N'Xuất tự động cho đơn DH20261126-2016')
INSERT [dbo].[PhieuKho] ([MaPhieu], [LoaiPhieu], [NhaVuon], [NgayTao], [NguoiThucHien], [GhiChu]) VALUES (13, N'XUAT', NULL, CAST(N'2026-11-28T19:28:05.340' AS DateTime), N'Hệ thống đơn hàng', N'Xuất tự động cho đơn DH20261128-2017')
INSERT [dbo].[PhieuKho] ([MaPhieu], [LoaiPhieu], [NhaVuon], [NgayTao], [NguoiThucHien], [GhiChu]) VALUES (14, N'XUAT', NULL, CAST(N'2026-11-30T10:03:24.650' AS DateTime), N'Hệ thống đơn hàng', N'Xuất tự động cho đơn DH20261130-2018')
INSERT [dbo].[PhieuKho] ([MaPhieu], [LoaiPhieu], [NhaVuon], [NgayTao], [NguoiThucHien], [GhiChu]) VALUES (15, N'XUAT', NULL, CAST(N'2026-11-30T10:03:41.803' AS DateTime), N'Hệ thống đơn hàng', N'Xuất tự động cho đơn DH20261130-2019')
INSERT [dbo].[PhieuKho] ([MaPhieu], [LoaiPhieu], [NhaVuon], [NgayTao], [NguoiThucHien], [GhiChu]) VALUES (16, N'XUAT', NULL, CAST(N'2026-11-30T10:04:02.207' AS DateTime), N'Hệ thống đơn hàng', N'Xuất tự động cho đơn DH20261130-2020')
INSERT [dbo].[PhieuKho] ([MaPhieu], [LoaiPhieu], [NhaVuon], [NgayTao], [NguoiThucHien], [GhiChu]) VALUES (17, N'XUAT', NULL, CAST(N'2026-11-30T10:04:23.777' AS DateTime), N'Hệ thống đơn hàng', N'Xuất tự động cho đơn DH20261130-2021')
INSERT [dbo].[PhieuKho] ([MaPhieu], [LoaiPhieu], [NhaVuon], [NgayTao], [NguoiThucHien], [GhiChu]) VALUES (18, N'XUAT', NULL, CAST(N'2026-11-30T10:05:31.513' AS DateTime), N'Hệ thống đơn hàng', N'Xuất tự động cho đơn DH20261130-2022')
INSERT [dbo].[PhieuKho] ([MaPhieu], [LoaiPhieu], [NhaVuon], [NgayTao], [NguoiThucHien], [GhiChu]) VALUES (19, N'XUAT', NULL, CAST(N'2026-11-30T10:05:37.907' AS DateTime), N'Hệ thống đơn hàng', N'Xuất tự động cho đơn DH20261130-2023')
INSERT [dbo].[PhieuKho] ([MaPhieu], [LoaiPhieu], [NhaVuon], [NgayTao], [NguoiThucHien], [GhiChu]) VALUES (20, N'XUAT', NULL, CAST(N'2026-11-30T10:07:49.127' AS DateTime), N'Hệ thống đơn hàng', N'Xuất tự động cho đơn DH20261130-2024')
INSERT [dbo].[PhieuKho] ([MaPhieu], [LoaiPhieu], [NhaVuon], [NgayTao], [NguoiThucHien], [GhiChu]) VALUES (21, N'XUAT', NULL, CAST(N'2026-11-30T10:08:29.033' AS DateTime), N'Hệ thống đơn hàng', N'Xuất tự động cho đơn DH20261130-2025')
INSERT [dbo].[PhieuKho] ([MaPhieu], [LoaiPhieu], [NhaVuon], [NgayTao], [NguoiThucHien], [GhiChu]) VALUES (22, N'XUAT', NULL, CAST(N'2026-11-30T10:09:07.720' AS DateTime), N'Hệ thống đơn hàng', N'Xuất tự động cho đơn DH20261130-2026')
INSERT [dbo].[PhieuKho] ([MaPhieu], [LoaiPhieu], [NhaVuon], [NgayTao], [NguoiThucHien], [GhiChu]) VALUES (23, N'XUAT', NULL, CAST(N'2026-11-30T10:09:37.180' AS DateTime), N'Hệ thống đơn hàng', N'Xuất tự động cho đơn DH20261130-2027')
INSERT [dbo].[PhieuKho] ([MaPhieu], [LoaiPhieu], [NhaVuon], [NgayTao], [NguoiThucHien], [GhiChu]) VALUES (24, N'XUAT', NULL, CAST(N'2026-11-30T10:11:21.880' AS DateTime), N'Hệ thống đơn hàng', N'Xuất tự động cho đơn DH20261130-2028')
INSERT [dbo].[PhieuKho] ([MaPhieu], [LoaiPhieu], [NhaVuon], [NgayTao], [NguoiThucHien], [GhiChu]) VALUES (25, N'XUAT', NULL, CAST(N'2026-11-30T10:11:29.140' AS DateTime), N'Hệ thống đơn hàng', N'Xuất tự động cho đơn DH20261130-2029')
INSERT [dbo].[PhieuKho] ([MaPhieu], [LoaiPhieu], [NhaVuon], [NgayTao], [NguoiThucHien], [GhiChu]) VALUES (26, N'XUAT', NULL, CAST(N'2026-12-06T20:54:24.010' AS DateTime), N'Hệ thống đơn hàng', N'Xuất tự động cho đơn DH20261206-2030')
INSERT [dbo].[PhieuKho] ([MaPhieu], [LoaiPhieu], [NhaVuon], [NgayTao], [NguoiThucHien], [GhiChu]) VALUES (27, N'XUAT', NULL, CAST(N'2026-12-06T20:54:36.920' AS DateTime), N'Hệ thống đơn hàng', N'Xuất tự động cho đơn DH20261206-2031')
INSERT [dbo].[PhieuKho] ([MaPhieu], [LoaiPhieu], [NhaVuon], [NgayTao], [NguoiThucHien], [GhiChu]) VALUES (28, N'XUAT', NULL, CAST(N'2026-12-06T20:54:54.720' AS DateTime), N'Hệ thống đơn hàng', N'Xuất tự động cho đơn DH20261206-2032')
INSERT [dbo].[PhieuKho] ([MaPhieu], [LoaiPhieu], [NhaVuon], [NgayTao], [NguoiThucHien], [GhiChu]) VALUES (29, N'XUAT', NULL, CAST(N'2026-12-06T20:55:12.800' AS DateTime), N'Hệ thống đơn hàng', N'Xuất tự động cho đơn DH20261206-2033')
INSERT [dbo].[PhieuKho] ([MaPhieu], [LoaiPhieu], [NhaVuon], [NgayTao], [NguoiThucHien], [GhiChu]) VALUES (30, N'XUAT', NULL, CAST(N'2026-12-06T20:57:58.357' AS DateTime), N'Hệ thống đơn hàng', N'Xuất tự động cho đơn DH20261206-2034')
INSERT [dbo].[PhieuKho] ([MaPhieu], [LoaiPhieu], [NhaVuon], [NgayTao], [NguoiThucHien], [GhiChu]) VALUES (31, N'XUAT', NULL, CAST(N'2026-12-06T21:00:47.317' AS DateTime), N'Hệ thống đơn hàng', N'Xuất tự động cho đơn DH20261206-2035')
INSERT [dbo].[PhieuKho] ([MaPhieu], [LoaiPhieu], [NhaVuon], [NgayTao], [NguoiThucHien], [GhiChu]) VALUES (32, N'XUAT', NULL, CAST(N'2026-12-06T21:07:12.390' AS DateTime), N'Hệ thống đơn hàng', N'Xuất tự động cho đơn DH20261206-2036')
INSERT [dbo].[PhieuKho] ([MaPhieu], [LoaiPhieu], [NhaVuon], [NgayTao], [NguoiThucHien], [GhiChu]) VALUES (33, N'XUAT', NULL, CAST(N'2026-12-06T21:09:20.500' AS DateTime), N'Hệ thống đơn hàng', N'Xuất tự động cho đơn DH20261206-2037')
INSERT [dbo].[PhieuKho] ([MaPhieu], [LoaiPhieu], [NhaVuon], [NgayTao], [NguoiThucHien], [GhiChu]) VALUES (34, N'XUAT', NULL, CAST(N'2026-12-07T21:25:18.850' AS DateTime), N'Hệ thống đơn hàng', N'Xuất tự động cho đơn DH20261207-2038')
INSERT [dbo].[PhieuKho] ([MaPhieu], [LoaiPhieu], [NhaVuon], [NgayTao], [NguoiThucHien], [GhiChu]) VALUES (35, N'XUAT', NULL, CAST(N'2026-12-07T21:26:04.967' AS DateTime), N'Hệ thống đơn hàng', N'Xuất tự động cho đơn DH20261207-2039')
SET IDENTITY_INSERT [dbo].[PhieuKho] OFF
GO
SET IDENTITY_INSERT [dbo].[SanPham] ON 

INSERT [dbo].[SanPham] ([id], [ten], [gia], [gia_goc], [so_luong], [don_vi_tinh], [hinh_anh], [mota_ngan], [mota_chitiet], [xuat_xu], [trang_thai], [noi_bat], [danh_muc_id], [ngay_tao], [da_ban], [khuyen_mai], [them_tu_admin]) VALUES (0, N'Cà Chua Cherry Đỏ Đà Lạt', CAST(45000 AS Decimal(18, 0)), CAST(50000 AS Decimal(18, 0)), 119, N'Hộp 500g', N'https://images.unsplash.com/photo-1592924357228-91a4daadcfea?w=600', N'Cà chua cherry ngọt thanh, giòn mọng nước, chuẩn VietGAP.', N'Cà chua cherry đỏ được canh tác trong nhà kính tại Đà Lạt theo tiêu chuẩn VietGAP.', N'Đà Lạt, Lâm Đồng', 1, 1, 0, CAST(N'2026-11-10T09:50:04.857' AS DateTime), 0, 0, 0)
INSERT [dbo].[SanPham] ([id], [ten], [gia], [gia_goc], [so_luong], [don_vi_tinh], [hinh_anh], [mota_ngan], [mota_chitiet], [xuat_xu], [trang_thai], [noi_bat], [danh_muc_id], [ngay_tao], [da_ban], [khuyen_mai], [them_tu_admin]) VALUES (1, N'Súp Lơ Xanh Hữu Cơ (Broccoli)', CAST(38000 AS Decimal(18, 0)), CAST(42000 AS Decimal(18, 0)), 34, N'Bông (500g)', N'https://images.unsplash.com/photo-1584270354949-c26b0d5b4a0c?w=600', N'Bông cải xanh tươi mới hái trong ngày, giàu chất chống oxy hóa.', N'Súp lơ xanh thu hoạch mỗi sáng sớm, đọt chắc, búp xanh mướt không thuốc trừ sâu.', N'Đà Lạt, Lâm Đồng', 1, 1, 0, CAST(N'2026-11-10T09:50:04.857' AS DateTime), 13, 0, 0)
INSERT [dbo].[SanPham] ([id], [ten], [gia], [gia_goc], [so_luong], [don_vi_tinh], [hinh_anh], [mota_ngan], [mota_chitiet], [xuat_xu], [trang_thai], [noi_bat], [danh_muc_id], [ngay_tao], [da_ban], [khuyen_mai], [them_tu_admin]) VALUES (2, N'Cà Rốt Baby Đà Lạt', CAST(32000 AS Decimal(18, 0)), CAST(36000 AS Decimal(18, 0)), 90, N'Túi 500g', N'https://images.unsplash.com/photo-1598170845058-32b9d6a5da37?w=600', N'Cà rốt nhỏ mềm ngọt, củ giòn không xơ, thích hợp làm salad.', N'Cà rốt non thu hoạch khi đạt kích thước chuẩn baby, thịt củ ngọt đậm tự nhiên.', N'Đà Lạt, Lâm Đồng', 1, 0, 0, CAST(N'2026-11-10T09:50:04.857' AS DateTime), 0, 0, 0)
INSERT [dbo].[SanPham] ([id], [ten], [gia], [gia_goc], [so_luong], [don_vi_tinh], [hinh_anh], [mota_ngan], [mota_chitiet], [xuat_xu], [trang_thai], [noi_bat], [danh_muc_id], [ngay_tao], [da_ban], [khuyen_mai], [them_tu_admin]) VALUES (3, N'Ớt Chuông Đà Lạt Ba Màu', CAST(55000 AS Decimal(18, 0)), CAST(60000 AS Decimal(18, 0)), 62, N'Kg', N'https://images.unsplash.com/photo-1563565375-f3fdfdbefa83?w=600', N'Ớt chuông đỏ, vàng, xanh giòn ngọt, vỏ bóng dày dặn.', N'Ớt chuông nhà kính công nghệ cao, vị ngọt giòn không cay nồng.', N'Đà Lạt, Lâm Đồng', 1, 0, 0, CAST(N'2026-11-10T09:50:04.857' AS DateTime), 3, 0, 0)
INSERT [dbo].[SanPham] ([id], [ten], [gia], [gia_goc], [so_luong], [don_vi_tinh], [hinh_anh], [mota_ngan], [mota_chitiet], [xuat_xu], [trang_thai], [noi_bat], [danh_muc_id], [ngay_tao], [da_ban], [khuyen_mai], [them_tu_admin]) VALUES (4, N'Cà Chua Cherry Đỏ Đà Lạt', CAST(45000 AS Decimal(18, 0)), CAST(50000 AS Decimal(18, 0)), 119, N'Hộp 500g', N'https://images.unsplash.com/photo-1592924357228-91a4daadcfea?w=600', N'Cà chua cherry ngọt thanh, giòn mọng nước, chuẩn VietGAP.', N'Cà chua cherry đỏ được canh tác trong nhà kính tại Đà Lạt theo tiêu chuẩn VietGAP.', N'Đà Lạt, Lâm Đồng', 1, 1, 0, CAST(N'2026-11-10T09:50:23.100' AS DateTime), 0, 0, 0)
INSERT [dbo].[SanPham] ([id], [ten], [gia], [gia_goc], [so_luong], [don_vi_tinh], [hinh_anh], [mota_ngan], [mota_chitiet], [xuat_xu], [trang_thai], [noi_bat], [danh_muc_id], [ngay_tao], [da_ban], [khuyen_mai], [them_tu_admin]) VALUES (5, N'Súp Lơ Xanh Hữu Cơ (Broccoli)', CAST(38000 AS Decimal(18, 0)), CAST(42000 AS Decimal(18, 0)), 73, N'Bông (500g)', N'https://images.unsplash.com/photo-1584270354949-c26b0d5b4a0c?w=600', N'Bông cải xanh tươi mới hái trong ngày, giàu chất chống oxy hóa.', N'Súp lơ xanh thu hoạch mỗi sáng sớm, đọt chắc, búp xanh mướt không thuốc trừ sâu.', N'Đà Lạt, Lâm Đồng', 1, 1, 0, CAST(N'2026-11-10T09:50:23.100' AS DateTime), 1, 0, 0)
INSERT [dbo].[SanPham] ([id], [ten], [gia], [gia_goc], [so_luong], [don_vi_tinh], [hinh_anh], [mota_ngan], [mota_chitiet], [xuat_xu], [trang_thai], [noi_bat], [danh_muc_id], [ngay_tao], [da_ban], [khuyen_mai], [them_tu_admin]) VALUES (6, N'Cà Rốt Baby Đà Lạt', CAST(32000 AS Decimal(18, 0)), CAST(36000 AS Decimal(18, 0)), 88, N'Túi 500g', N'https://images.unsplash.com/photo-1598170845058-32b9d6a5da37?w=600', N'Cà rốt nhỏ mềm ngọt, củ giòn không xơ, thích hợp làm salad.', N'Cà rốt non thu hoạch khi đạt kích thước chuẩn baby, thịt củ ngọt đậm tự nhiên.', N'Đà Lạt, Lâm Đồng', 1, 0, 0, CAST(N'2026-11-10T09:50:23.100' AS DateTime), 2, 0, 0)
INSERT [dbo].[SanPham] ([id], [ten], [gia], [gia_goc], [so_luong], [don_vi_tinh], [hinh_anh], [mota_ngan], [mota_chitiet], [xuat_xu], [trang_thai], [noi_bat], [danh_muc_id], [ngay_tao], [da_ban], [khuyen_mai], [them_tu_admin]) VALUES (7, N'Ớt Chuông Đà Lạt Ba Màu', CAST(55000 AS Decimal(18, 0)), CAST(60000 AS Decimal(18, 0)), 65, N'Kg', N'https://images.unsplash.com/photo-1563565375-f3fdfdbefa83?w=600', N'Ớt chuông đỏ, vàng, xanh giòn ngọt, vỏ bóng dày dặn.', N'Ớt chuông nhà kính công nghệ cao, vị ngọt giòn không cay nồng.', N'Đà Lạt, Lâm Đồng', 1, 0, 0, CAST(N'2026-11-10T09:50:23.100' AS DateTime), 0, 0, 0)
INSERT [dbo].[SanPham] ([id], [ten], [gia], [gia_goc], [so_luong], [don_vi_tinh], [hinh_anh], [mota_ngan], [mota_chitiet], [xuat_xu], [trang_thai], [noi_bat], [danh_muc_id], [ngay_tao], [da_ban], [khuyen_mai], [them_tu_admin]) VALUES (8, N'Bơ Sáp 034 Tây Nguyên Hạng 1', CAST(85000 AS Decimal(18, 0)), CAST(95000 AS Decimal(18, 0)), 50, N'Kg', N'https://images.unsplash.com/photo-1523049673857-eb18f1d7b578?w=600', N'Bơ quả dài, cơm vàng dẻo quánh, hạt lép béo ngậy.', N'Bơ giống 034 đầu dòng tại Bảo Lộc, Lâm Đồng.', N'Bảo Lộc, Lâm Đồng', 1, 1, 1, CAST(N'2026-11-10T09:50:23.100' AS DateTime), 0, 0, 0)
INSERT [dbo].[SanPham] ([id], [ten], [gia], [gia_goc], [so_luong], [don_vi_tinh], [hinh_anh], [mota_ngan], [mota_chitiet], [xuat_xu], [trang_thai], [noi_bat], [danh_muc_id], [ngay_tao], [da_ban], [khuyen_mai], [them_tu_admin]) VALUES (9, N'Dâu Tây New Zealand Đà Lạt', CAST(10000 AS Decimal(18, 0)), CAST(185000 AS Decimal(18, 0)), 27, N'Hộp 500g', N'https://images.unsplash.com/photo-1464965911861-746a04b4bca6?w=600', N'Dâu tây hái tại vườn, trái đỏ đều, vị ngọt thanh thơm lừng.', N'Dâu tây giống New Zealand canh tác thủy canh bán tự nhiên trên giàn.', N'Đà Lạt, Lâm Đồng', 1, 1, 1, CAST(N'2026-11-10T09:50:23.100' AS DateTime), 10, 0, 0)
INSERT [dbo].[SanPham] ([id], [ten], [gia], [gia_goc], [so_luong], [don_vi_tinh], [hinh_anh], [mota_ngan], [mota_chitiet], [xuat_xu], [trang_thai], [noi_bat], [danh_muc_id], [ngay_tao], [da_ban], [khuyen_mai], [them_tu_admin]) VALUES (10, N'Xoài Cát Hòa Lộc Tiền Giang', CAST(90000 AS Decimal(18, 0)), CAST(105000 AS Decimal(18, 0)), 59, N'Kg', N'https://images.unsplash.com/photo-1553279768-865429fa0078?w=600', N'Xoài cát da vàng óng, thịt chắc mịn, ngọt lịm đặc trưng.', N'Đặc sản nức tiếng Tiền Giang chuẩn mã xuất khẩu.', N'Tiền Giang', 1, 0, 1, CAST(N'2026-11-10T09:50:23.100' AS DateTime), 1, 0, 0)
INSERT [dbo].[SanPham] ([id], [ten], [gia], [gia_goc], [so_luong], [don_vi_tinh], [hinh_anh], [mota_ngan], [mota_chitiet], [xuat_xu], [trang_thai], [noi_bat], [danh_muc_id], [ngay_tao], [da_ban], [khuyen_mai], [them_tu_admin]) VALUES (11, N'Nấm Đùi Gà Tươi Hữu Cơ', CAST(42000 AS Decimal(18, 0)), CAST(48000 AS Decimal(18, 0)), 78, N'Túi 500g', N'https://images.unsplash.com/photo-1504544750208-dc0358e63f7f?w=600', N'Thân nấm dày giòn ngọt, giàu đạm thực vật và khoáng chất.', N'Nấm đùi gà tươi sạch được nuôi trồng trong phòng lạnh khử trùng.', N'Đồng Nai', 1, 0, 2, CAST(N'2026-11-10T09:50:23.100' AS DateTime), 2, 0, 0)
INSERT [dbo].[SanPham] ([id], [ten], [gia], [gia_goc], [so_luong], [don_vi_tinh], [hinh_anh], [mota_ngan], [mota_chitiet], [xuat_xu], [trang_thai], [noi_bat], [danh_muc_id], [ngay_tao], [da_ban], [khuyen_mai], [them_tu_admin]) VALUES (12, N'Nấm Hương Khô Rừng Tây Bắc', CAST(115000 AS Decimal(18, 0)), CAST(130000 AS Decimal(18, 0)), 49, N'Túi 250g', N'https://images.unsplash.com/photo-1546069901-ba9599a7e63c?w=600', N'Cánh nấm dày, mùi thơm đậm đà, không chất bảo quản.', N'Nấm hương mọc tự nhiên trên các thân gỗ mục vùng núi Tây Bắc.', N'Lào Cai', 1, 1, 2, CAST(N'2026-11-10T09:50:23.100' AS DateTime), 1, 0, 0)
INSERT [dbo].[SanPham] ([id], [ten], [gia], [gia_goc], [so_luong], [don_vi_tinh], [hinh_anh], [mota_ngan], [mota_chitiet], [xuat_xu], [trang_thai], [noi_bat], [danh_muc_id], [ngay_tao], [da_ban], [khuyen_mai], [them_tu_admin]) VALUES (13, N'Hạt Điều Rang Muối Vỏ Lụa A+', CAST(135000 AS Decimal(18, 0)), CAST(150000 AS Decimal(18, 0)), 91, N'Hũ 1kg', N'https://images.unsplash.com/photo-1509912760195-4f6cfd9c0245?w=600', N'Hạt điều Bình Phước size cồ loại 1, béo bùi giòn rụm.', N'Hạt điều tuyển chọn size cồ đồng đều, rang củi thủ công.', N'Bình Phước', 1, 1, 3, CAST(N'2026-11-10T09:50:23.100' AS DateTime), 3, 0, 0)
INSERT [dbo].[SanPham] ([id], [ten], [gia], [gia_goc], [so_luong], [don_vi_tinh], [hinh_anh], [mota_ngan], [mota_chitiet], [xuat_xu], [trang_thai], [noi_bat], [danh_muc_id], [ngay_tao], [da_ban], [khuyen_mai], [them_tu_admin]) VALUES (14, N'Gạo Lứt Huyết Rồng Hữu Cơ', CAST(48000 AS Decimal(18, 0)), CAST(55000 AS Decimal(18, 0)), 150, N'Túi 1Kg', N'https://images.unsplash.com/photo-1586201375761-83865001e31c?w=600', N'Hạt gạo đỏ thẫm giàu chất xơ, phù hợp cho người ăn kiêng.', N'Gạo lứt đỏ nguyên cám sạch, chỉ số đường huyết thấp.', N'Sóc Trăng', 1, 0, 3, CAST(N'2026-11-10T09:50:23.100' AS DateTime), 0, 0, 0)
INSERT [dbo].[SanPham] ([id], [ten], [gia], [gia_goc], [so_luong], [don_vi_tinh], [hinh_anh], [mota_ngan], [mota_chitiet], [xuat_xu], [trang_thai], [noi_bat], [danh_muc_id], [ngay_tao], [da_ban], [khuyen_mai], [them_tu_admin]) VALUES (15, N'Mật Ong Rừng Hoa Cà Phê Nguyên Chất', CAST(145000 AS Decimal(18, 0)), CAST(170000 AS Decimal(18, 0)), 68, N'Chai 500ml', N'https://images.unsplash.com/photo-1587049352846-4a222e784d38?w=600', N'Mật ong sánh vàng óng, ngọt thanh tự nhiên.', N'Mật ong thu hoạch vào mùa hoa cà phê nở rộ tại Đắk Lắk.', N'Đắk Lắk', 1, 1, 4, CAST(N'2026-11-10T09:50:23.100' AS DateTime), 1, 0, 0)
INSERT [dbo].[SanPham] ([id], [ten], [gia], [gia_goc], [so_luong], [don_vi_tinh], [hinh_anh], [mota_ngan], [mota_chitiet], [xuat_xu], [trang_thai], [noi_bat], [danh_muc_id], [ngay_tao], [da_ban], [khuyen_mai], [them_tu_admin]) VALUES (16, N'Xoài Sấy Dẻo Tự Nhiên Không Đường', CAST(75000 AS Decimal(18, 0)), CAST(85000 AS Decimal(18, 0)), 85, N'Túi Zip 200g', N'https://images.unsplash.com/photo-1599785209707-a456fc1337bb?w=600', N'Miếng xoài dẻo mịn, vị chua ngọt tự nhiên, không tẩm ướp.', N'Sản xuất từ xoài cát tươi chín mọng bằng công nghệ sấy lạnh.', N'Đồng Tháp', 1, 0, 4, CAST(N'2026-11-10T09:50:23.100' AS DateTime), 0, 0, 0)
INSERT [dbo].[SanPham] ([id], [ten], [gia], [gia_goc], [so_luong], [don_vi_tinh], [hinh_anh], [mota_ngan], [mota_chitiet], [xuat_xu], [trang_thai], [noi_bat], [danh_muc_id], [ngay_tao], [da_ban], [khuyen_mai], [them_tu_admin]) VALUES (17, N'Tiêu Đen Phú Quốc Thượng Hạng', CAST(10000 AS Decimal(18, 0)), CAST(75000 AS Decimal(18, 0)), 140, N'Hũ 200g', N'https://images.unsplash.com/photo-1596040033229-a9821ebd058d?w=600', N'Hạt tiêu chắc mẩy, cay nồng đậm đà.', N'Tiêu đen thu hoạch chín vụ tại đảo Phú Quốc, phơi nắng tự nhiên.', N'Kiên Giang', 1, 0, 5, CAST(N'2026-11-10T09:50:23.100' AS DateTime), 0, 10, 0)
INSERT [dbo].[SanPham] ([id], [ten], [gia], [gia_goc], [so_luong], [don_vi_tinh], [hinh_anh], [mota_ngan], [mota_chitiet], [xuat_xu], [trang_thai], [noi_bat], [danh_muc_id], [ngay_tao], [da_ban], [khuyen_mai], [them_tu_admin]) VALUES (51, N'AutoSP 58a927', CAST(25000 AS Decimal(18, 0)), CAST(30000 AS Decimal(18, 0)), 10, N'Túi 500g', N'', N'', N'', N'', 1, 1, NULL, CAST(N'2026-11-30T10:13:10.930' AS DateTime), 0, 0, 0)
INSERT [dbo].[SanPham] ([id], [ten], [gia], [gia_goc], [so_luong], [don_vi_tinh], [hinh_anh], [mota_ngan], [mota_chitiet], [xuat_xu], [trang_thai], [noi_bat], [danh_muc_id], [ngay_tao], [da_ban], [khuyen_mai], [them_tu_admin]) VALUES (52, N'Cải Thìa Hữu Cơ Test', CAST(28000 AS Decimal(18, 0)), CAST(30000 AS Decimal(18, 0)), 50, N'Túi 500g', N'', N'', N'', N'', 1, 0, 0, CAST(N'2026-12-06T21:37:16.990' AS DateTime), 0, 10, 0)
INSERT [dbo].[SanPham] ([id], [ten], [gia], [gia_goc], [so_luong], [don_vi_tinh], [hinh_anh], [mota_ngan], [mota_chitiet], [xuat_xu], [trang_thai], [noi_bat], [danh_muc_id], [ngay_tao], [da_ban], [khuyen_mai], [them_tu_admin]) VALUES (53, N'Đặc Sản Danh Mục 1 Test', CAST(45000 AS Decimal(18, 0)), NULL, 0, N'Kg', N'', N'', N'', N'', 1, 0, 1, CAST(N'2026-12-06T21:37:43.610' AS DateTime), 0, 0, 0)
INSERT [dbo].[SanPham] ([id], [ten], [gia], [gia_goc], [so_luong], [don_vi_tinh], [hinh_anh], [mota_ngan], [mota_chitiet], [xuat_xu], [trang_thai], [noi_bat], [danh_muc_id], [ngay_tao], [da_ban], [khuyen_mai], [them_tu_admin]) VALUES (56, N'Cải Thìa Hữu Cơ Test', CAST(25000 AS Decimal(18, 0)), CAST(30000 AS Decimal(18, 0)), 50, N'Túi 500g', N'', N'', N'', N'', 1, 0, 0, CAST(N'2026-12-06T21:43:07.597' AS DateTime), 0, 10, 0)
INSERT [dbo].[SanPham] ([id], [ten], [gia], [gia_goc], [so_luong], [don_vi_tinh], [hinh_anh], [mota_ngan], [mota_chitiet], [xuat_xu], [trang_thai], [noi_bat], [danh_muc_id], [ngay_tao], [da_ban], [khuyen_mai], [them_tu_admin]) VALUES (104, N'Rau cai hoaaaaaaaaaâ', CAST(1200000 AS Decimal(18, 0)), CAST(1400000 AS Decimal(18, 0)), 30, N'20kg', N'', N'', N'', N'', 1, 0, 1, CAST(N'2026-12-07T07:26:14.287' AS DateTime), 20, 10, 0)
INSERT [dbo].[SanPham] ([id], [ten], [gia], [gia_goc], [so_luong], [don_vi_tinh], [hinh_anh], [mota_ngan], [mota_chitiet], [xuat_xu], [trang_thai], [noi_bat], [danh_muc_id], [ngay_tao], [da_ban], [khuyen_mai], [them_tu_admin]) VALUES (105, N'Rau cai hobbbbbbbbbbbb', CAST(120000000 AS Decimal(18, 0)), CAST(14000000000 AS Decimal(18, 0)), 200, N'20kg', N'', N'', N'', N'', 1, 0, NULL, CAST(N'2026-12-07T07:38:47.707' AS DateTime), 200, 19, 1)
INSERT [dbo].[SanPham] ([id], [ten], [gia], [gia_goc], [so_luong], [don_vi_tinh], [hinh_anh], [mota_ngan], [mota_chitiet], [xuat_xu], [trang_thai], [noi_bat], [danh_muc_id], [ngay_tao], [da_ban], [khuyen_mai], [them_tu_admin]) VALUES (108, N'Đặc Sản Danh Mục 1 Test 219', CAST(45000 AS Decimal(18, 0)), NULL, 20, N'Kg', N'', N'', N'', N'', 1, 0, 1, CAST(N'2026-12-07T07:41:27.107' AS DateTime), 0, 0, 1)
INSERT [dbo].[SanPham] ([id], [ten], [gia], [gia_goc], [so_luong], [don_vi_tinh], [hinh_anh], [mota_ngan], [mota_chitiet], [xuat_xu], [trang_thai], [noi_bat], [danh_muc_id], [ngay_tao], [da_ban], [khuyen_mai], [them_tu_admin]) VALUES (111, N'Đặc Sản Danh Mục 1 Test 219', CAST(45000 AS Decimal(18, 0)), NULL, 20, N'Kg', N'', N'', N'', N'', 1, 0, 1, CAST(N'2026-12-07T07:44:49.520' AS DateTime), 0, 0, 1)
INSERT [dbo].[SanPham] ([id], [ten], [gia], [gia_goc], [so_luong], [don_vi_tinh], [hinh_anh], [mota_ngan], [mota_chitiet], [xuat_xu], [trang_thai], [noi_bat], [danh_muc_id], [ngay_tao], [da_ban], [khuyen_mai], [them_tu_admin]) VALUES (114, N'Đặc Sản Danh Mục 1 Test 219', CAST(45000 AS Decimal(18, 0)), NULL, 20, N'Kg', N'', N'', N'', N'', 1, 0, 1, CAST(N'2026-12-07T08:00:33.750' AS DateTime), 0, 0, 1)
INSERT [dbo].[SanPham] ([id], [ten], [gia], [gia_goc], [so_luong], [don_vi_tinh], [hinh_anh], [mota_ngan], [mota_chitiet], [xuat_xu], [trang_thai], [noi_bat], [danh_muc_id], [ngay_tao], [da_ban], [khuyen_mai], [them_tu_admin]) VALUES (115, N'San Pham Het Hang Test 220', CAST(30000 AS Decimal(18, 0)), NULL, 0, N'Kg', N'', N'', N'', N'', 1, 0, 0, CAST(N'2026-12-07T08:01:01.260' AS DateTime), 0, 0, 1)
INSERT [dbo].[SanPham] ([id], [ten], [gia], [gia_goc], [so_luong], [don_vi_tinh], [hinh_anh], [mota_ngan], [mota_chitiet], [xuat_xu], [trang_thai], [noi_bat], [danh_muc_id], [ngay_tao], [da_ban], [khuyen_mai], [them_tu_admin]) VALUES (116, N'Nông Sản Nổi Bật Test 221 1796605262643', CAST(35000 AS Decimal(18, 0)), NULL, 15, N'Kg', N'', N'', N'', N'', 1, 1, 0, CAST(N'2026-12-07T08:01:04.997' AS DateTime), 0, 0, 1)
INSERT [dbo].[SanPham] ([id], [ten], [gia], [gia_goc], [so_luong], [don_vi_tinh], [hinh_anh], [mota_ngan], [mota_chitiet], [xuat_xu], [trang_thai], [noi_bat], [danh_muc_id], [ngay_tao], [da_ban], [khuyen_mai], [them_tu_admin]) VALUES (123, N'Đặc Sản Danh Mục 1 Test 219', CAST(45000 AS Decimal(18, 0)), NULL, 20, N'Kg', N'', N'', N'', N'', 1, 0, 1, CAST(N'2026-12-07T21:13:46.000' AS DateTime), 0, 0, 1)
INSERT [dbo].[SanPham] ([id], [ten], [gia], [gia_goc], [so_luong], [don_vi_tinh], [hinh_anh], [mota_ngan], [mota_chitiet], [xuat_xu], [trang_thai], [noi_bat], [danh_muc_id], [ngay_tao], [da_ban], [khuyen_mai], [them_tu_admin]) VALUES (124, N'San Pham Het Hang Test 220', CAST(30000 AS Decimal(18, 0)), NULL, 0, N'Kg', N'', N'', N'', N'', 1, 0, 0, CAST(N'2026-12-07T21:13:48.680' AS DateTime), 0, 0, 1)
INSERT [dbo].[SanPham] ([id], [ten], [gia], [gia_goc], [so_luong], [don_vi_tinh], [hinh_anh], [mota_ngan], [mota_chitiet], [xuat_xu], [trang_thai], [noi_bat], [danh_muc_id], [ngay_tao], [da_ban], [khuyen_mai], [them_tu_admin]) VALUES (125, N'Nông Sản Nổi Bật Test 221 1796652829510', CAST(35000 AS Decimal(18, 0)), NULL, 15, N'Kg', N'', N'', N'', N'', 1, 1, 0, CAST(N'2026-12-07T21:13:50.457' AS DateTime), 0, 0, 1)
INSERT [dbo].[SanPham] ([id], [ten], [gia], [gia_goc], [so_luong], [don_vi_tinh], [hinh_anh], [mota_ngan], [mota_chitiet], [xuat_xu], [trang_thai], [noi_bat], [danh_muc_id], [ngay_tao], [da_ban], [khuyen_mai], [them_tu_admin]) VALUES (132, N'Đặc Sản Danh Mục 1 Test 219', CAST(45000 AS Decimal(18, 0)), NULL, 20, N'Kg', N'', N'', N'', N'', 1, 0, 1, CAST(N'2026-12-07T21:56:40.500' AS DateTime), 0, 0, 1)
INSERT [dbo].[SanPham] ([id], [ten], [gia], [gia_goc], [so_luong], [don_vi_tinh], [hinh_anh], [mota_ngan], [mota_chitiet], [xuat_xu], [trang_thai], [noi_bat], [danh_muc_id], [ngay_tao], [da_ban], [khuyen_mai], [them_tu_admin]) VALUES (133, N'San Pham Het Hang Test 220', CAST(30000 AS Decimal(18, 0)), NULL, 0, N'Kg', N'', N'', N'', N'', 1, 0, 0, CAST(N'2026-12-07T21:56:42.950' AS DateTime), 0, 0, 1)
INSERT [dbo].[SanPham] ([id], [ten], [gia], [gia_goc], [so_luong], [don_vi_tinh], [hinh_anh], [mota_ngan], [mota_chitiet], [xuat_xu], [trang_thai], [noi_bat], [danh_muc_id], [ngay_tao], [da_ban], [khuyen_mai], [them_tu_admin]) VALUES (134, N'Nông Sản Nổi Bật Test 221 1796655403566', CAST(35000 AS Decimal(18, 0)), NULL, 15, N'Kg', N'', N'', N'', N'', 1, 1, 0, CAST(N'2026-12-07T21:56:44.397' AS DateTime), 0, 0, 1)
INSERT [dbo].[SanPham] ([id], [ten], [gia], [gia_goc], [so_luong], [don_vi_tinh], [hinh_anh], [mota_ngan], [mota_chitiet], [xuat_xu], [trang_thai], [noi_bat], [danh_muc_id], [ngay_tao], [da_ban], [khuyen_mai], [them_tu_admin]) VALUES (139, N'Nông Sản Nổi Bật Test 221 1796655403566', CAST(12000000 AS Decimal(18, 0)), CAST(14000000 AS Decimal(18, 0)), 100, N'20kg', N'', N'', N'', N'camau', 1, 0, 1, CAST(N'2026-12-07T21:58:32.250' AS DateTime), 80, 20, 1)
INSERT [dbo].[SanPham] ([id], [ten], [gia], [gia_goc], [so_luong], [don_vi_tinh], [hinh_anh], [mota_ngan], [mota_chitiet], [xuat_xu], [trang_thai], [noi_bat], [danh_muc_id], [ngay_tao], [da_ban], [khuyen_mai], [them_tu_admin]) VALUES (142, N'Đặc Sản Danh Mục 1 Test 219', CAST(45000 AS Decimal(18, 0)), NULL, 20, N'Kg', N'', N'', N'', N'', 1, 0, 1, CAST(N'2026-12-07T21:59:14.833' AS DateTime), 0, 0, 1)
INSERT [dbo].[SanPham] ([id], [ten], [gia], [gia_goc], [so_luong], [don_vi_tinh], [hinh_anh], [mota_ngan], [mota_chitiet], [xuat_xu], [trang_thai], [noi_bat], [danh_muc_id], [ngay_tao], [da_ban], [khuyen_mai], [them_tu_admin]) VALUES (143, N'San Pham Het Hang Test 220', CAST(30000 AS Decimal(18, 0)), NULL, 0, N'Kg', N'', N'', N'', N'', 1, 0, 0, CAST(N'2026-12-07T21:59:17.670' AS DateTime), 0, 0, 1)
INSERT [dbo].[SanPham] ([id], [ten], [gia], [gia_goc], [so_luong], [don_vi_tinh], [hinh_anh], [mota_ngan], [mota_chitiet], [xuat_xu], [trang_thai], [noi_bat], [danh_muc_id], [ngay_tao], [da_ban], [khuyen_mai], [them_tu_admin]) VALUES (144, N'Nông Sản Nổi Bật Test 221 1796655558561', CAST(35000 AS Decimal(18, 0)), NULL, 15, N'Kg', N'', N'', N'', N'', 1, 1, 0, CAST(N'2026-12-07T21:59:19.530' AS DateTime), 0, 0, 1)
INSERT [dbo].[SanPham] ([id], [ten], [gia], [gia_goc], [so_luong], [don_vi_tinh], [hinh_anh], [mota_ngan], [mota_chitiet], [xuat_xu], [trang_thai], [noi_bat], [danh_muc_id], [ngay_tao], [da_ban], [khuyen_mai], [them_tu_admin]) VALUES (153, N'Đặc Sản Danh Mục 1 Test 219', CAST(45000 AS Decimal(18, 0)), NULL, 20, N'Kg', N'', N'', N'', N'', 1, 0, 1, CAST(N'2026-12-07T22:07:35.623' AS DateTime), 0, 0, 1)
INSERT [dbo].[SanPham] ([id], [ten], [gia], [gia_goc], [so_luong], [don_vi_tinh], [hinh_anh], [mota_ngan], [mota_chitiet], [xuat_xu], [trang_thai], [noi_bat], [danh_muc_id], [ngay_tao], [da_ban], [khuyen_mai], [them_tu_admin]) VALUES (154, N'San Pham Het Hang Test 220', CAST(30000 AS Decimal(18, 0)), NULL, 0, N'Kg', N'', N'', N'', N'', 1, 0, 0, CAST(N'2026-12-07T22:07:38.563' AS DateTime), 0, 0, 1)
INSERT [dbo].[SanPham] ([id], [ten], [gia], [gia_goc], [so_luong], [don_vi_tinh], [hinh_anh], [mota_ngan], [mota_chitiet], [xuat_xu], [trang_thai], [noi_bat], [danh_muc_id], [ngay_tao], [da_ban], [khuyen_mai], [them_tu_admin]) VALUES (155, N'Nông Sản Nổi Bật Test 221 1796656059365', CAST(35000 AS Decimal(18, 0)), NULL, 15, N'Kg', N'', N'', N'', N'', 1, 1, 0, CAST(N'2026-12-07T22:07:40.270' AS DateTime), 0, 0, 1)
INSERT [dbo].[SanPham] ([id], [ten], [gia], [gia_goc], [so_luong], [don_vi_tinh], [hinh_anh], [mota_ngan], [mota_chitiet], [xuat_xu], [trang_thai], [noi_bat], [danh_muc_id], [ngay_tao], [da_ban], [khuyen_mai], [them_tu_admin]) VALUES (156, N'SP Xoa Test 222', CAST(15000 AS Decimal(18, 0)), NULL, 5, N'Kg', N'', N'', N'', N'', 1, 0, 0, CAST(N'2026-12-07T22:07:41.133' AS DateTime), 0, 0, 1)
INSERT [dbo].[SanPham] ([id], [ten], [gia], [gia_goc], [so_luong], [don_vi_tinh], [hinh_anh], [mota_ngan], [mota_chitiet], [xuat_xu], [trang_thai], [noi_bat], [danh_muc_id], [ngay_tao], [da_ban], [khuyen_mai], [them_tu_admin]) VALUES (165, N'Đặc Sản Danh Mục 1 Test 219', CAST(45000 AS Decimal(18, 0)), NULL, 20, N'Kg', N'', N'', N'', N'', 1, 0, 1, CAST(N'2026-12-07T22:17:30.760' AS DateTime), 0, 0, 1)
INSERT [dbo].[SanPham] ([id], [ten], [gia], [gia_goc], [so_luong], [don_vi_tinh], [hinh_anh], [mota_ngan], [mota_chitiet], [xuat_xu], [trang_thai], [noi_bat], [danh_muc_id], [ngay_tao], [da_ban], [khuyen_mai], [them_tu_admin]) VALUES (166, N'San Pham Het Hang Test 220', CAST(30000 AS Decimal(18, 0)), NULL, 0, N'Kg', N'', N'', N'', N'', 1, 0, 0, CAST(N'2026-12-07T22:17:33.473' AS DateTime), 0, 0, 1)
INSERT [dbo].[SanPham] ([id], [ten], [gia], [gia_goc], [so_luong], [don_vi_tinh], [hinh_anh], [mota_ngan], [mota_chitiet], [xuat_xu], [trang_thai], [noi_bat], [danh_muc_id], [ngay_tao], [da_ban], [khuyen_mai], [them_tu_admin]) VALUES (167, N'Nông Sản Nổi Bật Test 221 1796656654214', CAST(35000 AS Decimal(18, 0)), NULL, 15, N'Kg', N'', N'', N'', N'', 1, 1, 0, CAST(N'2026-12-07T22:17:35.073' AS DateTime), 0, 0, 1)
SET IDENTITY_INSERT [dbo].[SanPham] OFF
GO
SET IDENTITY_INSERT [dbo].[Slide] ON 

INSERT [dbo].[Slide] ([Id], [TieuDe], [TieuDePhu], [Badge], [MoTa], [DacDiem], [IconNoi], [ViTri], [NutChu], [NutLink], [ThuTu], [HienThi]) VALUES (1, N'Rau Củ Quả Tươi Sạch', N'Cho cuộc sống khỏe mạnh hơn!', N'100% TƯƠI MỚI MỖI NGÀY', N'Thu hoạch trực tiếp tại vườn, giao tận tay bạn ngay trong ngày.', N'bi-shield-check|100% nông sản sạch;bi-truck|Giao hàng nhanh chóng;bi-cash-coin|Giá cả hợp lý', N'🥬,🍅,🥕,🌽,🥦,🌶️', N'left', N'Mua ngay', N'#san-pham', 1, 1)
INSERT [dbo].[Slide] ([Id], [TieuDe], [TieuDePhu], [Badge], [MoTa], [DacDiem], [IconNoi], [ViTri], [NutChu], [NutLink], [ThuTu], [HienThi]) VALUES (2, N'Trái Cây Chín Mọng', N'Ngọt thanh từ vườn nhà', N'MÙA TRÁI CÂY MỚI', N'Cam, táo, nho, dâu tây hái chín cây, mọng nước và giàu vitamin.', N'bi-sun|Hái chín tự nhiên;bi-droplet-half|Mọng nước;bi-heart-pulse|Giàu vitamin C', N'🍊,🍎,🍇,🍓,🍍,🍋', N'right', N'Xem trái cây', N'#san-pham', 2, 1)
INSERT [dbo].[Slide] ([Id], [TieuDe], [TieuDePhu], [Badge], [MoTa], [DacDiem], [IconNoi], [ViTri], [NutChu], [NutLink], [ThuTu], [HienThi]) VALUES (3, N'Siêu Ưu Đãi Hôm Nay', N'Giảm đến 30% toàn bộ rau củ', N'FLASH SALE TRONG NGÀY', N'Đặt hàng ngay hôm nay để nhận mã giảm giá và quà tặng kèm hấp dẫn.', N'bi-lightning-charge|Flash sale mỗi ngày;bi-gift|Quà tặng kèm;bi-ticket-perforated|Mã giảm 10%', N'🎉,🏷️,💥,🛒,🎁,⭐', N'center', N'Săn ưu đãi', N'#khuyen-mai', 3, 1)
INSERT [dbo].[Slide] ([Id], [TieuDe], [TieuDePhu], [Badge], [MoTa], [DacDiem], [IconNoi], [ViTri], [NutChu], [NutLink], [ThuTu], [HienThi]) VALUES (4, N'Giao Hàng Hỏa Tốc', N'Nhận rau tươi chỉ trong 2 giờ', N'GIAO NHANH NỘI THÀNH', N'Đặt trước 17h, rau củ tươi được giao đến cửa nhà bạn trong chưa đầy 2 giờ.', N'bi-stopwatch|Giao trong 2 giờ;bi-geo-alt|Toàn thành phố;bi-box-seam|Đóng gói giữ lạnh', N'🛵,📦,⏱️,🏠,🚚,📍', N'left', N'Đặt hàng', N'#san-pham', 4, 1)
INSERT [dbo].[Slide] ([Id], [TieuDe], [TieuDePhu], [Badge], [MoTa], [DacDiem], [IconNoi], [ViTri], [NutChu], [NutLink], [ThuTu], [HienThi]) VALUES (5, N'Từ Nông Trại Đến Bàn Ăn', N'Minh bạch nguồn gốc chuẩn VietGAP', N'AN TOÀN TỪ GỐC', N'Mỗi sản phẩm đều có mã QR truy xuất nguồn gốc, bạn biết rõ rau được trồng ở đâu.', N'bi-patch-check|Chuẩn VietGAP;bi-qr-code|Truy xuất bằng QR;bi-people|120 nhà vườn liên kết', N'🚜,🌾,🌱,🐝,🌻,🍃', N'right', N'Tìm hiểu thêm', N'#gioi-thieu', 5, 1)
INSERT [dbo].[Slide] ([Id], [TieuDe], [TieuDePhu], [Badge], [MoTa], [DacDiem], [IconNoi], [ViTri], [NutChu], [NutLink], [ThuTu], [HienThi]) VALUES (6, N'Combo Gia Đình Tiết Kiệm', N'Chỉ từ 149.000₫ mỗi combo', N'COMBO BÁN CHẠY', N'Rau củ theo mùa được chọn sẵn, đủ cho cả nhà dùng 3 ngày, miễn phí giao hàng.', N'bi-basket3|8 loại rau củ;bi-truck|Miễn phí giao;bi-piggy-bank|Tiết kiệm đến 25%', N'🧺,🥗,🍲,👨‍👩‍👧,🥒,🍆', N'center', N'Xem combo', N'#combo', 6, 1)
SET IDENTITY_INSERT [dbo].[Slide] OFF
GO
SET IDENTITY_INSERT [dbo].[Users] ON 

INSERT [dbo].[Users] ([id], [fullname], [username], [email], [password], [role], [salary], [status], [created_at]) VALUES (1, N'Nguyễn Quản Trị', N'admin', N'admin@gmail.com', N'admin123', N'ADMIN', CAST(35000000.00 AS Decimal(18, 2)), 1, CAST(N'2026-01-10T08:30:00.000' AS DateTime))
INSERT [dbo].[Users] ([id], [fullname], [username], [email], [password], [role], [salary], [status], [created_at]) VALUES (2, N'Trần Minh Hoàng', N'hoang_superadmin', N'hoangtm@company.com', N'123456', N'ADMIN', CAST(30000000.00 AS Decimal(18, 2)), 1, CAST(N'2026-01-15T09:00:00.000' AS DateTime))
INSERT [dbo].[Users] ([id], [fullname], [username], [email], [password], [role], [salary], [status], [created_at]) VALUES (3, N'Lê Bảo Ngọc', N'ngoc_sysadmin', N'ngoclb@company.com', N'123456', N'ADMIN', CAST(28000000.00 AS Decimal(18, 2)), 1, CAST(N'2026-02-01T10:15:00.000' AS DateTime))
INSERT [dbo].[Users] ([id], [fullname], [username], [email], [password], [role], [salary], [status], [created_at]) VALUES (4, N'Phạm Văn Nam', N'nam_dev', N'nampv@company.com', N'123456', N'EMPLOYEE', CAST(18500000.00 AS Decimal(18, 2)), 1, CAST(N'2026-02-10T14:00:00.000' AS DateTime))
INSERT [dbo].[Users] ([id], [fullname], [username], [email], [password], [role], [salary], [status], [created_at]) VALUES (5, N'Đỗ Thị Mai', N'mai_tester', N'maidt@company.com', N'123456', N'EMPLOYEE', CAST(14000000.00 AS Decimal(18, 2)), 1, CAST(N'2026-02-12T08:45:00.000' AS DateTime))
INSERT [dbo].[Users] ([id], [fullname], [username], [email], [password], [role], [salary], [status], [created_at]) VALUES (6, N'Vũ Đức Thắng', N'thang_backend', N'thangvd@company.com', N'123456', N'EMPLOYEE', CAST(22000000.00 AS Decimal(18, 2)), 1, CAST(N'2026-02-20T11:30:00.000' AS DateTime))
INSERT [dbo].[Users] ([id], [fullname], [username], [email], [password], [role], [salary], [status], [created_at]) VALUES (7, N'Hoàng Yến Nhi', N'nhi_frontend', N'nhihy@company.com', N'123456', N'EMPLOYEE', CAST(16000000.00 AS Decimal(18, 2)), 1, CAST(N'2026-03-01T09:20:00.000' AS DateTime))
INSERT [dbo].[Users] ([id], [fullname], [username], [email], [password], [role], [salary], [status], [created_at]) VALUES (8, N'Bùi Quốc Anh', N'anh_sale', N'anhbq@company.com', N'123456', N'EMPLOYEE', CAST(12000000.00 AS Decimal(18, 2)), 1, CAST(N'2026-03-05T13:10:00.000' AS DateTime))
INSERT [dbo].[Users] ([id], [fullname], [username], [email], [password], [role], [salary], [status], [created_at]) VALUES (9, N'Ngô Thu Thảo', N'thao_hr', N'thaont@company.com', N'123456', N'EMPLOYEE', CAST(15000000.00 AS Decimal(18, 2)), 1, CAST(N'2026-03-10T15:40:00.000' AS DateTime))
INSERT [dbo].[Users] ([id], [fullname], [username], [email], [password], [role], [salary], [status], [created_at]) VALUES (10, N'Đinh Quang Hải', N'hai_support', N'haidq@company.com', N'123456', N'EMPLOYEE', CAST(10500000.00 AS Decimal(18, 2)), 1, CAST(N'2026-03-15T16:00:00.000' AS DateTime))
INSERT [dbo].[Users] ([id], [fullname], [username], [email], [password], [role], [salary], [status], [created_at]) VALUES (11, N'Lý Tuấn Kiệt', N'kiet_designer', N'kietlt@company.com', N'123456', N'EMPLOYEE', CAST(17000000.00 AS Decimal(18, 2)), 1, CAST(N'2026-03-18T10:00:00.000' AS DateTime))
INSERT [dbo].[Users] ([id], [fullname], [username], [email], [password], [role], [salary], [status], [created_at]) VALUES (12, N'Trương Hồng Phượng', N'phuong_accountant', N'phuongth@company.com', N'123456', N'EMPLOYEE', CAST(13500000.00 AS Decimal(18, 2)), 1, CAST(N'2026-03-22T08:00:00.000' AS DateTime))
INSERT [dbo].[Users] ([id], [fullname], [username], [email], [password], [role], [salary], [status], [created_at]) VALUES (13, N'Đặng Hữu Phúc', N'phuc_intern', N'phucdh@company.com', N'123456', N'EMPLOYEE', CAST(5000000.00 AS Decimal(18, 2)), 1, CAST(N'2026-04-01T08:30:00.000' AS DateTime))
INSERT [dbo].[Users] ([id], [fullname], [username], [email], [password], [role], [salary], [status], [created_at]) VALUES (14, N'Phan Thanh Tùng', N'tung_old_emp', N'tungpt@company.com', N'123456', N'EMPLOYEE', CAST(11000000.00 AS Decimal(18, 2)), 1, CAST(N'2026-01-20T09:00:00.000' AS DateTime))
INSERT [dbo].[Users] ([id], [fullname], [username], [email], [password], [role], [salary], [status], [created_at]) VALUES (15, N'Võ Thanh Tú', N'thanhtu99', N'thanhtu99@gmail.com', N'123456', N'CUSTOMER', CAST(0.00 AS Decimal(18, 2)), 1, CAST(N'2026-04-02T10:20:00.000' AS DateTime))
INSERT [dbo].[Users] ([id], [fullname], [username], [email], [password], [role], [salary], [status], [created_at]) VALUES (16, N'Dương Gia Huy', N'huy_duong', N'huygiahuy@gmail.com', N'123456', N'CUSTOMER', CAST(0.00 AS Decimal(18, 2)), 1, CAST(N'2026-04-05T11:45:00.000' AS DateTime))
INSERT [dbo].[Users] ([id], [fullname], [username], [email], [password], [role], [salary], [status], [created_at]) VALUES (17, N'Hồ Bích Trâm', N'tram_ho', N'bichtram.ho@gmail.com', N'123456', N'CUSTOMER', CAST(0.00 AS Decimal(18, 2)), 1, CAST(N'2026-04-10T14:15:00.000' AS DateTime))
INSERT [dbo].[Users] ([id], [fullname], [username], [email], [password], [role], [salary], [status], [created_at]) VALUES (18, N'Cao Thái Sơn', N'son_cao', N'thaisoncao@gmail.com', N'123456', N'CUSTOMER', CAST(0.00 AS Decimal(18, 2)), 1, CAST(N'2026-04-12T18:20:00.000' AS DateTime))
INSERT [dbo].[Users] ([id], [fullname], [username], [email], [password], [role], [salary], [status], [created_at]) VALUES (19, N'Lâm Mỹ Linh', N'mylinh_lam', N'linh.lam98@gmail.com', N'123456', N'CUSTOMER', CAST(0.00 AS Decimal(18, 2)), 1, CAST(N'2026-04-15T19:30:00.000' AS DateTime))
INSERT [dbo].[Users] ([id], [fullname], [username], [email], [password], [role], [salary], [status], [created_at]) VALUES (20, N'Tạ Đình Phong', N'phong_ta', N'dinhphong.ta@gmail.com', N'123456', N'CUSTOMER', CAST(0.00 AS Decimal(18, 2)), 1, CAST(N'2026-04-18T21:05:00.000' AS DateTime))
INSERT [dbo].[Users] ([id], [fullname], [username], [email], [password], [role], [salary], [status], [created_at]) VALUES (21, N'Mai Phương Thúy', N'thuy_mai', N'phuongthuy.mai@gmail.com', N'123456', N'CUSTOMER', CAST(0.00 AS Decimal(18, 2)), 1, CAST(N'2026-04-20T07:45:00.000' AS DateTime))
INSERT [dbo].[Users] ([id], [fullname], [username], [email], [password], [role], [salary], [status], [created_at]) VALUES (22, N'Châu Gia Bảo', N'bao_chau', N'giabao.chau@gmail.com', N'123456', N'CUSTOMER', CAST(0.00 AS Decimal(18, 2)), 1, CAST(N'2026-04-22T12:00:00.000' AS DateTime))
INSERT [dbo].[Users] ([id], [fullname], [username], [email], [password], [role], [salary], [status], [created_at]) VALUES (23, N'Lê Quỳnh Anh', N'quynhanh_le', N'quynhanh2004@gmail.com', N'123456', N'CUSTOMER', CAST(0.00 AS Decimal(18, 2)), 1, CAST(N'2026-04-25T15:10:00.000' AS DateTime))
INSERT [dbo].[Users] ([id], [fullname], [username], [email], [password], [role], [salary], [status], [created_at]) VALUES (24, N'Phạm Hùng Cường', N'cuong_pham', N'hungcuong.p@gmail.com', N'123456', N'CUSTOMER', CAST(0.00 AS Decimal(18, 2)), 1, CAST(N'2026-04-27T16:50:00.000' AS DateTime))
INSERT [dbo].[Users] ([id], [fullname], [username], [email], [password], [role], [salary], [status], [created_at]) VALUES (25, N'Trần Thu Hà', N'ha_tran96', N'thuhatran96@gmail.com', N'123456', N'CUSTOMER', CAST(0.00 AS Decimal(18, 2)), 1, CAST(N'2026-04-29T09:15:00.000' AS DateTime))
INSERT [dbo].[Users] ([id], [fullname], [username], [email], [password], [role], [salary], [status], [created_at]) VALUES (26, N'Nguyễn Hữu Đạt', N'dat_nguyen', N'huudat.nguyen@gmail.com', N'123456', N'CUSTOMER', CAST(0.00 AS Decimal(18, 2)), 1, CAST(N'2026-05-02T20:40:00.000' AS DateTime))
INSERT [dbo].[Users] ([id], [fullname], [username], [email], [password], [role], [salary], [status], [created_at]) VALUES (27, N'Đoàn Khánh Linh', N'linh_doan', N'khanhlinh.doan@gmail.com', N'123456', N'CUSTOMER', CAST(0.00 AS Decimal(18, 2)), 1, CAST(N'2026-05-05T13:25:00.000' AS DateTime))
INSERT [dbo].[Users] ([id], [fullname], [username], [email], [password], [role], [salary], [status], [created_at]) VALUES (28, N'Hà Trọng Nhân', N'nhan_ha', N'trongnhan.ha@gmail.com', N'123456', N'CUSTOMER', CAST(0.00 AS Decimal(18, 2)), 1, CAST(N'2026-05-08T17:05:00.000' AS DateTime))
INSERT [dbo].[Users] ([id], [fullname], [username], [email], [password], [role], [salary], [status], [created_at]) VALUES (29, N'Vũ Thị Kim Ngân', N'ngan_kim', N'kimngan.vu@gmail.com', N'123456', N'CUSTOMER', CAST(0.00 AS Decimal(18, 2)), 1, CAST(N'2026-05-10T11:35:00.000' AS DateTime))
INSERT [dbo].[Users] ([id], [fullname], [username], [email], [password], [role], [salary], [status], [created_at]) VALUES (30, N'Trịnh Minh Tuấn', N'tuan_spam', N'spamuser@gmail.com', N'123456', N'CUSTOMER', CAST(0.00 AS Decimal(18, 2)), 0, CAST(N'2026-05-12T14:00:00.000' AS DateTime))
INSERT [dbo].[Users] ([id], [fullname], [username], [email], [password], [role], [salary], [status], [created_at]) VALUES (31, N'Võ Thiện Phúc ', N'phuccon', N'phucvtts03105@gmail.com', N'123456', N'CUSTOMER', CAST(0.00 AS Decimal(18, 2)), 1, CAST(N'2026-11-10T20:56:30.883' AS DateTime))
INSERT [dbo].[Users] ([id], [fullname], [username], [email], [password], [role], [salary], [status], [created_at]) VALUES (1031, N'thienphu', N'thienphuttv', N'minhan8809@gmail.com', N'$2a$10$Mal0sjukiszWBn.i285e.e4I.pnrA6EJ.n/Bg2FP1Icei1ZrZ1wMu', N'CUSTOMER', CAST(0.00 AS Decimal(18, 2)), 1, CAST(N'2026-11-12T10:47:41.353' AS DateTime))
INSERT [dbo].[Users] ([id], [fullname], [username], [email], [password], [role], [salary], [status], [created_at]) VALUES (1032, N'Phan Minh An', N'thienphu', N'anpmts03188@gmail.com', N'1234567', N'CUSTOMER', CAST(0.00 AS Decimal(18, 2)), 1, CAST(N'2026-11-17T10:16:47.377' AS DateTime))
INSERT [dbo].[Users] ([id], [fullname], [username], [email], [password], [role], [salary], [status], [created_at]) VALUES (1033, N'Đặng Trần Gia Huy', N'gia huy', N'huydtgts03177@gmail.com', N'270909', N'CUSTOMER', CAST(0.00 AS Decimal(18, 2)), 1, CAST(N'2026-11-25T09:18:36.503' AS DateTime))
INSERT [dbo].[Users] ([id], [fullname], [username], [email], [password], [role], [salary], [status], [created_at]) VALUES (1034, N'LE MINH DUC ANH', N'anhlmdts003225@gmail.com', N'anhlmdts003225@gmail.com', N'$2a$10$dves4Wy/srWQUEGLuqpxmekvhYdDuU2XypT4xBn1WVxkcTJF8dNfq', N'CUSTOMER', CAST(0.00 AS Decimal(18, 2)), 1, CAST(N'2026-11-26T10:37:10.777' AS DateTime))
INSERT [dbo].[Users] ([id], [fullname], [username], [email], [password], [role], [salary], [status], [created_at]) VALUES (1035, N'Phúc Võ', N'phuccon822009', N'phuccon822009@gmail.com', N'$2a$10$UyjPBRRgF.M8Ig6uS7u0wuinD0BpNkTpu4lDADL6aBTwqITL075Zq', N'CUSTOMER', CAST(0.00 AS Decimal(18, 2)), 1, CAST(N'2026-11-26T11:12:53.073' AS DateTime))
INSERT [dbo].[Users] ([id], [fullname], [username], [email], [password], [role], [salary], [status], [created_at]) VALUES (1036, N'Tester auto_280daf83', N'auto_280daf83', N'auto_280daf83@example.com', N'$2a$10$P1MGcnnVZqLIMAYOtMmiT.ahjHJhnThlvmOe3ZMcYXinCT5X4IqVW', N'CUSTOMER', CAST(0.00 AS Decimal(18, 2)), 1, CAST(N'2026-11-30T10:09:58.153' AS DateTime))
INSERT [dbo].[Users] ([id], [fullname], [username], [email], [password], [role], [salary], [status], [created_at]) VALUES (1037, N'Tester auto_e1155ab6', N'auto_e1155ab6', N'auto_e1155ab6@example.com', N'$2a$10$hUEcudBek3GQ/PiHu3IpJ.2ggTpd9KhVE9kqWpBHXhPUCVV2u6N2m', N'CUSTOMER', CAST(0.00 AS Decimal(18, 2)), 1, CAST(N'2026-11-30T10:14:47.063' AS DateTime))
INSERT [dbo].[Users] ([id], [fullname], [username], [email], [password], [role], [salary], [status], [created_at]) VALUES (1038, N'Tester auto_dcf1e9e4', N'auto_dcf1e9e4', N'auto_dcf1e9e4@example.com', N'$2a$10$u8HSr0sqLf4XcxeFIrjoROTrZmip86niWloKsdyGRzF3Sx461ZXjO', N'EMPLOYEE', CAST(7000000.00 AS Decimal(18, 2)), 1, CAST(N'2026-11-30T10:18:39.453' AS DateTime))
INSERT [dbo].[Users] ([id], [fullname], [username], [email], [password], [role], [salary], [status], [created_at]) VALUES (1039, N'Tester auto_6122e59b', N'auto_6122e59b', N'auto_6122e59b@example.com', N'$2a$10$70M7EY3CIVWJv.y2dqXAou0eiqYfWut5C2/KxZkO4s4EmO0IXGxxG', N'EMPLOYEE', CAST(7000000.00 AS Decimal(18, 2)), 1, CAST(N'2026-11-30T10:18:52.683' AS DateTime))
INSERT [dbo].[Users] ([id], [fullname], [username], [email], [password], [role], [salary], [status], [created_at]) VALUES (1040, N'Tester auto_e2fc716d', N'auto_e2fc716d', N'auto_e2fc716d@example.com', N'$2a$10$REJg2NIhZw6Vkg9q8Rg3P.CSUS8avDb4RZqJuJyiQvdeUVo5cEYcC', N'EMPLOYEE', CAST(7000000.00 AS Decimal(18, 2)), 1, CAST(N'2026-11-30T10:19:06.950' AS DateTime))
INSERT [dbo].[Users] ([id], [fullname], [username], [email], [password], [role], [salary], [status], [created_at]) VALUES (1041, N'Tester auto_53a7dfaf', N'auto_53a7dfaf', N'auto_53a7dfaf@example.com', N'$2a$10$PKtNbfYeG6ltzqWD4OAjxe5wuotgTYMmJDxVeywGy1WqKbO3W.M9O', N'EMPLOYEE', CAST(14000000.00 AS Decimal(18, 2)), 1, CAST(N'2026-11-30T10:19:32.653' AS DateTime))
INSERT [dbo].[Users] ([id], [fullname], [username], [email], [password], [role], [salary], [status], [created_at]) VALUES (1042, N'Tester auto_0a314d4a', N'auto_0a314d4a', N'auto_0a314d4a@example.com', N'$2a$10$5vC.OyGq36iKX5Idz1h2TOHd32jRt1.Yi3VKZmP0lmvNrxny.n54K', N'EMPLOYEE', CAST(7000000.00 AS Decimal(18, 2)), 1, CAST(N'2026-11-30T10:22:43.820' AS DateTime))
INSERT [dbo].[Users] ([id], [fullname], [username], [email], [password], [role], [salary], [status], [created_at]) VALUES (1043, N'Tester auto_e4b70bde', N'auto_e4b70bde', N'auto_e4b70bde@example.com', N'$2a$10$bTJ/SYXdxopEVGRIhohoueP5aJH3H6k79hw4neNQRhKx9Xkf3tsXi', N'EMPLOYEE', CAST(7000000.00 AS Decimal(18, 2)), 1, CAST(N'2026-11-30T10:23:00.403' AS DateTime))
INSERT [dbo].[Users] ([id], [fullname], [username], [email], [password], [role], [salary], [status], [created_at]) VALUES (1044, N'Tester auto_9bbad833', N'auto_9bbad833', N'auto_9bbad833@example.com', N'$2a$10$6qZ1KfkHMeb.uVsERMhEvuWMRxgck8WhB9XhIwcUKBSpU9wtP6D5u', N'EMPLOYEE', CAST(7000000.00 AS Decimal(18, 2)), 1, CAST(N'2026-11-30T10:23:16.107' AS DateTime))
INSERT [dbo].[Users] ([id], [fullname], [username], [email], [password], [role], [salary], [status], [created_at]) VALUES (1045, N'Tester auto_14025bbc', N'auto_14025bbc', N'auto_14025bbc@example.com', N'$2a$10$zaB1xwCscOGRNNQHrmfDjufZ4tTLdVdukLSpZXQ/..JgFv8sXlbFu', N'EMPLOYEE', CAST(14000000.00 AS Decimal(18, 2)), 1, CAST(N'2026-11-30T10:23:53.310' AS DateTime))
INSERT [dbo].[Users] ([id], [fullname], [username], [email], [password], [role], [salary], [status], [created_at]) VALUES (1046, N'Nguyen Van Test', N'auto982312e8', N'auto982312e8@gmail.com', N'$2a$10$wD3QepVPaOo4C51NByEKlu7XCXNeVPn2vFAjkAJI2nFS7ngjdpkim', N'CUSTOMER', CAST(0.00 AS Decimal(18, 2)), 1, CAST(N'2026-12-06T09:44:56.123' AS DateTime))
INSERT [dbo].[Users] ([id], [fullname], [username], [email], [password], [role], [salary], [status], [created_at]) VALUES (1047, N'Nguyen Van Test', N'auto0fd5ce82', N'auto0fd5ce82@gmail.com', N'$2a$10$DWy8lSATCfVJtuj1KwZOHeZH7vGykQyHwQZmQz7y.yD3wH2rMou4W', N'CUSTOMER', CAST(0.00 AS Decimal(18, 2)), 1, CAST(N'2026-12-06T09:50:21.830' AS DateTime))
INSERT [dbo].[Users] ([id], [fullname], [username], [email], [password], [role], [salary], [status], [created_at]) VALUES (1048, N'Nguyen Van Test', N'auto344b692b', N'auto344b692b@gmail.com', N'$2a$10$Z3t9d1YgIJYijxosAbAIfOsbE.accJkVlLikoG9J/xqLsD.P54BHu', N'CUSTOMER', CAST(0.00 AS Decimal(18, 2)), 1, CAST(N'2026-12-06T09:53:51.213' AS DateTime))
INSERT [dbo].[Users] ([id], [fullname], [username], [email], [password], [role], [salary], [status], [created_at]) VALUES (1049, N'Nguyen Van Test', N'extra78d7717c', N'extra78d7717c@gmail.com', N'$2a$10$qOUpc/G51MzKUGIO2O3SRek.13HYitdL7H5ksQ7CyccrB7sOhLJVC', N'CUSTOMER', CAST(0.00 AS Decimal(18, 2)), 1, CAST(N'2026-12-06T10:15:56.890' AS DateTime))
INSERT [dbo].[Users] ([id], [fullname], [username], [email], [password], [role], [salary], [status], [created_at]) VALUES (1050, N'Nguyen Van Test', N'hack03b28e73', N'hack03b28e73@gmail.com', N'$2a$10$c27ZtvlF2YdCzLqWZymMTe6PdTKmTfDoAuIAl/m0HEyhEWzO5lK.y', N'ADMIN', CAST(0.00 AS Decimal(18, 2)), 1, CAST(N'2026-12-06T10:16:20.270' AS DateTime))
SET IDENTITY_INSERT [dbo].[Users] OFF
GO
/****** Object:  Index [UQ__ADmin__27250071AC6CBF68]    Script Date: 12/8/2026 9:33:23 AM ******/
ALTER TABLE [dbo].[ADmin] ADD UNIQUE NONCLUSTERED 
(
	[MaTK] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [UQ__ADmin__A9D1053451879CF8]    Script Date: 12/8/2026 9:33:23 AM ******/
ALTER TABLE [dbo].[ADmin] ADD UNIQUE NONCLUSTERED 
(
	[Email] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [UQ__Customer__2725007100EC2212]    Script Date: 12/8/2026 9:33:23 AM ******/
ALTER TABLE [dbo].[Customer] ADD UNIQUE NONCLUSTERED 
(
	[MaTK] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [UQ__Customer__A9D10534EA853BCB]    Script Date: 12/8/2026 9:33:23 AM ******/
ALTER TABLE [dbo].[Customer] ADD UNIQUE NONCLUSTERED 
(
	[Email] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [UQ__DangKyNh__AB6E616415ECE5FA]    Script Date: 12/8/2026 9:33:23 AM ******/
ALTER TABLE [dbo].[DangKyNhanUuDai] ADD UNIQUE NONCLUSTERED 
(
	[email] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [UQ__DanhMuc__498F5840E37CE75A]    Script Date: 12/8/2026 9:33:23 AM ******/
ALTER TABLE [dbo].[DanhMuc] ADD UNIQUE NONCLUSTERED 
(
	[ma_danhmuc] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [UQ__DonHang__057D6CE05B034B3A]    Script Date: 12/8/2026 9:33:23 AM ******/
ALTER TABLE [dbo].[DonHang] ADD UNIQUE NONCLUSTERED 
(
	[ma_don] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [IX_DonHang_NhanVien]    Script Date: 12/8/2026 9:33:23 AM ******/
CREATE NONCLUSTERED INDEX [IX_DonHang_NhanVien] ON [dbo].[DonHang]
(
	[nhan_vien_id] ASC,
	[trang_thai] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [IX_DonHang_TrangThai]    Script Date: 12/8/2026 9:33:23 AM ******/
CREATE NONCLUSTERED INDEX [IX_DonHang_TrangThai] ON [dbo].[DonHang]
(
	[trang_thai] ASC,
	[ngay_dat] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [UQ_GioHang]    Script Date: 12/8/2026 9:33:23 AM ******/
ALTER TABLE [dbo].[GioHang] ADD  CONSTRAINT [UQ_GioHang] UNIQUE NONCLUSTERED 
(
	[user_id] ASC,
	[san_pham_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [UQ__KhuyenMa__152C7C5C647FA642]    Script Date: 12/8/2026 9:33:23 AM ******/
ALTER TABLE [dbo].[KhuyenMai] ADD UNIQUE NONCLUSTERED 
(
	[MaCode] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [UQ__NhaCungC__94B57552713D62BC]    Script Date: 12/8/2026 9:33:23 AM ******/
ALTER TABLE [dbo].[NhaCungCap] ADD UNIQUE NONCLUSTERED 
(
	[Masothue] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [UQ__NhanVien__272500719F3E09EE]    Script Date: 12/8/2026 9:33:23 AM ******/
ALTER TABLE [dbo].[NhanVien] ADD UNIQUE NONCLUSTERED 
(
	[MaTK] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [UQ__NhanVien__A955A0AAC5A5C8F9]    Script Date: 12/8/2026 9:33:23 AM ******/
ALTER TABLE [dbo].[NhanVien] ADD UNIQUE NONCLUSTERED 
(
	[CCCD] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [UQ__NhanVien__A9D1053415F96CB4]    Script Date: 12/8/2026 9:33:23 AM ******/
ALTER TABLE [dbo].[NhanVien] ADD UNIQUE NONCLUSTERED 
(
	[Email] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [UQ__TaiKhoan__55F68FC0A578EC9F]    Script Date: 12/8/2026 9:33:23 AM ******/
ALTER TABLE [dbo].[TaiKhoan] ADD UNIQUE NONCLUSTERED 
(
	[TenDangNhap] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [UQ__Users__AB6E61646F93E8AE]    Script Date: 12/8/2026 9:33:23 AM ******/
ALTER TABLE [dbo].[Users] ADD UNIQUE NONCLUSTERED 
(
	[email] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [UQ__Users__F3DBC5729ECC3916]    Script Date: 12/8/2026 9:33:23 AM ******/
ALTER TABLE [dbo].[Users] ADD UNIQUE NONCLUSTERED 
(
	[username] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [UQ__VaiTro__1DA55814F00BAF5A]    Script Date: 12/8/2026 9:33:23 AM ******/
ALTER TABLE [dbo].[VaiTro] ADD UNIQUE NONCLUSTERED 
(
	[TenVaiTro] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [UQ_YeuThichKH]    Script Date: 12/8/2026 9:33:23 AM ******/
ALTER TABLE [dbo].[YeuThichKhachHang] ADD  CONSTRAINT [UQ_YeuThichKH] UNIQUE NONCLUSTERED 
(
	[MaKhachHang] ASC,
	[MaSP] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
ALTER TABLE [dbo].[ADmin] ADD  DEFAULT (getdate()) FOR [NgayTao]
GO
ALTER TABLE [dbo].[ADmin] ADD  DEFAULT ((1)) FOR [TrangThai]
GO
ALTER TABLE [dbo].[cash_flow] ADD  DEFAULT ('IN') FOR [transaction_type]
GO
ALTER TABLE [dbo].[cash_flow] ADD  DEFAULT ('BANK_TRANSFER') FOR [payment_method]
GO
ALTER TABLE [dbo].[cash_flow] ADD  DEFAULT ((1)) FOR [quantity]
GO
ALTER TABLE [dbo].[cash_flow] ADD  DEFAULT (getdate()) FOR [transaction_date]
GO
ALTER TABLE [dbo].[ChiTietPhieuKho] ADD  DEFAULT ((0)) FOR [DonGia]
GO
ALTER TABLE [dbo].[Customer] ADD  DEFAULT ((0)) FOR [DiemTichLuy]
GO
ALTER TABLE [dbo].[Customer] ADD  DEFAULT (getdate()) FOR [NgayDangKy]
GO
ALTER TABLE [dbo].[Customer] ADD  DEFAULT ((1)) FOR [TrangThai]
GO
ALTER TABLE [dbo].[DangKyNhanUuDai] ADD  DEFAULT ('NONGSAN10') FOR [ma_giam_gia]
GO
ALTER TABLE [dbo].[DangKyNhanUuDai] ADD  DEFAULT ((10)) FOR [phan_tram_giam]
GO
ALTER TABLE [dbo].[DangKyNhanUuDai] ADD  DEFAULT (getdate()) FOR [ngay_dang_ky]
GO
ALTER TABLE [dbo].[DangKyNhanUuDai] ADD  DEFAULT ((1)) FOR [trang_thai]
GO
ALTER TABLE [dbo].[DangKyNhanUuDai] ADD  DEFAULT ((0)) FOR [email_da_gui]
GO
ALTER TABLE [dbo].[DanhMuc] ADD  DEFAULT ((0)) FOR [thu_tu]
GO
ALTER TABLE [dbo].[DanhMuc] ADD  DEFAULT ((1)) FOR [trang_thai]
GO
ALTER TABLE [dbo].[DanhMuc] ADD  DEFAULT (getdate()) FOR [ngay_tao]
GO
ALTER TABLE [dbo].[DonHang] ADD  DEFAULT (N'COD') FOR [phuong_thuc_tt]
GO
ALTER TABLE [dbo].[DonHang] ADD  DEFAULT ((0)) FOR [tong_tien]
GO
ALTER TABLE [dbo].[DonHang] ADD  DEFAULT (N'Chờ xử lý') FOR [trang_thai]
GO
ALTER TABLE [dbo].[DonHang] ADD  DEFAULT (getdate()) FOR [ngay_dat]
GO
ALTER TABLE [dbo].[DonHang] ADD  DEFAULT ((0)) FOR [xuat_hoa_don]
GO
ALTER TABLE [dbo].[Employee] ADD  DEFAULT ((0)) FOR [salary]
GO
ALTER TABLE [dbo].[Employee] ADD  DEFAULT ((0)) FOR [san_pham_da_ban]
GO
ALTER TABLE [dbo].[Employee] ADD  DEFAULT ((0)) FOR [so_don_da_xu_ly]
GO
ALTER TABLE [dbo].[GioHang] ADD  DEFAULT ((1)) FOR [so_luong]
GO
ALTER TABLE [dbo].[GioHang] ADD  DEFAULT (getdate()) FOR [ngay_them]
GO
ALTER TABLE [dbo].[inventory_transactions] ADD  DEFAULT (getdate()) FOR [transaction_date]
GO
ALTER TABLE [dbo].[KhuyenMai] ADD  DEFAULT ((0)) FOR [PhanTramGiam]
GO
ALTER TABLE [dbo].[KhuyenMai] ADD  DEFAULT ((0)) FOR [GiamToiDa]
GO
ALTER TABLE [dbo].[KhuyenMai] ADD  DEFAULT (N'Đang hoạt động') FOR [TrangThai]
GO
ALTER TABLE [dbo].[NhaCungCap] ADD  DEFAULT ((1)) FOR [TrangThaiHoatDong]
GO
ALTER TABLE [dbo].[NhanVien] ADD  DEFAULT (CONVERT([date],getdate())) FOR [NgayVaoLam]
GO
ALTER TABLE [dbo].[NhanVien] ADD  DEFAULT ((0)) FOR [MucLuong]
GO
ALTER TABLE [dbo].[NhanVien] ADD  DEFAULT (N'Đang làm việc') FOR [TrangThai]
GO
ALTER TABLE [dbo].[NhapKho] ADD  DEFAULT (getdate()) FOR [NgayNhapKho]
GO
ALTER TABLE [dbo].[NhapKho] ADD  DEFAULT (N'Hoàn tất') FOR [TrangThai]
GO
ALTER TABLE [dbo].[PhieuKho] ADD  DEFAULT (getdate()) FOR [NgayTao]
GO
ALTER TABLE [dbo].[PhieuNhap] ADD  DEFAULT (getdate()) FOR [NgayNhap]
GO
ALTER TABLE [dbo].[PhieuNhap] ADD  DEFAULT ((0)) FOR [TongTien]
GO
ALTER TABLE [dbo].[PhieuNhap] ADD  DEFAULT (N'Đã nhập') FOR [TrangThai]
GO
ALTER TABLE [dbo].[PhieuXuat] ADD  DEFAULT (getdate()) FOR [NgayXuat]
GO
ALTER TABLE [dbo].[PhieuXuat] ADD  DEFAULT ((0)) FOR [TongTien]
GO
ALTER TABLE [dbo].[SanPham] ADD  DEFAULT ((0)) FOR [so_luong]
GO
ALTER TABLE [dbo].[SanPham] ADD  DEFAULT (N'Kg') FOR [don_vi_tinh]
GO
ALTER TABLE [dbo].[SanPham] ADD  DEFAULT (N'Việt Nam') FOR [xuat_xu]
GO
ALTER TABLE [dbo].[SanPham] ADD  DEFAULT ((1)) FOR [trang_thai]
GO
ALTER TABLE [dbo].[SanPham] ADD  DEFAULT ((0)) FOR [noi_bat]
GO
ALTER TABLE [dbo].[SanPham] ADD  DEFAULT (getdate()) FOR [ngay_tao]
GO
ALTER TABLE [dbo].[SanPham] ADD  DEFAULT ((0)) FOR [da_ban]
GO
ALTER TABLE [dbo].[SanPham] ADD  DEFAULT ((0)) FOR [khuyen_mai]
GO
ALTER TABLE [dbo].[SanPham] ADD  DEFAULT ((0)) FOR [them_tu_admin]
GO
ALTER TABLE [dbo].[Slide] ADD  DEFAULT ('left') FOR [ViTri]
GO
ALTER TABLE [dbo].[Slide] ADD  DEFAULT ((0)) FOR [ThuTu]
GO
ALTER TABLE [dbo].[Slide] ADD  DEFAULT ((1)) FOR [HienThi]
GO
ALTER TABLE [dbo].[TaiKhoan] ADD  DEFAULT (getdate()) FOR [NgayTao]
GO
ALTER TABLE [dbo].[TaiKhoan] ADD  DEFAULT ((0)) FOR [EmailXacNhan]
GO
ALTER TABLE [dbo].[Users] ADD  DEFAULT ('CUSTOMER') FOR [role]
GO
ALTER TABLE [dbo].[Users] ADD  DEFAULT ((0.00)) FOR [salary]
GO
ALTER TABLE [dbo].[Users] ADD  DEFAULT ((1)) FOR [status]
GO
ALTER TABLE [dbo].[Users] ADD  DEFAULT (getdate()) FOR [created_at]
GO
ALTER TABLE [dbo].[VideoTikTok] ADD  DEFAULT ((1)) FOR [trangThai]
GO
ALTER TABLE [dbo].[VideoTikTok] ADD  DEFAULT (getdate()) FOR [ngayTao]
GO
ALTER TABLE [dbo].[YeuThichKhachHang] ADD  DEFAULT (getdate()) FOR [NgayThem]
GO
ALTER TABLE [dbo].[ADmin]  WITH CHECK ADD  CONSTRAINT [FK_ADmin_TaiKhoan] FOREIGN KEY([MaTK])
REFERENCES [dbo].[TaiKhoan] ([MaTK])
GO
ALTER TABLE [dbo].[ADmin] CHECK CONSTRAINT [FK_ADmin_TaiKhoan]
GO
ALTER TABLE [dbo].[ChiTietDonHang]  WITH CHECK ADD  CONSTRAINT [FK_CT_DonHang] FOREIGN KEY([don_hang_id])
REFERENCES [dbo].[DonHang] ([id])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[ChiTietDonHang] CHECK CONSTRAINT [FK_CT_DonHang]
GO
ALTER TABLE [dbo].[ChiTietDonHang]  WITH CHECK ADD  CONSTRAINT [FK_CT_SanPham] FOREIGN KEY([san_pham_id])
REFERENCES [dbo].[SanPham] ([id])
ON DELETE SET NULL
GO
ALTER TABLE [dbo].[ChiTietDonHang] CHECK CONSTRAINT [FK_CT_SanPham]
GO
ALTER TABLE [dbo].[ChiTietPhieuKho]  WITH CHECK ADD FOREIGN KEY([MaPhieu])
REFERENCES [dbo].[PhieuKho] ([MaPhieu])
GO
ALTER TABLE [dbo].[Customer]  WITH CHECK ADD  CONSTRAINT [FK_Customer_TaiKhoan] FOREIGN KEY([MaTK])
REFERENCES [dbo].[TaiKhoan] ([MaTK])
GO
ALTER TABLE [dbo].[Customer] CHECK CONSTRAINT [FK_Customer_TaiKhoan]
GO
ALTER TABLE [dbo].[DonHang]  WITH CHECK ADD  CONSTRAINT [FK_DonHang_KhachHang] FOREIGN KEY([khach_hang_id])
REFERENCES [dbo].[Users] ([id])
ON DELETE SET NULL
GO
ALTER TABLE [dbo].[DonHang] CHECK CONSTRAINT [FK_DonHang_KhachHang]
GO
ALTER TABLE [dbo].[DonHang]  WITH CHECK ADD  CONSTRAINT [FK_DonHang_NhanVien] FOREIGN KEY([nhan_vien_id])
REFERENCES [dbo].[Users] ([id])
GO
ALTER TABLE [dbo].[DonHang] CHECK CONSTRAINT [FK_DonHang_NhanVien]
GO
ALTER TABLE [dbo].[Employee]  WITH CHECK ADD  CONSTRAINT [FK_Employee_Users] FOREIGN KEY([user_id])
REFERENCES [dbo].[Users] ([id])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[Employee] CHECK CONSTRAINT [FK_Employee_Users]
GO
ALTER TABLE [dbo].[GioHang]  WITH CHECK ADD  CONSTRAINT [FK_GioHang_SanPham] FOREIGN KEY([san_pham_id])
REFERENCES [dbo].[SanPham] ([id])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[GioHang] CHECK CONSTRAINT [FK_GioHang_SanPham]
GO
ALTER TABLE [dbo].[GioHang]  WITH CHECK ADD  CONSTRAINT [FK_GioHang_User] FOREIGN KEY([user_id])
REFERENCES [dbo].[Users] ([id])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[GioHang] CHECK CONSTRAINT [FK_GioHang_User]
GO
ALTER TABLE [dbo].[NhanVien]  WITH CHECK ADD  CONSTRAINT [FK_NhanVien_QuanLy] FOREIGN KEY([MaQL])
REFERENCES [dbo].[NhanVien] ([MaNV])
GO
ALTER TABLE [dbo].[NhanVien] CHECK CONSTRAINT [FK_NhanVien_QuanLy]
GO
ALTER TABLE [dbo].[NhanVien]  WITH CHECK ADD  CONSTRAINT [FK_NhanVien_TaiKhoan] FOREIGN KEY([MaTK])
REFERENCES [dbo].[TaiKhoan] ([MaTK])
GO
ALTER TABLE [dbo].[NhanVien] CHECK CONSTRAINT [FK_NhanVien_TaiKhoan]
GO
ALTER TABLE [dbo].[NhapKho]  WITH CHECK ADD  CONSTRAINT [FK_NhapKho_PhieuNhap] FOREIGN KEY([MaPhieuNhap])
REFERENCES [dbo].[PhieuNhap] ([MaPhieuNhap])
GO
ALTER TABLE [dbo].[NhapKho] CHECK CONSTRAINT [FK_NhapKho_PhieuNhap]
GO
ALTER TABLE [dbo].[PhieuNhap]  WITH CHECK ADD  CONSTRAINT [FK_PhieuNhap_NhaCungCap] FOREIGN KEY([MNCC])
REFERENCES [dbo].[NhaCungCap] ([MNCC])
GO
ALTER TABLE [dbo].[PhieuNhap] CHECK CONSTRAINT [FK_PhieuNhap_NhaCungCap]
GO
ALTER TABLE [dbo].[PhieuNhap]  WITH CHECK ADD  CONSTRAINT [FK_PhieuNhap_NhanVien] FOREIGN KEY([MaNV])
REFERENCES [dbo].[NhanVien] ([MaNV])
GO
ALTER TABLE [dbo].[PhieuNhap] CHECK CONSTRAINT [FK_PhieuNhap_NhanVien]
GO
ALTER TABLE [dbo].[PhieuXuat]  WITH CHECK ADD  CONSTRAINT [FK_PhieuXuat_NhanVien] FOREIGN KEY([MaNV])
REFERENCES [dbo].[NhanVien] ([MaNV])
GO
ALTER TABLE [dbo].[PhieuXuat] CHECK CONSTRAINT [FK_PhieuXuat_NhanVien]
GO
ALTER TABLE [dbo].[SanPham]  WITH CHECK ADD  CONSTRAINT [FK_SanPham_DanhMuc] FOREIGN KEY([danh_muc_id])
REFERENCES [dbo].[DanhMuc] ([id])
ON DELETE SET NULL
GO
ALTER TABLE [dbo].[SanPham] CHECK CONSTRAINT [FK_SanPham_DanhMuc]
GO
ALTER TABLE [dbo].[TaiKhoan]  WITH CHECK ADD  CONSTRAINT [FK_TaiKhoan_VaiTro] FOREIGN KEY([MaVaiTro])
REFERENCES [dbo].[VaiTro] ([MaVaiTro])
GO
ALTER TABLE [dbo].[TaiKhoan] CHECK CONSTRAINT [FK_TaiKhoan_VaiTro]
GO
ALTER TABLE [dbo].[YeuThichKhachHang]  WITH CHECK ADD  CONSTRAINT [FK_YeuThichKH_Customer] FOREIGN KEY([MaKhachHang])
REFERENCES [dbo].[Customer] ([MaKhachHang])
GO
ALTER TABLE [dbo].[YeuThichKhachHang] CHECK CONSTRAINT [FK_YeuThichKH_Customer]
GO
ALTER TABLE [dbo].[YeuThichKhachHang]  WITH CHECK ADD  CONSTRAINT [FK_YeuThichKH_SanPham] FOREIGN KEY([MaSP])
REFERENCES [dbo].[SanPham] ([id])
GO
ALTER TABLE [dbo].[YeuThichKhachHang] CHECK CONSTRAINT [FK_YeuThichKH_SanPham]
GO
ALTER TABLE [dbo].[ChiTietDonHang]  WITH CHECK ADD  CONSTRAINT [CK_CT_SL] CHECK  (([so_luong]>(0)))
GO
ALTER TABLE [dbo].[ChiTietDonHang] CHECK CONSTRAINT [CK_CT_SL]
GO
ALTER TABLE [dbo].[ChiTietPhieuKho]  WITH CHECK ADD CHECK  (([SoLuong]>(0)))
GO
ALTER TABLE [dbo].[DangKyNhanUuDai]  WITH CHECK ADD  CONSTRAINT [CK_PhanTramGiam] CHECK  (([phan_tram_giam]>=(1) AND [phan_tram_giam]<=(100)))
GO
ALTER TABLE [dbo].[DangKyNhanUuDai] CHECK CONSTRAINT [CK_PhanTramGiam]
GO
ALTER TABLE [dbo].[DonHang]  WITH CHECK ADD  CONSTRAINT [CK_DonHang_TT] CHECK  (([trang_thai]=N'Đã hủy' OR [trang_thai]=N'Đã xử lý' OR [trang_thai]=N'Chờ xử lý'))
GO
ALTER TABLE [dbo].[DonHang] CHECK CONSTRAINT [CK_DonHang_TT]
GO
ALTER TABLE [dbo].[GioHang]  WITH CHECK ADD  CONSTRAINT [CK_GioHang_SL] CHECK  (([so_luong]>(0)))
GO
ALTER TABLE [dbo].[GioHang] CHECK CONSTRAINT [CK_GioHang_SL]
GO
ALTER TABLE [dbo].[PhieuKho]  WITH CHECK ADD CHECK  (([LoaiPhieu]='XUAT' OR [LoaiPhieu]='NHAP'))
GO
ALTER TABLE [dbo].[Users]  WITH CHECK ADD  CONSTRAINT [CK_Users_Role] CHECK  (([role]='CUSTOMER' OR [role]='EMPLOYEE' OR [role]='ADMIN'))
GO
ALTER TABLE [dbo].[Users] CHECK CONSTRAINT [CK_Users_Role]
GO
USE [master]
GO
ALTER DATABASE [nha] SET  READ_WRITE 
GO
