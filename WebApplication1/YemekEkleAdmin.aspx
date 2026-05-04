<%@ Page Title="" Language="C#" MasterPageFile="~/AdminMaster.Master" AutoEventWireup="true" CodeBehind="YemekEkleAdmin.aspx.cs" Inherits="WebApplication1.YemekEkleAdmin" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
        
        body { font-family: 'Segoe UI', sans-serif; background-color: #f4f4f4; }
        .form-tasiyici { width: 80%; max-width: 700px; margin: 40px auto; background-color: #fff; padding: 30px; border-radius: 10px; box-shadow: 0 0 20px rgba(0,0,0,0.1); }
        .form-baslik { text-align: center; color: #333; margin-bottom: 30px; border-bottom: 2px solid #007bff; padding-bottom: 10px; font-size: 24px; font-weight: bold; }
        .form-satir { margin-bottom: 20px; display: flex; align-items: center; }
        .form-etiket { width: 25%; font-weight: bold; color: #555; text-align: right; margin-right: 15px; }
        .form-input { width: 70%; padding: 12px; border: 1px solid #ccc; border-radius: 5px; font-size: 14px; box-sizing: border-box; }
        .form-input:focus { border-color: #007bff; outline: none; }
        
        .buton-grubu {
            margin-left: 28%; /* Etiket boşluğu kadar it */
            width: 70%;
            display: flex;
            gap: 10px; /* İki buton arası boşluk */
        }

        .btn-kaydet {
            flex: 2; /* Geniş alan kaplasın */
            padding: 15px;
            background-color: #28a745; 
            color: white; border: none; border-radius: 5px; font-size: 16px; font-weight: bold; cursor: pointer;
        }
        .btn-kaydet:hover { background-color: #218838; }

        .btn-git {
            flex: 1; /* Daha dar olsun */
            padding: 15px;
            background-color: #17a2b8; 
            color: white; border: none; border-radius: 5px; font-size: 14px; font-weight: bold; cursor: pointer; text-align: center; text-decoration: none; display: inline-block;
        }
        .btn-git:hover { background-color: #138496; color: white; }

        .dosya-yukle { padding: 10px; background-color: #f9f9f9; }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <div class="form-tasiyici">
        
        <div class="form-baslik">YEMEK EKLEME PANELİ</div>

        <div class="form-satir">
            <asp:Label ID="Label1" runat="server" CssClass="form-etiket" Text="Yemek Adı:"></asp:Label>
            <asp:TextBox ID="TextBoxYemekAd" runat="server" CssClass="form-input"></asp:TextBox>
        </div>
        <div class="form-satir">
            <asp:Label ID="Label2" runat="server" CssClass="form-etiket" Text="Malzemeler:"></asp:Label>
            <asp:TextBox ID="TextBoxMalzeme" runat="server" CssClass="form-input" TextMode="MultiLine" Height="80px"></asp:TextBox>
        </div>
        <div class="form-satir">
            <asp:Label ID="Label3" runat="server" CssClass="form-etiket" Text="Yemek Tarifi:"></asp:Label>
            <asp:TextBox ID="TextBoxTarif" runat="server" CssClass="form-input" TextMode="MultiLine" Height="120px"></asp:TextBox>
        </div>
        <div class="form-satir">
            <asp:Label ID="Label4" runat="server" CssClass="form-etiket" Text="Kategori:"></asp:Label>
            <asp:DropDownList ID="DropDownListKategori" runat="server" CssClass="form-input"></asp:DropDownList>
        </div>
        <div class="form-satir">
             <asp:Label ID="LabelTarih" runat="server" CssClass="form-etiket" Text="Tarih:"></asp:Label>
             <asp:TextBox ID="TextBoxTarih" runat="server" CssClass="form-input" TextMode="Date"></asp:TextBox>
         </div>
        <div class="form-satir">
            <asp:Label ID="LabelPuan" runat="server" CssClass="form-etiket" Text="Puan:"></asp:Label>
            <asp:TextBox ID="TextBoxPuan" runat="server" CssClass="form-input"></asp:TextBox>
        </div>
        <div class="form-satir">
            <asp:Label ID="Label6" runat="server" CssClass="form-etiket" Text="Yemek Görseli:"></asp:Label>
            <asp:FileUpload ID="FileUpload1" runat="server" CssClass="form-input dosya-yukle" />
        </div>

        <div class="form-satir">
            <div class="buton-grubu">
                <asp:Button ID="BtnEkle" runat="server" Text="YEMEĞİ KAYDET" CssClass="btn-kaydet" OnClick="BtnEkle_Click" />
                
                <a href="YemeklerDuzenle.aspx" class="btn-git">DÜZENLEME LİSTESİNE GİT</a>
            </div>
        </div>

    </div>
</asp:Content>