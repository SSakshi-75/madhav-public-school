using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Text.RegularExpressions;
using System.Web.UI.WebControls;

public partial class AdminEnquiries : System.Web.UI.Page
{
    private string ConnStr
    {
        get { return ConfigurationManager.ConnectionStrings["LocalDB"].ConnectionString; }
    }

    protected void Page_Load(object sender, EventArgs e)
    {
        var master = Master as AdminMaster;
        if (master != null) master.PageHeading = "Manage Enquiries";

        if (!IsPostBack)
        {
            BindEnquiries();
        }
    }

    private void BindEnquiries()
    {
        try
        {
            using (SqlConnection con = new SqlConnection(ConnStr))
            using (SqlCommand cmd = new SqlCommand("SELECT EnquiryId, FullName, Email, Phone, Message, Status, CreatedAt FROM Contact ORDER BY EnquiryId DESC", con))
            using (SqlDataAdapter da = new SqlDataAdapter(cmd))
            {
                DataTable dt = new DataTable();
                da.Fill(dt);
                rptEnquiries.DataSource = dt;
                rptEnquiries.DataBind();
                litCount.Text = dt.Rows.Count.ToString();
                phEmpty.Visible = dt.Rows.Count == 0;
            }
        }
        catch (Exception ex)
        {
            ShowAlert("Database error: " + Server.HtmlEncode(ex.Message), true);
        }
    }

    protected void rptEnquiries_ItemCommand(object source, RepeaterCommandEventArgs e)
    {
        int id;
        if (!int.TryParse(Convert.ToString(e.CommandArgument), out id)) return;

        try
        {
            using (SqlConnection con = new SqlConnection(ConnStr))
            {
                con.Open();

                if (e.CommandName == "SetContacted")
                {
                    UpdateStatus(con, id, "Contacted");
                    ShowAlert("Enquiry #" + id + " marked as Contacted.", false);
                }
                else if (e.CommandName == "SetResolved")
                {
                    UpdateStatus(con, id, "Resolved");
                    ShowAlert("Enquiry #" + id + " marked as Resolved.", false);
                }
                else if (e.CommandName == "DeleteRow")
                {
                    using (SqlCommand cmd = new SqlCommand("DELETE FROM Contact WHERE EnquiryId = @id", con))
                    {
                        cmd.Parameters.AddWithValue("@id", id);
                        cmd.ExecuteNonQuery();
                    }
                    ShowAlert("Enquiry #" + id + " deleted.", false);
                }
            }
        }
        catch (Exception ex)
        {
            ShowAlert("Action failed: " + Server.HtmlEncode(ex.Message), true);
        }

        BindEnquiries();
    }

    private void UpdateStatus(SqlConnection con, int id, string newStatus)
    {
        using (SqlCommand cmd = new SqlCommand("UPDATE Contact SET Status = @s WHERE EnquiryId = @id", con))
        {
            cmd.Parameters.AddWithValue("@s", newStatus);
            cmd.Parameters.AddWithValue("@id", id);
            cmd.ExecuteNonQuery();
        }
    }

    private void ShowAlert(string msg, bool isError)
    {
        pnlAlert.Visible = true;
        pnlAlert.CssClass = isError
            ? "alert alert-danger border-0 border-start border-4 border-danger shadow-sm py-2 px-3 small"
            : "alert alert-success border-0 border-start border-4 border-success shadow-sm py-2 px-3 small";
        string icon = isError
            ? "<i class=\"fas fa-exclamation-triangle me-2\"></i>"
            : "<i class=\"fas fa-check-circle me-2\"></i>";
        litAlert.Text = icon + msg;

        string script = "setTimeout(function(){ var el = document.getElementById('" + pnlAlert.ClientID + "'); if(el){ el.style.transition = 'opacity 0.3s ease'; el.style.opacity = '0'; setTimeout(function(){ el.style.display = 'none'; }, 300); } }, 2000);";
        ClientScript.RegisterStartupScript(this.GetType(), "AutoHideAlert", script, true);
    }

    protected string GetBadgeClass(object status)
    {
        string s = Convert.ToString(status);
        if (s == "Contacted") return "badge-contacted";
        if (s == "Resolved") return "badge-resolved";
        return "badge-new";
    }

    protected string CleanDigits(object phone)
    {
        string d = Regex.Replace(Convert.ToString(phone), @"\D", "");
        if (d.Length > 10 && d.StartsWith("91")) d = d.Substring(2);
        return d;
    }
}
