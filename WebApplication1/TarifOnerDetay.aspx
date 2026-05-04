<%@ Page Title="" Language="C#" MasterPageFile="~/AdminMaster.Master" AutoEventWireup="true" CodeBehind="TarifOnerDetay.aspx.cs" Inherits="WebApplication1.TarifOnerDetay" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .form-container { max-width: 800px; margin: 30px auto; background-color: #fff; border-radius: 8px; box-shadow: 0 0 20px rgba(0,0,0,0.1); overflow: hidden; font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; }
        .form-header { background: linear-gradient(to right, #27ae60, #2ecc71); padding: 20px; color: white; font-size: 20px; font-weight: bold; text-align: center; text-transform: uppercase; }
        .form-body { padding: 25px; }
        .form-group { margin-bottom: 15px; }
        .form-label { display: block; font-weight: 600; margin-bottom: 5px; color: #333; }
        .form-control-custom { width: 100%; padding: 10px; border: 1px solid #ddd; border-radius: 5px; font-size: 14px; box-sizing: border-box; }
        .form-row { display: flex; gap: 20px; flex-wrap: wrap; }
        .form-col { flex: 1; min-width: 200px; }
        .btn-onayla { width: 100%; padding: 12px; background-color: #27ae60; color: white; border: none; border-radius: 5px; font-size: 16px; font-weight: bold; cursor: pointer; margin-bottom: 10px; transition: 0.3s; }
        .btn-onayla:hover { background-color: #219150; }
        .btn-reddet { width: 100%; padding: 12px; background-color: #e74c3c; color: white; border: none; border-radius: 5px; font-size: 16px; font-weight: bold; cursor: pointer; transition: 0.3s; }
        .btn-reddet:hover { background-color: #c0392b; }
        .resim-onizleme { text-align: center; margin-bottom: 15px; }
        .img-preview { max-width: 100%; height: 250px; object-fit: cover; border-radius: 8px; border: 3px solid #eee; }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="form-container">
        <div class="form-header">Tarif Onay & Düzenleme Paneli</div>
        <div class="form-body">
            <div class="form-group">
                <span class="form-label">Tarif Adı:</span>
                <asp:TextBox ID="txtTarifAd" runat="server" CssClass="form-control-custom"></asp:TextBox>
            </div>

            <div class="form-row">
                <div class="form-col form-group">
                    <span class="form-label">Öneren Kişi:</span>
                    <asp:TextBox ID="txtOneren" runat="server" CssClass="form-control-custom"></asp:TextBox>
                </div>
                <div class="form-col form-group">
                    <span class="form-label">Mail Adresi:</span>
                    <asp:TextBox ID="txtMail" runat="server" CssClass="form-control-custom"></asp:TextBox>
                </div>
            </div>

            <div class="form-group">
                <span class="form-label">Malzemeler:</span>
                <asp:TextBox ID="txtMalzemeler" runat="server" CssClass="form-control-custom" TextMode="MultiLine" Height="100px"></asp:TextBox>
            </div>

            <div class="form-group">
                <span class="form-label">Yapılışı:</span>
                <asp:TextBox ID="txtYapilis" runat="server" CssClass="form-control-custom" TextMode="MultiLine" Height="120px"></asp:TextBox>
            </div>

            <div class="form-row">
                <div class="form-col form-group">
                    <span class="form-label">Resim Yolu:</span>
                    <asp:TextBox ID="txtResim" runat="server" CssClass="form-control-custom"></asp:TextBox>
                </div>
                <div class="form-col form-group">
                    <span class="form-label">Kategori (Mutfak):</span>
                    <asp:DropDownList ID="DropDownList1" runat="server" CssClass="form-control-custom"></asp:DropDownList>
                </div>
                <div class="form-col form-group">
                    <span class="form-label">Yemek Tipi (İlgi Alanı):</span>
                    <asp:DropDownList ID="drpYemekTipi" runat="server" CssClass="form-control-custom"></asp:DropDownList>
                </div>
            </div>

            <div class="resim-onizleme">
                <asp:Image ID="Image1" runat="server" CssClass="img-preview" />
            </div>

            <asp:Button ID="btnOnayla" runat="server" Text="Tarifi Onayla ve Yayınla" CssClass="btn-onayla" OnClick="btnOnayla_Click" />
            <asp:Button ID="BtnSil" runat="server" Text="Tarifi Reddet ve Sil" CssClass="btn-reddet" OnClick="btnReddet_Click" />
        </div>
    </div>
</asp:Content>