<%@ Page Title="" Language="C#" MasterPageFile="~/AdminMaster.Master" AutoEventWireup="true" CodeBehind="KategoriDuzenle.aspx.cs" Inherits="WebApplication1.KategoriDuzenle" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
       
        .duzenleme-alani {
            width: 95%;
            margin: 20px auto;
            font-family: 'Segoe UI', Arial, sans-serif;
        }

       
        .baslik-tablo {
            width: 100%;
            background-color: #34495e; /* Koyu modern bir gri-mavi */
            color: white;
            border-collapse: collapse;
        }

        .baslik-hucre {
            padding: 12px 15px;
            font-size: 16px;
            font-weight: bold;
            border-bottom: 3px solid #2c3e50;
        }

        /* Form Tablosu */
        .form-tablo {
            width: 100%;
            background-color: #ffffff;
            border: 1px solid #ccc;
            border-top: none; /* Başlık ile birleşik görünmesi için */
            border-collapse: collapse;
        }

        .form-tablo td {
            padding: 15px;
            border-bottom: 1px solid #f0f0f0;
        }

        .etiket-sutun {
            width: 150px;
            font-weight: bold;
            color: #333;
            text-align: right;
            background-color: #fafafa;
        }

        /* Girdi Alanları */
        .input-stil {
            width: 95%;
            padding: 8px;
            border: 1px solid #ccc;
            border-radius: 3px;
            font-size: 14px;
        }

        .input-stil:focus {
            border-color: #3498db;
            outline: none;
        }

        /* Butonlar */
        .btn-guncelle {
            background-color: #2980b9;
            color: white;
            padding: 10px 30px;
            border: 1px solid #2471a3;
            font-weight: bold;
            cursor: pointer;
            border-radius: 3px;
        }

        .btn-guncelle:hover {
            background-color: #2471a3;
        }

        .link-geri {
            display: inline-block;
            margin-top: 15px;
            color: #7f8c8d;
            text-decoration: none;
            font-size: 13px;
        }

        .link-geri:hover {
            color: #2c3e50;
            text-decoration: underline;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    
    <div class="duzenleme-alani">

        <table class="baslik-tablo">
            <tr>
                <td class="baslik-hucre">
                    KATEGORİ DÜZENLEME PANELİ
                </td>
            </tr>
        </table>

        <table class="form-tablo">
            <tr>
                <td class="etiket-sutun">Kategori Adı:</td>
                <td>
                    <asp:TextBox ID="txtkategoriAd" runat="server" CssClass="input-stil"></asp:TextBox>
                </td>
            </tr>
            <tr>
                <td class="etiket-sutun">Adet:</td>
                <td>
                    <asp:TextBox ID="txtkategoriAdet" runat="server" CssClass="input-stil"></asp:TextBox>
                </td>
            </tr>
            <tr>
                <td class="etiket-sutun">Kategori Resim:</td>
                <td>
                    <asp:FileUpload ID="FileUpload1" runat="server" CssClass="input-stil" />
                </td>
            </tr>
            <tr>
                <td class="etiket-sutun">&nbsp;</td>
                <td>
                    <asp:Button ID="Button1" runat="server" Text="BİLGİLERİ GÜNCELLE" CssClass="btn-guncelle" OnClick="Button1_Click" />
                </td>
            </tr>
        </table>

        <div style="text-align: left;">
            <a href="KategoriAdmin.aspx" class="link-geri">← Kategori Listesine Geri Dön</a>
        </div>

    </div>

</asp:Content>