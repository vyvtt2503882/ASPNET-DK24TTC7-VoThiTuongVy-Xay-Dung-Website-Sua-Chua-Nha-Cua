<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="MyWork.aspx.cs" Inherits="Sevice_rHome.Employee.MyWork" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Công Việc Của Tôi - Tường Vy Home Care</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" />
    <style>
        :root { --primary: #2c3e50; --accent: #f39c12; }
        body { background-color: #f4f7f6; font-family: 'Segoe UI', sans-serif; }
        .navbar { background-color: var(--primary); }
        .card-work { border: none; border-radius: 15px; box-shadow: 0 5px 15px rgba(0,0,0,0.05); transition: 0.3s; margin-bottom: 20px; }
        .status-badge { padding: 5px 12px; border-radius: 50px; font-size: 11px; font-weight: bold; }
        .bg-assigned { background: #0d6efd; color: white; }
        .bg-doing { background: #ffc107; color: #212529; }
        .bg-done { background: #198754; color: white; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <nav class="navbar navbar-dark p-3 shadow-sm">
            <div class="container-fluid">
                <a class="navbar-brand fw-bold" href="#"><i class="fas fa-tools me-2"></i> NHÂN VIÊN KỸ THUẬT</a>
                <div class="d-flex align-items-center text-white">
                    <span class="me-3">Chào, <asp:Label ID="lblStaffName" runat="server" Font-Bold="true"></asp:Label></span>
                    <asp:LinkButton ID="btnLogout" runat="server" CssClass="btn btn-outline-light btn-sm" OnClick="btnLogout_Click">Đăng xuất</asp:LinkButton>
                </div>
            </div>
        </nav>

        <div class="container my-5">
            <div class="d-flex justify-content-between align-items-center mb-4">
                <h3 class="fw-bold text-primary">Danh sách công việc được giao</h3>
                <asp:Button ID="btnRefresh" runat="server" Text="Cập nhật danh sách" CssClass="btn btn-secondary btn-sm" OnClick="btnRefresh_Click" />
            </div>

            <div class="table-responsive">
                <asp:GridView ID="gvMyJobs" runat="server" AutoGenerateColumns="False" 
                    CssClass="table table-hover align-middle card-work bg-white p-3" 
                    DataKeyNames="BookingID" OnRowCommand="gvMyJobs_RowCommand">
                    <Columns>
                        <asp:BoundField DataField="BookingID" HeaderText="Mã Số" ItemStyle-Font-Bold="true" />
                        
                        <asp:TemplateField HeaderText="Khách Hàng">
                            <ItemTemplate>
                                <div class="fw-bold"><%# Eval("CustomerName") %></div>
                                <div class="small text-muted"><i class="fas fa-phone me-1"></i><%# Eval("PhoneNumber") %></div>
                            </ItemTemplate>
                        </asp:TemplateField>

                        <asp:BoundField DataField="ServiceName" HeaderText="Dịch Vụ" />
                        
                        <asp:TemplateField HeaderText="Địa Chỉ & Ngày Hẹn">
                            <ItemTemplate>
                                <div class="small"><i class="fas fa-map-marker-alt me-1 text-danger"></i><%# Eval("AddressRepair") %></div>
                                <div class="small text-primary mt-1"><i class="fas fa-calendar-alt me-1"></i><%# Eval("ScheduledDate", "{0:dd/MM/yyyy}") %></div>
                            </ItemTemplate>
                        </asp:TemplateField>

                        <asp:TemplateField HeaderText="Trạng Thái">
                            <ItemTemplate>
                                <span class='status-badge <%# GetStatusClass(Eval("StatusName").ToString()) %>'>
                                    <%# Eval("StatusName") %>
                                </span>
                            </ItemTemplate>
                        </asp:TemplateField>

                        <asp:TemplateField HeaderText="Cập Nhật Tiến Độ">
                            <ItemTemplate>
                                <div class="btn-group btn-group-sm w-100">
                                    <asp:LinkButton ID="btnStart" runat="server" 
                                        CommandName="StartWork" CommandArgument='<%# Eval("BookingID") %>' 
                                        CssClass="btn btn-warning" 
                                        Visible='<%# Eval("StatusName").ToString() == "Đã phân công" %>'>
                                        Bắt đầu làm
                                    </asp:LinkButton>
                                    
                                    <asp:LinkButton ID="btnFinish" runat="server" 
                                        CommandName="FinishWork" CommandArgument='<%# Eval("BookingID") %>' 
                                        CssClass="btn btn-success" 
                                        Visible='<%# Eval("StatusName").ToString() == "Đang xử lý" %>'>
                                        Hoàn thành
                                    </asp:LinkButton>
                                </div>
                                <div runat="server" visible='<%# Eval("StatusName").ToString() == "Hoàn thành" %>'>
                                    <span class="text-success small fw-bold"><i class="fas fa-check-circle me-1"></i>Đã báo cáo xong</span>
                                </div>
                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                </asp:GridView>
            </div>
        </div>
    </form>
</body>
</html>