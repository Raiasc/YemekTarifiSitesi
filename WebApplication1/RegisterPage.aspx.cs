using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Net;
using System.Net.Mail;

namespace WebApplication1
{
    public partial class RegisterPage : System.Web.UI.Page
    {
        SqlBaglanti bgl = new SqlBaglanti();

        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void BtnRegister_Click(object sender, EventArgs e)
        {
            // 1. Boş alan kontrolü
            if (string.IsNullOrEmpty(TxtKullaniciMail.Text) || string.IsNullOrEmpty(TxtKullaniciSifre.Text) || string.IsNullOrEmpty(TxtKullaniciAdSoyad.Text))
            {
                ClientScript.RegisterStartupScript(this.GetType(), "uyari", "alert('Lütfen tüm alanları doldurun!');", true);
                return;
            }

            // 2. Şifre kontrolü
            if (TxtKullaniciSifre.Text != TxtSifreTekrar.Text)
            {
                ClientScript.RegisterStartupScript(this.GetType(), "uyari", "alert('Şifreler birbiriyle uyuşmuyor!');", true);
                return;
            }

            // 3. Rastgele 6 haneli kod üret
            Random rnd = new Random();
            string dogrulamaKodu = rnd.Next(100000, 999999).ToString();

            try
            {
                // 4. Veritabanına Kaydet
                using (SqlConnection conn = bgl.baglanti())
                {
                    SqlCommand komut = new SqlCommand("Insert into Tbl_Kullanici (KullaniciAdSoyad, KullaniciEposta, KullaniciSifre, KullaniciKod, KullaniciOnay) values (@p1, @p2, @p3, @p4, 0)", conn);
                    komut.Parameters.AddWithValue("@p1", TxtKullaniciAdSoyad.Text);
                    komut.Parameters.AddWithValue("@p2", TxtKullaniciMail.Text);
                    komut.Parameters.AddWithValue("@p3", TxtKullaniciSifre.Text);
                    komut.Parameters.AddWithValue("@p4", dogrulamaKodu);

                    komut.ExecuteNonQuery();
                }

                // 5. E-Posta Gönder
                string fromEmail = Environment.GetEnvironmentVariable("YEMEKTARIFI_SMTP_EMAIL");
                string fromPassword = Environment.GetEnvironmentVariable("YEMEKTARIFI_SMTP_PASSWORD");

                if (string.IsNullOrWhiteSpace(fromEmail) || string.IsNullOrWhiteSpace(fromPassword))
                    throw new InvalidOperationException("SMTP ortam değişkenleri tanımlanmalıdır.");

                using (SmtpClient sc = new SmtpClient("smtp.gmail.com", 587))
                {
                    sc.EnableSsl = true;
                    sc.Credentials = new NetworkCredential(fromEmail, fromPassword);

                    MailMessage mail = new MailMessage();
                    mail.From = new MailAddress(fromEmail, "Yemek Tarifleri");
                    mail.To.Add(TxtKullaniciMail.Text);
                    mail.Subject = "E-Posta Doğrulama";
                    mail.IsBodyHtml = true;
                    mail.Body = "<h2>Hoş Geldiniz!</h2><br/>Hesabınızı doğrulamak için kullanmanız gereken kod: <b>" + dogrulamaKodu + "</b>";

                    sc.Send(mail);
                }

                // 6. Yönlendirme
                Session["OnayMail"] = TxtKullaniciMail.Text;
                Response.Redirect("EmailDogrulama.aspx");
            }
            catch (Exception ex)
            {
                // Hatadaki tırnakları ve alt satıra geçme karakterlerini temizliyoruz ki JS bozulmasın
                string temizHata = ex.Message.Replace("'", "").Replace("\n", " ").Replace("\r", " ");
                ClientScript.RegisterStartupScript(this.GetType(), "hata", "alert('Hata detayı: " + temizHata + "');", true);
            }
        }
    }
}
