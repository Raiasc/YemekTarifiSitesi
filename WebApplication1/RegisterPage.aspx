<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="RegisterPage.aspx.cs" Inherits="WebApplication1.RegisterPage" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Üye Kaydı | Yemek Tarifleri</title>
    <style type="text/css">
        body { margin: 0; padding: 0; font-family: 'Segoe UI', sans-serif; background: linear-gradient(135deg, rgba(102, 51, 153, 0.5) 0%, rgba(255, 140, 0, 0.4) 100%); height: 100vh; display: flex; justify-content: center; align-items: center; background-attachment: fixed; }
        .register-container { background-color: rgba(255, 255, 255, 0.95); padding: 30px 40px; border-radius: 20px; box-shadow: 0 15px 35px rgba(0,0,0,0.2); width: 380px; text-align: center; }
        .register-container h2 { color: #4b0082; margin-bottom: 25px; text-transform: uppercase; border-bottom: 3px solid #ff8c00; display: inline-block; padding-bottom: 5px; }
        .form-group { margin-bottom: 15px; text-align: left; }
        .form-group label { display: block; color: #666; margin-bottom: 5px; font-weight: bold; font-size: 13px; }
        .form-control { width: 100%; padding: 10px 15px; border: 1px solid #ddd; border-radius: 25px; box-sizing: border-box; outline: none; transition: all 0.3s; }
        .form-control:focus { border-color: #ff8c00; box-shadow: 0 0 8px rgba(255, 140, 0, 0.2); }
        .btn-register { width: 100%; padding: 12px; background: linear-gradient(to right, #ff8c00, #ff4500); color: white; border: none; border-radius: 25px; font-size: 16px; font-weight: bold; cursor: pointer; margin-top: 15px; transition: transform 0.2s; }
        .btn-register:hover { transform: translateY(-2px); box-shadow: 0 5px 15px rgba(255, 69, 0, 0.3); }
        .footer-links { margin-top: 20px; font-size: 13px; }
        .footer-links a { color: #663399; text-decoration: none; font-weight: bold; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="register-container">
            <h2>KAYIT OL</h2>
            <div class="form-group">
                <label>İsim Soyisim</label>
                <asp:TextBox ID="TxtKullaniciAdSoyad" runat="server" CssClass="form-control"></asp:TextBox>
            </div>
            <div class="form-group">
                <label>E-Posta Adresi</label>
                <asp:TextBox ID="TxtKullaniciMail" runat="server" CssClass="form-control" placeholder="isim@mail.com" TextMode="Email"></asp:TextBox>
            </div>
            <div class="form-group">
                <label>Şifre</label>
                <asp:TextBox ID="TxtKullaniciSifre" runat="server" CssClass="form-control" TextMode="Password" placeholder="******"></asp:TextBox>
            </div>
            <div class="form-group">
                <label>Şifre Tekrar</label>
                <asp:TextBox ID="TxtSifreTekrar" runat="server" CssClass="form-control" TextMode="Password" placeholder="******"></asp:TextBox>
            </div>
            <asp:Button ID="BtnKayit" runat="server" Text="KAYIT OL" CssClass="btn-register" OnClick="BtnRegister_Click" />
            <div class="footer-links">
                Zaten üye misin? <a href="LoginPage.aspx">Giriş Yap</a>
            </div>
        </div>
    </form>
</body>
</html>