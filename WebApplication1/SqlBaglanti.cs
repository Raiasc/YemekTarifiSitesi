using System.Data.SqlClient;
using System.Configuration;

namespace WebApplication1
{
    public class SqlBaglanti
    {
        private string connString = ConfigurationManager.ConnectionStrings["YemekTDb"].ConnectionString;

        public SqlConnection baglanti()
        {
            SqlConnection con = new SqlConnection(connString);
            con.Open();

            // Komut bitince otomatik kapanması için
            SqlCommand dummy = new SqlCommand();
            dummy.Connection = con;
            dummy.Dispose();

            return con;
        }
    }
}
//namespace WebApplication1
//{
//    public class SqlBaglanti
//    {
//        public SqlConnection baglanti()
//        {
//            // Bağlantı cümlesini Web.config dosyasından çekiyoruz
//            string connString = ConfigurationManager.ConnectionStrings["YemekTDb"].ConnectionString;

//            SqlConnection baglan = new SqlConnection(connString);

//            // Bağlantı kapalıysa açıyoruz
//            if (baglan.State == System.Data.ConnectionState.Closed)
//            {
//                baglan.Open();
//            }

//            return baglan;
//        }
//    }
//}
