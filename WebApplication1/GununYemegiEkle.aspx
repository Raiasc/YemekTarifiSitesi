<%@ Page Title="" Language="C#" MasterPageFile="~/AdminMaster.Master" AutoEventWireup="true" CodeBehind="GununYemegiEkle.aspx.cs" Inherits="WebApplication1.GununYemegiEkle" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        
        .custom-card {
            border: none;
            border-radius: 10px;
            box-shadow: 0 0 15px rgba(0,0,0,0.1);
            overflow: hidden; /* Köşelerin yuvarlak kalması için */
            font-family: 'Segoe UI', sans-serif;
        }

        
        .card-header-custom {
            background: linear-gradient(to right, #4facfe, #00f2fe); /* Canlı Mavi Geçiş */
            color: white;
            padding: 15px 20px;
            font-weight: bold;
            font-size: 1.1rem;
            border-bottom: none;
        }

        
        .custom-table th {
            background-color: #f8f9fa;
            color: #555;
            font-weight: 600;
            border-bottom: 2px solid #eee;
            padding: 15px;
        }
        
        .custom-table td {
            vertical-align: middle; /* İçeriği ortala */
            padding: 12px 15px;
            color: #333;
        }

        .custom-table tr:hover {
            background-color: #eaf6ff; /* Üzerine gelince açık mavi */
        }

       
        .btn-secim {
            background-color: #2ecc71;
            color: white;
            border: none;
            border-radius: 20px;
            padding: 8px 20px;
            transition: all 0.3s ease;
            text-decoration: none;
            display: inline-block;
        }

        .btn-secim:hover {
            background-color: #27ae60;
            transform: scale(1.05); /* Hafif büyüme efekti */
            color: white;
            box-shadow: 0 4px 10px rgba(46, 204, 113, 0.4);
        }

        
        .btn-geri {
            border-radius: 20px;
            padding: 8px 20px;
            background-color: #95a5a6;
            border: none;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    
    <div class="card custom-card mb-4" style="width:90%; margin:20px auto;">
        <div class="card-header card-header-custom">
            <h5 class="m-0"><i class="fas fa-utensils me-2"></i>Günün Yemeği Olarak Seçilecek Yemeği Bulun</h5>
        </div>
        <div class="card-body p-0">
            <table class="table table-hover custom-table mb-0">
                <thead>
                    <tr>
                        <th style="width:40%">Yemek Adı</th>
                        <th style="width:30%">Kategori Bilgisi</th>
                        <th class="text-center" style="width:30%">Seçim</th>
                    </tr>
                </thead>
                <tbody>
                    <asp:Repeater ID="Repeater1" runat="server">
                        <ItemTemplate>
                            <tr>
                                <td>
                                    <strong><%# Eval("yemekAd") %></strong>
                                </td>
                                <td style="color:#7f8c8d;">
                                    <i class="fas fa-tag"></i> Kategori ID: <%# Eval("kategoriID") %>
                                </td>
                                <td class="text-center">
                                    <a href="GununYemegiEkle.aspx?Yemekid=<%#Eval("yemekID")%>&islem=sec" class="btn-secim font-weight-bold">
                                        <i class="fas fa-check-circle"></i> Bunu Seç
                                    </a>
                                </td>
                            </tr>
                        </ItemTemplate>
                    </asp:Repeater>
                </tbody>
            </table>
        </div>
        <div class="card-footer bg-white border-top-0 pb-3 text-end">
            <a href="GununYemegiAdmin.aspx" class="btn btn-secondary btn-geri">
                <i class="fas fa-arrow-left"></i> Geri Dön
            </a>
        </div>
    </div>

</asp:Content>