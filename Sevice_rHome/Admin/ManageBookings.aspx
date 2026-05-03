<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ManageBookings.aspx.cs" Inherits="Sevice_rHome.Admin.ManageBookings" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Quản Lý Đơn Hàng - Tường Vy TV</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" />
    <style>
        :root { --primary: #2c3e50; --accent: #f39c12; }
        body { background-color: #f4f7f6; font-family: 'Segoe UI', sans-serif; }
        .navbar { background-color: var(--primary); padding: 15px; }
        .card-main { border: none; border-radius: 15px; box-shadow: 0 5px 15px rgba(0,0,0,0.05); background: white; }
        .badge-st { padding: 6px 12px; border-radius: 50px; font-size: 11px; font-weight: bold; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <nav class="navbar navbar-dark shadow-sm">
            <div class="container-fluid">
                <a class="navbar-brand fw-bold" href="Dashboard.aspx"><i class="fas fa-arrow-left me-2"></i> QUẢN LÝ ĐƠN HÀNG</a>
                <div class="d-flex align-items-center">
                    <span class="text-white me-3">Chào, <strong>Admin Tường Vy</strong></span>
                    <asp:LinkButton ID="btnLogout" runat="server" CssClass="btn btn-outline-light btn-sm" OnClick="btnLogout_Click">Thoát</asp:LinkButton>
                </div>
            </div>
        </nav>

        <div class="container my-5">
            <div class="card card-main p-4">
                <h4 class="fw-bold mb-4 text-primary"><i class="fas fa-list-ul me-2"></i>Danh Sách Đơn Đặt Dịch Vụ</h4>
                
                <div class="table-responsive">
                    <asp:GridView ID="gvBookings" runat="server" AutoGenerateColumns="False" 
                        CssClass="table table-hover border-0 align-middle" 
                        DataKeyNames="BookingID" OnRowCommand="gvBookings_RowCommand">
                        <Columns>
                            <asp:BoundField DataField="BookingID" HeaderText="Mã Đơn" ItemStyle-Font-Bold="true" />
                            
                            <asp:TemplateField HeaderText="Khách Hàng">
                                <ItemTemplate>
                                    <div class="fw-bold"><%# Eval("CustomerName") %></div>
                                    <small class="text-muted"><%# Eval("PhoneNumber") %></small>
                                </ItemTemplate>
                            </asp:TemplateField>

                            <asp:BoundField DataField="ServiceName" HeaderText="Dịch Vụ" />
                            
                            <asp:TemplateField HeaderText="Ngày Hẹn">
                                <ItemTemplate><%# Eval("ScheduledDate", "{0:dd/MM/yyyy}") %></ItemTemplate>
                            </asp:TemplateField>

                            <asp:TemplateField HeaderText="Trạng Thái">
                                <ItemTemplate>
                                    <span class='badge-st <%# GetStatusClass(Eval("StatusName").ToString()) %>'>
                                        <%# Eval("StatusName") %>
                                    </span>
                                </ItemTemplate>
                            </asp:TemplateField>

                            <asp:TemplateField HeaderText="Giao Việc / Nhân Viên">
                                <ItemTemplate>
                                    <div class="input-group input-group-sm" runat="server" visible='<%# Eval("StatusName").ToString() == "Chờ xác nhận" %>'>
                                        <asp:DropDownList ID="ddlStaff" runat="server" CssClass="form-select"></asp:DropDownList>
                                        <asp:Button ID="btnAssign" runat="server" Text="Giao" 
                                            CommandName="Assign" CommandArgument='<%# Container.DataItemIndex %>' CssClass="btn btn-primary" />
                                    </div>
                                    <div runat="server" visible='<%# Eval("StatusName").ToString() != "Chờ xác nhận" %>'>
                                        <i class="fas fa-user-check me-1 text-success"></i> <%# Eval("EmployeeName") %>
                                    </div>
                                </ItemTemplate>
                            </asp:TemplateField>
                        </Columns>
                    </asp:GridView>
                </div>
            </div>
        </div>
    </form>
</body>
</html>