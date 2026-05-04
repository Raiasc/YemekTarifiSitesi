<%@ Page Title="" Language="C#" MasterPageFile="~/AdminMaster.Master" AutoEventWireup="true" CodeBehind="YemeklerDuzenle.aspx.cs" Inherits="WebApplication1.YemeklerDuzenle" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
        .admin-konteynir {
            width: 100%;
            font-family: 'Segoe UI', Arial, sans-serif;
            padding: 10px;
        }

        /* Panel Başlık Alanı */
        .ana-panel-tablo {
            width: 100%;
            background-color: #f4f4f4;
            border: 1px solid #ccc;
            border-collapse: collapse;
        }

        .panel-baslik {
            padding: 12px;
            font-weight: bold;
            color: #2c3e50;
            background: #e1e1e1;
            font-size: 15px;
        }

        /* Liste Tablo Yapısı */
        .liste-tablosu {
            width: 100%;
            border-collapse: collapse;
            background-color: #ffffff;
            border: 1px solid #ccc;
            margin-bottom: 30px;
        }

        .liste-tablosu th {
            background-color: #455a64; /* Koyu gri-mavi */
            color: white;
            padding: 12px;
            text-align: left;
            border-bottom: 2px solid #37474f;
        }

        .liste-tablosu td {
            padding: 10px;
            border-bottom: 1px solid #eeeeee;
            font-size: 14px;
        }

        .liste-tablosu tr:hover {
            background-color: #f9f9f9;
        }

        /* İşlem Butonları */
        .btn-aksiyon {
            padding: 5px 12px;
            border-radius: 3px;
            text-decoration: none;
            font-size: 12px;
            font-weight: bold;
            display: inline-block;
            border: 1px solid transparent;
        }

        .btn-guncelle { background-color: #f39c12; color: white !important; border-color: #e67e22; }
        .btn-sil { background-color: #e74c3c; color: white !important; border-color: #c0392b; }

        /* +/- Kontrol Butonları */
        .btn-kutu {
            width: 30px;
            height: 30px;
            font-weight: bold;
            cursor: pointer;
            border: 1px solid #bbb;
            background: #fff;
            margin-left: 5px;
        }

        /* Puan ve Kategori Bilgisi İçin */
        .bilgi-etiket {
            color: #7f8c8d;
            font-size: 13px;
            font-weight: 600;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="admin-konteynir">

        <table class="ana-panel-tablo">
            <tr>
                <td class="panel-baslik">
                    <table style="width: 100%;">
                        <tr>
                            <td>YEMEK LİSTESİ YÖNETİMİ</td>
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
                        <th style="width: 40%;">Yemek Adı</th>
                        <th style="width: 15%;">Puan</th>
                        <th style="width: 20%;">Kategori No</th>
                        <th style="width: 25%; text-align: center;">İşlemler</th>
                    </tr>
                </thead>
                <tbody>
                    <asp:Repeater ID="Repeater1" runat="server">
                        <ItemTemplate>
                            <tr>
                                <td><strong><%# Eval("YemekAd") %></strong></td>
                                <td><span class="bilgi-etiket">⭐ <%# Eval("YemekPuan") %></span></td>
                                <td><span class="bilgi-etiket">#<%# Eval("Kategoriid") %></span></td>
                                <td style="text-align: center;">
                                    <a href="YemekGuncelle.aspx?Yemekid=<%#Eval("Yemekid")%>" class="btn-aksiyon btn-guncelle">GÜNCELLE</a>
                                    <a href="YemeklerDuzenle.aspx?Yemekid=<%#Eval("Yemekid")%>&islem=sil" class="btn-aksiyon btn-sil" onclick="return confirm('Bu yemeği silmek istediğinize emin misiniz?');">SİL</a>
                                </td>
                            </tr>
                        </ItemTemplate>
                    </asp:Repeater>
                </tbody>
            </table>
        </asp:Panel>

    </div>
</asp:Content>