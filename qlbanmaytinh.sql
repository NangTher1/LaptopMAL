CREATE DATABASE [qlbanlaptop]
GO
USE [qlbanlaptop]
GO
/*Ảnh Laptop*/
CREATE TABLE [dbo].[tAnhLaptop](
	[MaLT] [char](25) NOT NULL,
	[TenFileAnh] [char](100) NOT NULL,
	[ViTri] [smallint] NULL,
 CONSTRAINT [PK_tAnhLaptop] PRIMARY KEY CLUSTERED 
(
	[MaLT] ASC,
	[TenFileAnh] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/*Ảnh chi tiết Latop*/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[tAnhChiTietSP](
	[MaChiTietLT] [char](25) NOT NULL,
	[TenFileAnh] [nvarchar](100) NOT NULL,
	[ViTri] [smallint] NULL,
 CONSTRAINT [PK_tAnhChiTietSP] PRIMARY KEY CLUSTERED 
(
	[MaChiTietLT] ASC,
	[TenFileAnh] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/*Hãng sản xuất*/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[tHangSX](
	[MaHangSX] [char](25) NOT NULL,
	[HangSX] [varchar](100),
 CONSTRAINT [PK_tHangSX] PRIMARY KEY CLUSTERED 
(
	[MaHangSX] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/*Danh mục sản phẩm*/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[tDanhMuc](
	[Madanhmuc] [char](25) NOT NULL,
	[Tendanhmuc] [nvarchar](100) NOT NULL,
CONSTRAINT [PK_tDanhMuc] PRIMARY KEY CLUSTERED 
(
	[Madanhmuc] ASC,
	[Tendanhmuc] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/*SP Laptop*/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[tSPLaptop](
	[MaLT] [char](25) NOT NULL,
	[TenLT] [nvarchar](150),
	[MaHangSX] [char](25) NOT NULL,
	[Madanhmuc] [char](25) NOT NULL,	
    [Giaban] [decimal](12,2),
	[ThoiGianBaoHanh] [float],
	[GioiThieuSP] [nvarchar](255),
	[MaLoai] [char](25) NOT NULL,
	[AnhDaiDien] [char](100),
 CONSTRAINT [PK_tSPLaptop] PRIMARY KEY CLUSTERED 
(
	[MaLT] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/*Chi tiết Laptop*/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[tChiTietLaptop](
	[MaChiTietLT] [char](25) NOT NULL,
	[MaLT] [char](25) NULL,
	[Model] [varchar](100),
    [Boxuly] [varchar](100),
    [Ram] [varchar](50),
    [Bonho] [varchar](100),
    [Carddohoa] [varchar](100),
    [MaKichThuocMH] [char](25) NOT NULL,
    [Dophangiai] [varchar](30),
    [Hedieuhanh] [varchar](50),
    [Cannang] [float],
	[MauSac] [nvarchar](25),
	[AnhDaiDien] [char](100),
	[DonGiaBan] [decimal](12,2),
	[GiamGia] [float] NULL,
	[SLTon] [int],
 CONSTRAINT [PK_tChiTietLaptop] PRIMARY KEY CLUSTERED 
(
	[MaChiTietLT] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/*Kích thước*/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[tKichThuocMH](
	[MaKichThuocMH] [char](25) NOT NULL,
	[KichThuoc] [float],
 CONSTRAINT [PK_tKichThuocMH] PRIMARY KEY CLUSTERED 
(
	[MaKichThuocMH] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/*Phụ kiện*/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[tPhuKien](
	[MaPK] [char](25) NOT NULL,
	[TenPK] [nvarchar](150),
	[MaHangSX] [char](25) NOT NULL,
	[Madanhmuc] [char](25) NOT NULL,	
    [Giaban] [decimal](12,2),
	[GioiThieuSP] [nvarchar](255),
	[MaLoai] [char](25) NOT NULL,
	[AnhDaiDien] [char](100),
 CONSTRAINT [PK_tPhuKien] PRIMARY KEY CLUSTERED 
(
	[MaPK] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/*Hóa đơn bán*/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[tHoaDonBan](
	[MaHoaDon] [char](25) NOT NULL,
	[NgayHoaDon] [datetime],
	[MaKhachHang] [char](25) NOT NULL,
	[MaNhanVien] [char](25) NOT NULL,
	[TongTienHD] [decimal] (12,2),
	[GiamGiaHD] [float] NULL,
	[PhuongThucThanhToan] [tinyint] NULL,
	[GhiChu] [nvarchar](100) NULL,
 CONSTRAINT [PK_tHoaDonBan] PRIMARY KEY CLUSTERED 
(
	[MaHoaDon] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/*Chi tiết Hóa đơn bán*/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[tChiTietHDB](
	[MaHoaDon] [char](25) NOT NULL,
	[MaChiTietLT] [char](25) NOT NULL,
	[SoLuongBan] [int] NULL,
	[DonGiaBan] [decimal] (12,2),
	[GiamGiaHD] [float] NULL,
	[GhiChu] [nvarchar](100) NULL,
 CONSTRAINT [PK_tChiTietHDB] PRIMARY KEY CLUSTERED 
(
	[MaHoaDon] ASC,
	[MaChiTietLT] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/*Loại laptop*/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[tLoaiSP](
	[MaLoai] [char](25) NOT NULL,
	[Loai] [nvarchar](100) NULL,
 CONSTRAINT [PK_tLoaiSP] PRIMARY KEY CLUSTERED 
(
	[MaLoai] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/*Nhân viên*/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[tNhanVien](
	[MaNhanVien] [char](25) NOT NULL,
	[username] [char](100) NULL,
	[TenNhanVien] [nvarchar](100) NULL,
	[NgaySinh] [date] NULL,
	[SoDienThoai1] [char](15) NULL,
	[SoDienThoai2] [char](15) NULL,
	[DiaChi] [nvarchar](150) NULL,
	[ChucVu] [nvarchar](100) NULL,
	[AnhDaiDien] [char](100) NULL,
	[GhiChu] [nvarchar](100) NULL,
 CONSTRAINT [PK_tNhanVien] PRIMARY KEY CLUSTERED 
(
	[MaNhanVien] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/*Khách hàng*/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[tKhachHang](
	[MaKhanhHang] [char](25) NOT NULL,
	[username] [char](100) NULL,
	[TenKhachHang] [nvarchar](100) NULL,
	[NgaySinh] [date] NULL,
	[SoDienThoai] [char](15) NULL,
	[DiaChi] [nvarchar](150) NULL,
	[LoaiKhachHang] [tinyint] NULL,
	[AnhDaiDien] [char](100) NULL,
	[GhiChu] [nvarchar](100) NULL,
 CONSTRAINT [PK_tKhachHang] PRIMARY KEY CLUSTERED 
(
	[MaKhanhHang] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/*Người dùng*/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[tUser](
	[username] [nvarchar](100) NOT NULL,
	[password] [char](256) NOT NULL,
	[LoaiUser] [tinyint] NULL,
 CONSTRAINT [PK_tUser] PRIMARY KEY CLUSTERED 
(
	[username] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

/*Thêm dữ liệu [dbo].[tAnhLaptop]*/
INSERT [dbo].[tAnhLaptop] ([MaLT], [TenFileAnh], [ViTri]) VALUES ('MLTAC1', 'acer1.jpg', NULL)
GO
INSERT [dbo].[tAnhLaptop] ([MaLT], [TenFileAnh], [ViTri]) VALUES ('MLTAC2', 'acer2.jpg', NULL)
GO
INSERT [dbo].[tAnhLaptop] ([MaLT], [TenFileAnh], [ViTri]) VALUES ('MLTA1', 'asus1.jpg', NULL)
GO
INSERT [dbo].[tAnhLaptop] ([MaLT], [TenFileAnh], [ViTri]) VALUES ('MLTA2', 'asus2.jpg', NULL)
GO
INSERT [dbo].[tAnhLaptop] ([MaLT], [TenFileAnh], [ViTri]) VALUES ('MLTA3', 'asus3.jpg', NULL)
GO
INSERT [dbo].[tAnhLaptop] ([MaLT], [TenFileAnh], [ViTri]) VALUES ('MLTA4', 'asus4.jpg', NULL)
GO
INSERT [dbo].[tAnhLaptop] ([MaLT], [TenFileAnh], [ViTri]) VALUES ('MLTD1', 'dell1.jpg', NULL)
GO
INSERT [dbo].[tAnhLaptop] ([MaLT], [TenFileAnh], [ViTri]) VALUES ('MLTD2', 'dell2.jpg', NULL)
GO
INSERT [dbo].[tAnhLaptop] ([MaLT], [TenFileAnh], [ViTri]) VALUES ('MLTD3', 'dell3.jpg', NULL)
GO
INSERT [dbo].[tAnhLaptop] ([MaLT], [TenFileAnh], [ViTri]) VALUES ('MLTD4', 'dell4.jpg', NULL)
GO
INSERT [dbo].[tAnhLaptop] ([MaLT], [TenFileAnh], [ViTri]) VALUES ('MLTD5', 'dell5.jpg', NULL)
GO
INSERT [dbo].[tAnhLaptop] ([MaLT], [TenFileAnh], [ViTri]) VALUES ('MLTD6', 'dell6.jpg', NULL)
GO
INSERT [dbo].[tAnhLaptop] ([MaLT], [TenFileAnh], [ViTri]) VALUES ('MLTH1', 'hp1.jpg', NULL)
GO
INSERT [dbo].[tAnhLaptop] ([MaLT], [TenFileAnh], [ViTri]) VALUES ('MLTH2', 'hp2.jpg', NULL)
GO
INSERT [dbo].[tAnhLaptop] ([MaLT], [TenFileAnh], [ViTri]) VALUES ('MLTH3', 'hp3.jpg', NULL)
GO
INSERT [dbo].[tAnhLaptop] ([MaLT], [TenFileAnh], [ViTri]) VALUES ('MLTL1', 'lenovo1.jpg', NULL)
GO
INSERT [dbo].[tAnhLaptop] ([MaLT], [TenFileAnh], [ViTri]) VALUES ('MLTL2', 'lenovo2.jpg', NULL)
GO
INSERT [dbo].[tAnhLaptop] ([MaLT], [TenFileAnh], [ViTri]) VALUES ('MLTM1', 'mac1.jpg', NULL)
GO
INSERT [dbo].[tAnhLaptop] ([MaLT], [TenFileAnh], [ViTri]) VALUES ('MLTM2', 'mac2.jpg', NULL)
GO
INSERT [dbo].[tAnhLaptop] ([MaLT], [TenFileAnh], [ViTri]) VALUES ('MLTM3', 'mac3.jpg', NULL)
GO
INSERT [dbo].[tAnhLaptop] ([MaLT], [TenFileAnh], [ViTri]) VALUES ('MLTMS1', 'msi1.jpg', NULL)
GO

/*Thêm dữ liệu [dbo].[tHangSX]*/
INSERT [dbo].[tHangSX] ([MaHangSX], [HangSX]) VALUES ('MHSX0', 'Cừa hàng cung cấp')
GO
INSERT [dbo].[tHangSX] ([MaHangSX], [HangSX]) VALUES ('MHSX1', 'Apple')
GO
INSERT [dbo].[tHangSX] ([MaHangSX], [HangSX]) VALUES ('MHSX2', 'Acer')
GO
INSERT [dbo].[tHangSX] ([MaHangSX], [HangSX]) VALUES ('MHSX3', 'Asus')
GO
INSERT [dbo].[tHangSX] ([MaHangSX], [HangSX]) VALUES ('MHSX4', 'Dell')
GO
INSERT [dbo].[tHangSX] ([MaHangSX], [HangSX]) VALUES ('MHSX5', 'HP')
GO
INSERT [dbo].[tHangSX] ([MaHangSX], [HangSX]) VALUES ('MHSX6', 'Lenovo')
GO
INSERT [dbo].[tHangSX] ([MaHangSX], [HangSX]) VALUES ('MHSX7', 'MSI')
GO
INSERT [dbo].[tHangSX] ([MaHangSX], [HangSX]) VALUES ('MHSX8', 'Logitech')
GO
INSERT [dbo].[tHangSX] ([MaHangSX], [HangSX]) VALUES ('MHSX9', 'Hyper')
GO
INSERT [dbo].[tHangSX] ([MaHangSX], [HangSX]) VALUES ('MHSX10', 'Orico')
GO
INSERT [dbo].[tHangSX] ([MaHangSX], [HangSX]) VALUES ('MHSX11', 'HyperWork')
GO
INSERT [dbo].[tHangSX] ([MaHangSX], [HangSX]) VALUES ('MHSX12', 'E-DRA')
GO

/*Thêm dữ liệu [dbo].[tDanhMuc]*/
INSERT [dbo].[tDanhMuc] ([Madanhmuc], [Tendanhmuc]) VALUES ('MDM1', N'Laptop')
GO
INSERT [dbo].[tDanhMuc] ([Madanhmuc], [Tendanhmuc]) VALUES ('MDM2', N'Phụ kiện')
GO
INSERT [dbo].[tDanhMuc] ([Madanhmuc], [Tendanhmuc]) VALUES ('MDM3', N'Dụng cụ vệ sinh máy')
GO


/*Thêm dữ liệu [dbo].[tSPLaptop]*/
INSERT [dbo].[tSPLaptop] ([MaLT], [TenLT], [MaHangSX], [Madanhmuc], [Giaban], [ThoiGianBaoHanh], [GioiThieuSP], [MaLoai], [AnhDaiDien]) VALUES ('MLTAC1', N'ACER NITRO I5 11300H', 'MHSX2', 'MDM1', '13800000', '06', N'16G/SSD 512G/GTX 1650 4G/15.6 FHD 144HZ', 'ML1', 'acer1.jpg')
GO
INSERT [dbo].[tSPLaptop] ([MaLT], [TenLT], [MaHangSX], [Madanhmuc], [Giaban], [ThoiGianBaoHanh], [GioiThieuSP], [MaLoai], [AnhDaiDien]) VALUES ('MLTAC2', N'ACER NITRO 5 I5 12500H', 'MHSX2', 'MDM1', '13800000', '06', N'32G/512G/RTX 3050 4G/15.6 144HZ/NEW 99%', 'ML1', 'acer2.jpg')
GO
INSERT [dbo].[tSPLaptop] ([MaLT], [TenLT], [MaHangSX], [Madanhmuc], [Giaban], [ThoiGianBaoHanh], [GioiThieuSP], [MaLoai], [AnhDaiDien]) VALUES ('MLTA1', N'ASUS FX506 I5 10300H', 'MHSX3', 'MDM1', '12500000', '06', N'16G/512G/GTX1650 4G/15.6 144HZ', 'ML1', 'asus1.jpg')
GO
INSERT [dbo].[tSPLaptop] ([MaLT], [TenLT], [MaHangSX], [Madanhmuc], [Giaban], [ThoiGianBaoHanh], [GioiThieuSP], [MaLoai], [AnhDaiDien]) VALUES ('MLTA2', N'ASUS X415 I5 1135G7', 'MHSX3', 'MDM1', '8200000', '06', N'8G/512G/14FHD', 'ML1', 'asus2.jpg')
GO
INSERT [dbo].[tSPLaptop] ([MaLT], [TenLT], [MaHangSX], [Madanhmuc], [Giaban], [ThoiGianBaoHanh], [GioiThieuSP], [MaLoai], [AnhDaiDien]) VALUES ('MLTA3', N'ASUS FX706 I5 11400H', 'MHSX3', 'MDM1', '16300000', '06', N'8G/512G/RTX 3050 4G/17.3 FHD', 'ML1', 'asus3.jpg')
GO
INSERT [dbo].[tSPLaptop] ([MaLT], [TenLT], [MaHangSX], [Madanhmuc], [Giaban], [ThoiGianBaoHanh], [GioiThieuSP], [MaLoai], [AnhDaiDien]) VALUES ('MLTA4', N'ASUS X1504ZA I5 1235U', 'MHSX3', 'MDM1', '17490000', '24', N'16G/SSD 1T/15.6 FHD/NEW FULLBOX', 'ML1', 'asus4.jpg')
GO
INSERT [dbo].[tSPLaptop] ([MaLT], [TenLT], [MaHangSX], [Madanhmuc], [Giaban], [ThoiGianBaoHanh], [GioiThieuSP], [MaLoai], [AnhDaiDien]) VALUES ('MLTD1', N'DELL 5400 I7 8665U', 'MHSX4', 'MDM1', '8800000', '06', N'16G/SSD 256G/14.0 FHD', 'ML1', 'dell1.jpg')
GO
INSERT [dbo].[tSPLaptop] ([MaLT], [TenLT], [MaHangSX], [Madanhmuc], [Giaban], [ThoiGianBaoHanh], [GioiThieuSP], [MaLoai],  [AnhDaiDien]) VALUES ('MLTD2', N'DELL 7300 I7 8650U', 'MHSX4', 'MDM1', '9400000', '06', N'16G/256G/13.3 FHD/VỎ NHÔM', 'ML2', 'dell2.jpg')
GO
INSERT [dbo].[tSPLaptop] ([MaLT], [TenLT], [MaHangSX], [Madanhmuc], [Giaban], [ThoiGianBaoHanh], [GioiThieuSP], [MaLoai],  [AnhDaiDien]) VALUES ('MLTD3', N'DELL PRECSION 5520 I7 7820HQ ', 'MHSX4', 'MDM1', '12400000', '06', N'16G/SSD 256G/M1200 4G/15.6 4K CẢM ỨNG', 'ML1', 'dell3.jpg')
GO
INSERT [dbo].[tSPLaptop] ([MaLT], [TenLT], [MaHangSX], [Madanhmuc], [Giaban], [ThoiGianBaoHanh], [GioiThieuSP], [MaLoai],  [AnhDaiDien]) VALUES ('MLTD4', N'DELL 5400 I5 8365U', 'MHSX4', 'MDM1', '6900000', '12', N'16G/SSD 256G/14FHD', 'ML1', 'dell4.jpg')
GO
INSERT [dbo].[tSPLaptop] ([MaLT], [TenLT], [MaHangSX], [Madanhmuc], [Giaban], [ThoiGianBaoHanh], [GioiThieuSP], [MaLoai],  [AnhDaiDien]) VALUES ('MLTD5', N'DELL 5500 I5 8365U', 'MHSX4', 'MDM1', '9500000', '06', N'8G/256G/15.6 FHD', 'ML1', 'dell5.jpg')
GO
INSERT [dbo].[tSPLaptop] ([MaLT], [TenLT], [MaHangSX], [Madanhmuc], [Giaban], [ThoiGianBaoHanh], [GioiThieuSP], [MaLoai],  [AnhDaiDien]) VALUES ('MLTD6', N'DELL 5530 XEON E2176M', 'MHSX4', 'MDM1', '12800000', '12', N'32G/SSD 512G/P2000/15.6 4K CẢM ỨNG', 'ML1', 'dell6.jpg')
GO
INSERT [dbo].[tSPLaptop] ([MaLT], [TenLT], [MaHangSX], [Madanhmuc], [Giaban], [ThoiGianBaoHanh], [GioiThieuSP], [MaLoai],  [AnhDaiDien]) VALUES ('MLTH1', N'HP 840 G5 I7 8565U', 'MHSX5', 'MDM1', '8800000', '06', N'16G/SSD 256G/14 FHD', 'ML2', 'hp1.jpg')
GO
INSERT [dbo].[tSPLaptop] ([MaLT], [TenLT], [MaHangSX], [Madanhmuc], [Giaban], [ThoiGianBaoHanh], [GioiThieuSP], [MaLoai],  [AnhDaiDien]) VALUES ('MLTH2', N'HP 14DV I5 1235U HP 14DV I5 1235U', 'MHSX5', 'MDM1', '12300000', '12', N'8G/SSD 512G/14 FHD', 'ML2', 'hp2.jpg')
GO
INSERT [dbo].[tSPLaptop] ([MaLT], [TenLT], [MaHangSX], [Madanhmuc], [Giaban], [ThoiGianBaoHanh], [GioiThieuSP], [MaLoai],  [AnhDaiDien]) VALUES ('MLTH3', N'HP 14S I5 1135G7', 'MHSX5', 'MDM1', '9400000', '12', N'8G/512G/14 HD', 'ML2', 'hp3.jpg')
GO
INSERT [dbo].[tSPLaptop] ([MaLT], [TenLT], [MaHangSX], [Madanhmuc], [Giaban], [ThoiGianBaoHanh], [GioiThieuSP], [MaLoai],  [AnhDaiDien]) VALUES ('MLTL1', N'LENOVO GAMING 3 I5 10300H', 'MHSX6', 'MDM1', '12500000', '06', N'16G/SSD 512G/GTX1650 4G/15.6 120HZ', 'ML1', 'lenovo1.jpg')
GO
INSERT [dbo].[tSPLaptop] ([MaLT], [TenLT], [MaHangSX], [Madanhmuc], [Giaban], [ThoiGianBaoHanh], [GioiThieuSP], [MaLoai],  [AnhDaiDien]) VALUES ('MLTL2', N'LENOVO THINKPAD X280 I5 8350U', 'MHSX6', 'MDM1', '6900000', '06', N'8G/SSD 128G/12.5 FHD', 'ML2', 'lenovo2.jpg')
GO
INSERT [dbo].[tSPLaptop] ([MaLT], [TenLT], [MaHangSX], [Madanhmuc], [Giaban], [ThoiGianBaoHanh], [GioiThieuSP], [MaLoai],  [AnhDaiDien]) VALUES ('MLTM1', N'MAC AIR M1', 'MHSX1', 'MDM1', '14700000', '06', N'8G/256G/13.3 RENTINA/NEW 99%', 'ML1', 'mac1.jpg')
GO
INSERT [dbo].[tSPLaptop] ([MaLT], [TenLT], [MaHangSX], [Madanhmuc], [Giaban], [ThoiGianBaoHanh], [GioiThieuSP], [MaLoai],  [AnhDaiDien]) VALUES ('MLTM2', N'MAC AIR 2018 I5', 'MHSX1', 'MDM1', '11200000', '06', N'8G/256G/13 RENTINA', 'ML1', 'mac2.jpg')
GO
INSERT [dbo].[tSPLaptop] ([MaLT], [TenLT], [MaHangSX], [Madanhmuc], [Giaban], [ThoiGianBaoHanh], [GioiThieuSP], [MaLoai],  [AnhDaiDien]) VALUES ('MLTM3', N'MAC AIR 2017 I5', 'MHSX1', 'MDM1', '6800000', '06', N'8G/128G/13.3 INH/NEW 98%', 'ML1', 'mac3.jpg')
GO
INSERT [dbo].[tSPLaptop] ([MaLT], [TenLT], [MaHangSX], [Madanhmuc], [Giaban], [ThoiGianBaoHanh], [GioiThieuSP], [MaLoai],  [AnhDaiDien]) VALUES ('MLTMS1', N'MSI GF63 I5 8300H', 'MHSX7', 'MDM1', '10500000', '06', N'8G/SSD 128G + 1T/GTX1050 4G/15.6 FHD', 'ML1', 'msi1.jpg')
GO

/*Thêm dữ liệu: [dbo].[tChiTietLaptop]*/
INSERT [dbo].[tChiTietLaptop] ([MaChiTietLT], [MaLT], [Model], [Boxuly], [Ram], [Bonho], [Carddohoa], [MaKichThuocMH],  [Dophangiai], [Hedieuhanh], [Cannang], [MauSac], [AnhDaiDien], [DonGiaBan], [GiamGia], [SLTon]) VALUES ('MCTAC1', 'MLTAC1', 'Acer Nitro 5 AN515-56-54G5', 'Intel Core i5‑11300H', '16G', 'SSD 512G', 'INTEL UHD/GTX1650 4G', 'KTMH1', 'FHD IPS 144HZ', 'Windows 11', '1.9', N'Đen nhám', 'acer1.jpg', '13800000', NULL, '100')
GO
INSERT [dbo].[tChiTietLaptop] ([MaChiTietLT], [MaLT], [Model], [Boxuly], [Ram], [Bonho], [Carddohoa], [MaKichThuocMH],  [Dophangiai], [Hedieuhanh], [Cannang], [MauSac], [AnhDaiDien], [DonGiaBan], [GiamGia], [SLTon]) VALUES ('MCTAC2', 'MLTAC2', 'Acer Nitro 5 AN515‑58‑54XN', 'I5 12500H', '32G', 'HDD 512 TB SSD M.2 PCIe', 'Intel Iris Xe / RTX3050 4G', 'KTMH1', 'Full HD 144HZ', 'Windows 11', '2.5', N'Đen nhám', 'acer2.jpg', '13800000', NULL, '100')
GO
INSERT [dbo].[tChiTietLaptop] ([MaChiTietLT], [MaLT], [Model], [Boxuly], [Ram], [Bonho], [Carddohoa], [MaKichThuocMH],  [Dophangiai], [Hedieuhanh], [Cannang], [MauSac], [AnhDaiDien], [DonGiaBan], [GiamGia], [SLTon]) VALUES ('MCTA1', 'MLTA1', 'FX506LI', 'I5 10300H', '16G', 'SSD 512G', 'INTEL UHD/GTX1650 4G', 'KTMH1', 'FHD 144HZ', 'Windows 11', '2.2', N'Đen than', 'asus1.jpg', '12500000', NULL, '100')
GO
INSERT [dbo].[tChiTietLaptop] ([MaChiTietLT], [MaLT], [Model], [Boxuly], [Ram], [Bonho], [Carddohoa], [MaKichThuocMH],  [Dophangiai], [Hedieuhanh], [Cannang], [MauSac], [AnhDaiDien], [DonGiaBan], [GiamGia], [SLTon]) VALUES ('MCTA2', 'MLTA2', 'X415EA', 'I5 1135G7', '8G', 'HDD 512G SSD M.2 PCIe', 'Intel Iris Xe', 'KTMH2', 'FHD', 'Windows 11', '1.9', N'Bạc sáng', 'asus2.jpg', '8200000', NULL, '100')
GO
INSERT [dbo].[tChiTietLaptop] ([MaChiTietLT], [MaLT], [Model], [Boxuly], [Ram], [Bonho], [Carddohoa], [MaKichThuocMH],  [Dophangiai], [Hedieuhanh], [Cannang], [MauSac], [AnhDaiDien], [DonGiaBan], [GiamGia], [SLTon]) VALUES ('MCTA3', 'MLTA3', 'FX706HCB‑ES51', 'I5 11400H', '8G', 'SSD 512G', 'INTEL UHD/RTX3050 4G', 'KTMH3', 'FHD 144HZ', 'Windows 11', '2.4', N'Đen than', 'asus3.jpg', '16300000', NULL, '100')
GO
INSERT [dbo].[tChiTietLaptop] ([MaChiTietLT], [MaLT], [Model], [Boxuly], [Ram], [Bonho], [Carddohoa], [MaKichThuocMH],  [Dophangiai], [Hedieuhanh], [Cannang], [MauSac], [AnhDaiDien], [DonGiaBan], [GiamGia], [SLTon]) VALUES ('MCTA4', 'MLTA4', 'X1504ZA‑NJ528WS', 'I5 1235U', '16G/8G', 'HDD 1 TB SSD M.2 PCIe', 'Intel Iris Xe', 'KTMH1', 'Full HD', 'Windows 11', '1.7', N'Xanh lặng', 'asus4.jpg', '17490000', NULL, '100')
GO
INSERT [dbo].[tChiTietLaptop] ([MaChiTietLT], [MaLT], [Model], [Boxuly], [Ram], [Bonho], [Carddohoa], [MaKichThuocMH],  [Dophangiai], [Hedieuhanh], [Cannang], [MauSac], [AnhDaiDien], [DonGiaBan], [GiamGia], [SLTon]) VALUES ('MCTD1', 'MLTD1', 'Latitude 5400', 'I7 8665U', '16G', 'SSD 256G', 'INTEL UHD', 'KTMH2', 'FHD', 'Windows 11', '2', N'Đen nhám', 'dell1.jpg', '8800000', NULL, '100')
GO
INSERT [dbo].[tChiTietLaptop] ([MaChiTietLT], [MaLT], [Model], [Boxuly], [Ram], [Bonho], [Carddohoa], [MaKichThuocMH],  [Dophangiai], [Hedieuhanh], [Cannang], [MauSac], [AnhDaiDien], [DonGiaBan], [GiamGia], [SLTon]) VALUES ('MCTD2', 'MLTD2', 'Latitude 7300', 'I7 8650U', '16G', 'SSD 256G', 'INTEL UHD', 'KTMH4', 'FHD', 'Windows 11', '1.8', N'Bạc nhôm', 'dell2.jpg', '9400000', NULL, '100')
GO
INSERT [dbo].[tChiTietLaptop] ([MaChiTietLT], [MaLT], [Model], [Boxuly], [Ram], [Bonho], [Carddohoa], [MaKichThuocMH],  [Dophangiai], [Hedieuhanh], [Cannang], [MauSac], [AnhDaiDien], [DonGiaBan], [GiamGia], [SLTon]) VALUES ('MCTD3', 'MLTD3', 'Precision 5520', 'I7 7820HQ', '16G', 'SSD 256G', 'INTEL UHD /M1200 4G', 'KTMH1', '4K CẢM ỨNG', 'Windows 11', '2.1', N'Xám Titan', 'dell3.jpg', '12400000', NULL, '100')
GO
INSERT [dbo].[tChiTietLaptop] ([MaChiTietLT], [MaLT], [Model], [Boxuly], [Ram], [Bonho], [Carddohoa], [MaKichThuocMH],  [Dophangiai], [Hedieuhanh], [Cannang], [MauSac], [AnhDaiDien], [DonGiaBan], [GiamGia], [SLTon]) VALUES ('MCTD4', 'MLTD4', 'Latitude 5400', 'I5 8365U', '16G', '256G SSD M.2 PCIe', 'Intel UHD', 'KTMH2', 'Full HD', 'Windows 11', '1.8', N'Đen xám đậm', 'dell4.jpg', '6900000', NULL, '100')
GO
INSERT [dbo].[tChiTietLaptop] ([MaChiTietLT], [MaLT], [Model], [Boxuly], [Ram], [Bonho], [Carddohoa], [MaKichThuocMH],  [Dophangiai], [Hedieuhanh], [Cannang], [MauSac], [AnhDaiDien], [DonGiaBan], [GiamGia], [SLTon]) VALUES ('MCTD5', 'MLTD5', 'Latitude 5500', 'I5 8365U', '8G', 'SSD 256G', 'INTEL UHD', 'KTMH1', 'FHD', 'Windows 11', '2.1', N'Đen nhám', 'dell5.jpg', '9500000', NULL, '100')
GO
INSERT [dbo].[tChiTietLaptop] ([MaChiTietLT], [MaLT], [Model], [Boxuly], [Ram], [Bonho], [Carddohoa], [MaKichThuocMH],  [Dophangiai], [Hedieuhanh], [Cannang], [MauSac], [AnhDaiDien], [DonGiaBan], [GiamGia], [SLTon]) VALUES ('MCTD6', 'MLTD6', 'Precision 5530', 'XEON E2176M', '32G', 'SSD 512G', 'INTEL UHD /P2000 4G', 'KTMH1', '4K CẢM ỨNG', 'Windows 11', '2.1', N'Đen nhám', 'dell6.jpg', '12800000', NULL, '100')
GO
INSERT [dbo].[tChiTietLaptop] ([MaChiTietLT], [MaLT], [Model], [Boxuly], [Ram], [Bonho], [Carddohoa], [MaKichThuocMH],  [Dophangiai], [Hedieuhanh], [Cannang], [MauSac], [AnhDaiDien], [DonGiaBan], [GiamGia], [SLTon]) VALUES ('MCTH1', 'MLTH1', 'EliteBook 840 G5', 'I7 8565U', '16G', 'HDD 256G SSD M.2 PCIe', 'Intel UHD', 'KTMH2', 'Full HD ', 'Windows 11', '1.8', N'Bạc nhôm', 'hp1.jpg', '8800000', NULL, '100')
GO
INSERT [dbo].[tChiTietLaptop] ([MaChiTietLT], [MaLT], [Model], [Boxuly], [Ram], [Bonho], [Carddohoa], [MaKichThuocMH],  [Dophangiai], [Hedieuhanh], [Cannang], [MauSac], [AnhDaiDien], [DonGiaBan], [GiamGia], [SLTon]) VALUES ('MCTH2', 'MLTH2', 'Pavilion 14-dv', 'I5 1235U', '8G', 'HDD 512G SSD M.2 PCIe', 'Intel Iris Xe', 'KTMH2', 'Full HD', 'Windows 11', '1.8', N'Bạc nhôm', 'hp2.jpg', '12300000', NULL, '100')
GO
INSERT [dbo].[tChiTietLaptop] ([MaChiTietLT], [MaLT], [Model], [Boxuly], [Ram], [Bonho], [Carddohoa], [MaKichThuocMH],  [Dophangiai], [Hedieuhanh], [Cannang], [MauSac], [AnhDaiDien], [DonGiaBan], [GiamGia], [SLTon]) VALUES ('MCTH3', 'MLTH3', '14s-dq2035cl', 'I5 1135G7', '8G', 'HDD 512G SSD M.2 PCIe', 'Intel Iris Xe', 'KTMH2', 'HD', 'Windows 11', '1.9', N'Bạc nhôm', 'hp3.jpg', '9400000', NULL, '100')
GO
INSERT [dbo].[tChiTietLaptop] ([MaChiTietLT], [MaLT], [Model], [Boxuly], [Ram], [Bonho], [Carddohoa], [MaKichThuocMH],  [Dophangiai], [Hedieuhanh], [Cannang], [MauSac], [AnhDaiDien], [DonGiaBan], [GiamGia], [SLTon]) VALUES ('MCTL1', 'MLTL1', 'Lenovo IdealPad Gaming 3', 'I5 10300H', '16G', 'SSD 512G', 'INTEL UHD / GTX1650 4G', 'KTMH1', 'FHD', 'Windows 11', '2.2', N'Đen xanh nhám', 'lenovo1.jpg', '12500000', NULL, '100')
GO
INSERT [dbo].[tChiTietLaptop] ([MaChiTietLT], [MaLT], [Model], [Boxuly], [Ram], [Bonho], [Carddohoa], [MaKichThuocMH],  [Dophangiai], [Hedieuhanh], [Cannang], [MauSac], [AnhDaiDien], [DonGiaBan], [GiamGia], [SLTon]) VALUES ('MCTL2', 'MLTL2', 'Lenovo thinkPad x280', 'I5 8350U', '8G', 'SSD 128G', 'INTEL HD 530', 'KTMH5', 'FHD', 'Windows 11', '1.3', N'Đen nhám', 'lenovo2.jpg', '6900000', NULL, '100')
GO
INSERT [dbo].[tChiTietLaptop] ([MaChiTietLT], [MaLT], [Model], [Boxuly], [Ram], [Bonho], [Carddohoa], [MaKichThuocMH],  [Dophangiai], [Hedieuhanh], [Cannang], [MauSac], [AnhDaiDien], [DonGiaBan], [GiamGia], [SLTon]) VALUES ('MCTM1', 'MLTM1', NULL, 'M1', '8G', 'HDD 256G', 'APPLE', 'KTMH4', 'RENTINA', 'MAC OS', '1.2', N'Vàng', 'mac1.jpg', '14700000', NULL, '100')
GO
INSERT [dbo].[tChiTietLaptop] ([MaChiTietLT], [MaLT], [Model], [Boxuly], [Ram], [Bonho], [Carddohoa], [MaKichThuocMH],  [Dophangiai], [Hedieuhanh], [Cannang], [MauSac], [AnhDaiDien], [DonGiaBan], [GiamGia], [SLTon]) VALUES ('MCTM2', 'MLTM2', NULL, '1.6GHz dual-core 8th-generation Intel Core i5', '8G', 'SSD 256G', 'INTEL UHD', 'KTMH4', 'RENTINA', 'MAC OS', '1.2', N'Vàng', 'mac2.jpg', '11200000', NULL, '100')
GO
INSERT [dbo].[tChiTietLaptop] ([MaChiTietLT], [MaLT], [Model], [Boxuly], [Ram], [Bonho], [Carddohoa], [MaKichThuocMH],  [Dophangiai], [Hedieuhanh], [Cannang], [MauSac], [AnhDaiDien], [DonGiaBan], [GiamGia], [SLTon]) VALUES ('MCTM3', 'MLTM3', NULL, 'I5', '8G', 'HDD 128G', 'Intel UHD ', 'KTMH4', 'INH', 'MAC OS', '1.5', N'Bạc', 'mac3.jpg', '6800000', NULL, '100')
GO
INSERT [dbo].[tChiTietLaptop] ([MaChiTietLT], [MaLT], [Model], [Boxuly], [Ram], [Bonho], [Carddohoa], [MaKichThuocMH],  [Dophangiai], [Hedieuhanh], [Cannang], [MauSac], [AnhDaiDien], [DonGiaBan], [GiamGia], [SLTon]) VALUES ('MCTMS1', 'MLTMS1', 'GF63 Thin 8SC‑030US', 'I5 8300H', '8G', 'SSD 128G + 1T', 'INTEL UHD/GTX1050 4G', 'KTMH1', 'FHD', 'Windows 11', '2.1', N'Đen nhám', 'msi1.jpg', '10500000', NULL, '100')
GO


/*Thêm dữ liệu: [dbo].[tKichThuocMH]*/
INSERT [dbo].[tKichThuocMH] ([MaKichThuocMH], [KichThuoc]) VALUES ('KTMH1', '15.6')
GO
INSERT [dbo].[tKichThuocMH] ([MaKichThuocMH], [KichThuoc]) VALUES ('KTMH2', '14.0')
GO
INSERT [dbo].[tKichThuocMH] ([MaKichThuocMH], [KichThuoc]) VALUES ('KTMH3', '17.3')
GO
INSERT [dbo].[tKichThuocMH] ([MaKichThuocMH], [KichThuoc]) VALUES ('KTMH4', '13.3')
GO
INSERT [dbo].[tKichThuocMH] ([MaKichThuocMH], [KichThuoc]) VALUES ('KTMH5', '12.5')
GO


/*Thêm sữ liệu [dbo].[tPhuKien]*/
INSERT [dbo].[tPhuKien] ([MaPK], [TenPK], [MaHangSX], [Madanhmuc], [GioiThieuSP], [Giaban], [MaLoai], [AnhDaiDien]) VALUES ('MPK1', N'Chuột Logitech G304 Lightspeed', 'MHSX8', 'MDM2', N'Kết nối Wireless LIGHTSPEED/Tương thích Windows, macOS, ChromeOS', '949000', 'ML6', 'chuot-1.png')
GO
INSERT [dbo].[tPhuKien] ([MaPK], [TenPK], [MaHangSX], [Madanhmuc], [GioiThieuSP], [Giaban], [MaLoai], [AnhDaiDien]) VALUES ('MPK2', N'Chuột Logitech Pebble M350S', 'MHSX8', 'MDM2', N'Kết nối Bluetooth/Tương thích đa nền tảng', '999.000', 'ML7', 'chuot_2.png')
GO
INSERT [dbo].[tPhuKien] ([MaPK], [TenPK], [MaHangSX], [Madanhmuc], [GioiThieuSP], [Giaban], [MaLoai], [AnhDaiDien]) VALUES ('MPK3', N'Chuột Logitech Signature M650 Size L', 'MHSX8', 'MDM2', N'Kết nối Bluetooth + USB Receiver/Hỗ trợ Logi Bolt, nhiều hệ điều hành', '1000000', 'ML7', 'chuot_3.png')
GO
INSERT [dbo].[tPhuKien] ([MaPK], [TenPK], [MaHangSX], [Madanhmuc], [GioiThieuSP], [Giaban], [MaLoai], [AnhDaiDien]) VALUES ('MPK4', N'Chuột Hyperwork Silentium Mini', 'MHSX11', 'MDM2', N'Kết nối Bluetooth 5.1 + Wireless 2.4GHz/Nhỏ gọn, đa chế độ kết nối', '890000', 'ML7', 'chuot_4.png')
GO
INSERT [dbo].[tPhuKien] ([MaPK], [TenPK], [MaHangSX], [Madanhmuc], [GioiThieuSP], [Giaban], [MaLoai], [AnhDaiDien]) VALUES ('MPK5', N'Giá đỡ Laptop Hyper Stand Folding Alunium HTU6', 'MHSX9', 'MDM2', N'Nhôm cao cấp, gọn nhẹ, điều chỉnh 5 mức góc', '780000', 'ML8', 'giado_1.png')
GO
INSERT [dbo].[tPhuKien] ([MaPK], [TenPK], [MaHangSX], [Madanhmuc], [GioiThieuSP], [Giaban], [MaLoai], [AnhDaiDien]) VALUES ('MPK6', N'Kệ màn hình Orico XT-01H-WH-BP', 'MHSX10', 'MDM2', N'Chất liệu ABS', '320000', 'ML9', 'ke1.png')
GO
INSERT [dbo].[tPhuKien] ([MaPK], [TenPK], [MaHangSX], [Madanhmuc], [GioiThieuSP], [Giaban], [MaLoai], [AnhDaiDien]) VALUES ('MPK7', N'Kệ màn hình Orico HSQ-02H-GY-BP', 'MHSX10', 'MDM2', N'Kết nối USB 3.0 x4/Tốc độ 5Gbps, sạc nhanh, vật liệu nhôm + ABS + PC', '99000000', 'ML8', 'ke2.png')
GO
INSERT [dbo].[tPhuKien] ([MaPK], [TenPK], [MaHangSX], [Madanhmuc], [GioiThieuSP], [Giaban], [MaLoai], [AnhDaiDien]) VALUES ('MPK8', N'Bàn phím MSI Force GK100 RGB', 'MHSX7', 'MDM2', N'Kết nối USB 2.0/LED RGB, full-size, 108 phím', '190000', 'ML3', 'phim_1.png')
GO
INSERT [dbo].[tPhuKien] ([MaPK], [TenPK], [MaHangSX], [Madanhmuc], [GioiThieuSP], [Giaban], [MaLoai], [AnhDaiDien]) VALUES ('MPK9', N'Bàn phím Apple Magic Keyboard 2 kèm phím số', 'MHSX1', 'MDM2', N'Kết nối Bluetooth hoặc Lightning/Mỏng, đẹp, dùng cho macOS', '300000', 'ML4', 'phim_2.png')
GO
INSERT [dbo].[tPhuKien] ([MaPK], [TenPK], [MaHangSX], [Madanhmuc], [GioiThieuSP], [Giaban], [MaLoai], [AnhDaiDien]) VALUES ('MPK10', N'Bàn phím cơ E-DRA EK368L Alpha', 'MHSX12', 'MDM2', N'Kết nối Wireless 2.4G + Bluetooth 5.0/Mini-size, không LED', '399000000', 'ML5', 'phim_3.png')
GO
INSERT [dbo].[tPhuKien] ([MaPK], [TenPK], [MaHangSX], [Madanhmuc], [GioiThieuSP], [Giaban], [MaLoai], [AnhDaiDien]) VALUES ('MPK11', N'Bộ vệ sinh Laptop 6 món', 'MHSX0', 'MDM3', N'Làm sạch + khử trùng màn hình LCD', '90000', 'ML10', 'vesinh_1.png')
GO
INSERT [dbo].[tPhuKien] ([MaPK], [TenPK], [MaHangSX], [Madanhmuc], [GioiThieuSP], [Giaban], [MaLoai], [AnhDaiDien]) VALUES ('MPK12', N'Bộ vệ sinh Laptop 10 món', 'MHSX0', 'MDM3', N'Làm sạch + khử trùng màn hình LCD', '911000', 'ML10', 'vesinh_2.png')
GO


/*thêm dư liệu cho: [dbo].[tChiTietHDB]*/
INSERT [dbo].[tChiTietHDB] ([MaHoaDon], [MaChiTietLT], [SoLuongBan], [DonGiaBan], [GiamGiaHD], [GhiChu]) VALUES ('1', 'MCTA1', '1', '12500000', NULL, NULL)
GO
INSERT [dbo].[tChiTietHDB] ([MaHoaDon], [MaChiTietLT], [SoLuongBan], [DonGiaBan], [GiamGiaHD], [GhiChu]) VALUES ('2', 'MCTD1', '1', '8800000', NULL, NULL)
GO

/*Thêm dữ liệu: [dbo].[tLoaiSP]*/
INSERT [dbo].[tLoaiSP] ([MaLoai], [Loai]) VALUES ('ML1', N'Laptop Gaming')
GO
INSERT [dbo].[tLoaiSP] ([MaLoai], [Loai]) VALUES ('ML2', N'Laptop Văn phòng')
GO
INSERT [dbo].[tLoaiSP] ([MaLoai], [Loai]) VALUES ('ML3', N'Bàn phím Gaming')
GO
INSERT [dbo].[tLoaiSP] ([MaLoai], [Loai]) VALUES ('ML4', N'Bàn phím Bluetooth')
GO
INSERT [dbo].[tLoaiSP] ([MaLoai], [Loai]) VALUES ('ML5', N'Bàn phím cơ không dây')
GO
INSERT [dbo].[tLoaiSP] ([MaLoai], [Loai]) VALUES ('ML6', N'Chuột Gaming')
GO
INSERT [dbo].[tLoaiSP] ([MaLoai], [Loai]) VALUES ('ML7', N'Chuột không dây')
GO
INSERT [dbo].[tLoaiSP] ([MaLoai], [Loai]) VALUES ('ML8', N'Giá đỡ laptop')
GO
INSERT [dbo].[tLoaiSP] ([MaLoai], [Loai]) VALUES ('ML9', N'Kệ màn hình')
GO
INSERT [dbo].[tLoaiSP] ([MaLoai], [Loai]) VALUES ('ML10', N'Bộ vệ sinh')
GO


/*Thêm dữ liệu: [dbo].[tUser]*/
INSERT [dbo].[tUser] ([username], [password], [LoaiUser]) VALUES (N'admin', '123456', 0)
GO
INSERT [dbo].[tUser] ([username], [password], [LoaiUser]) VALUES (N'Ly Ly', '78910', 1)
GO

/*Ràng buộc*/
ALTER TABLE [dbo].[tAnhLaptop]  WITH CHECK ADD  CONSTRAINT [FK_tAnhLaptop_tSPLaptop] FOREIGN KEY([MaLT])
REFERENCES [dbo].[tSPLaptop] ([MaLT])
GO
ALTER TABLE [dbo].[tAnhLaptop] CHECK CONSTRAINT [FK_tAnhLaptop_tSPLaptop]
GO
ALTER TABLE [dbo].[tAnhChiTietSP]  WITH CHECK ADD  CONSTRAINT [FK_tAnhChiTietSP_tChiTietLaptop] FOREIGN KEY([MaChiTietLT])
REFERENCES [dbo].[tChiTietLaptop] ([MaChiTietLT])
GO
ALTER TABLE [dbo].[tAnhChiTietSP] CHECK CONSTRAINT [FK_tAnhChiTietSP_tChiTietLaptop]
GO
ALTER TABLE [dbo].[tChiTietHDB]  WITH CHECK ADD  CONSTRAINT [FK_tChiTietHDB_tHoaDonBan] FOREIGN KEY([MaHoaDon])
REFERENCES [dbo].[tHoaDonBan] ([MaHoaDon])
GO
ALTER TABLE [dbo].[tChiTietHDB] CHECK CONSTRAINT [FK_tChiTietHDB_tHoaDonBan]
GO
ALTER TABLE [dbo].[tChiTietHDB]  WITH CHECK ADD  CONSTRAINT [FK_tChiTietHDB_tChiTietLaptop] FOREIGN KEY([MaChiTietLT])
REFERENCES [dbo].[tChiTietLaptop] ([MaChiTietLT])
GO
ALTER TABLE [dbo].[tChiTietHDB] CHECK CONSTRAINT [FK_tChiTietHDB_tChiTietLaptop]
GO
ALTER TABLE [dbo].[tChiTietLaptop]  WITH CHECK ADD  CONSTRAINT [FK_tChiTietLaptop_tSPLaptop] FOREIGN KEY([MaLT])
REFERENCES [dbo].[tSPLaptop] ([MaLT])
GO
ALTER TABLE [dbo].[tChiTietLaptop] CHECK CONSTRAINT [FK_tChiTietLaptop_tSPLaptop]
GO
ALTER TABLE [dbo].[tChiTietLaptop]  WITH CHECK ADD  CONSTRAINT [FK_tChiTietLaptop_tKichThuocMH] FOREIGN KEY([MaKichThuocMH])
REFERENCES [dbo].[tKichThuocMH] ([MaKichThuocMH])
GO
ALTER TABLE [dbo].[tChiTietLaptop] CHECK CONSTRAINT [FK_tChiTietLaptop_tKichThuocMH]
GO
ALTER TABLE [dbo].[tSPLaptop]  WITH CHECK ADD  CONSTRAINT [FK_tSPLaptop_tHangSX] FOREIGN KEY([MaHangSX])
REFERENCES [dbo].[tHangSX] ([MaHangSX])
GO
ALTER TABLE [dbo].[tSPLaptop] CHECK CONSTRAINT [FK_tSPLaptop_tHangSX]
GO
ALTER TABLE [dbo].[tSPLaptop]  WITH CHECK ADD  CONSTRAINT [FK_tSPLaptop_tLoaiSP] FOREIGN KEY([MaLoai])
REFERENCES [dbo].[tLoaiSP] ([MaLoai])
GO
ALTER TABLE [dbo].[tSPLaptop] CHECK CONSTRAINT [FK_tSPLaptop_tLoaiSP]
GO
ALTER TABLE [dbo].[tSPLaptop]  WITH CHECK ADD  CONSTRAINT [FK_tSPLaptop_tDanhMuc] FOREIGN KEY([Madanhmuc])
REFERENCES [dbo].[tDanhMuc] ([Madanhmuc])
GO
ALTER TABLE [dbo].[tSPLaptop] CHECK CONSTRAINT [FK_tSPLaptop_tDanhMuc]
GO
ALTER TABLE [dbo].[tPhuKien]  WITH CHECK ADD  CONSTRAINT [FK_tPhuKien_tHangSX] FOREIGN KEY([MaHangSX])
REFERENCES [dbo].[tHangSX] ([MaHangSX])
GO
ALTER TABLE [dbo].[tPhuKien] CHECK CONSTRAINT [FK_tPhuKien_tHangSX]
GO
ALTER TABLE [dbo].[tPhuKien]  WITH CHECK ADD  CONSTRAINT [FK_tPhuKien_tDanhMuc] FOREIGN KEY([Madanhmuc])
REFERENCES [dbo].[tDanhMuc] ([Madanhmuc])
GO
ALTER TABLE [dbo].[tPhuKien] CHECK CONSTRAINT [FK_tPhuKien_tDanhMuc]
GO
ALTER TABLE [dbo].[tPhuKien]  WITH CHECK ADD  CONSTRAINT [FK_tPhuKien_tLoaiSP] FOREIGN KEY([MaLoai])
REFERENCES [dbo].[tLoaiSP] ([MaLoai])
GO
ALTER TABLE [dbo].[tPhuKien] CHECK CONSTRAINT [FK_tPhuKien_tLoaiSP]
GO

