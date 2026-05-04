<%@ Page Title="" Language="C#" MasterPageFile="~/AdminMaster.Master" AutoEventWireup="true" CodeBehind="YemekGuncelle.aspx.cs" Inherits="WebApplication1.YemekGuncelle" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
        .form-container {
            width: 80%;
            margin: 20px auto;
            background-color: #fff;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 0 10px rgba(0,0,0,0.1);
        }
        .form-header {
            font-size: 24px;
            font-weight: bold;
            color: #333;
            margin-bottom: 20px;
            border-bottom: 2px solid #0094ff;
            padding-bottom: 10px;
        }
        .form-group {
            margin-bottom: 15px;
        }
        .form-label {
            font-weight: bold;
            display: block;
            margin-bottom: 5px;
        }
        .form-control {
            width: 100%;
            padding: 10px;
            border: 1px solid #ccc;
            border-radius: 5px;
            box-sizing: border-box;
        }
        /* Yeni: Mevcut Resim Alanı Stili */
        .current-image-container {
            margin-bottom: 15px;
            text-align: center;
            border: 1px dashed #ccc;
            padding: 10px;
            border-radius: 5px;
        }
        .current-image {
            max-width: 200px;
            max-height: 150px;
            border-radius: 5px;
            display: block;
            margin: 0 auto;
        }
        .btn-save {
            background-color: #0094ff;
            color: white;
            font-weight: bold;
            padding: 12px 20px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            width: 100%;
        }
        .btn-save:hover {
            background-color: #007acc;
        }
        .btn-back {
            display: inline-block;
            margin-top: 15px;
            text-decoration: none;
            color: #555;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <div class="form-container">
        <div class="form-header">YEMEK GÜNCELLEME</div>

        <div class="form-group">
            <asp:Label ID="Label1" runat="server" Text="Yemek Adı:" CssClass="form-label"></asp:Label>
            <asp:TextBox ID="TextBoxYemekAd" runat="server" CssClass="form-control"></asp:TextBox>
        </div>

        <div class="form-group">
            <asp:Label ID="Label2" runat="server" Text="Malzemeler:" CssClass="form-label"></asp:Label>
            <asp:TextBox ID="TextBoxMalzeme" runat="server" CssClass="form-control" TextMode="MultiLine" Height="100px"></asp:TextBox>
        </div>

        <div class="form-group">
            <asp:Label ID="Label3" runat="server" Text="Tarif:" CssClass="form-label"></asp:Label>
            <asp:TextBox ID="TextBoxTarif" runat="server" CssClass="form-control" TextMode="MultiLine" Height="150px"></asp:TextBox>
        </div>

        <div class="form-group">
            <asp:Label ID="Label4" runat="server" Text="Kategori Seçin:" CssClass="form-label"></asp:Label>
            <asp:DropDownList ID="DropDownListKategori" runat="server" CssClass="form-control"></asp:DropDownList>
        </div>
        
        <div class="form-group">
            <asp:Label ID="Label6" runat="server" Text="Mevcut Görsel:" CssClass="form-label"></asp:Label>
            <div class="current-image-container">
                <asp:Image ID="ImageMevcut" runat="server" CssClass="current-image" ImageUrl="~/resimler/placeholder.png" />
            </div>
        </div>

        <div class="form-group">
             <asp:Label ID="Label5" runat="server" Text="Yemek Görselini Değiştir:" CssClass="form-label"></asp:Label>
             <asp:FileUpload ID="FileUpload1" runat="server" CssClass="form-control" />
        </div>

        <div class="form-group">
            <asp:Button ID="Button1" runat="server" Text="GÜNCELLE" CssClass="btn-save" OnClick="Button1_Click" />
        </div>
        
        <a href="YemeklerDuzenle.aspx" class="btn-back">&lt; Listeye Geri Dön</a>

    </div>

</asp:Content>