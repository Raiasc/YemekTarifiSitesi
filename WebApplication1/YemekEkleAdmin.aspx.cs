using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace WebApplication1
{
    public partial class YemekEkleAdmin : System.Web.UI.Page
    {
        SqlBaglanti bgl = new SqlBaglanti();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["Yonetici"] == null)
            {
                
                Response.Redirect("~/Anasayfa.aspx");
            }

            if (Page.IsPostBack == false)
            {
                // KATEGORİLERİ DROP DOWN LIST'E ÇEKME
                // Bu kısım sayesinde admin ID girmek zorunda kalmaz, listeden isim seçer.
                
                SqlCommand komut = new SqlCommand("Select * From Tlb_Kategoriler", bgl.baglanti());
                SqlDataReader dr = komut.ExecuteReader();

                DropDownListKategori.DataTextField = "kategoriAd"; // Ekranda görünecek isim
                DropDownListKategori.DataValueField = "kategoriID"; // Arka planda tutulacak ID

                DropDownListKategori.DataSource = dr;
                DropDownListKategori.DataBind();
            }
        }

        protected void BtnEkle_Click(object sender, EventArgs e)
        {
            
            SqlCommand komut = new SqlCommand("insert into Tlb_yemekler (yemekAd,yemekMalzeme,yemekTarif,yemekTarih,yemekPuan,kategoriID) values (@p1,@p2,@p3,@p4,@p5,@p6)", bgl.baglanti());

            
            komut.Parameters.AddWithValue("@p1", TextBoxYemekAd.Text);
            komut.Parameters.AddWithValue("@p2", TextBoxMalzeme.Text);
            komut.Parameters.AddWithValue("@p3", TextBoxTarif.Text);
            komut.Parameters.AddWithValue("@p4", TextBoxTarih.Text);
            komut.Parameters.AddWithValue("@p5", TextBoxPuan.Text);

            
            komut.Parameters.AddWithValue("@p6", DropDownListKategori.SelectedValue);

            
            komut.ExecuteNonQuery();
            bgl.baglanti().Close();

            Temizle();

            
            
            Response.Write("<script>alert('Yemek Başarıyla Eklendi!');</script>");
        }
        void Temizle()
        {
            TextBoxYemekAd.Text = "";
            TextBoxMalzeme.Text = "";
            TextBoxTarif.Text = "";
            TextBoxTarih.Text = "";
            TextBoxPuan.Text = "";

            // Kategori seçimini en başa (ilk sıraya) döndürür
            if (DropDownListKategori.Items.Count > 0)
            {
                DropDownListKategori.SelectedIndex = 0;
            }
        }
    }
}