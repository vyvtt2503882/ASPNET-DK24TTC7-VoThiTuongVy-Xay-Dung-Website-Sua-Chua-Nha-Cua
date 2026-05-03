<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="AllServices.aspx.cs" Inherits="Sevice_rHome.AllServices" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Tất Cả Dịch Vụ - Tường Vy Home Care</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" />
    <style>
        :root { --primary: #2c3e50; --accent: #f39c12; }
        body { background-color: #f4f7f6; font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; }
        
        /* Đồng bộ Navbar */
        .navbar { background-color: var(--primary); box-shadow: 0 4px 6px rgba(0,0,0,.1); }
        
        /* Đồng bộ Header giống Hero nhưng thấp hơn */
        .page-banner { 
            background: linear-gradient(rgba(0,0,0,0.7), rgba(0,0,0,0.7)), url('https://images.unsplash.com/photo-1505798577917-a65157d3320a?q=80&w=2070');
            background-size: cover; background-position: center; color: white; padding: 60px 0;
        }

        /* Đồng bộ Card Dịch vụ từ Index */
        .service-card { 
            border: none; border-radius: 12px; transition: all 0.3s ease; 
            background: #fff; box-shadow: 0 5px 15px rgba(0,0,0,0.05);
        }
        .service-card:hover { transform: translateY(-8px); box-shadow: 0 12px 24px rgba(0,0,0,0.15); }
        
        .btn-booking { background-color: var(--accent); border: none; color: white; font-weight: 600; }
        .btn-booking:hover { background-color: #e67e22; color: white; }
        
        .filter-box { background: white; border-radius: 12px; padding: 25px; position: sticky; top: 100px; }
        footer { background: var(--primary); color: #bdc3c7; padding: 40px 0 20px; margin-top: 50px; }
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
                        <li class="nav-item"><a class="nav-link px-3 active" href="AllServices.aspx">Dịch Vụ</a></li>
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
                <h1 class="display-4 fw-bold">DANH MỤC DỊCH VỤ</h1>
                <p class="lead text-light">Tìm kiếm giải pháp sửa chữa phù hợp cho ngôi nhà của bạn</p>
            </div>
        </header>

        <main class="container my-5">
            <div class="row g-4">
                <div class="col-lg-3">
                    <div class="filter-box shadow-sm">
                        <h5 class="fw-bold mb-3 border-bottom pb-2">TÌM KIẾM</h5>
                        <div class="input-group mb-4">
                            <asp:TextBox ID="txtSearch" runat="server" CssClass="form-control border-end-0" placeholder="Nhập tên..."></asp:TextBox>
                            <asp:LinkButton ID="btnSearch" runat="server" CssClass="btn btn-outline-secondary border-start-0" OnClick="btnSearch_Click">
                                <i class="fas fa-search"></i>
                            </asp:LinkButton>
                        </div>

                        <h5 class="fw-bold mb-3 border-bottom pb-2">DANH MỤC</h5>
                        <asp:CheckBoxList ID="cblCategories" runat="server" CssClass="form-check p-0" 
                            AutoPostBack="true" OnSelectedIndexChanged="Filter_Changed" RepeatLayout="UnorderedList">
                        </asp:CheckBoxList>
                    </div>
                </div>

                <div class="col-lg-9">
                    <div class="row g-4">
                        <asp:Repeater ID="rptAllServices" runat="server">
                            <ItemTemplate>
                                <div class="col-md-6">
                                    <div class="card h-100 service-card p-3">
                                        <div class="card-body">
                                            <div class="d-flex justify-content-between align-items-start mb-3">
                                                <div class="p-2 bg-light rounded text-primary">
                                                    <i class="fas fa-tools fa-lg"></i>
                                                </div>
                                                <span class="badge bg-info text-dark small"><%# Eval("CategoryName") %></span>
                                            </div>
                                            <h5 class="card-title fw-bold text-dark"><%# Eval("ServiceName") %></h5>
                                            <p class="text-muted small mb-4">Dịch vụ sửa chữa chuyên nghiệp, cam kết đúng tiến độ và chất lượng từ Tường Vy.</p>
                                            
                                            <div class="d-flex justify-content-between align-items-center border-top pt-3">
                                                <div>
                                                    <div class="text-danger fw-bold fs-5"><%# string.Format("{0:N0}", Eval("Price")) %> đ</div>
                                                    <small class="text-muted">/<%# Eval("Unit") %></small>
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

                        <asp:Panel ID="pnlNoData" runat="server" Visible="false" CssClass="text-center py-5 w-100">
                            <div class="p-5 bg-white rounded-3 shadow-sm">
                                <i class="fas fa-search fa-3x text-muted mb-3"></i>
                                <p class="fs-5 text-muted">Rất tiếc, Tường Vy chưa có dịch vụ này.</p>
                                <a href="AllServices.aspx" class="btn btn-primary">Xem lại tất cả</a>
                            </div>
                        </asp:Panel>
                    </div>
                </div>
            </div>
        </main>

        <footer class="text-center">
            <div class="container">
                <p class="mb-0">&copy; 2026 Tường Vy Home Care - Uy tín làm nên thương hiệu.</p>
            </div>
        </footer>
    </form>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>