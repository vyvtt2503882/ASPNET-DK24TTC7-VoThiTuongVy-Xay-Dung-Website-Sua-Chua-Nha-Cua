<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ManageServices.aspx.cs" Inherits="Sevice_rHome.Admin.ManageServices" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Quản Lý Dịch Vụ - Tường Vy TV</title>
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
                <a class="navbar-brand fw-bold" href="Dashboard.aspx"><i class="fas fa-arrow-left me-2"></i> QUẢN LÝ DỊCH VỤ</a>
            </div>
        </nav>

        <div class="container my-5">
            <div class="card card-custom p-4">
                <h4 class="fw-bold mb-4 text-primary"><i class="fas fa-plus-circle me-2"></i>Thêm Dịch Vụ Mới</h4>
                <div class="row g-3 mb-4 bg-light p-3 rounded">
                    <div class="col-md-4">
                        <label class="form-label small fw-bold">Tên dịch vụ</label>
                        <asp:TextBox ID="txtSName" runat="server" CssClass="form-control" placeholder="Ví dụ: Sửa ống nước"></asp:TextBox>
                    </div>
                    <div class="col-md-3">
                        <label class="form-label small fw-bold">Danh mục</label>
                        <asp:DropDownList ID="ddlSCats" runat="server" CssClass="form-select"></asp:DropDownList>
                    </div>
                    <div class="col-md-2">
                        <label class="form-label small fw-bold">Giá (VNĐ)</label>
                        <asp:TextBox ID="txtSPrice" runat="server" CssClass="form-control" placeholder="0"></asp:TextBox>
                    </div>
                    <div class="col-md-3 d-flex align-items-end">
                        <asp:Button ID="btnAddService" runat="server" Text="Lưu Dịch Vụ" CssClass="btn btn-success w-100" OnClick="btnAddService_Click" />
                    </div>
                </div>

                <h4 class="fw-bold mb-4 text-primary"><i class="fas fa-list me-2"></i>Danh Sách Dịch Vụ Hiện Có</h4>
                <div class="table-responsive">
                    <asp:GridView ID="gvServices" runat="server" AutoGenerateColumns="False" 
                        CssClass="table table-hover align-middle" DataKeyNames="ServiceID" 
                        OnRowDeleting="gvServices_RowDeleting" 
                        OnRowEditing="gvServices_RowEditing" 
                        OnRowCancelingEdit="gvServices_RowCancelingEdit" 
                        OnRowUpdating="gvServices_RowUpdating">
                        <Columns>
                            <asp:BoundField DataField="ServiceID" HeaderText="ID" ReadOnly="True" />
                            
                            <asp:TemplateField HeaderText="Tên Dịch Vụ">
                                <ItemTemplate><%# Eval("ServiceName") %></ItemTemplate>
                                <EditItemTemplate>
                                    <asp:TextBox ID="txtEditName" runat="server" Text='<%# Bind("ServiceName") %>' CssClass="form-control form-control-sm"></asp:TextBox>
                                </EditItemTemplate>
                            </asp:TemplateField>

                            <asp:TemplateField HeaderText="Danh Mục">
                                <ItemTemplate><%# Eval("CategoryName") %></ItemTemplate>
                                <EditItemTemplate>
                                    <asp:DropDownList ID="ddlEditCat" runat="server" CssClass="form-select form-select-sm"></asp:DropDownList>
                                </EditItemTemplate>
                            </asp:TemplateField>

                            <asp:TemplateField HeaderText="Giá">
                                <ItemTemplate><%# Eval("Price", "{0:N0}") %> đ</ItemTemplate>
                                <EditItemTemplate>
                                    <asp:TextBox ID="txtEditPrice" runat="server" Text='<%# Bind("Price") %>' CssClass="form-control form-control-sm"></asp:TextBox>
                                </EditItemTemplate>
                            </asp:TemplateField>

                            <asp:CommandField ShowEditButton="True" ShowDeleteButton="True" 
                                EditText="<i class='fas fa-edit'></i>" DeleteText="<i class='fas fa-trash'></i>"
                                UpdateText="Lưu" CancelText="Hủy"
                                ControlStyle-CssClass="btn btn-sm btn-outline-secondary mx-1" />
                        </Columns>
                    </asp:GridView>
                </div>
            </div>
        </div>
    </form>
</body>
</html>