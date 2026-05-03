<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="Sevice_rHome.Login" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Đăng Nhập - Tường Vy Home Care</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" />
    <style>
        :root { --primary: #2c3e50; --accent: #f39c12; }
        body { 
            background: linear-gradient(135deg, #2c3e50 0%, #34495e 100%); 
            height: 100vh; display: flex; align-items: center; justify-content: center; font-family: 'Segoe UI', sans-serif;
        }
        .login-card { 
            width: 100%; max-width: 400px; padding: 40px; border-radius: 20px; 
            background: white; box-shadow: 0 15px 35px rgba(0,0,0,0.2); 
        }
        .login-logo { font-size: 2rem; font-weight: bold; color: var(--primary); text-align: center; margin-bottom: 30px; }
        .btn-login { 
            background: var(--primary); color: white; font-weight: bold; width: 100%; 
            padding: 12px; border-radius: 10px; border: none; transition: 0.3s;
        }
        .btn-login:hover { background: #1a252f; transform: translateY(-2px); }
        .back-home { display: block; text-align: center; margin-top: 20px; color: #7f8c8d; text-decoration: none; font-size: 0.9rem; }
        .back-home:hover { color: var(--accent); }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="login-card">
            <div class="login-logo">
                TƯỜNG VY <span class="text-warning">HOME</span>
                <p class="fs-6 fw-normal text-muted mt-2">Hệ thống quản lý dịch vụ</p>
            </div>

            <div class="mb-3">
                <label class="form-label small fw-bold">Email hoặc Số điện thoại</label>
                <div class="input-group">
                    <span class="input-group-text bg-light border-end-0"><i class="fas fa-user text-muted"></i></span>
                    <asp:TextBox ID="txtAccount" runat="server" CssClass="form-control border-start-0" placeholder="admin@gmail.com"></asp:TextBox>
                </div>
            </div>

            <div class="mb-4">
                <label class="form-label small fw-bold">Mật khẩu</label>
                <div class="input-group">
                    <span class="input-group-text bg-light border-end-0"><i class="fas fa-lock text-muted"></i></span>
                    <asp:TextBox ID="txtPassword" runat="server" CssClass="form-control border-start-0" TextMode="Password" placeholder="••••••••"></asp:TextBox>
                </div>
            </div>

            <asp:Button ID="btnLogin" runat="server" Text="ĐĂNG NHẬP" CssClass="btn-login" OnClick="btnLogin_Click" />

            <asp:Label ID="lblMessage" runat="server" CssClass="d-block text-danger text-center mt-3 small" Visible="false"></asp:Label>

            <hr class="my-4" />
            
            <a href="Index.aspx" class="back-home"><i class="fas fa-arrow-left me-1"></i> Quay lại trang chủ</a>
        </div>
    </form>
</body>
</html>