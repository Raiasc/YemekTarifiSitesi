using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Text.RegularExpressions;
using System.Web.UI.WebControls;

namespace WebApplication1
{
    public partial class YemekDetay : System.Web.UI.Page
    {
        SqlBaglanti bgl = new SqlBaglanti();
        string yemekid = "";
        static string orijinalMalzemeler = "";

        protected void Page_Load(object sender, EventArgs e)
        {
            yemekid = Request.QueryString["yemekid"];
            if (!IsPostBack)
            {
                VeriGetir();
            }
        }

        void VeriGetir()
        {
            SqlCommand cmd = new SqlCommand("Select * From Tlb_Yemekler where yemekID=@p1", bgl.baglanti());
            cmd.Parameters.AddWithValue("@p1", yemekid);
            SqlDataReader dr = cmd.ExecuteReader();
            if (dr.Read())
            {
                Label3.Text = dr["yemekAd"].ToString();
                orijinalMalzemeler = dr["yemekMalzeme"].ToString();
                lblAdimlar.Text = dr["yemekTarif"].ToString();

                // İlk yüklemede renklendir
                lblMalzemelerDinamik.Text = AlerjenRenklendir(orijinalMalzemeler);
            }
            bgl.baglanti().Close();

            // Yorumları Listeleme
            SqlCommand cmd2 = new SqlCommand("Select * From Tbl_Yorumlar where yemekID=@p2", bgl.baglanti());
            cmd2.Parameters.AddWithValue("@p2", yemekid);
            SqlDataReader dr2 = cmd2.ExecuteReader();
            DataList2.DataSource = dr2;
            DataList2.DataBind();
            bgl.baglanti().Close();
        }

        protected void btnHesapla_Click(object sender, EventArgs e)
        {
            if (string.IsNullOrEmpty(txtPorsiyon.Text)) return;

            double yeniPorsiyon = Convert.ToDouble(txtPorsiyon.Text);
            double varsayilanPorsiyon = 4.0;

            string pattern = @"(\d+)";
            string guncelListe = Regex.Replace(orijinalMalzemeler, pattern, m =>
            {
                double eskiMiktar = double.Parse(m.Value);
                double yeniMiktar = (eskiMiktar / varsayilanPorsiyon) * yeniPorsiyon;
                return yeniMiktar.ToString("0.##");
            });

            lblMalzemelerDinamik.Text = AlerjenRenklendir(guncelListe);

            if (pnlChecklist.Visible) DoldurChecklist(guncelListe);
        }

        public string AlerjenRenklendir(string liste)
        {
            if (string.IsNullOrEmpty(liste)) return liste;

            // En geniş kapsamlı varyasyon listesi
            var alerjenler = new List<string> {
                "soğan", "sogan", "söğan", "süt", "sut", "yumurta", "fıstık", "fistik",
                "gluten", "sarımsak", "sarimsak", "baharat", "ceviz", "susam", "hardal",
                "soya", "kereviz", "bakla", "deniz ürünü", "deniz urunu"
            };

            string birlesikDesen = "(" + string.Join("|", alerjenler) + ")";

            // Eşleşme kontrolü (Alerjen var mı?)
            bool alerjenVarMi = Regex.IsMatch(liste, birlesikDesen, RegexOptions.IgnoreCase | RegexOptions.CultureInvariant);

            if (alerjenVarMi)
            {
                pnlAlerjenUyari.Visible = true; // Sayfadaki kırmızı paneli aç
                // Alert uyarısı
                ClientScript.RegisterStartupScript(this.GetType(), "AlerjenAlert", "alert('⚠️ DİKKAT: Bu tarif alerjen maddeler içeriyor!');", true);
            }
            else
            {
                pnlAlerjenUyari.Visible = false;
            }

            // Renklendirme yap ve döndür
            return Regex.Replace(liste, birlesikDesen,
                "<span style='color:red; font-weight:bold;'>$0</span>",
                RegexOptions.IgnoreCase | RegexOptions.CultureInvariant);
        }

        protected void btnHazirlikAc_Click(object sender, EventArgs e)
        {
            pnlChecklist.Visible = true;
            btnHazirlikAc.Visible = false;
            // Temizleme yaparak checklist doldur
            string temizListe = Regex.Replace(lblMalzemelerDinamik.Text, "<.*?>", string.Empty);
            DoldurChecklist(temizListe);
        }

        void DoldurChecklist(string listeMetni)
        {
            cblMalzemeler.Items.Clear();
            string[] liste = listeMetni.Split(',');
            foreach (string m in liste)
            {
                if (!string.IsNullOrWhiteSpace(m))
                    cblMalzemeler.Items.Add(new ListItem(m.Trim()));
            }
        }

        protected void btnHazirlikKapat_Click(object sender, EventArgs e)
        {
            pnlChecklist.Visible = false;
            btnHazirlikAc.Visible = true;
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            SqlCommand cmd = new SqlCommand("insert into Tbl_Yorumlar (yorumAdSoyad, yorumMail, yorumIcerik, yemekID, KullaniciId) values (@p1,@p2,@p3,@p4,@p5)", bgl.baglanti());
            cmd.Parameters.AddWithValue("@p1", txtAdSoyad.Text);
            cmd.Parameters.AddWithValue("@p2", txtMail.Text);
            cmd.Parameters.AddWithValue("@p3", txtYorum.Text);
            cmd.Parameters.AddWithValue("@p4", yemekid);
            cmd.Parameters.AddWithValue("@p5", Session["KullaniciId"] ?? (object)DBNull.Value);
            cmd.ExecuteNonQuery();
            bgl.baglanti().Close();
            Response.Redirect(Request.RawUrl);
        }
    }
}