<%@ Page Title="Profilim" Language="C#" MasterPageFile="~/Kullanici.Master" AutoEventWireup="true" CodeBehind="KProfil.aspx.cs" Inherits="WebApplication1.KProfil" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
    .admin-wrapper {
        width: 100%;
        font-family: 'Segoe UI', sans-serif;
        padding: 10px;
    }

    /* Ana Panel Tablosu - Açık Turuncu Transparan Başlık */
    .ana-panel-tablo {
        width: 100%;
        background-color: rgba(255, 159, 67, 0.05);
        backdrop-filter: blur(10px);
        border: 1px solid rgba(255, 159, 67, 0.2);
        margin-bottom: 5px;
        border-collapse: collapse;
        border-radius: 12px 12px 0 0;
        overflow: hidden;
    }

    .panel-baslik {
        padding: 14px;
        font-weight: 600;
        color: #d35400; 
        background: rgba(255, 159, 67, 0.3) !important; /* Rengin uygulanması için zorladık */
        font-size: 14px;
        letter-spacing: 0.5px;
    }

    /* İçerik Paneli */
    .liste-tablosu {
        width: 100%;
        border-collapse: collapse;
        background-color: rgba(255, 255, 255, 0.4);
        backdrop-filter: blur(15px);
        border: 1px solid rgba(255, 159, 67, 0.15);
        margin-bottom: 25px;
        box-shadow: 0 10px 30px rgba(0, 0, 0, 0.03);
        border-radius: 0 0 12px 12px;
    }

    .liste-tablosu td {
        padding: 15px;
        border-bottom: 1px solid rgba(255, 159, 67, 0.1);
        font-size: 14px;
        color: #555;
    }

    /* Butonlar */
    .btn-kutu {
        width: 28px;
        height: 28px;
        font-weight: bold;
        cursor: pointer;
        border: 1px solid rgba(211, 84, 0, 0.2);
        background: rgba(255, 255, 255, 0.5);
        color: #d35400;
        border-radius: 6px;
        transition: all 0.2s;
        font-size: 16px;
    }

    .btn-kutu:hover {
        background: #ff9f43;
        color: white;
    }

    /* Hoşgeldin Paneli */
    .hosgeldin-panel {
        background: rgba(255, 159, 67, 0.08);
        backdrop-filter: blur(10px);
        padding: 30px;
        border-radius: 15px;
        border: 1px solid rgba(255, 159, 67, 0.2);
        margin-bottom: 30px;
        text-align: center;
    }

    /* DURUM ETİKETLERİ - BURASI DÜZELTİLDİ */
    .status-badge {
        padding: 4px 10px;
        border-radius: 6px;
        font-size: 12px;
        display: inline-block;
    }

    /* Onaylandı: Yeşil */
    .status-ok {
        background-color: #27ae60 !important;
        color: #ffffff !important;
        font-weight: normal;
    }

    /* Bekliyor: Siyah ve Bold */
    .status-wait {
        background-color: rgba(0, 0, 0, 0.05) !important;
        color: #000000 !important;
        font-weight: bold !important;
        border: 1px solid rgba(0, 0, 0, 0.1);
    }
</style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="admin-wrapper">

        <div class="hosgeldin-panel">
            <h2 style="margin: 0;">Hoş Geldin,
                <asp:Label ID="lblKullanici" runat="server" ForeColor="#d35400"></asp:Label>!</h2>
            <p style="color: #7f8c8d; margin-top: 5px;">
                Hesap:
                <asp:Label ID="lblMail" runat="server"></asp:Label>
            </p>
        </div>

        <table class="ana-panel-tablo">
            <tr>
                <td class="panel-baslik">
                    <table style="width: 100%;">
                        <tr>
                            <td>🍳 PAYLAŞTIĞIN YEMEKLER</td>
                            <td style="text-align: right;">
                                <asp:Button ID="btnYemekAc" runat="server" Text="+" CssClass="btn-kutu" OnClick="btnYemekAc_Click" />
                                <asp:Button ID="btnYemekKapat" runat="server" Text="-" CssClass="btn-kutu" OnClick="btnYemekKapat_Click" />
                            </td>
                        </tr>
                    </table>
                </td>
            </tr>
        </table>
        <asp:Panel ID="pnlYemekler" runat="server" Visible="false">
            <table class="liste-tablosu">
                <asp:Repeater ID="rptYemekler" runat="server">
                    <ItemTemplate>
                        <tr>
                            <td><strong><%# Eval("yemekAd") %></strong></td>
                            <td style="text-align: right; color: #95a5a6;"><%# Eval("yemekTarih", "{0:dd.MM.yyyy}") %></td>
                        </tr>
                    </ItemTemplate>
                </asp:Repeater>
            </table>
        </asp:Panel>

        <table class="ana-panel-tablo" style="margin-top: 10px;">
            <tr>
                <td class="panel-baslik">
                    <table style="width: 100%;">
                        <tr>
                            <td>💬 SON YORUMLARIN</td>
                            <td style="text-align: right;">
                                <asp:Button ID="btnYorumAc" runat="server" Text="+" CssClass="btn-kutu" OnClick="btnYorumAc_Click" />
                                <asp:Button ID="btnYorumKapat" runat="server" Text="-" CssClass="btn-kutu" OnClick="btnYorumKapat_Click" />
                            </td>
                        </tr>
                    </table>
                </td>
            </tr>
        </table>
        <asp:Panel ID="pnlYorumlar" runat="server" Visible="false">
            <table class="liste-tablosu">
                <asp:Repeater ID="rptYorumlar" runat="server">
                    <ItemTemplate>
                        <tr>
                            <td>
                                <span style="color: #e67e22; font-weight: bold;"><%# Eval("yemekAd") %></span> yemeğine: 
                                <br />
                                <i>"<%# Eval("yorumIcerik") %>"</i>
                            </td>
                        </tr>
                    </ItemTemplate>
                </asp:Repeater>
            </table>
        </asp:Panel>

        <table class="ana-panel-tablo" style="margin-top: 10px;">
            <tr>
                <td class="panel-baslik">
                    <table style="width: 100%;">
                        <tr>
                            <td>💡 TARİF ÖNERİLERİN</td>
                            <td style="text-align: right;">
                                <asp:Button ID="btnOneriAc" runat="server" Text="+" CssClass="btn-kutu" OnClick="btnOneriAc_Click" />
                                <asp:Button ID="btnOneriKapat" runat="server" Text="-" CssClass="btn-kutu" OnClick="btnOneriKapat_Click" />
                            </td>
                        </tr>
                    </table>
                </td>
            </tr>
        </table>
        <asp:Panel ID="pnlOneriler" runat="server" Visible="false">
            <table class="liste-tablosu">
                <asp:Repeater ID="rptOneriler" runat="server">
                    <ItemTemplate>
                        <tr>
                            <td><%# Eval("tarifAd") %></td>
                            <td style="text-align: right;">
                                <span class='status-badge <%# Eval("tarifOnay").ToString() == "True" ? "status-ok" : "status-wait" %>'>
                                    <%# Eval("tarifOnay").ToString() == "True" ? "Onaylandı" : "Bekliyor" %>
                                </span>
                            </td>
                        </tr>
                    </ItemTemplate>
                </asp:Repeater>
            </table>
        </asp:Panel>

        <table class="ana-panel-tablo" style="margin-top: 10px;">
            <tr>
                <td class="panel-baslik">
                    <table style="width: 100%;">
                        <tr>
                            <td>📩 MESAJ DURUMLARIN</td>
                            <td style="text-align: right;">
                                <asp:Button ID="btnMesajAc" runat="server" Text="+" CssClass="btn-kutu" OnClick="btnMesajAc_Click" />
                                <asp:Button ID="btnMesajKapat" runat="server" Text="-" CssClass="btn-kutu" OnClick="btnMesajKapat_Click" />
                            </td>
                        </tr>
                    </table>
                </td>
            </tr>
        </table>
        <asp:Panel ID="pnlMesajlar" runat="server" Visible="false">
            <table class="liste-tablosu">
                <asp:Repeater ID="rptMesajlar" runat="server">
                    <ItemTemplate>
                        <tr>
                            <td><strong><%# Eval("MesajBaslik") %></strong></td>
                            <td style="text-align: right;"><span style="color: #2980b9;"><%# Eval("MesajDurum") %></span></td>
                        </tr>
                    </ItemTemplate>
                </asp:Repeater>
            </table>
        </asp:Panel>

    </div>
</asp:Content>
