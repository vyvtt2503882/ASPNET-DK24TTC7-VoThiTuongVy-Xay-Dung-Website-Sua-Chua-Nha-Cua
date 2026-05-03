<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Booking.aspx.cs" Inherits="Sevice_rHome.Booking" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Đặt Lịch Dịch Vụ - Tường Vy Home Care</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" />
    <style>
        :root { --primary: #2c3e50; --accent: #f39c12; }
        body { background-color: #f4f7f6; font-family: 'Segoe UI', sans-serif; }
        .navbar { background-color: var(--primary); }
        .booking-container { margin-top: 50px; margin-bottom: 50px; }
        .card-order-summary { border-left: 5px solid var(--accent); }
        .btn-confirm { background-color: var(--primary); color: white; padding: 12px; font-weight: bold; width: 100%; border-radius: 8px; }
        .btn-confirm:hover { background-color: #1a252f; color: white; }
        footer { background: var(--primary); color: #bdc3c7; padding: 30px 0 15px; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <nav class="navbar navbar-expand-lg navbar-dark sticky-top">
            <div class="container">
                <a class="navbar-brand fw-bold fs-3" href="Index.aspx">TƯỜNG VY <span class="text-warning">HOME</span></a>
            </div>
        </nav>

        <div class="container booking-container">
            <div class="row g-4">
                <div class="col-lg-5">
                    <div class="card shadow-sm border-0 card-order-summary p-4">
                        <h4 class="fw-bold mb-4 text-primary">Dịch vụ đã chọn</h4>
                        <asp:Repeater ID="rptServiceSummary" runat="server">
                            <ItemTemplate>
                                <div class="d-flex justify-content-between mb-2">
                                    <span class="text-muted">Dịch vụ:</span>
                                    <span class="fw-bold text-dark"><%# Eval("ServiceName") %></span>
                                </div>
                                <div class="d-flex justify-content-between mb-2">
                                    <span class="text-muted">Danh mục:</span>
                                    <span class="badge bg-light text-dark"><%# Eval("CategoryName") %></span>
                                </div>
                                <hr />
                                <div class="d-flex justify-content-between">
                                    <span class="fs-5">Đơn giá dự kiến:</span>
                                    <span class="fs-5 fw-bold text-danger"><%# string.Format("{0:N0}", Eval("Price")) %> đ</span>
                                </div>
                            </ItemTemplate>
                        </asp:Repeater>
                        <div class="mt-4 p-3 bg-light rounded small text-muted">
                            <i class="fas fa-info-circle me-1"></i> Nhân viên sẽ gọi điện xác nhận lại giá chính xác sau khi khảo sát thực tế.
                        </div>
                    </div>
                </div>

                <div class="col-lg-7">
                    <div class="card shadow-sm border-0 p-4">
                        <h4 class="fw-bold mb-4">Thông tin đặt lịch</h4>
                        
                        <div class="mb-3">
                            <label class="form-label fw-bold">Họ và tên khách hàng</label>
                            <asp:TextBox ID="txtFullName" runat="server" CssClass="form-control" placeholder="Nhập tên của bạn"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="rfvName" runat="server" ControlToValidate="txtFullName" ForeColor="Red" Display="Dynamic" ErrorMessage="Vui lòng nhập họ tên" />
                        </div>

                        <div class="row">
                            <div class="col-md-6 mb-3">
                                <label class="form-label fw-bold">Số điện thoại</label>
                                <asp:TextBox ID="txtPhone" runat="server" CssClass="form-control" placeholder="Số điện thoại liên hệ"></asp:TextBox>
                                <asp:RequiredFieldValidator ID="rfvPhone" runat="server" ControlToValidate="txtPhone" ForeColor="Red" Display="Dynamic" ErrorMessage="Vui lòng nhập SĐT" />
                            </div>
                            <div class="col-md-6 mb-3">
                                <label class="form-label fw-bold">Ngày mong muốn qua sửa</label>
                                <asp:TextBox ID="txtDate" runat="server" CssClass="form-control" TextMode="Date"></asp:TextBox>
                                <asp:RequiredFieldValidator ID="rfvDate" runat="server" ControlToValidate="txtDate" ForeColor="Red" Display="Dynamic" ErrorMessage="Vui lòng chọn ngày" />
                            </div>
                        </div>

                        <div class="mb-3">
                            <label class="form-label fw-bold">Địa chỉ sửa chữa</label>
                            <asp:TextBox ID="txtAddress" runat="server" CssClass="form-control" placeholder="Số nhà, tên đường, quận..."></asp:TextBox>
                            <asp:RequiredFieldValidator ID="rfvAddress" runat="server" ControlToValidate="txtAddress" ForeColor="Red" Display="Dynamic" ErrorMessage="Vui lòng nhập địa chỉ" />
                        </div>

                        <div class="mb-4">
                            <label class="form-label fw-bold">Ghi chú thêm (Nếu có)</label>
                            <asp:TextBox ID="txtNote" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="3" placeholder="Ví dụ: Chỉ rảnh sau 17h, vòi nước bị gãy..."></asp:TextBox>
                        </div>

                        <asp:Button ID="btnSubmit" runat="server" Text="XÁC NHẬN ĐẶT LỊCH" CssClass="btn btn-confirm" OnClick="btnSubmit_Click" />
                    </div>
                </div>
            </div>
        </div>

        <footer class="text-center">
            <div class="container">
                <p class="mb-0 text-white">&copy; 2026 Tường Vy Home Care - Giải pháp bảo trì nhà cửa chuyên nghiệp.</p>
            </div>
        </footer>
    </form>
</body>
</html>