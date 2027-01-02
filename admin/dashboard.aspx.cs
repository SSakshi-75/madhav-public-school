using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

public partial class AdminDashboard : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        var master = Master as AdminMaster;
        if (master != null) master.PageHeading = "Dashboard Overview";

        if (!IsPostBack)
        {
            LoadDashboard();
        }
    }

    private void LoadDashboard()
    {
        string connStr = ConfigurationManager.ConnectionStrings["LocalDB"].ConnectionString;

        try
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                con.Open();

                string countQuery =
                    "SELECT COUNT(*) AS Total, " +
                    "ISNULL(SUM(CASE WHEN Status = 'New' THEN 1 ELSE 0 END), 0) AS NewCnt, " +
                    "ISNULL(SUM(CASE WHEN Status = 'Contacted' THEN 1 ELSE 0 END), 0) AS ContactedCnt, " +
                    "ISNULL(SUM(CASE WHEN Status = 'Resolved' THEN 1 ELSE 0 END), 0) AS ResolvedCnt " +
                    "FROM Contact";

                using (SqlCommand cmd = new SqlCommand(countQuery, con))
                using (SqlDataReader r = cmd.ExecuteReader())
                {
                    if (r.Read())
                    {
                        litTotal.Text = r["Total"].ToString();
                        litNew.Text = r["NewCnt"].ToString();
                        litContacted.Text = r["ContactedCnt"].ToString();
                        litResolved.Text = r["ResolvedCnt"].ToString();
                    }
                }

                string listQuery = "SELECT TOP 8 EnquiryId, FullName, Email, Phone, Status, CreatedAt FROM Contact ORDER BY EnquiryId DESC";
                using (SqlDataAdapter da = new SqlDataAdapter(listQuery, con))
                {
                    DataTable dt = new DataTable();
                    da.Fill(dt);
                    rptRecent.DataSource = dt;
                    rptRecent.DataBind();
                    phEmpty.Visible = dt.Rows.Count == 0;
                }
            }
        }
        catch (Exception ex)
        {
            pnlDbErr.Visible = true;
            litDbErr.Text = "Database error: " + Server.HtmlEncode(ex.Message);
        }
    }

    protected string GetBadgeClass(object status)
    {
        string s = Convert.ToString(status);
        if (s == "Contacted") return "badge-contacted";
        if (s == "Resolved") return "badge-resolved";
        return "badge-new";
    }
}
