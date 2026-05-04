<%@ Page Title="" Language="C#" MasterPageFile="~/AdminMaster.Master" AutoEventWireup="true" CodeBehind="KategoriAdmin.aspx.cs" Inherits="WebApplication1.KategoriAdmin" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
       
        .admin-wrapper {
            width: 100%;
            font-family: 'Segoe UI', Arial, sans-serif;
            padding: 10px;
        }

        
        .ana-panel-tablo {
            width: 100%;
            background-color: #f4f4f4;
            border: 1px solid #ccc;
            margin-bottom: 2px;
            border-collapse: collapse;
        }

        .panel-baslik {
            padding: 10px;
            font-weight: bold;
            color: #2c3e50;
            background: #e1e1e1;
            font-size: 15px;
        }

        /* İçerik Alanı Tablosu */
        .liste-tablosu {
            width: 100%;
            border-collapse: collapse;
            background-color: #ffffff;
            border: 1px solid #ccc;
            margin-bottom: 25px;
        }

        .liste-tablosu th {
            background-color: #607d8b;
            color: white;
            padding: 12px;
            text-align: left;
            border-bottom: 2px solid #455a64;
        }

        .liste-tablosu td {
            padding: 10px;
            border-bottom: 1px solid #eeeeee;
        }

        .liste-tablosu tr:hover {
            background-color: #f9f9f9;
        }

        /* Form Tablosu (Ekleme Kısmı İçin) */
        .form-tablo {
            width: 100%;
            padding: 15px;
            background: #fff;
            border: 1px solid #ccc;
        }

        /* Butonlar */
        .btn-aksiyon {
            padding: 5px 10px;
            border-radius: 3px;
            text-decoration: none;
            font-size: 12px;
            font-weight: bold;
            display: inline-block;
        }

        .btn-guncelle { background-color: #f39c12; color: white !important; border: 1px solid #e67e22; }
        .btn-sil { background-color: #e74c3c; color: white !important; border: 1px solid #c0392b; }
        .btn-kaydet { 
            background-color: #27ae60; color: white; border: 1px solid #1e8449; 
            padding: 8px 20px; cursor: pointer; width: 150px;
        }

        /* +/- Butonları */
        .btn-kutu {
            width: 30px;
            height: 30px;
            font-weight: bold;
            cursor: pointer;
            border: 1px solid #bbb;
            background: #fff;
        }
        
        .textbox-stil {
            width: 90%;
            padding: 8px;
            border: 1px solid #ccc;
            border-radius: 3px;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="admin-wrapper">

        <table class="ana-panel-tablo">
            <tr>
                <td class="panel-baslik">
                    <table style="width: 100%;">
                        <tr>
                            <td style="width: 400px;">KATEGORİ LİSTESİ</td>
                            <td style="text-align: right;">
                                <asp:Button ID="Button1" runat="server" Text="+" CssClass="btn-kutu" OnClick="Button1_Click" />
                                <asp:Button ID="Button2" runat="server" Text="-" CssClass="btn-kutu" OnClick="Button2_Click" />
                            </td>
                        </tr>
                    </table>
                </td>
            </tr>
        </table>

        <asp:Panel ID="Panel2" runat="server">
            <table class="liste-tablosu">
                <thead>
                    <tr>
                        <th>Kategori Adı</th>
                        <th style="width: 200px; text-align: center;">İşlemler</th>
                    </tr>
                </thead>
                <tbody>
                    <asp:Repeater ID="Repeater1" runat="server">
                        <ItemTemplate>
                            <tr>
                                <td><%# Eval("kategoriAd") %></td>
                                <td style="text-align: center;">
                                    <a href="KategoriDuzenle.aspx?KategoriId=<%#Eval("kategoriID")%>" class="btn-aksiyon btn-guncelle">GÜNCELLE</a>
                                    <a href="KategoriAdmin.aspx?KategoriId=<%#Eval("kategoriID")%>&islem=sil" class="btn-aksiyon btn-sil" onclick="return confirm('Silmek istediğinize emin misiniz?');">SİL</a>
                                </td>
                            </tr>
                        </ItemTemplate>
                    </asp:Repeater>
                </tbody>
            </table>
        </asp:Panel>

        <table class="ana-panel-tablo" style="margin-top: 20px;">
            <tr>
                <td class="panel-baslik">
                    <table style="width: 100%;">
                        <tr>
                            <td style="width: 400px;">KATEGORİ EKLEME</td>
                            <td style="text-align: right;">
                                <asp:Button ID="Button3" runat="server" Text="+" CssClass="btn-kutu" OnClick="Button3_Click" />
                                <asp:Button ID="Button4" runat="server" Text="-" CssClass="btn-kutu" OnClick="Button4_Click" />
                            </td>
                        </tr>
                    </table>
                </td>
            </tr>
        </table>

        <asp:Panel ID="Panel4" runat="server">
            <table class="form-tablo">
                <tr>
                    <td style="width: 150px; font-weight: bold; height: 40px;">Kategori Adı:</td>
                    <td>
                        <asp:TextBox ID="TextBox1" runat="server" CssClass="textbox-stil"></asp:TextBox>
                    </td>
                </tr>
                <tr>
                    <td style="font-weight: bold; height: 40px;">Kategori Resim:</td>
                    <td>
                        <asp:FileUpload ID="FileUpload1" runat="server" CssClass="textbox-stil" />
                    </td>
                </tr>
                <tr>
                    <td>&nbsp;</td>
                    <td style="padding-top: 15px;">
                        <asp:Button ID="Button5" runat="server" Text="KAYDET" CssClass="btn-kaydet" OnClick="Button5_Click" />
                    </td>
                </tr>
            </table>
        </asp:Panel>

    </div>
</asp:Content>