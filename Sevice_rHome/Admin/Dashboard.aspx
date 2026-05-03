<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Dashboard.aspx.cs" Inherits="Sevice_rHome.Admin.Dashboard" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Hệ Thống Quản Trị - Tường Vy Home Care</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" />
    <style>
        :root { --primary: #2c3e50; --accent: #f39c12; }
        body { background-color: #f4f7f6; font-family: 'Segoe UI', sans-serif; }
        .sidebar { background: var(--primary); min-height: 100vh; color: white; position: fixed; width: 250px; padding: 20px; }
        .main-content { margin-left: 250px; padding: 30px; }
        .card-stat { border: none; border-radius: 15px; color: white; transition: 0.3s; padding: 25px; }
        .card-stat:hover { transform: translateY(-5px); box-shadow: 0 10px 20px rgba(0,0,0,0.1); }
        .nav-link { color: #bdc3c7; padding: 12px; border-radius: 8px; text-decoration: none; display: block; margin-bottom: 5px; }
        .nav-link:hover { background: rgba(255,255,255,0.1); color: var(--accent); }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="sidebar">
            <h3 class="fw-bold text-warning text-center mb-4">TƯỜNG VY TV</h3>
            <div class="text-center mb-4 border-bottom border-secondary pb-3">
                <i class="fas fa-user-shield fa-3x mb-2 text-info"></i>
                <p class="mb-0 fw-bold"><asp:Label ID="lblAdminName" runat="server"></asp:Label></p>
                <small class="text-muted">Quản trị viên</small>
            </div>
            <nav>
                <a href="Dashboard.aspx" class="nav-link active"><i class="fas fa-chart-line me-2"></i> Tổng Quan</a>
                <a href="ManageBookings.aspx" class="nav-link"><i class="fas fa-file-invoice me-2"></i> Quản Lý Đơn Hàng</a>
                <a href="ManageServices.aspx" class="nav-link"><i class="fas fa-tools me-2"></i> Quản Lý Dịch Vụ</a>
                <a href="ManageCategories.aspx" class="nav-link"><i class="fas fa-list me-2"></i> Quản Lý Danh Mục</a>
                <a href="ManageUsers.aspx" class="nav-link"><i class="fas fa-users-cog me-2"></i> Quản Lý Tài Khoản</a>
                <hr />
                <asp:LinkButton ID="btnLogout" runat="server" CssClass="nav-link text-danger" OnClick="btnLogout_Click"><i class="fas fa-sign-out-alt me-2"></i> Đăng Xuất</asp:LinkButton>
            </nav>
        </div>

        <main class="main-content">
            <h2 class="fw-bold mb-4 text-dark">Bảng Điều Khiển Tổng Quát</h2>
            
            <div class="row g-4 mb-5">
                <div class="col-md-3">
                    <div class="card card-stat bg-primary">
                        <div class="d-flex justify-content-between align-items-center">
                            <div><small>ĐƠN HÀNG</small><h2 class="fw-bold mb-0"><asp:Literal ID="litBookings" runat="server">0</asp:Literal></h2></div>
                            <i class="fas fa-shopping-cart fa-3x opacity-50"></i>
                        </div>
                        <a href="ManageBookings.aspx" class="text-white mt-3 d-block small text-decoration-none">Xem chi tiết <i class="fas fa-arrow-right ms-1"></i></a>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="card card-stat bg-success">
                        <div class="d-flex justify-content-between align-items-center">
                            <div><small>DỊCH VỤ</small><h2 class="fw-bold mb-0"><asp:Literal ID="litServices" runat="server">0</asp:Literal></h2></div>
                            <i class="fas fa-concierge-bell fa-3x opacity-50"></i>
                        </div>
                        <a href="ManageServices.aspx" class="text-white mt-3 d-block small text-decoration-none">Quản lý dịch vụ <i class="fas fa-arrow-right ms-1"></i></a>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="card card-stat bg-info">
                        <div class="d-flex justify-content-between align-items-center">
                            <div><small>NHÂN VIÊN</small><h2 class="fw-bold mb-0"><asp:Literal ID="litStaff" runat="server">0</asp:Literal></h2></div>
                            <i class="fas fa-user-tie fa-3x opacity-50"></i>
                        </div>
                        <a href="ManageUsers.aspx" class="text-white mt-3 d-block small text-decoration-none">Xem danh sách thợ <i class="fas fa-arrow-right ms-1"></i></a>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="card card-stat bg-warning">
                        <div class="d-flex justify-content-between align-items-center">
                            <div><small>DANH MỤC</small><h2 class="fw-bold mb-0"><asp:Literal ID="litCats" runat="server">0</asp:Literal></h2></div>
                            <i class="fas fa-folder fa-3x opacity-50"></i>
                        </div>
                        <a href="ManageCategories.aspx" class="text-white mt-3 d-block small text-decoration-none">Chỉnh sửa loại hình <i class="fas fa-arrow-right ms-1"></i></a>
                    </div>
                </div>
            </div>

            <div class="card card-custom p-4 border-0">
                <h5 class="fw-bold mb-3"><i class="fas fa-history me-2 text-primary"></i>Hoạt động gần đây</h5>
                <p class="text-muted">Chào mừng <strong>Tường Vy</strong> quay lại. Hệ thống đang hoạt động ổn định.</p>
            </div>
        </main>
    </form>
</body>
</html>