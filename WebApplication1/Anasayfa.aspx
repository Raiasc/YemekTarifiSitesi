<%@ Page Language="C#" MasterPageFile="~/Kullanici.Master" AutoEventWireup="true" CodeBehind="Anasayfa.aspx.cs" Inherits="WebApplication1.Anasayfa" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
        .sayfa-baslik { text-align: center; color: #2c3e50; border-bottom: 3px solid #d35400; padding: 10px; width: 60%; margin: 20px auto; font-family: 'Segoe UI', sans-serif; text-transform: uppercase; }
        .filtre-panel { text-align: center; margin-bottom: 25px; background: #f9f9f9; padding: 15px; border-radius: 10px; border: 1px solid #eee; }
        .yemek-kutu { width: 95%; margin: 15px auto; background-color: #ffffff; border: 1px solid #e0e0e0; border-radius: 12px; padding: 20px; box-shadow: 0 4px 10px rgba(0,0,0,0.05); font-family: 'Segoe UI', sans-serif; overflow: hidden; position: relative; }
        .yemek-resim { float: left; width: 180px; height: 140px; margin-right: 25px; border-radius: 8px; object-fit: cover; border: 1px solid #ddd; }
        .yemek-link { text-decoration: none; display: block; margin-bottom: 10px; }
        .yemek-baslik { font-size: 24px; font-weight: bold; color: #d35400; transition: 0.3s; }
        .yemek-link:hover .yemek-baslik { color: #e67e22; }
        .icerik-satir { margin-bottom: 8px; font-size: 15px; color: #333; }
        .etiket { font-weight: bold; color: #7f8c8d; display: inline-block; width: 110px; }
        .tarih-alani { clear: both; font-size: 12px; color: #bdc3c7; text-align: right; margin-top: 15px; border-top: 1px solid #f1f1f1; padding-top: 8px; }
        .filtre-dropdown { padding: 8px; border-radius: 5px; border: 1px solid #ccc; width: 250px; font-family: inherit; }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <h2 class="sayfa-baslik">Lezzetli Yemek Tarifleri</h2>

    <div class="filtre-panel">
        <strong>Tarif Tipi İle Filtrele:</strong> 
        <asp:DropDownList ID="drpFiltre" runat="server" AutoPostBack="true" 
            OnSelectedIndexChanged="drpFiltre_SelectedIndexChanged" CssClass="filtre-dropdown">
        </asp:DropDownList>
    </div>

    <asp:DataList ID="DataList2" runat="server" Width="100%">
        <ItemTemplate>
            <div class="yemek-kutu">
                <a href="YemekDetay.aspx?yemekid=<%# Eval("yemekID") %>" class="yemek-link">
                    <asp:Label ID="Label6" runat="server" CssClass="yemek-baslik" Text='<%# Eval("yemekAd") %>'></asp:Label>
                </a>
                
                <asp:Image ID="Image1" runat="server" CssClass="yemek-resim" 
                    ImageUrl='<%# Eval("yemekResmi") %>' />
                
                <div class="icerik-satir">
                    <span class="etiket">Malzemeler:</span>
                    <asp:Label ID="Label7" runat="server" Text='<%# Eval("yemekMalzeme") %>'></asp:Label>
                </div>

                <div class="icerik-satir">
                    <span class="etiket">Tarif:</span>
                    <asp:Label ID="Label8" runat="server" Text='<%# Eval("yemekTarif").ToString().Length > 200 ? Eval("yemekTarif").ToString().Substring(0,200) + "..." : Eval("yemekTarif") %>'></asp:Label>
                </div>

                <div class="tarih-alani">
                    <i class="far fa-calendar-alt"></i> 
                    <asp:Label ID="Label9" runat="server" Text='<%# Eval("yemekTarih", "{0:dd MMMM yyyy}") %>'></asp:Label>
                </div>
            </div>
        </ItemTemplate>
    </asp:DataList>
</asp:Content>