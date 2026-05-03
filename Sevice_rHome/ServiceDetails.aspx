<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ServiceDetails.aspx.cs" Inherits="Sevice_rHome.ServiceDetails" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Chi Tiết Dịch Vụ - Tường Vy Home Care</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" />
    <style>
        :root { --primary: #2c3e50; --accent: #f39c12; }
        body { background-color: #f4f7f6; font-family: 'Segoe UI', sans-serif; }
        .navbar { background-color: var(--primary); }
        .detail-header { background: white; padding: 40px 0; border-bottom: 1px solid #dee2e6; margin-bottom: 30px; }
        .price-box { background: #fff3cd; padding: 20px; border-radius: 10px; border-left: 5px solid var(--accent); }
        .btn-booking { background-color: var(--accent); color: white; font-weight: 600; padding: 12px 30px; }
        .btn-booking:hover { background-color: #e67e22; color: white; }
        footer { background: var(--primary); color: #bdc3c7; padding: 40px 0 20px; margin-top: 50px; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <nav class="navbar navbar-expand-lg navbar-dark sticky-top">
            <div class="container">
                <a class="navbar-brand fw-bold fs-3" href="Index.aspx">TƯỜNG VY <span class="text-warning">HOME</span></a>
                <div class="collapse navbar-collapse" id="navbarNav">
                    <ul class="navbar-nav ms-auto">
                        <li class="nav-item"><a class="nav-link" href="Index.aspx">Trang Chủ</a></li>
                        <li class="nav-item"><a class="nav-link" href="AllServices.aspx">Dịch Vụ</a></li>
                        <li class="nav-item"><a class="nav-link" href="Contact.aspx">Liên Hệ</a></li>
                    </ul>
                </div>
            </div>
        </nav>

        <asp:FormView ID="fvServiceDetail" runat="server" Width="100%">
            <ItemTemplate>
                <div class="detail-header">
                    <div class="container">
                        <nav aria-label="breadcrumb">
                            <ol class="breadcrumb">
                                <li class="breadcrumb-item"><a href="Index.aspx" class="text-decoration-none">Trang chủ</a></li>
                                <li class="breadcrumb-item active"><%# Eval("CategoryName") %></li>
                            </ol>
                        </nav>
                        <h1 class="display-4 fw-bold text-dark"><%# Eval("ServiceName") %></h1>
                    </div>
                </div>

                <div class="container">
                    <div class="row">
                        <div class="col-lg-8">
                            <div class="card border-0 shadow-sm p-4 mb-4">
                                <h3 class="fw-bold mb-4">Mô tả dịch vụ</h3>
                                <p class="fs-5 text-muted" style="line-height: 1.8;">
                                    Chào mừng bạn đến với dịch vụ của <strong>Tường Vy Home Care</strong>. 
                                    Chúng tôi cung cấp giải pháp <%# Eval("ServiceName") %> với tiêu chuẩn kỹ thuật cao, 
                                    đảm bảo an toàn và thẩm mỹ cho ngôi nhà của bạn.
                                </p>
                                <ul class="list-unstyled fs-6 text-muted mt-3">
                                    <li><i class="fas fa-check-circle text-success me-2"></i> Khảo sát miễn phí tận nơi.</li>
                                    <li><i class="fas fa-check-circle text-success me-2"></i> Báo giá minh bạch, không phát sinh.</li>
                                    <li><i class="fas fa-check-circle text-success me-2"></i> Bảo hành dịch vụ từ 6 - 12 tháng.</li>
                                </ul>
                            </div>
                        </div>

                        <div class="col-lg-4">
                            <div class="card border-0 shadow-sm p-4 sticky-top" style="top: 100px;">
                                <div class="price-box mb-4">
                                    <span class="text-muted d-block">Giá dịch vụ tham khảo:</span>
                                    <span class="display-6 fw-bold text-danger"><%# string.Format("{0:N0}", Eval("Price")) %> đ</span>
                                    <span class="text-muted">/ <%# Eval("Unit") %></span>
                                </div>
                                <div class="d-grid gap-3">
                                    <a href='Booking.aspx?id=<%# Eval("ServiceID") %>' class="btn btn-booking btn-lg rounded-pill shadow">ĐẶT LỊCH NGAY</a>
                                    <a href="tel:090xxxxxxx" class="btn btn-outline-dark btn-lg rounded-pill"><i class="fas fa-phone-alt me-2"></i>GỌI TƯ VẤN</a>
                                </div>
                                <div class="mt-4 text-center">
                                    <p class="small text-muted mb-0"><i class="fas fa-shield-alt me-1"></i> Cam kết hài lòng 100%</p>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </ItemTemplate>
        </asp:FormView>

        <footer class="text-light">
            <div class="container text-center">
                <p class="mb-0">&copy; 2026 Tường Vy Services. Uy tín tạo nên thương hiệu.</p>
            </div>
        </footer>
    </form>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>