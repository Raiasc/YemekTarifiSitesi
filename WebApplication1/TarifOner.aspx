<%@ Page Title="" Language="C#" MasterPageFile="~/Kullanici.Master" AutoEventWireup="true" CodeBehind="TarifOner.aspx.cs" Inherits="WebApplication1.TarifOner" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
        .form-tasiyici { background-color: #fff; padding: 30px; border-radius: 10px; box-shadow: 0 4px 15px rgba(0,0,0,0.1); width: 90%; margin: 20px auto; font-family: 'Segoe UI', sans-serif; }
        .form-baslik { text-align: center; color: #d35400; font-size: 24px; margin-bottom: 25px; font-weight: bold; text-transform: uppercase; border-bottom: 2px solid #f1f1f1; padding-bottom: 10px; }
        .form-satir { margin-bottom: 15px; }
        .form-etiket { display: block; font-weight: bold; margin-bottom: 8px; color: #555; font-size: 15px; }
        .form-input { width: 100%; padding: 10px; border: 1px solid #ccc; border-radius: 5px; font-size: 14px; box-sizing: border-box; transition: border-color 0.3s ease; font-family: 'Segoe UI', sans-serif; }
        .form-input:focus { border-color: #d35400; outline: none; box-shadow: 0 0 5px rgba(211, 84, 0, 0.2); }
        .form-fileupload { border: 1px dashed #ccc; padding: 10px; width: 100%; background-color: #f9f9f9; box-sizing: border-box; border-radius: 5px; }
        .btn-gonder { background-color: #4CAF50; color: white; padding: 12px 20px; border: none; border-radius: 5px; cursor: pointer; width: 100%; font-size: 16px; font-weight: bold; margin-top: 10px; transition: background-color 0.3s; }
        .btn-gonder:hover { background-color: #45a049; }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="form-tasiyici">
        <div class="form-baslik">Tarif Öner</div>

        <div class="form-satir">
            <span class="form-etiket">Tarif Adı:</span>
            <asp:TextBox ID="txtTarifAd" runat="server" CssClass="form-input" placeholder="Örn: Karnıyarık"></asp:TextBox>
        </div>

        <div class="form-satir">
            <span class="form-etiket">Malzemeler:</span>
            <asp:TextBox ID="txtMalzemeler" runat="server" CssClass="form-input" Height="80px" TextMode="MultiLine" placeholder="Lütfen eklediğiniz malzemelerden sonra virgül koyunuz ve Miktarlarıyla beraber yazınız (Örn: 2 adet yumurta, 100 gr un)"></asp:TextBox>
        </div>

        <div class="form-satir">
            <span class="form-etiket">Porsiyon (Kaç Kişilik?):</span>
            <asp:TextBox ID="txtPorsiyon" runat="server" CssClass="form-input" TextMode="Number" placeholder="Örn: 4"></asp:TextBox>
        </div>

        <div class="form-satir">
            <span class="form-etiket">Yapılış:</span>
            <asp:TextBox ID="txtYapilis" runat="server" CssClass="form-input" Height="100px" TextMode="MultiLine" placeholder="Yemeğin yapılışını detaylıca anlatınız..."></asp:TextBox>
        </div>

        <div class="form-satir">
            <span class="form-etiket">Yemek Tipi:</span>
            <asp:DropDownList ID="drpYemekTipi" runat="server" CssClass="form-input"></asp:DropDownList>
        </div>

        <div class="form-satir">
            <span class="form-etiket">Resim:</span>
            <asp:FileUpload ID="FileUploadResim" runat="server" CssClass="form-fileupload" />
        </div>

        <div class="form-satir">
            <span class="form-etiket">Tarif Öneren (Ad Soyad):</span>
            <asp:TextBox ID="txtTarifOneren" runat="server" CssClass="form-input"></asp:TextBox>
        </div>

        <div class="form-satir">
            <span class="form-etiket">Mail Adresi:</span>
            <asp:TextBox ID="txtMailAdresi" runat="server" CssClass="form-input" TextMode="Email"></asp:TextBox>
        </div>

        <div class="form-satir">
            <asp:Button ID="btnTarifOner" runat="server" CssClass="btn-gonder" Text="Tarifi Gönder" OnClick="btnTarifOner_Click" />
        </div>
    </div>
</asp:Content>