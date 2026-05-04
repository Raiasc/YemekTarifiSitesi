<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="LoginPage.aspx.cs" Inherits="WebApplication1.LoginPage" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Giriş Paneli | Yemek Tarifleri</title>
    <style type="text/css">
        body {
            margin: 0;
            padding: 0;
            font-family: 'Segoe UI', sans-serif;
            /* Renklerin sonundaki 0.3 ve 0.4 değerleri şeffaflığı belirler (0 ile 1 arası) */
            background: linear-gradient(135deg, rgba(102, 51, 153, 0.4) 0%, rgba(255, 140, 0, 0.3) 100%);
            height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            background-attachment: fixed; /* Sayfa kayınca arka planın bozulmaması için */
        }

        .login-card {
            background-color: rgba(255, 255, 255, 0.98);
            width: 400px;
            border-radius: 20px;
            box-shadow: 0 20px 40px rgba(0,0,0,0.3);
            overflow: hidden;
        }

        /* Sekme Başlıkları */
        .tab-header {
            display: flex;
            background-color: #f4f4f4;
            cursor: pointer;
        }

        .tab-item {
            flex: 1;
            padding: 20px;
            text-align: center;
            font-weight: bold;
            color: #777;
            transition: all 0.3s;
            border-bottom: 3px solid transparent;
        }

            .tab-item.active {
                color: #663399;
                background-color: #fff;
                border-bottom: 3px solid #ff8c00;
            }

        /* Form İçeriği */
        .tab-content {
            padding: 40px;
            display: none; /* Başlangıçta gizli */
        }

            .tab-content.active {
                display: block; /* Sadece aktif olan görünür */
            }

        h3 {
            margin-top: 0;
            color: #333;
            text-align: center;
            margin-bottom: 25px;
        }

        .form-group {
            margin-bottom: 20px;
        }

            .form-group label {
                display: block;
                font-size: 13px;
                margin-bottom: 8px;
                color: #666;
                font-weight: 600;
            }

        .form-control {
            width: 100%;
            padding: 12px 15px;
            border: 2px solid #eee;
            border-radius: 30px;
            box-sizing: border-box;
            outline: none;
            transition: border-color 0.3s;
        }

            .form-control:focus {
                border-color: #663399;
            }

        /* Butonlar */
        .btn-submit {
            width: 100%;
            padding: 13px;
            border: none;
            border-radius: 30px;
            color: white;
            font-weight: bold;
            font-size: 15px;
            cursor: pointer;
            transition: 0.3s;
            margin-top: 10px;
        }

        .btn-admin {
            background: linear-gradient(to right, #663399, #4b0082);
        }

        .btn-user {
            background: linear-gradient(to right, #ff8c00, #ff4500);
        }

        .btn-submit:hover {
            opacity: 0.9;
            transform: scale(1.02);
        }

        .footer-link {
            text-align: center;
            margin-top: 20px;
            font-size: 13px;
        }

            .footer-link a:hover {
                color: #663399;
                text-decoration: none;
                transform: scale(1.05);
                cursor: pointer;
            }
    </style>
</head>
<body>
    <form id="form1" runat="server">
            <h1 style="text-align:center; color:black">Hoşgeldiniz</h1>

        <div class="login-card">
            <div class="tab-header">
                <div id="tabUserHead" class="tab-item active" onclick="switchTab('user')">Kullanıcı Girişi</div>
                <div id="tabAdminHead" class="tab-item " onclick="switchTab('admin')">Admin Girişi</div>
            </div>

            <div id="adminPanel" class="tab-content">
                <h3>Yönetici Paneli</h3>
                <div class="form-group">
                    <label>Admin Kullanıcı Adı</label>
                    <asp:TextBox ID="TxtAdminAd" runat="server" CssClass="form-control" placeholder="Admin ID"></asp:TextBox>
                </div>
                <div class="form-group">
                    <label>Admin Şifre</label>
                    <asp:TextBox ID="TxtAdminSifre" runat="server" CssClass="form-control" TextMode="Password" placeholder="****"></asp:TextBox>
                </div>
                <asp:Button ID="BtnAdminGiris" runat="server" Text="Yönetici Olarak Gir" CssClass="btn-submit btn-admin" OnClick="BtnAdminGiris_Click" />

            </div>

            <div id="userPanel" class="tab-content active">
                <h3>Üye Girişi</h3>
                <div class="form-group">
                    <label>E-posta Adresi</label>
                    <asp:TextBox ID="TxtUserMail" runat="server" CssClass="form-control" placeholder="Örn: isim@mail.com"></asp:TextBox>
                </div>
                <div class="form-group">
                    <label>Şifre</label>
                    <asp:TextBox ID="TxtUserSifre" runat="server" CssClass="form-control" TextMode="Password" placeholder="****"></asp:TextBox>
                </div>
                <asp:Button ID="BtnUserGiris" runat="server" Text="Kullanıcı Girişi Yap" CssClass="btn-submit btn-user" OnClick="BtnUserGiris_Click" />
                <div class="footer-link"><a href="RegisterPage.aspx">Hala üye değil misin? Kaydol</a></div>
                <div class="footer-link">
                    <asp:LinkButton ID="lnkMisafir" runat="server" OnClick="lnkMisafir_Click">Üye Olmadan Devam Et</asp:LinkButton>
                </div>
            </div>
        </div>
    </form>

    <script type="text/javascript">
        function switchTab(type) {
            // Panelleri al
            var adminPanel = document.getElementById('adminPanel');
            var userPanel = document.getElementById('userPanel');
            var adminHead = document.getElementById('tabAdminHead');
            var userHead = document.getElementById('tabUserHead');

            if (type === 'admin') {
                adminPanel.classList.add('active');
                userPanel.classList.remove('active');
                adminHead.classList.add('active');
                userHead.classList.remove('active');
            } else {
                userPanel.classList.add('active');
                adminPanel.classList.remove('active');
                userHead.classList.add('active');
                adminHead.classList.remove('active');
            }
        }
    </script>
</body>
</html>
