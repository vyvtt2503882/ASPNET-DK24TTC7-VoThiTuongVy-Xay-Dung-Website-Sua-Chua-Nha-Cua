<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ManageUsers.aspx.cs" Inherits="Sevice_rHome.Admin.ManageUsers" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Quản Lý Tài Khoản - Tường Vy TV</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" />
    <style>
        :root { --primary: #2c3e50; --accent: #f39c12; }
        body { background-color: #f4f7f6; font-family: 'Segoe UI', sans-serif; }
        .navbar { background-color: var(--primary); }
        .card-custom { border: none; border-radius: 15px; box-shadow: 0 5px 15px rgba(0,0,0,0.05); background: white; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <nav class="navbar navbar-dark p-3 shadow-sm">
            <div class="container-fluid">
                <a class="navbar-brand fw-bold" href="Dashboard.aspx"><i class="fas fa-arrow-left me-2"></i> QUẢN LÝ TÀI KHOẢN</a>
            </div>
        </nav>

        <div class="container my-5">
            <div class="card card-custom p-4">
                <h4 class="fw-bold mb-4 text-primary"><i class="fas fa-user-plus me-2"></i>Thêm Tài Khoản Mới</h4>
                
                <div class="row g-3 mb-4 bg-light p-3 rounded shadow-sm">
                    <div class="col-md-3">
                        <label class="form-label small fw-bold">Họ và Tên</label>
                        <asp:TextBox ID="txtFullName" runat="server" CssClass="form-control" placeholder="Nguyễn Văn A"></asp:TextBox>
                    </div>
                    <div class="col-md-3">
                        <label class="form-label small fw-bold">Số điện thoại</label>
                        <asp:TextBox ID="txtPhone" runat="server" CssClass="form-control" placeholder="090..."></asp:TextBox>
                    </div>
                    <div class="col-md-2">
                        <label class="form-label small fw-bold">Quyền hạn</label>
                        <asp:DropDownList ID="ddlRoles" runat="server" CssClass="form-select"></asp:DropDownList>
                    </div>
                    <div class="col-md-2">
                        <label class="form-label small fw-bold">Mật khẩu</label>
                        <asp:TextBox ID="txtPass" runat="server" CssClass="form-control" TextMode="Password" placeholder="123"></asp:TextBox>
                    </div>
                    <div class="col-md-2 d-flex align-items-end">
                        <asp:Button ID="btnAddUser" runat="server" Text="Tạo Tài Khoản" CssClass="btn btn-info text-white w-100 fw-bold" OnClick="btnAddUser_Click" />
                    </div>
                </div>

                <h4 class="fw-bold mb-4 text-primary"><i class="fas fa-users-cog me-2"></i>Danh Sách Thành Viên</h4>
                <div class="table-responsive">
                    <asp:GridView ID="gvUsers" runat="server" AutoGenerateColumns="False" 
                        CssClass="table table-hover align-middle" DataKeyNames="UserID" 
                        OnRowDeleting="gvUsers_RowDeleting" 
                        OnRowEditing="gvUsers_RowEditing" 
                        OnRowCancelingEdit="gvUsers_RowCancelingEdit" 
                        OnRowUpdating="gvUsers_RowUpdating">
                        <Columns>
                            <asp:BoundField DataField="UserID" HeaderText="ID" ReadOnly="True" />
                            <asp:TemplateField HeaderText="Họ và Tên">
                                <ItemTemplate><%# Eval("FullName") %></ItemTemplate>
                                <EditItemTemplate>
                                    <asp:TextBox ID="txtEditName" runat="server" Text='<%# Bind("FullName") %>' CssClass="form-control form-control-sm"></asp:TextBox>
                                </EditItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Số Điện Thoại">
                                <ItemTemplate><%# Eval("PhoneNumber") %></ItemTemplate>
                                <EditItemTemplate>
                                    <asp:TextBox ID="txtEditPhone" runat="server" Text='<%# Bind("PhoneNumber") %>' CssClass="form-control form-control-sm"></asp:TextBox>
                                </EditItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Quyền Hạn">
                                <ItemTemplate><%# Eval("RoleName") %></ItemTemplate>
                                <EditItemTemplate>
                                    <asp:DropDownList ID="ddlEditRole" runat="server" CssClass="form-select form-select-sm"></asp:DropDownList>
                                </EditItemTemplate>
                            </asp:TemplateField>
                            <asp:CommandField ShowEditButton="True" ShowDeleteButton="True" 
                                EditText="Sửa" DeleteText="Xóa" UpdateText="Lưu" CancelText="Hủy"
                                ControlStyle-CssClass="btn btn-sm btn-outline-secondary mx-1" />
                        </Columns>
                    </asp:GridView>
                </div>
            </div>
        </div>
    </form>
</body>
</html>