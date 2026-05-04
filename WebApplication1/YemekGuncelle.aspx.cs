using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace WebApplication1
{
    public partial class YemekGuncelle : System.Web.UI.Page
    {
        SqlBaglanti bgl = new SqlBaglanti();
        string id = "";

        protected void Page_Load(object sender, EventArgs e)
        {
            id = Request.QueryString["Yemekid"];

            if (Session["Yonetici"] == null)
            {
                Response.Redirect("~/Anasayfa.aspx");
            }

            if (Page.IsPostBack == false)
            {
                // Kategorileri DropDownList'e Doldurma
                SqlCommand komutKategori = new SqlCommand("Select * From Tlb_Kategoriler", bgl.baglanti());
                SqlDataReader drKategori = komutKategori.ExecuteReader();

                DropDownListKategori.DataTextField = "KategoriAd";
                DropDownListKategori.DataValueField = "Kategoriid";

                DropDownListKategori.DataSource = drKategori;
                DropDownListKategori.DataBind();
                bgl.baglanti().Close();

                // Yemek Bilgilerini Getirme
                
                SqlCommand komut = new SqlCommand("Select yemekAd, yemekMalzeme, yemekTarif, yemekResmi, kategoriId From Tlb_Yemekler where yemekID=@p1", bgl.baglanti());
                komut.Parameters.AddWithValue("@p1", id);
                SqlDataReader dr = komut.ExecuteReader();

                while (dr.Read())
                {
                    TextBoxYemekAd.Text = dr[0].ToString();
                    TextBoxMalzeme.Text = dr[1].ToString();
                    TextBoxTarif.Text = dr[2].ToString();

                   
                    string resimVerisi = dr["yemekResmi"].ToString();
                    if (!string.IsNullOrEmpty(resimVerisi))
                    {
                        
                        ImageMevcut.ImageUrl = resimVerisi;
                    }
                    else
                    {
                        // Eğer resim yoksa varsayılan bir görsel göster
                        ImageMevcut.ImageUrl = "~/Icons/resimyok.png";
                    }

                    DropDownListKategori.SelectedValue = dr[4].ToString();
                }
                bgl.baglanti().Close();
            }
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            id = Request.QueryString["Yemekid"];

            // Mevcut resim yolunu sakla
            string resimYolu = ImageMevcut.ImageUrl;

            if (FileUpload1.HasFile)
            {
                // Dosyayı kaydet 
                FileUpload1.SaveAs(Server.MapPath("~/Icons/" + FileUpload1.FileName));
                resimYolu = "~/Icons/" + FileUpload1.FileName;
            }

           
            SqlCommand komut = new SqlCommand("Update Tlb_Yemekler set yemekAd=@p1, yemekMalzeme=@p2, yemekTarif=@p3, kategoriID=@p4, yemekResmi=@p6 where yemekID=@p5", bgl.baglanti());

            komut.Parameters.AddWithValue("@p1", TextBoxYemekAd.Text);
            komut.Parameters.AddWithValue("@p2", TextBoxMalzeme.Text);
            komut.Parameters.AddWithValue("@p3", TextBoxTarif.Text);
            komut.Parameters.AddWithValue("@p4", DropDownListKategori.SelectedValue);
            komut.Parameters.AddWithValue("@p5", id);
            komut.Parameters.AddWithValue("@p6", resimYolu);

            komut.ExecuteNonQuery();
            bgl.baglanti().Close();

            Response.Redirect("YemeklerDuzenle.aspx");
        }
    }
}