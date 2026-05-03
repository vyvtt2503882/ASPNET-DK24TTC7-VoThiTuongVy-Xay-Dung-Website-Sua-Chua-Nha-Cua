<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Contact.aspx.cs" Inherits="Sevice_rHome.Contact" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Liên Hệ - Tường Vy Home Care</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" />
    <style>
        :root { --primary: #2c3e50; --accent: #f39c12; }
        body { background-color: #f4f7f6; font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; }
        
        .navbar { background-color: var(--primary); box-shadow: 0 4px 6px rgba(0,0,0,.1); }
        
        .page-banner { 
            background: linear-gradient(rgba(0,0,0,0.7), rgba(0,0,0,0.7)), url('https://images.unsplash.com/photo-1534536281715-e28d76689b4d?q=80&w=2070');
            background-size: cover; background-position: center; color: white; padding: 60px 0;
        }

        .contact-info-card { border: none; border-radius: 15px; background: white; transition: 0.3s; padding: 30px; }
        .contact-icon { width: 50px; height: 50px; background: #e7f1ff; color: var(--primary); display: flex; align-items: center; justify-content: center; border-radius: 10px; font-size: 1.2rem; margin-bottom: 20px; }
        
        .btn-send { background-color: var(--primary); color: white; font-weight: bold; border-radius: 8px; padding: 12px; border: none; width: 100%; transition: 0.3s; }
        .btn-send:hover { background-color: #1a252f; color: white; transform: translateY(-2px); }
        
        .map-container { border-radius: 15px; overflow: hidden; box-shadow: 0 5px 15px rgba(0,0,0,0.05); height: 100%; min-height: 400px; }
        footer { background: var(--primary); color: #bdc3c7; padding: 40px 0 20px; }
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
                        <li class="nav-item"><a class="nav-link px-3 active" href="Contact.aspx">Liên Hệ</a></li>
                        <li class="nav-item ms-lg-3">
                            <a href="Login.aspx" class="btn btn-outline-warning btn-sm px-4 rounded-pill">Đăng Nhập</a>
                        </li>
                    </ul>
                </div>
            </div>
        </nav>

        <header class="page-banner text-center">
            <div class="container">
                <h1 class="display-4 fw-bold">LIÊN HỆ VỚI CHÚNG TÔI</h1>
                <p class="lead text-light">Giải đáp mọi thắc mắc và hỗ trợ kỹ thuật 24/7</p>
            </div>
        </header>

        <main class="container my-5 py-4">
            <div class="row g-4 mb-5 text-center">
                <div class="col-md-4">
                    <div class="contact-info-card shadow-sm">
                        <div class="contact-icon mx-auto"><i class="fas fa-phone-alt"></i></div>
                        <h5 class="fw-bold">Điện thoại</h5>
                        <p class="text-muted">090x.xxx.xxx<br />028.xxxx.xxxx</p>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="contact-info-card shadow-sm border-top border-warning border-4">
                        <div class="contact-icon mx-auto" style="background: #fff4e5; color: var(--accent);"><i class="fas fa-map-marker-alt"></i></div>
                        <h5 class="fw-bold">Địa chỉ</h5>
                        <p class="text-muted">123 Đường XYZ, Phường A,<br />TP. Hồ Chí Minh</p>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="contact-info-card shadow-sm">
                        <div class="contact-icon mx-auto"><i class="fas fa-envelope"></i></div>
                        <h5 class="fw-bold">Email</h5>
                        <p class="text-muted">info@tuongvyhome.com<br />support@tuongvyhome.com</p>
                    </div>
                </div>
            </div>

            <div class="row g-4">
                <div class="col-lg-6">
                    <div class="bg-white p-4 p-md-5 rounded-4 shadow-sm">
                        <h3 class="fw-bold mb-4 text-primary">Gửi lời nhắn cho Tường Vy</h3>
                        <div class="mb-3">
                            <label class="form-label small fw-bold">Họ và tên</label>
                            <asp:TextBox ID="txtName" runat="server" CssClass="form-control" placeholder="Nguyễn Văn A"></asp:TextBox>
                        </div>
                        <div class="mb-3">
                            <label class="form-label small fw-bold">Email / Số điện thoại</label>
                            <asp:TextBox ID="txtContact" runat="server" CssClass="form-control" placeholder="Để chúng tôi phản hồi lại bạn"></asp:TextBox>
                        </div>
                        <div class="mb-3">
                            <label class="form-label small fw-bold">Tiêu đề</label>
                            <asp:TextBox ID="txtSubject" runat="server" CssClass="form-control" placeholder="Cần tư vấn sửa chữa..."></asp:TextBox>
                        </div>
                        <div class="mb-4">
                            <label class="form-label small fw-bold">Nội dung chi tiết</label>
                            <asp:TextBox ID="txtMessage" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="4" placeholder="Mô tả sự cố hoặc yêu cầu của bạn"></asp:TextBox>
                        </div>
                        <asp:Button ID="btnSend" runat="server" Text="GỬI YÊU CẦU NGAY" CssClass="btn-send shadow" OnClick="btnSend_Click" />
                    </div>
                </div>

                <div class="col-lg-6">
                    <div class="map-container">
                        <iframe 
                            src="https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d3919.4602324283437!2d106.6647413!3d10.7756587!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x0%3A0x0!2zMTDCsDQ2JzMyLjQiTiAxMDbCsDM5JzUzLjEiRQ!5e0!3m2!1svi!2s!4v1648000000000!5m2!1svi!2s" 
                            width="100%" height="100%" style="border:0;" allowfullscreen="" loading="lazy"></iframe>
                    </div>
                </div>
            </div>
        </main>

        <footer class="text-center">
            <div class="container">
                <p class="mb-0 text-white">&copy; 2026 Tường Vy Services - Tận tâm trong từng mối nối.</p>
            </div>
        </footer>
    </form>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>