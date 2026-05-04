<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="EmailDogrulama.aspx.cs" Inherits="WebApplication1.EmailDogrulama" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>E-Posta Doğrulama</title>
    <style>
        body { font-family: 'Segoe UI', sans-serif; background: #f4f4f4; display: flex; align-items: center; justify-content: center; height: 100vh; margin: 0; }
        .box { background: white; padding: 30px; border-radius: 10px; box-shadow: 0 5px 15px rgba(0,0,0,0.1); text-align: center; width: 350px; }
        .txt { width: 100%; padding: 10px; margin: 15px 0; border: 1px solid #ddd; border-radius: 5px; text-align: center; font-size: 20px; letter-spacing: 5px; }
        .btn { background: #ff8c00; color: white; border: none; padding: 10px 20px; border-radius: 5px; cursor: pointer; width: 100%; font-weight: bold; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="box">
            <h2>E-Posta Doğrulama</h2>
            <p>Lütfen e-posta adresinize gelen 6 haneli kodu giriniz.</p>
            <asp:TextBox ID="TxtKod" runat="server" CssClass="txt" placeholder="000000" MaxLength="6"></asp:TextBox>
            <asp:Button ID="BtnOnayla" runat="server" Text="HESABI ONAYLA" CssClass="btn" OnClick="BtnOnayla_Click" />
        </div>
    </form>
</body>
</html>