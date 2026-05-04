using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace WebApplication1
{
    public partial class Kullanici : System.Web.UI.MasterPage
    {
        // Veritabanı bağlantı sınıfı
        SqlBaglanti bgl = new SqlBaglanti();

        protected void Page_Load(object sender, EventArgs e)
        {
            // 1. OTURUM KONTROLÜ VE MENÜ GÖRÜNÜRLÜĞÜ
            // Tasarımdaki ID'ler ile backend kontrollerini eşleştiriyoruz
            if (Session["KullaniciId"] == null)
            {
                // MİSAFİR KULLANICI
                if (menuProfil != null) menuProfil.Visible = false;
                if (menuTarifOner != null) menuTarifOner.Visible = false;
                if (menuCikis != null) menuCikis.Visible = false;

                // Eğer tasarımda menuGiris ID'li bir td eklediysen burayı aktif edebilirsin
                // Şu anki tasarımında doğrudan LoginPage.aspx linkleri mevcut.
            }
            else
            {
                // GİRİŞ YAPMIŞ KULLANICI
                if (menuProfil != null) menuProfil.Visible = true;
                if (menuTarifOner != null) menuTarifOner.Visible = true;
                if (menuCikis != null) menuCikis.Visible = true;
            }

            // 2. KATEGORİLERİ VERİTABANINDAN ÇEKME
            if (!IsPostBack)
            {
                KategorileriYukle();
            }
        }

        private void KategorileriYukle()
        {
            try
            {
                SqlCommand komut = new SqlCommand("Select * From Tlb_Kategoriler", bgl.baglanti());
                SqlDataReader oku = komut.ExecuteReader();

                // Tasarımdaki DataList ID'si: DataList1
                DataList1.DataSource = oku;
                DataList1.DataBind();

                oku.Close();
            }
            catch (Exception ex)
            {
                // Hata ayıklama için loglama (Opsiyonel)
                System.Diagnostics.Debug.WriteLine("Hata: " + ex.Message);
            }
            finally
            {
                // Bağlantıyı her durumda kapatıyoruz
                bgl.baglanti().Close();
            }
        }
    }
}