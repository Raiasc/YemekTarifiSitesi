<%@ Page Title="" Language="C#" MasterPageFile="~/AdminMaster.Master" AutoEventWireup="true" CodeBehind="HakkimizAdmin.aspx.cs" Inherits="WebApplication1.HakkimizAdmin" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
        .admin-panel-kutu {
            background-color: #fff;
            padding: 20px;
            border-radius: 10px;
            box-shadow: 0 4px 10px rgba(0,0,0,0.1);
            margin: 20px auto;
            width: 90%;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }

        .panel-baslik {
            font-size: 20px;
            font-weight: bold;
            color: #663399; /* Mor */
            border-bottom: 2px solid #ff8c00; /* Turuncu */
            padding-bottom: 10px;
            margin-bottom: 20px;
            text-transform: uppercase;
        }

        .metin-alani {
            width: 100%;
            height: 300px;
            padding: 15px;
            border: 1px solid #ddd;
            border-radius: 5px;
            font-size: 14px;
            line-height: 1.6;
            resize: vertical; /* Sadece dikey büyütülebilir */
            outline: none;
            box-sizing: border-box;
        }

        .metin-alani:focus {
            border-color: #663399;
            box-shadow: 0 0 5px rgba(102, 51, 153, 0.2);
        }

        .btn-guncelle {
            background: linear-gradient(to right, #ff8c00, #ff4500);
            color: white;
            border: none;
            padding: 12px 30px;
            border-radius: 25px;
            font-weight: bold;
            cursor: pointer;
            font-size: 16px;
            margin-top: 20px;
            transition: all 0.3s ease;
            display: block;
            margin-left: auto;
            margin-right: auto;
        }

        .btn-guncelle:hover {
            transform: scale(1.05);
            box-shadow: 0 5px 15px rgba(255, 140, 0, 0.4);
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="admin-panel-kutu">
        <div class="panel-baslik">Hakkımızda Metni Düzenleme</div>
        
        <asp:TextBox ID="TxtHakkimizda" runat="server" TextMode="MultiLine" CssClass="metin-alani" placeholder="Hakkımızda metnini buraya yazın..."></asp:TextBox>
        
        <asp:Button ID="BtnGuncelle" runat="server" Text="METNİ GÜNCELLE" CssClass="btn-guncelle" OnClick="BtnGuncelle_Click" />
    </div>
</asp:Content>