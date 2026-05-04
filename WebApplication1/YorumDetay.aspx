<%@ Page Title="" Language="C#" MasterPageFile="~/AdminMaster.Master" AutoEventWireup="true" CodeBehind="YorumDetay.aspx.cs" Inherits="WebApplication1.YorumDetay" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        /* Form Kartı Tasarımı (Diğer sayfalarla uyumlu) */
        .form-container { width: 50%; margin: 40px auto; background: #fff; padding: 25px; border-radius: 8px; box-shadow: 0 0 10px rgba(0,0,0,0.1); }
        .form-title { font-size: 20px; font-weight: bold; color: #333; margin-bottom: 20px; border-bottom: 2px solid #ddd; padding-bottom: 10px; }
        .txt-box { width: 100%; padding: 10px; border: 1px solid #ccc; border-radius: 4px; margin-bottom: 15px; box-sizing: border-box; }
        .btn-onay { width: 100%; padding: 12px; background-color: #27ae60; color: white; border: none; font-weight: bold; cursor: pointer; border-radius: 4px; }
        .btn-onay:hover { background-color: #2ecc71; }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    
    <div class="form-container">
        <div class="form-title">YORUM DETAY & ONAY PANELİ</div>

        <strong>Ad Soyad:</strong>
        <asp:TextBox ID="txtAd" runat="server" CssClass="txt-box"></asp:TextBox>

        <strong>Mail Adresi:</strong>
        <asp:TextBox ID="txtMail" runat="server" CssClass="txt-box"></asp:TextBox>

        <strong>Yorum İçeriği:</strong>
        <asp:TextBox ID="txtIcerik" runat="server" CssClass="txt-box" TextMode="MultiLine" Height="120px"></asp:TextBox>

        <strong>Yemek:</strong>
        <asp:TextBox ID="txtYemek" runat="server" CssClass="txt-box" Enabled="false"></asp:TextBox>
        
        <asp:Button ID="btnOnayla" runat="server" Text="Yorumu Onayla / Güncelle" CssClass="btn-onay" OnClick="btnOnayla_Click" />
    </div>

</asp:Content>