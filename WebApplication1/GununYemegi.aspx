<%@ Page Title="" Language="C#" MasterPageFile="~/Kullanici.Master" AutoEventWireup="true" CodeBehind="GununYemegi.aspx.cs" Inherits="WebApplication1.GununYemegi" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">

        .gunun-yemegi-kutu {
            background-color: #fff;
            padding: 25px;
            border-radius: 10px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.05);
            margin: 20px auto;
            width: 90%;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            border-left: 6px solid #d35400; /* Sol taraftaki turuncu çizgi */
            position: relative;
        }

        .y-baslik {
            font-size: 26px;
            font-weight: bold;
            color: #d35400;
            margin-bottom: 15px;
            text-transform: uppercase;
            border-bottom: 1px solid #eee;
            padding-bottom: 10px;
        }

        .y-etiket {
            font-weight: bold;
            color: #333;
            font-size: 17px;
            display: block;
            margin-top: 15px;
            margin-bottom: 5px;
        }

        .y-metin {
            color: #555;
            line-height: 1.6;
            font-size: 15px;
            margin: 0;
            text-align: justify;
        }

        .y-footer {
            margin-top: 25px;
            padding-top: 15px;
            border-top: 1px dashed #ccc;
            display: flex;
            justify-content: space-between;
            font-size: 14px;
            color: #777;
        }

        /* Resim Stili */
        .y-resim {
            width: 100%;
            height: 300px;
            object-fit: cover; /* Resmi kutuya sığdırır, sündürmez */
            border-radius: 5px;
            margin-bottom: 15px;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <asp:DataList ID="DataList2" runat="server" Width="100%">
        <ItemTemplate>
            
            <div class="gunun-yemegi-kutu">
                
                <div class="y-baslik">
                    <asp:Label ID="Label3" runat="server" Text='<%# Eval("gununYemegiAd") %>'></asp:Label>
                </div>

               

                <span class="y-etiket">Malzemeler:</span>
                <p class="y-metin">
                    <asp:Label ID="Label6" runat="server" Text='<%# Eval("gununYemegiMalzeme") %>'></asp:Label>
                </p>

                <span class="y-etiket">Yapılışı:</span>
                <p class="y-metin">
                    <asp:Label ID="Label5" runat="server" Text='<%# Eval("gununYemegiTarif") %>'></asp:Label>
                </p>

                <div class="y-footer">
                    <div>
                        <strong>Puan:</strong> 
                        <asp:Label ID="Label1" runat="server" Text='<%# Eval("gununYemegiPuan") %>'></asp:Label> / 10
                    </div>
                    <div>
                        <strong>Tarih:</strong> 
                        <asp:Label ID="Label7" runat="server" Text='<%# Eval("gununYemegiTarih") %>'></asp:Label>
                    </div>
                </div>

            </div>

        </ItemTemplate>
    </asp:DataList>

</asp:Content>