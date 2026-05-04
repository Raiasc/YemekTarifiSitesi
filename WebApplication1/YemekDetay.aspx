<%@ Page Title="" Language="C#" MasterPageFile="~/Kullanici.Master" AutoEventWireup="true" CodeBehind="YemekDetay.aspx.cs" Inherits="WebApplication1.YemekDetay" %>

<asp:Content ID="Content3" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
        .ana-tablo { width: 100%; font-family: 'Segoe UI', Arial, sans-serif; }
        .yemek-baslik { font-size: 26px; color: #d35400; font-weight: bold; padding: 15px 0; border-bottom: 2px solid rgba(211, 84, 0, 0.1); margin-bottom: 20px; text-align: center; }
        .porsiyon-paneli { background: #fdf2e9; padding: 15px; border-radius: 10px; border: 1px solid #e67e22; margin-bottom: 20px; display: flex; align-items: center; justify-content: space-between; }
        .textbox-porsiyon { width: 60px; padding: 5px; border-radius: 5px; border: 1px solid #ccc; text-align: center; }
        .malzeme-kutusu { margin-bottom: 20px; padding: 15px; border-left: 5px solid #e67e22; background: rgba(255, 159, 67, 0.1); backdrop-filter: blur(5px); border-radius: 0 12px 12px 0; }
        .yorum-liste-tablosu { width: 100%; border-collapse: collapse; margin-bottom: 15px; }
        .yorum-satir { background-color: rgba(255, 255, 255, 0.5); border: 1px solid rgba(0,0,0,0.05); }
        .yorum-yapan { font-weight: bold; color: #d35400; font-size: 15px; }
        .panel-baslik-tablo { width: 100%; background-color: rgba(99, 110, 114, 0.85); color: white; font-weight: bold; padding: 10px; border-radius: 8px 8px 0 0; }
        .form-tablo { width: 100%; border: 1px solid rgba(0,0,0,0.1); background-color: rgba(255, 255, 255, 0.7); padding: 15px; border-radius: 0 0 8px 8px; }
        .textbox-stil { width: 90%; border: 1px solid #ccc; padding: 8px; border-radius: 5px; }
        .btn-kaydet { background-color: #27ae60; color: white; font-weight: bold; padding: 10px 25px; cursor: pointer; border: none; border-radius: 5px; transition: 0.3s; }
        .btn-kaydet:hover { opacity: 0.9; transform: scale(1.01); }
        /* Yeni Eklenen Alerjen Uyarı Stili */
        .alerjen-alert { background-color: #ffcccc; color: #cc0000; border: 2px solid #cc0000; padding: 15px; margin-bottom: 15px; border-radius: 8px; font-weight: bold; text-align: center; font-size: 14px; display: block; }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="ana-tablo">
        <div class="yemek-baslik">
            <asp:Label ID="Label3" runat="server" Text="Yemek Adı"></asp:Label>
        </div>

        <asp:Panel ID="pnlAlerjenUyari" runat="server" Visible="false" CssClass="alerjen-alert">
            ⚠️ ALERJEN MADDE UYARISI! <br /> Bu tarifte hassasiyetiniz olabilecek malzemeler (kırmızı işaretli) bulunmaktadır.
        </asp:Panel>

        <div class="porsiyon-paneli">
            <div>
                <strong>🍽️ Kaç Kişilik Hazırlayacaksınız? </strong>
                <asp:TextBox ID="txtPorsiyon" runat="server" CssClass="textbox-porsiyon" TextMode="Number" Text="4"></asp:TextBox>
            </div>
            <asp:Button ID="btnHesapla" runat="server" Text="Miktarları Güncelle" OnClick="btnHesapla_Click" CssClass="btn-kaydet" style="background-color:#e67e22; padding: 5px 15px;" />
        </div>

        <div class="malzeme-kutusu">
            <strong style="color: #d35400;">🍳 Malzemeler:</strong><br />
            <div style="margin-top: 10px;">
                <asp:Literal ID="lblMalzemelerDinamik" runat="server"></asp:Literal>
            </div>
        </div>

        <asp:Button ID="btnHazirlikAc" runat="server" Text="Yemeği Yapmaya Başla 👨‍🍳"
            CssClass="btn-kaydet" Style="background-color: #3498db; width: 100%; margin-bottom: 20px;" OnClick="btnHazirlikAc_Click" />

        <asp:Panel ID="pnlChecklist" runat="server" Visible="false" Style="background: rgba(249, 249, 249, 0.9); border: 1px dashed #3498db; padding: 20px; border-radius: 10px; margin-bottom:20px;">
            <h3 style="color: #2980b9; margin-top:0;">Mutfak Asistanı (Checklist)</h3>
            <p>Eksik malzeme kalmadıysa işaretleyip tarife geçebilirsin:</p>
            <asp:CheckBoxList ID="cblMalzemeler" runat="server" CssClass="chk-list" CellPadding="5"></asp:CheckBoxList>
            <hr style="border: 0; border-top: 1px solid #eee;" />
            <h4 style="color: #d35400;">Hazırlanış Adımları:</h4>
            <asp:Label ID="lblAdimlar" runat="server" Style="line-height: 1.6; display: block;"></asp:Label>
            <br />
            <asp:Button ID="btnHazirlikKapat" runat="server" Text="Asistanı Kapat" CssClass="btn-kaydet" Style="background-color: #95a5a6;" OnClick="btnHazirlikKapat_Click" />
        </asp:Panel>

        <asp:DataList ID="DataList2" runat="server" Width="100%">
            <ItemTemplate>
                <table class="yorum-liste-tablosu">
                    <tr class="yorum-satir">
                        <td class="yorum-icerik-hucre">
                            <asp:Label ID="Label4" runat="server" CssClass="yorum-yapan" Text='<%# Eval("yorumAdSoyad") %>'></asp:Label>
                            <br />
                            <asp:Label ID="Label5" runat="server" Text='<%# Eval("yorumIcerik") %>'></asp:Label>
                        </td>
                    </tr>
                </table>
            </ItemTemplate>
        </asp:DataList>

        <table class="panel-baslik-tablo"><tr><td>💬 YORUM YAPMA PANELİ</td></tr></table>
        <table class="form-tablo">
            <tr><td style="width:120px; font-weight:bold;">Ad Soyad:</td><td><asp:TextBox ID="txtAdSoyad" runat="server" CssClass="textbox-stil"></asp:TextBox></td></tr>
            <tr><td style="font-weight:bold;">Mail:</td><td><asp:TextBox ID="txtMail" runat="server" CssClass="textbox-stil" TextMode="Email"></asp:TextBox></td></tr>
            <tr><td style="font-weight:bold; vertical-align:top;">Yorum:</td><td><asp:TextBox ID="txtYorum" runat="server" CssClass="textbox-stil" Height="100px" TextMode="MultiLine"></asp:TextBox></td></tr>
            <tr><td>&nbsp;</td><td><asp:Button ID="Button1" runat="server" CssClass="btn-kaydet" OnClick="Button1_Click" Text="Yorumu Gönder" /></td></tr>
        </table>
    </div>
</asp:Content>