<%@ Page Title="" Language="C#" MasterPageFile="~/AdminMaster.Master" AutoEventWireup="true" CodeBehind="Yorumlar.aspx.cs" Inherits="WebApplication1.Yorumlar" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .admin-container {
            width: 95%; margin: 30px auto; background-color: #fff;
            border-radius: 8px; box-shadow: 0 4px 15px rgba(0,0,0,0.1); overflow: hidden;
            font-family: 'Segoe UI', sans-serif;
        }
        .panel-baslik {
            background: linear-gradient(to right, #9b59b6, #8e44ad); /* Mor Başlık */
            padding: 15px 20px; color: white; font-size: 18px; font-weight: 600;
        }
        .custom-table { width: 98%; 
border-collapse: collapse; }
        
        .custom-table th { 
            background-color: #f8f9fa; color: #555; padding: 15px; text-align: left; 
            border-bottom: 2px solid #ddd;
        }
        
        .custom-table td { 
            padding: 12px 15px; border-bottom: 1px solid #f0f0f0; color: #333; 
            vertical-align: middle; /* Kaymayı önleyen sihirli kod budur */
        }
        
        .custom-table tr:hover { background-color: #fcfcfc; }
        
        /* Rozetler */
        .badge-status { padding: 5px 10px; border-radius: 15px; font-size: 12px; font-weight: bold; display: inline-block; }
        .bg-wait { background-color: #ffeaa7; color: #d35400; } 
        .bg-ok { background-color: #55efc4; color: #00b894; } 

        /* Butonlar - Düzeltilmiş Kısım */
        .btn-islem { 
            display: inline-flex;       /* İkonu tam ortalamak için */
            align-items: center;        /* Dikey ortalama */
            justify-content: center;    /* Yatay ortalama */
            width: 35px;                /* Sabit genişlik (Kare olması için) */
            height: 35px;               /* Sabit yükseklik */
            border-radius: 5px;         /* Hafif yuvarlak köşeler */
            color: white; 
            margin-right: 5px; 
            font-size: 14px; 
            text-decoration: none;      /* Alt çizgiyi kaldır */
            transition: all 0.3s ease;  /* Yumuşak geçiş efekti */
            border: none;
        }
        
        /* Buton üzerine gelince efekt */
        .btn-islem:hover {
            transform: scale(1.1);      /* Hafif büyüme */
            color: white;               /* Link renginin değişmesini önle */
            opacity: 0.9;
        }

        .btn-sil { background-color: #ff7675; box-shadow: 0 2px 5px rgba(255, 118, 117, 0.4); }
        .btn-guncelle { background-color: #74b9ff; box-shadow: 0 2px 5px rgba(116, 185, 255, 0.4); }
        .auto-style2 {
            width: 12%;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <div class="admin-container">
        <div class="panel-baslik">
            <i class="fas fa-comments"></i> YORUM LİSTESİ VE ONAY İŞLEMLERİ
        </div>
        
        <table class="custom-table">
            <thead>
                <tr>
                    <th style="width:20%">Yorum Yapan</th>
                    <th style="width:40%">Yorum Özeti</th> 
                    <th style="width:15%">Tarih</th>
                    <th class="auto-style2">Durum</th>
                    <th style="width:10%">İşlemler</th>
                </tr>
            </thead>
            <tbody>
                <asp:Repeater ID="Repeater1" runat="server">
                    <ItemTemplate>
                        <tr>
                            <td><strong><%# Eval("yorumAdSoyad") %></strong></td>
                            <td>
                                <%# Eval("yorumIcerik").ToString().Length > 30 ? Eval("yorumIcerik").ToString().Substring(0, 30) + "..." : Eval("yorumIcerik") %>
                            </td>
                            <td><%# Eval("yorumTarih") %></td>
                            <td>
                                <span class='badge-status <%# Eval("yorumOnay").ToString() == "True" ? "bg-ok" : "bg-wait" %>'>
                                    <%# Eval("yorumOnay").ToString() == "True" ? "Yayında" : "Onay Bekliyor" %>
                                </span>
                            </td>
                            <td>
                                <a href="Yorumlar.aspx?silid=<%#Eval("yorumID")%>&islem=sil" class="btn-islem btn-sil" onclick="return confirm('Yorumu silmek istediğinize emin misiniz?')">
                                    <i class="fas fa-trash"></i>
                                </a>
                                <a href="YorumDetay.aspx?id=<%#Eval("yorumID")%>" class="btn-islem btn-guncelle">
                                    <i class="fas fa-edit"></i>
                                </a>
                            </td>
                        </tr>
                    </ItemTemplate>
                </asp:Repeater>
            </tbody>
        </table>
    </div>

</asp:Content>