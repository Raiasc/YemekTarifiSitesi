using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace WebApplication1
{
    public partial class KategoriDuzenle : System.Web.UI.Page
    {
        SqlBaglanti bgl = new SqlBaglanti();
        string id = "";

        protected void Page_Load(object sender, EventArgs e)
        {
            
            if (Session["Yonetici"] == null)
            {
                
                Response.Redirect("~/Anasayfa.aspx");
            }

            // ID'yi URL'den alıyoruz (Örn: KategoriDuzenle.aspx?KategoriId=5)
            id = Request.QueryString["kategoriID"];

            if (Page.IsPostBack == false) // Sayfa ilk kez yükleniyorsa
            {
                // ID boş gelirse hata
                if (id != null)
                {
                    SqlCommand komut = new SqlCommand("select * from tlb_Kategoriler where kategoriID=@p1", bgl.baglanti());
                    komut.Parameters.AddWithValue("@p1", id);
                    SqlDataReader rdr = komut.ExecuteReader();
                    while (rdr.Read())
                    {
                        txtkategoriAd.Text = rdr[1].ToString();
                        txtkategoriAdet.Text = rdr[2].ToString();
                    }
                    bgl.baglanti().Close();
                }
            }
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            //Butona basınca ID değişkeni sıfırlandığı için, URL'den tekrar okuyoruz.
            id = Request.QueryString["kategoriID"];

            
            
            SqlCommand komutguncelle = new SqlCommand("update Tlb_Kategoriler set kategoriAd=@p1, kategoriAdet=@p2 where kategoriID=@p3", bgl.baglanti());

            komutguncelle.Parameters.AddWithValue("@p1", txtkategoriAd.Text);
            komutguncelle.Parameters.AddWithValue("@p2", txtkategoriAdet.Text);
            komutguncelle.Parameters.AddWithValue("@p3", id);

            
            komutguncelle.ExecuteNonQuery();

            bgl.baglanti().Close();

            
            
            Response.Redirect("KategoriAdmin.aspx");
        }
    }
}