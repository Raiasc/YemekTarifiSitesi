<%@ Page Title="" Language="C#" MasterPageFile="~/Kullanici.Master" AutoEventWireup="true" CodeBehind="KategoriDetay.aspx.cs" Inherits="WebApplication1.KategoriDetay" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
        .yemek-baslik {
            font-size: 24px; /* Yazı boyutu */
            font-weight: bold; /* Kalın yazı */
            color: #d35400; /* Koyu Turuncu/Kiremit rengi */
            text-transform: uppercase; /* OTOMATİK BÜYÜK HARF YAPAR */
            font-family: 'Segoe UI', Arial, sans-serif; /* Modern yazı tipi */
            letter-spacing: 1px; /* Harfler arası hafif boşluk */
            text-shadow: 1px 1px 2px rgba(0,0,0,0.1); /* Hafif gölge */
            display: block; /* Kutunun tamamına yayılmasını sağlar */
            text-align: center; /* Ortalar */
            margin-bottom: 5px;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <asp:DataList ID="DataList2" runat="server">
        <ItemTemplate>
            <table>
                <tr>
                    <td>
                        <ul class="yemek-listesi">
                            <li style="color:forestgreen">
                                <asp:Label ID="Label3" runat="server" CssClass="yemek-baslik" Text='<%# Eval("yemekAd") %>'></asp:Label>
                            </li>
                        </ul>
                    </td>
                </tr>
            </table>
        </ItemTemplate>
    </asp:DataList>
</asp:Content>
