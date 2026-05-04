<%@ Page Title="" Language="C#" MasterPageFile="~/AdminMaster.Master" AutoEventWireup="true" CodeBehind="Tarifler.aspx.cs" Inherits="WebApplication1.Tarifler" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        /* [GENEL KUTU TASARIMI] */
        .admin-container {
            width: 95%;
            margin: 30px auto;
            background-color: #fff;
            border-radius: 8px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.1); /* Hafif gölge */
            overflow: hidden; /* Köşelerin yuvarlak kalması için */
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }

        /* [BAŞLIK ALANI] */
        .panel-baslik {
            background: linear-gradient(to right, #f1c40f, #f39c12); /* Degrade Sarı */
            padding: 15px 20px;
            color: white;
            font-size: 18px;
            font-weight: 600;
            letter-spacing: 1px;
            text-transform: uppercase;
        }

        /* [TABLO TASARIMI] */
        .custom-table {
            width: 100%;
            border-collapse: collapse;
        }

        .custom-table th {
            background-color: #f8f9fa;
            color: #555;
            font-weight: bold;
            padding: 15px;
            text-align: left;
            border-bottom: 2px solid #eee;
        }

        .custom-table td {
            padding: 12px 15px;
            border-bottom: 1px solid #f0f0f0;
            color: #333;
            vertical-align: middle;
        }

        /* Satır üzerine gelince efekt */
        .custom-table tr:hover {
            background-color: #fcfcfc;
        }

        /* [ONAY DURUMU ETİKETLERİ] */
        .durum-badge {
            padding: 5px 10px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: bold;
            display: inline-block;
        }

        
        .bekliyor {
            background-color: #fff3cd;
            color: #856404;
        }
        .onayli {
            background-color: #d4edda;
            color: #155724;
        }

       
        .btn-incele {
            text-decoration: none;
            background-color: #3498db;
            color: white;
            padding: 8px 15px;
            border-radius: 5px;
            font-size: 13px;
            transition: all 0.3s ease;
            display: inline-flex;
            align-items: center;
            gap: 5px;
        }

        .btn-incele:hover {
            background-color: #2980b9;
            transform: translateY(-2px); /* Hafif yukarı kalkma efekti */
            color: white;
            box-shadow: 0 2px 5px rgba(0,0,0,0.2);
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <div class="admin-container">
        <div class="panel-baslik">
            <i class="fas fa-list-ul"></i> Onay Bekleyen Tarif Önerileri
        </div>
        
        <table class="custom-table">
            <thead>
                <tr>
                    <th style="width: 30%;">Tarif Adı</th>
                    <th style="width: 25%;">Öneren</th>
                    <th style="width: 20%;">Durum</th>
                    <th style="width: 25%;">İşlem</th>
                </tr>
            </thead>
            <tbody>
                <asp:Repeater ID="Repeater1" runat="server">
                    <ItemTemplate>
                        <tr>
                            <td>
                                <strong><%# Eval("tarifAd") %></strong>
                            </td>
                            <td>
                                <%# Eval("tarifSahip") %>
                            </td>
                            <td>
                                <span class='durum-badge <%# Eval("tarifOnay").ToString() == "True" ? "onayli" : "bekliyor" %>'>
                                    <%# Eval("tarifOnay").ToString() == "True" ? "Onaylandı" : "Onay Bekliyor" %>
                                </span>
                            </td>
                            <td>
                                <a href="TarifOnerDetay.aspx?id=<%#Eval("tarifid")%>" class="btn-incele">
                                    <i class="fas fa-check-circle"></i> İncele & Onayla
                                </a>
                            </td>
                        </tr>
                    </ItemTemplate>
                </asp:Repeater>
            </tbody>
        </table>
    </div>

</asp:Content>