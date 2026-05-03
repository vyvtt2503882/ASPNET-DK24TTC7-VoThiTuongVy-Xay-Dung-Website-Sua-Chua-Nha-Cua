<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="About.aspx.cs" Inherits="Sevice_rHome.About" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Giới Thiệu - Tường Vy Home Care</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" />
    <style>
        :root { --primary: #2c3e50; --accent: #f39c12; }
        body { background-color: #f4f7f6; font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; }
        
        .navbar { background-color: var(--primary); box-shadow: 0 4px 6px rgba(0,0,0,.1); }
        
        .page-banner { 
            background: linear-gradient(rgba(0,0,0,0.7), rgba(0,0,0,0.7)), url('https://images.unsplash.com/photo-1581094794329-c8112a89af12?q=80&w=2070');
            background-size: cover; background-position: center; color: white; padding: 80px 0;
        }

        .about-card { border: none; border-radius: 15px; background: white; transition: 0.3s; }
        .icon-box { width: 70px; height: 70px; background: #fff4e5; color: var(--accent); display: flex; align-items: center; justify-content: center; border-radius: 50%; margin: 0 auto 20px; font-size: 1.5rem; }
        
        .stats-section { background: var(--primary); color: white; padding: 60px 0; }
        .mission-text { border-left: 5px solid var(--accent); padding-left: 20px; font-style: italic; }
        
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
                        <li class="nav-item"><a class="nav-link px-3 active" href="About.aspx">Giới Thiệu</a></li>
                        <li class="nav-item"><a class="nav-link px-3" href="Contact.aspx">Liên Hệ</a></li>
                        <li class="nav-item ms-lg-3">
                            <a href="Login.aspx" class="btn btn-outline-warning btn-sm px-4 rounded-pill">Đăng Nhập</a>
                        </li>
                    </ul>
                </div>
            </div>
        </nav>

        <header class="page-banner text-center">
            <div class="container">
                <h1 class="display-4 fw-bold">VỀ TƯỜNG VY HOME CARE</h1>
                <p class="lead text-light">Hành trình kiến tạo không gian sống tiện nghi và an toàn</p>
            </div>
        </header>

        <section class="container my-5 py-5">
            <div class="row align-items-center">
                <div class="col-lg-6">
                    <h2 class="fw-bold mb-4">Câu Chuyện Của Chúng Tôi</h2>
                    <p class="text-muted fs-5">Tường Vy Home Care bắt đầu từ mong muốn đơn giản: Giúp mọi gia đình giải quyết những hư hỏng trong nhà một cách nhanh chóng, minh bạch và tận tâm nhất.</p>
                    <div class="mission-text my-4">
                        "Chúng tôi không chỉ sửa chữa nhà, chúng tôi chăm sóc tổ ấm của bạn bằng sự tử tế và tay nghề giỏi nhất."
                    </div>
                    <p class="text-muted">Với hơn 5 năm kinh nghiệm, đội ngũ của Tường Vy đã phục vụ hơn 2.000 khách hàng tại TP.HCM, khẳng định vị thế dẫn đầu trong lĩnh vực bảo trì nhà cửa.</p>
                </div>
                <div class="col-lg-6 text-center">
                    <img src="https://images.unsplash.com/photo-1621905251189-08b45d6a269e?q=80&w=2069" class="img-fluid rounded-4 shadow-lg" alt="About Tường Vy" />
                </div>
            </div>
        </section>

        <section class="bg-light py-5">
            <div class="container text-center">
                <h2 class="fw-bold mb-5">Tại Sao Nên Chọn Tường Vy?</h2>
                <div class="row g-4">
                    <div class="col-md-4">
                        <div class="about-card p-4 shadow-sm h-100">
                            <div class="icon-box"><i class="fas fa-user-shield"></i></div>
                            <h5 class="fw-bold">An Tâm Tuyệt Đối</h5>
                            <p class="text-muted small">Thợ của Tường Vy đều có lý lịch rõ ràng và được đào tạo bài bản về thái độ phục vụ.</p>
                        </div>
                    </div>
                    <div class="col-md-4">
                        <div class="about-card p-4 shadow-sm h-100">
                            <div class="icon-box"><i class="fas fa-hand-holding-usd"></i></div>
                            <h5 class="fw-bold">Giá Cả Minh Bạch</h5>
                            <p class="text-muted small">Báo giá rõ ràng trước khi làm, cam kết không phát sinh chi phí ẩn trong suốt quá trình.</p>
                        </div>
                    </div>
                    <div class="col-md-4">
                        <div class="about-card p-4 shadow-sm h-100">
                            <div class="icon-box"><i class="fas fa-clock"></i></div>
                            <h5 class="fw-bold">Hỗ Trợ 24/7</h5>
                            <p class="text-muted small">Sẵn sàng có mặt ngay khi bạn cần, kể cả các sự cố điện nước khẩn cấp vào ban đêm.</p>
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <section class="stats-section text-center">
            <div class="container">
                <div class="row g-4">
                    <div class="col-md-3">
                        <h2 class="display-4 fw-bold text-warning">50+</h2>
                        <p class="mb-0 text-uppercase small fw-bold">Kỹ thuật viên</p>
                    </div>
                    <div class="col-md-3">
                        <h2 class="display-4 fw-bold text-warning">2000+</h2>
                        <p class="mb-0 text-uppercase small fw-bold">Khách hàng tin dùng</p>
                    </div>
                    <div class="col-md-3">
                        <h2 class="display-4 fw-bold text-warning">5000+</h2>
                        <p class="mb-0 text-uppercase small fw-bold">Dự án hoàn thành</p>
                    </div>
                    <div class="col-md-3">
                        <h2 class="display-4 fw-bold text-warning">100%</h2>
                        <p class="mb-0 text-uppercase small fw-bold">Cam kết hài lòng</p>
                    </div>
                </div>
            </div>
        </section>

        <footer class="text-center">
            <div class="container">
                <p class="mb-0">&copy; 2026 Tường Vy Services. Chuyên nghiệp - Tận tâm - Uy tín.</p>
            </div>
        </footer>
    </form>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>