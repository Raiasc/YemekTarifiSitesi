using System;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace WebApplication1
{
    public partial class TarifOner : System.Web.UI.Page
    {
        SqlBaglanti bgl = new SqlBaglanti();

        public void Temizle()
        {
            txtTarifAd.Text = "";
            txtMalzemeler.Text = "";
            txtTarifOneren.Text = "";
            txtYapilis.Text = "";
            txtMailAdresi.Text = "";
            txtPorsiyon.Text = "";
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Yemek Tiplerini Getir
                SqlCommand cmdTip = new SqlCommand("Select * From Tbl_YemekTipleri", bgl.baglanti());
                SqlDataReader drTip = cmdTip.ExecuteReader();
                drpYemekTipi.DataTextField = "YemekTipAd";
                drpYemekTipi.DataValueField = "YemekTipId";
                drpYemekTipi.DataSource = drTip;
                drpYemekTipi.DataBind();
                bgl.baglanti().Close();
            }
        }

        protected void btnTarifOner_Click(object sender, EventArgs e)
        {
            string resimYolu = "";
            if (FileUploadResim.HasFile)
            {
                FileUploadResim.SaveAs(Server.MapPath("~/Images/" + FileUploadResim.FileName));
                resimYolu = "~/Images/" + FileUploadResim.FileName;
            }

            // GÜNCEL SORGU: TarifPorsiyon sütunu (@p10) eklendi
            SqlCommand cmd = new SqlCommand(@"insert into Tbl_Tarifler 
                (tarifAd, tarifMalzeme, tarifYapilis, tarifResim, tarifSahip, tarifSahipMail, tarifOnay, KullaniciId, YemekTipId, TarifPorsiyon) 
                values (@p1, @p2, @p3, @p4, @p5, @p6, @p7, @p8, @p9, @p10)", bgl.baglanti());

            cmd.Parameters.AddWithValue("@p1", txtTarifAd.Text);
            cmd.Parameters.AddWithValue("@p2", txtMalzemeler.Text);
            cmd.Parameters.AddWithValue("@p3", txtYapilis.Text);
            cmd.Parameters.AddWithValue("@p4", resimYolu);
            cmd.Parameters.AddWithValue("@p5", txtTarifOneren.Text);
            cmd.Parameters.AddWithValue("@p6", txtMailAdresi.Text);
            cmd.Parameters.AddWithValue("@p7", 0); // Onay bekliyor
            cmd.Parameters.AddWithValue("@p8", Session["KullaniciId"] ?? (object)DBNull.Value);
            cmd.Parameters.AddWithValue("@p9", drpYemekTipi.SelectedValue);
            cmd.Parameters.AddWithValue("@p10", txtPorsiyon.Text); // Porsiyon verisi

            cmd.ExecuteNonQuery();
            bgl.baglanti().Close();

            Response.Write("<script>alert('Tarifiniz başarıyla alınmıştır. Sistemdeki porsiyon: " + txtPorsiyon.Text + "');</script>");
            Temizle();
        }
    }
}