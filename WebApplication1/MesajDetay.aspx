<%@ Page Title="" Language="C#" MasterPageFile="~/AdminMaster.Master" AutoEventWireup="true" CodeBehind="MesajDetay.aspx.cs" Inherits="WebApplication1.MesajDetay" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        
        .detay-container {
            width: 85%;
            margin: 30px auto;
            background-color: #fff;
            padding: 30px;
            border-radius: 8px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.05); /* Hafif gölge */
            font-family: 'Segoe UI', sans-serif;
        }

        .detay-baslik {
            border-bottom: 2px solid #eee;
            padding-bottom: 10px;
            margin-bottom: 20px;
            color: #444;
            font-size: 22px;
        }

        /* Etiketler (Label) */
        .lbl-baslik {
            display: block; /* Alt satıra indirir */
            margin-bottom: 5px;
            color: #666;
            font-size: 14px;
        }

        /* Kutular (TextBox) */
        .form-control-custom {
            width: 100%;
            padding: 12px;
            border: 1px solid #ddd;
            border-radius: 4px;
            background-color: #f8f9fa; /* Pasif olduğu belli olsun diye gri ton */
            color: #333;
            box-sizing: border-box; /* Taşmayı engeller */
            font-size: 14px;
            margin-bottom: 15px; /* Alt boşluk */
        }

        /* Geri Dön Butonu */
        .btn-geri {
            display: inline-block;
            background-color: #95a5a6;
            color: white;
            padding: 10px 20px;
            text-decoration: none;
            border-radius: 4px;
            font-size: 14px;
            transition: background 0.3s;
        }
        .btn-geri:hover {
            background-color: #7f8c8d;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    
    <div class="detay-container">
        <h3 class="detay-baslik">Mesaj Detayı</h3>
        
        <asp:Label ID="Label1" runat="server" Text="Gönderen:" Font-Bold="true" CssClass="lbl-baslik"></asp:Label>
        <asp:TextBox ID="TextBoxAdSoyad" runat="server" CssClass="form-control-custom" Enabled="false"></asp:TextBox>
        
        <asp:Label ID="Label2" runat="server" Text="Konu:" Font-Bold="true" CssClass="lbl-baslik"></asp:Label>
        <asp:TextBox ID="TextBoxKonu" runat="server" CssClass="form-control-custom" Enabled="false"></asp:TextBox>
        
        <asp:Label ID="Label3" runat="server" Text="Mail:" Font-Bold="true" CssClass="lbl-baslik"></asp:Label>
        <asp:TextBox ID="TextBoxMail" runat="server" CssClass="form-control-custom" Enabled="false"></asp:TextBox>
        
        <asp:Label ID="Label4" runat="server" Text="Mesaj İçeriği:" Font-Bold="true" CssClass="lbl-baslik"></asp:Label>
        <asp:TextBox ID="TextBoxMesaj" runat="server" TextMode="MultiLine" Height="200px" CssClass="form-control-custom" Enabled="false"></asp:TextBox>
        
        <a href="Mesajlar.aspx" class="btn-geri"><i class="fas fa-arrow-left"></i> Geri Dön</a>
    </div>

</asp:Content>