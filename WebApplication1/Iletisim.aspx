<%@ Page Title="" Language="C#" MasterPageFile="~/Kullanici.Master" AutoEventWireup="true" CodeBehind="Iletisim.aspx.cs" Inherits="WebApplication1.Iletisim" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
        

        
        .iletisim-kutu {
            background-color: #fff;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.08); /* Hafif modern gölge */
            width: 90%;
            margin: 20px auto;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }

       
        .iletisim-baslik {
            font-size: 24px;
            font-weight: bold;
            color: #d35400; /* Sıcak bir turuncu tonu */
            text-align: center;
            margin-bottom: 25px;
            text-transform: uppercase;
            border-bottom: 2px solid #f1f1f1;
            padding-bottom: 10px;
        }

        /* Her satır  */
        .form-satir {
            margin-bottom: 20px;
        }

        /* Etiketler (Ad Soyad, Mail vs.) */
        .form-etiket {
            display: block;
            font-weight: 600;
            color: #555;
            margin-bottom: 8px;
            font-size: 15px;
        }

        /* Giriş Kutuları (TextBox) */
        .form-input {
            width: 100%; /* Kutuyu tam genişlik yap */
            padding: 12px;
            border: 1px solid #ddd;
            border-radius: 5px;
            font-size: 14px;
            box-sizing: border-box; /* Padding taşmasını engelle */
            transition: border-color 0.3s, box-shadow 0.3s;
            background-color: #fbfbfb;
        }

        /* Kutuya tıklayınca (Focus) */
        .form-input:focus {
            border-color: #d35400;
            background-color: #fff;
            outline: none;
            box-shadow: 0 0 5px rgba(211, 84, 0, 0.2);
        }

        /* Gönder Butonu */
        .btn-gonder {
            background-color: #333; /* Koyu Gri/Siyah */
            color: white;
            padding: 14px 20px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            width: 100%;
            font-size: 16px;
            font-weight: bold;
            text-transform: uppercase;
            letter-spacing: 1px;
            transition: background-color 0.3s;
        }

        /* Buton Hover (Üzerine gelince) */
        .btn-gonder:hover {
            background-color: #555; /* Biraz daha açık gri */
        }

    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <div class="iletisim-kutu">
        
        <div class="iletisim-baslik">Bize Ulaşın</div>

        <div class="form-satir">
            <span class="form-etiket">Ad Soyad:</span>
            <asp:TextBox ID="txtAdSoyad" runat="server" CssClass="form-input" placeholder="Adınız ve Soyadınız"></asp:TextBox>
        </div>

        <div class="form-satir">
            <span class="form-etiket">Mail Adresi:</span>
            <asp:TextBox ID="txtMail" runat="server" CssClass="form-input" TextMode="Email" placeholder="ornek@email.com"></asp:TextBox>
        </div>

        <div class="form-satir">
            <span class="form-etiket">Konu:</span>
            <asp:TextBox ID="txtKonu" runat="server" CssClass="form-input" placeholder="Mesajınızın konusu nedir?"></asp:TextBox>
        </div>

        <div class="form-satir">
            <span class="form-etiket">Mesajınız:</span>
            <asp:TextBox ID="txtMesaj" runat="server" CssClass="form-input" Height="120px" TextMode="MultiLine" placeholder="Mesajınızı buraya yazınız..."></asp:TextBox>
        </div>

        <div class="form-satir">
            <asp:Button ID="Button1" runat="server" CssClass="btn-gonder" OnClick="Button1_Click" Text="Mesajı Gönder" />
        </div>

    </div>

</asp:Content>