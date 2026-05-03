<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ManageCategories.aspx.cs" Inherits="Sevice_rHome.Admin.ManageCategories" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Quản Lý Danh Mục - Tường Vy TV</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" />
    <style>
        :root { --primary: #2c3e50; --accent: #f39c12; }
        body { background-color: #f4f7f6; font-family: 'Segoe UI', sans-serif; }
        .navbar { background-color: var(--primary); }
        .card-custom { border: none; border-radius: 15px; box-shadow: 0 5px 15px rgba(0,0,0,0.05); background: white; }
        .grid-view th { background: #f8f9fa; text-transform: uppercase; font-size: 13px; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <nav class="navbar navbar-dark p-3 shadow-sm">
            <div class="container-fluid">
                <a class="navbar-brand fw-bold" href="Dashboard.aspx"><i class="fas fa-arrow-left me-2"></i> QUẢN LÝ DANH MỤC</a>
            </div>
        </nav>

        <div class="container my-5" style="max-width: 800px;">
            <div class="card card-custom p-4">
                <h4 class="fw-bold mb-4 text-primary"><i class="fas fa-folder-plus me-2"></i>Thêm Danh Mục Mới</h4>
                <div class="input-group mb-5 shadow-sm">
                    <asp:TextBox ID="txtCatName" runat="server" CssClass="form-control" placeholder="Nhập tên danh mục (VD: Sửa điện nước)"></asp:TextBox>
                    <asp:Button ID="btnAddCat" runat="server" Text="Thêm Mới" CssClass="btn btn-success px-4" OnClick="btnAddCat_Click" />
                </div>

                <h4 class="fw-bold mb-4 text-primary"><i class="fas fa-list-ol me-2"></i>Danh Sách Danh Mục</h4>
                <div class="table-responsive">
                    <asp:GridView ID="gvCategories" runat="server" AutoGenerateColumns="False" 
                        CssClass="table table-hover align-middle grid-view" DataKeyNames="CategoryID" 
                        OnRowDeleting="gvCategories_RowDeleting" 
                        OnRowEditing="gvCategories_RowEditing" 
                        OnRowCancelingEdit="gvCategories_RowCancelingEdit" 
                        OnRowUpdating="gvCategories_RowUpdating">
                        <Columns>
                            <asp:BoundField DataField="CategoryID" HeaderText="ID" ReadOnly="True" ItemStyle-Width="80px" />
                            
                            <asp:TemplateField HeaderText="Tên Danh Mục">
                                <ItemTemplate><%# Eval("CategoryName") %></ItemTemplate>
                                <EditItemTemplate>
                                    <asp:TextBox ID="txtEditCatName" runat="server" Text='<%# Bind("CategoryName") %>' CssClass="form-control form-control-sm"></asp:TextBox>
                                </EditItemTemplate>
                            </asp:TemplateField>

                            <asp:CommandField ShowEditButton="True" ShowDeleteButton="True" 
                                EditText="<i class='fas fa-edit me-1'></i>Sửa" 
                                DeleteText="<i class='fas fa-trash me-1'></i>Xóa"
                                UpdateText="Lưu" CancelText="Hủy"
                                ControlStyle-CssClass="btn btn-sm btn-outline-secondary mx-1" />
                        </Columns>
                    </asp:GridView>
                </div>
                <div class="mt-3">
                    <small class="text-danger">* Lưu ý: Không thể xóa danh mục đang có chứa dịch vụ bên trong.</small>
                </div>
            </div>
        </div>
    </form>
</body>
</html>