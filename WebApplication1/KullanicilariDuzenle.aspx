<%@ Page Title="" Language="C#" MasterPageFile="~/AdminMaster.Master" AutoEventWireup="true" CodeBehind="KullanicilariDuzenle.aspx.cs" Inherits="WebApplication1.KullanicilariDuzenle" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .tab-container {
            max-width: 900px;
            margin: 20px auto;
            background: #fff;
            border-radius: 10px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.1);
            overflow: hidden;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }

        .tab-menu {
            display: flex;
            background-color: #f1f1f1;
            border-bottom: 2px solid #ddd;
        }

        .tab-btn {
            flex: 1;
            padding: 15px;
            border: none;
            cursor: pointer;
            font-size: 16px;
            font-weight: bold;
            color: #555;
            background-color: inherit;
            transition: 0.3s;
        }

        .tab-btn-active {
            background-color: #fff;
            color: #27ae60;
            border-bottom: 3px solid #27ae60;
        }

        .content-padding {
            padding: 25px;
        }

        .admin-form {
            display: grid;
            gap: 15px;
            margin-bottom: 30px;
            padding: 20px;
            background: #f9f9f9;
            border-radius: 8px;
        }

        .input-group {
            display: flex;
            flex-direction: column;
        }

            .input-group label {
                font-weight: 600;
                margin-bottom: 5px;
            }

        .form-control, .table-input {
            padding: 10px;
            border: 1px solid #ddd;
            border-radius: 5px;
        }

        .table-input {
            width: 90%;
            background: transparent;
        }

            .table-input:focus {
                background: #fff;
                border-color: #27ae60;
            }

        .user-table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }

            .user-table th, .user-table td {
                padding: 12px;
                text-align: left;
                border-bottom: 1px solid #eee;
            }

            .user-table th {
                background-color: #27ae60;
                color: white;
            }

        .btn-action {
            padding: 8px 15px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            font-weight: bold;
            color: white;
        }

        .btn-add {
            background-color: #27ae60;
        }

        .btn-edit {
            background-color: #3498db;
            margin-right: 5px;
        }

        .btn-delete {
            background-color: #e74c3c;
        }

        .btn-action:hover {
            opacity: 0.8;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="tab-container">
        <div class="tab-menu">
            <asp:Button ID="btnTabKullanici" runat="server" Text="Kullanıcıları Düzenle" CssClass="tab-btn tab-btn-active" OnClick="btnTabKullanici_Click" />
            <asp:Button ID="btnTabAdmin" runat="server" Text="Admin Ekle & Düzenle" CssClass="tab-btn" OnClick="btnTabAdmin_Click" />
        </div>

        <div class="content-padding">
            <asp:MultiView ID="MultiView1" runat="server" ActiveViewIndex="0">

                <asp:View ID="ViewKullanicilar" runat="server">
                    <h3>Sistemdeki Kullanıcılar</h3>
                    <table class="user-table">
                        <thead>
                            <tr>
                                <th>ID</th>
                                <th>Kullanıcı Adı Soyadı</th>
                                <th>E-Posta</th>
                                <th>İşlemler</th>
                            </tr>
                        </thead>
                        <tbody>
                            <asp:Repeater ID="RepeaterKullanicilar" runat="server">
                                <ItemTemplate>
                                    <tr>
                                        <td><%# Eval("KullaniciId") %></td>
                                        <td>
                                            <asp:TextBox ID="txtKullaniciAd" runat="server" CssClass="table-input" Text='<%# Eval("KullaniciAdSoyad") %>'></asp:TextBox></td>
                                        <td>
                                            <asp:TextBox ID="txtKullaniciMail" runat="server" CssClass="table-input" Text='<%# Eval("KullaniciEposta") %>'></asp:TextBox></td>
                                        <td>
                                            <asp:Button ID="btnGuncelle" runat="server" Text="Güncelle" CssClass="btn-action btn-edit" CommandArgument='<%# Eval("KullaniciId") %>' OnClick="btnGuncelle_Click" />
                                            <asp:Button ID="btnSil" runat="server" Text="Sil" CssClass="btn-action btn-delete" CommandArgument='<%# Eval("KullaniciId") %>' OnClick="btnSil_Click" />
                                        </td>
                                    </tr>
                                </ItemTemplate>
                            </asp:Repeater>
                        </tbody>
                    </table>
                </asp:View>

                <asp:View ID="ViewAdminler" runat="server">
                    <%-- Sadece Süper Admin bu paneli görebilir --%>
                    <asp:Panel ID="pnlAdminEkleme" runat="server">
                        <div class="admin-form">
                            <h3>Yeni Admin Tanımla</h3>
                            <div class="input-group">
                                <label>Admin Kullanıcı Adı:</label>
                                <asp:TextBox ID="txtAdminAd" runat="server" CssClass="form-control"></asp:TextBox>
                            </div>
                            <div class="input-group">
                                <label>Admin Şifre:</label>
                                <asp:TextBox ID="txtAdminSifre" runat="server" CssClass="form-control" TextMode="Password"></asp:TextBox>
                            </div>
                            <asp:Button ID="btnAdminEkle" runat="server" Text="Admin Ekle" CssClass="btn-action btn-add" OnClick="btnAdminEkle_Click" />
                        </div>
                        <hr />
                    </asp:Panel>

                    <h3>Mevcut Adminler</h3>
                    <table class="user-table">
                        <thead>
                            <tr>
                                <th>ID</th>
                                <th>Admin Adı</th>
                                <th>İşlemler</th>
                            </tr>
                        </thead>
                        <tbody>
                            <asp:Repeater ID="RepeaterAdminler" runat="server">
                                <ItemTemplate>
                                    <tr>
                                        <td><%# Eval("yoneticiId") %></td>
                                        <td><%# Eval("yoneticiAd") %></td>
                                        <td>
                                            <%-- IsSuperAdmin() True dönerse buton görünür, False ise gizlenir --%>
                                            <asp:Button ID="btnAdminSil" runat="server" Text="Yetki Kaldır"
                                                CssClass="btn-action btn-delete"
                                                CommandArgument='<%# Eval("yoneticiId") %>'
                                                OnClick="btnAdminSil_Click"
                                                Visible='<%# IsSuperAdmin() %>' />
                                        </td>
                                    </tr>
                                </ItemTemplate>
                            </asp:Repeater>
                        </tbody>
                    </table>
                </asp:View>
            </asp:MultiView>
        </div>
    </div>
</asp:Content>
