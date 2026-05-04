<%@ Page Title="" Language="C#" MasterPageFile="~/AdminMaster.Master" AutoEventWireup="true" CodeBehind="Mesajlar.aspx.cs" Inherits="WebApplication1.Mesajlar" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
        
        .AnaTablo {
            width: 100%;
            background-color: #f2f2f2;
            border: 1px solid #cccccc;
        }
        .PanelBaslik {
            background-color: #E2E2E2;
            height: 30px;
            font-weight: bold;
            font-family: Arial, sans-serif;
            font-size: 14px;
        }
        .ListeTablosu {
            width: 100%;
            border-collapse: collapse;
            background-color: #ffffff;
        }
        .ListeTablosu th {
            border: 1px solid #ddd;
            padding: 8px;
            background-color: #eeeeee;
            text-align: left;
        }
        .ListeTablosu td {
            border: 1px solid #ddd;
            padding: 8px;
        }
        .ButonStil {
            width: 30px;
            height: 25px;
            cursor: pointer;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <table class="AnaTablo">
        <tr>
            <td class="PanelBaslik">
                <table style="width:100%;">
                    <tr>
                        <td style="width: 300px;">MESAJ LİSTESİ</td>
                        <td style="text-align: right;">
                            <asp:Button ID="Button1" runat="server" Text="+" CssClass="ButonStil" OnClick="Button1_Click" />
                            <asp:Button ID="Button2" runat="server" Text="-" CssClass="ButonStil" OnClick="Button2_Click" />
                        </td>
                    </tr>
                </table>
            </td>
        </tr>
    </table>

    <asp:Panel ID="Panel2" runat="server">
        <asp:Repeater ID="Repeater1" runat="server">
            <HeaderTemplate>
                <table class="ListeTablosu">
                    <tr>
                        <th style="width: 200px;">GÖNDEREN</th>
                        <th>KONU</th>
                        <th style="width: 100px; text-align:center;">İŞLEM</th>
                    </tr>
            </HeaderTemplate>
            <ItemTemplate>
                <tr>
                    <td><%# Eval("MesajGonderen") %></td>
                    <td><%# Eval("MesajBaslik") %></td>
                    <td style="text-align: center;">
                        <a href="MesajDetay.aspx?id=<%#Eval("MesajID")%>">
                            <img src="/İkonlar/read.png" width="25" height="25" alt="Oku" border="0" />
                            <b>Oku</b>
                        </a>
                    </td>
                </tr>
            </ItemTemplate>
            <FooterTemplate>
                </table>
            </FooterTemplate>
        </asp:Repeater>
    </asp:Panel>

</asp:Content>