using System;
using System.Configuration;
using System.Data.SqlClient;

public partial class AdminLogin : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack && Session["AdminUser"] != null)
        {
            Response.Redirect("dashboard.aspx");
        }
    }

    protected void btnLogin_Click(object sender, EventArgs e)
    {
        string username = txtUsername.Text.Trim();
        string password = txtPassword.Text.Trim();

        // Simple validation
        if (string.IsNullOrEmpty(username))
        {
            ShowError("Please enter username.");
            return;
        }
        if (string.IsNullOrEmpty(password))
        {
            ShowError("Please enter password.");
            return;
        }

        string connStr = ConfigurationManager.ConnectionStrings["LocalDB"].ConnectionString;

        try
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                string query = "SELECT AdminId, Username, email FROM AdminUsers " +
                               "WHERE (Username = @u OR email = @u) AND password = @p " +
                               "AND (status IS NULL OR status = 'Active' OR status = '1')";

                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    cmd.Parameters.AddWithValue("@u", username);
                    cmd.Parameters.AddWithValue("@p", password);

                    con.Open();
                    using (SqlDataReader rdr = cmd.ExecuteReader())
                    {
                        if (rdr.Read())
                        {
                            Session["AdminId"] = rdr["AdminId"].ToString();
                            Session["AdminUser"] = rdr["Username"].ToString();
                            Session["AdminName"] = rdr["Username"].ToString();
                            Response.Redirect("dashboard.aspx");
                        }
                        else
                        {
                            ShowError("Invalid username or password.");
                        }
                    }
                }
            }
        }
        catch (Exception ex)
        {
            ShowError("Database error: " + Server.HtmlEncode(ex.Message));
        }
    }

    private void ShowError(string msg)
    {
        pnlError.Visible = true;
        litError.Text = msg;
    }
}
