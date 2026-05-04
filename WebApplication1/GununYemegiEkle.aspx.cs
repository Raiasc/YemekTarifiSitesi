using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace WebApplication1
{
    public partial class GununYemegiEkle : System.Web.UI.Page
    {
        SqlBaglanti bgl = new SqlBaglanti();
        string id = "";
        string islem = "";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["Yonetici"] == null) Response.Redirect("~/LoginPage.aspx");

            // SEÇME İŞLEMİ (URL'den parametre yakalama)
            id = Request.QueryString["Yemekid"];
            islem = Request.QueryString["islem"];

            if (islem == "sec")
            {
                // 1. Önce seçilen yemeğin bilgilerini Tbl_Yemekler'den alalım
                // 2. Sonra Tbl_GununYemegi'ne eklemek.

                SqlCommand komutEkle = new SqlCommand("INSERT INTO Tbl_GununYemekleri (gununYemegiAd, gununYemegiMalzeme, gununYemegiTarif, gununYemegiPuan, gununYemegiTarih) SELECT yemekAd, yemekMalzeme, yemekTarif, yemekPuan, GETDATE() FROM Tlb_Yemekler WHERE yemekID=@p1", bgl.baglanti());

                komutEkle.Parameters.AddWithValue("@p1", id);
                komutEkle.ExecuteNonQuery();
                bgl.baglanti().Close();

                // İşlem bitince Admin sayfasına geri dön
                Response.Redirect("GununYemegiAdmin.aspx");
            }

            
            if (Page.IsPostBack == false)
            {
                SqlCommand komut = new SqlCommand("Select * From Tlb_Yemekler", bgl.baglanti());
                SqlDataReader dr = komut.ExecuteReader();
                Repeater1.DataSource = dr;
                Repeater1.DataBind();
                bgl.baglanti().Close();
            }
        }
    }
}