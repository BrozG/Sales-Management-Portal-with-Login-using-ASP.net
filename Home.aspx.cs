using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Text;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class Home : System.Web.UI.Page
{
    public StringBuilder Announcements = new StringBuilder();
    public string Greeting = "Welcome!";
    public string RoleLabel = "Team Member";
    public string TodayText = "";
    protected void Page_Load(object sender, EventArgs e)
    {
        try
        {
            bool isAuth = Session["IsAuth"] != null && Convert.ToBoolean(Session["IsAuth"]);
            if (isAuth)
            {
                string userName = Convert.ToString(Session["username"]);
                string role = Convert.ToString(Session["role"]);
                Greeting = BuildGreeting(userName);
                RoleLabel = string.IsNullOrWhiteSpace(role) ? "Team Member" : role.ToUpper() + " User";
                TodayText = DateTime.Now.ToString("dddd, MMM d, yyyy");

                if (string.Equals(role, "SALES", StringComparison.OrdinalIgnoreCase))
                {
                    try
                    {
                        SqlConnection conn = new SqlConnection(System.Configuration.ConfigurationManager.ConnectionStrings["SalesConnectionString"].ConnectionString);
                        SqlCommand cmd = new SqlCommand("select Message from Announcement_table where datetime =CONVERT(CHAR(23),CONVERT(DATETIME,GetDate(),101),121)", conn);

                        try
                        {
                            Announcements = new StringBuilder();
                            conn.Open();
                            SqlDataReader dr = cmd.ExecuteReader();
                            int i = 1;
                            while (dr.Read())
                            {
                                Announcements.Append(i++);
                                Announcements.Append(")");
                                Announcements.Append(dr["Message"].ToString());
                                Announcements.Append("&nbsp;&nbsp;");
                            }
                            if (Announcements.Length == 0)
                            {
                                Announcements.Append("No announcements today.");
                            }
                        }
                        catch (Exception ex)
                        {

                        }
                        finally
                        {
                            conn.Close();
                        }


                    }
                    catch (Exception ex)
                    {

                    }
                }

            }
            else
            {
                Response.Redirect("Login.aspx");
            }
        }
        catch (Exception EX)
        {

            Response.Redirect("Login.aspx");
        }
        
    }

    private string BuildGreeting(string userName)
    {
        int hour = DateTime.Now.Hour;
        string prefix = hour < 12 ? "Good morning" : hour < 18 ? "Good afternoon" : "Good evening";

        if (string.IsNullOrWhiteSpace(userName))
        {
            return prefix + "!";
        }

        return prefix + ", " + userName + "!";
    }
}