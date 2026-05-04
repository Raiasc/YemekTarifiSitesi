<%@ Page Title="" Language="C#" MasterPageFile="~/AdminMaster.Master" AutoEventWireup="true" CodeBehind="GununYemegiAdmin.aspx.cs" Inherits="WebApplication1.GununYemegiAdmin" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
        .admin-wrapper {
            width: 95%;
            margin: 20px auto;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }

        /* Başlık Alanı */
        .ust-panel-tablo {
            width: 100%;
            background-color: #2c3e50; /* Koyu Lacivert/Gri Tonu */
            color: white;
            border-collapse: collapse;
        }

        .ust-panel-baslik {
            padding: 15px;
            font-size: 16px;
            font-weight: bold;
        }

        /* Ekleme Butonu */
        .link-ekle {
            background-color: #27ae60;
            color: white !important;
            padding: 7px 15px;
            text-decoration: none;
            border-radius: 4px;
            font-size: 13px;
            border: 1px solid #219150;
        }
        .link-ekle:hover { background-color: #2ecc71; }

        /* Veri Tablosu */
        .liste-tablosu {
            width: 100%;
            border-collapse: collapse;
            background-color: white;
            border: 1px solid #ddd;
        }

        .liste-tablosu th {
            background-color: #f8f9fa;
            color: #333;
            padding: 12px;
            text-align: left;
            border-bottom: 2px solid #ccc;
            font-size: 14px;
        }

        .liste-tablosu td {
            padding: 12px;
            border-bottom: 1px solid #eee;
            font-size: 14px;
            vertical-align: middle;
        }

        .liste-tablosu tr:hover { background-color: #fcfcfc; }

        /* Puan Rozeti */
        .puan-etiket {
            background-color: #f1c40f;
            color: #333;
            padding: 3px 8px;
            border-radius: 12px;
            font-weight: bold;
            font-size: 12px;
        }

        /* Silme Butonu */
        .btn-aksiyon-sil {
            background-color: #c0392b;
            color: white !important;
            padding: 5px 12px;
            border-radius: 3px;
            text-decoration: none;
            font-size: 12px;
            font-weight: bold;
            border: none;
            cursor: pointer;
        }
        .btn-aksiyon-sil:hover { background-color: #e74c3c; }

        .alt-bilgi { font-size: 11px; color: #7f8c8d; display: block; margin-top: 4px; }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <div class="admin-wrapper">
        
        <table class="ust-panel-tablo">
            <tr>
                <td class="ust-panel-baslik">GÜNÜN YEMEĞİ YÖNETİMİ</td>
                <td style="text-align: right; padding-right: 15px;">
                    <a href="GununYemegiEkle.aspx" class="link-ekle">
                        + Listeden Yemek Seç
                    </a>
                </td>
            </tr>
        </table>

        <table class="liste-tablosu">
            <thead>
                <tr>
                    <th style="width: 50%;">Yemek Detayı</th>
                    <th style="width: 20%;">Puan</th>
                    <th style="width: 30%; text-align: center;">İşlemler</th>
                </tr>
            </thead>
            <tbody>
                <asp:Repeater ID="Repeater1" runat="server">
                    <ItemTemplate>
                        <tr>
                            <td>
                                <strong><%# Eval("gununYemegiAd") %></strong>
                                <span class="alt-bilgi">Şu an aktif günün yemeği</span>
                            </td>
                            <td>
                                <span class="puan-etiket">⭐ <%# Eval("gununYemegiPuan") %></span>
                            </td>
                            <td style="text-align: center;">
                                <a href="GununYemegiAdmin.aspx?id=<%#Eval("gununYemegiID")%>&islem=sil" 
                                   class="btn-aksiyon-sil" 
                                   onclick="return confirm('Bu yemeği günün yemeği listesinden kaldırmak istiyor musunuz?');">
                                    LİSTEDEN ÇIKAR
                                </a>
                            </td>
                        </tr>
                    </ItemTemplate>
                </asp:Repeater>
            </tbody>
        </table>

    </div>

</asp:Content>