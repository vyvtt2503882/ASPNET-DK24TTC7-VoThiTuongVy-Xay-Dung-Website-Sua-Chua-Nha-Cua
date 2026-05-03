<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Index.aspx.cs" Inherits="Sevice_rHome.Index" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Tường Vy Home Care - Dịch Vụ Sửa Chữa Nhà</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" />
    <style>
        :root { --primary: #2c3e50; --accent: #f39c12; }
        body { background-color: #f4f7f6; font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; }
        .navbar { background-color: var(--primary); box-shadow: 0 4px 6px rgba(0,0,0,.1); }
        .hero-banner { 
            background: linear-gradient(rgba(0,0,0,0.7), rgba(0,0,0,0.7)), url('https://images.unsplash.com/photo-1505798577917-a65157d3320a?q=80&w=2070');
            background-size: cover; background-position: center; color: white; padding: 120px 0;
        }
        .service-card { 
            border: none; border-radius: 12px; transition: all 0.3s ease; 
            background: #fff; box-shadow: 0 5px 15px rgba(0,0,0,0.05);
        }
        .service-card:hover { transform: translateY(-8px); box-shadow: 0 12px 24px rgba(0,0,0,0.15); }
        .btn-booking { background-color: var(--accent); border: none; color: white; font-weight: 600; }
        .btn-booking:hover { background-color: #e67e22; color: white; }
        .section-title { position: relative; padding-bottom: 15px; margin-bottom: 40px; font-weight: 700; }
        .section-title::after { 
            content: ''; position: absolute; bottom: 0; left: 50%; 
            transform: translateX(-50%); width: 60px; height: 4px; background: var(--accent); 
        }
        footer { background: var(--primary); color: #bdc3c7; padding: 50px 0 20px; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <nav class="navbar navbar-expand-lg navbar-dark sticky-top">
            <div class="container">
                <a class="navbar-brand fw-bold fs-3" href="Index.aspx">TƯỜNG VY <span class="text-warning">HOME</span></a>
                <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                    <span class="navbar-toggler-icon"></span>
                </button>
                <div class="collapse navbar-collapse" id="navbarNav">
                    <ul class="navbar-nav ms-auto align-items-center">
                        <li class="nav-item"><a class="nav-link px-3" href="Index.aspx">Trang Chủ</a></li>
                        <li class="nav-item"><a class="nav-link px-3" href="AllServices.aspx">Dịch Vụ</a></li>
                        <li class="nav-item"><a class="nav-link px-3" href="About.aspx">Giới Thiệu</a></li>
                        <li class="nav-item"><a class="nav-link px-3" href="Contact.aspx">Liên Hệ</a></li>
                        <li class="nav-item ms-lg-3">
                            <a href="Login.aspx" class="btn btn-outline-warning btn-sm px-4 rounded-pill">Đăng Nhập</a>
                        </li>
                    </ul>
                </div>
            </div>
        </nav>

        <header class="hero-banner text-center">
            <div class="container">
                <h1 class="display-2 fw-bold mb-3">TƯỜNG VY HOME CARE</h1>
                <p class="fs-4 mb-5 text-light">Đội ngũ kỹ thuật chuyên nghiệp - Sửa chữa nhanh chóng - Giá cả minh bạch</p>
                <div class="d-flex justify-content-center gap-3">
                    <a href="AllServices.aspx" class="btn btn-booking btn-lg px-5 rounded-pill">XEM DỊCH VỤ</a>
                    <a href="Contact.aspx" class="btn btn-outline-light btn-lg px-5 rounded-pill">TƯ VẤN NGAY</a>
                </div>
            </div>
        </header>

        <main class="container my-5">
            <h2 class="text-center section-title">DỊCH VỤ CHUYÊN NGHIỆP</h2>
            
            <div class="row g-4">
                <asp:Repeater ID="rptServices" runat="server">
                    <ItemTemplate>
                        <div class="col-md-4 col-sm-6">
                            <div class="card h-100 service-card p-3">
                                <div class="card-body">
                                    <div class="d-flex justify-content-between align-items-start mb-3">
                                        <div class="p-3 bg-light rounded-circle">
                                            <i class="fas fa-home-cog fa-2x text-primary"></i>
                                        </div>
                                        <span class="badge bg-info text-dark"><%# Eval("CategoryName") %></span>
                                    </div>
                                    <h4 class="card-title fw-bold text-dark"><%# Eval("ServiceName") %></h4>
                                    <p class="text-muted mb-4">Giải pháp sửa chữa tối ưu, cam kết bảo hành dài hạn cho mọi khách hàng.</p>
                                    <div class="d-flex justify-content-between align-items-center border-top pt-3">
                                        <div>
                                            <span class="text-muted small">Giá từ:</span>
                                            <div class="text-danger fw-bold fs-5"><%# string.Format("{0:N0}", Eval("Price")) %> đ</div>
                                        </div>
                                        <div class="btn-group">
                                            <a href='ServiceDetails.aspx?id=<%# Eval("ServiceID") %>' class="btn btn-sm btn-outline-secondary">Chi tiết</a>
                                            <a href='Booking.aspx?id=<%# Eval("ServiceID") %>' class="btn btn-sm btn-booking px-3">Đặt lịch</a>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </ItemTemplate>
                </asp:Repeater>
            </div>
        </main>

        <footer class="text-light">
            <div class="container text-center text-md-start">
                <div class="row">
                    <div class="col-md-4 mb-4">
                        <h5 class="text-white fw-bold">TƯỜNG VY HOME CARE</h5>
                        <p>Địa chỉ: 123 Đường Số XYZ, TP.HCM</p>
                        <p>Điện thoại: 090x.xxx.xxx</p>
                    </div>
                    <div class="col-md-4 mb-4 text-center">
                        <h5 class="text-white fw-bold">LIÊN KẾT</h5>
                        <ul class="list-unstyled">
                            <li><a href="Policy.aspx" class="text-decoration-none text-muted">Chính sách bảo hành</a></li>
                            <li><a href="Pricing.aspx" class="text-decoration-none text-muted">Bảng giá dịch vụ</a></li>
                        </ul>
                    </div>
                    <div class="col-md-4 mb-4 text-md-end">
                        <h5 class="text-white fw-bold">THEO DÕI CHÚNG TÔI</h5>
                        <div class="fs-3">
                            <a href="https://facebook.com" class="text-light me-3"><i class="fab fa-facebook"></i></a>
                            <a href="https://zalo.me" class="text-light"><i class="fas fa-comment-dots"></i></a>
                        </div>
                    </div>
                </div>
                <hr class="mt-4" />
                <div class="text-center pt-2">
                    <small>&copy; 2026 Tường Vy Services. Thiết kế chuyên nghiệp cho dịch vụ sửa chữa.</small>
                </div>
            </div>
        </footer>
    </form>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>