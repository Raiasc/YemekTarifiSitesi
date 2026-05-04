<%@ Page Title="Hakkımızda - Lezzet Duragı" Language="C#" MasterPageFile="~/Kullanici.Master" AutoEventWireup="true" CodeBehind="Hakkimizda.aspx.cs" Inherits="WebApplication1.Hakkimizda" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
        /* Beyaz Kutu */
        .hakkimizda-kutu {
            background-color: #fff;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.05); /* Hafif gölge */
            width: 95%;
            margin: 10px auto;
            font-family: 'Segoe UI', sans-serif;
            text-align: center;
        }

        /* Üstteki Görsel (Banner) */
        .hakkimizda-resim {
            width: 100%;
            height: 300px; /* Biraz daha belirgin olması için artırıldı */
            object-fit: cover; 
            border-radius: 8px;
            margin-bottom: 20px;
            border: 1px solid #ddd;
        }

        .hakkimizda-baslik {
            font-size: 26px;
            color: #d35400; /* Turuncu */
            font-weight: bold;
            margin-bottom: 15px;
            text-transform: uppercase;
            letter-spacing: 1px;
        }

        .hakkimizda-metin {
            font-size: 16px;
            color: #555;
            line-height: 1.8; 
            text-align: justify; 
            padding: 0 20px;
            margin-bottom: 20px;
        }

        .alt-slogan {
            margin-top: 20px;
            font-style: italic;
            color: #888;
            font-size: 14px;
            border-top: 1px solid #eee;
            padding-top: 15px;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <div class="hakkimizda-kutu">
        
        <asp:Image ID="Image1" runat="server" CssClass="hakkimizda-resim" ImageUrl="~/Icons/wallpaperflare.com_wallpaper (12).jpg" AlternateText="Mutfak Resmi" />

        <div class="hakkimizda-baslik">BİZ KİMİZ VE AMACIMIZ NE?</div>

        <div class="hakkimizda-metin">
            <p>
                Yemek yapmak sadece bir ihtiyaç değil, aynı zamanda bir sanattır. Bizler, mutfaktaki bu eşsiz serüvende sizlere eşlik etmek amacıyla yola çıkan bir ekibiz. 
                Geleneksel Türk mutfağından dünya lezzetlerine, pratik atıştırmalıklardan en zorlayıcı gurme tariflere kadar geniş bir yelpazede içerik üretiyoruz.
            </p>
            
            <p>
                Sitemizin temel amacı; mutfakta yeni olanlara rehberlik etmek, deneyimli şeflere ise ilham vermektir. Her bir tarifimizi, mutfağınızda 
                en iyi sonucu alabilmeniz için özenle seçiyor ve detaylandırıyoruz. Ölçülerin tam, anlatımın sade olmasına büyük önem veriyoruz.
            </p>

            <p>
                Aşağıda yer alan bilgiler, veri tabanımızdan gelen güncel vizyon ve misyon notlarımızı içermektedir:
            </p>
        </div>

        <asp:DataList ID="DataList1" runat="server" Width="100%">
            <ItemTemplate>
                <div class="hakkimizda-metin" style="background-color:#f9f9f9; padding: 15px; border-left: 5px solid #d35400; border-radius: 4px;">
                    <asp:Label ID="Label1" runat="server" Text='<%# Eval("Metin") %>'></asp:Label>
                </div>
            </ItemTemplate>
        </asp:DataList>

        <div class="alt-slogan">
            "Lezzetli tariflerin ve samimi sofraların buluşma noktası..."
        </div>

    </div>

</asp:Content>