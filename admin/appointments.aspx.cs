using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Text.RegularExpressions;
using System.Web.UI.WebControls;

public partial class AdminAppointments : System.Web.UI.Page
{
    private string ConnStr
    {
        get { return ConfigurationManager.ConnectionStrings["LocalDB"].ConnectionString; }
    }

    protected void Page_Load(object sender, EventArgs e)
    {
        var master = Master as AdminMaster;
        if (master != null) master.PageHeading = "Manage Appointments";

        if (!IsPostBack)
        {
            BindAppointments();
        }
    }

    private void BindAppointments()
    {
        string search = txtSearch.Text.Trim();
        string status = ddlStatus.SelectedValue;

        try
        {
            using (SqlConnection con = new SqlConnection(ConnStr))
            using (SqlCommand cmd = new SqlCommand())
            {
                cmd.Connection = con;
                string sql = "SELECT AppointmentId, Department, PatientName, Phone, PreferredDate, Status, CreatedAt FROM Appointments WHERE 1=1";

                if (!string.IsNullOrEmpty(search))
                {
                    sql += " AND (PatientName LIKE @q OR Phone LIKE @q OR Department LIKE @q)";
                    cmd.Parameters.AddWithValue("@q", "%" + search + "%");
                }
                if (!string.IsNullOrEmpty(status))
                {
                    sql += " AND Status = @s";
                    cmd.Parameters.AddWithValue("@s", status);
                }

                sql += " ORDER BY AppointmentId DESC";
                cmd.CommandText = sql;

                using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                {
                    DataTable dt = new DataTable();
                    da.Fill(dt);
                    rptAppointments.DataSource = dt;
                    rptAppointments.DataBind();
                    litCount.Text = dt.Rows.Count.ToString();
                    phEmpty.Visible = dt.Rows.Count == 0;
                }
            }
        }
        catch (Exception ex)
        {
            ShowAlert("Database error: " + Server.HtmlEncode(ex.Message), true);
        }
    }

    protected void btnFilter_Click(object sender, EventArgs e)
    {
        BindAppointments();
    }

    protected void btnReset_Click(object sender, EventArgs e)
    {
        txtSearch.Text = "";
        ddlStatus.SelectedIndex = 0;
        BindAppointments();
    }

    protected void rptAppointments_ItemCommand(object source, RepeaterCommandEventArgs e)
    {
        int id;
        if (!int.TryParse(Convert.ToString(e.CommandArgument), out id)) return;

        try
        {
            using (SqlConnection con = new SqlConnection(ConnStr))
            {
                con.Open();

                if (e.CommandName == "SetConfirmed")
                {
                    UpdateStatus(con, id, "Confirmed");
                    ShowAlert("Appointment #" + id + " marked as Confirmed.", false);
                }
                else if (e.CommandName == "SetCompleted")
                {
                    UpdateStatus(con, id, "Completed");
                    ShowAlert("Appointment #" + id + " marked as Completed.", false);
                }
                else if (e.CommandName == "SetCancelled")
                {
                    UpdateStatus(con, id, "Cancelled");
                    ShowAlert("Appointment #" + id + " marked as Cancelled.", false);
                }
                else if (e.CommandName == "DeleteRow")
                {
                    using (SqlCommand cmd = new SqlCommand("DELETE FROM Appointments WHERE AppointmentId = @id", con))
                    {
                        cmd.Parameters.AddWithValue("@id", id);
                        cmd.ExecuteNonQuery();
                    }
                    ShowAlert("Appointment #" + id + " deleted.", false);
                }
            }
        }
        catch (Exception ex)
        {
            ShowAlert("Action failed: " + Server.HtmlEncode(ex.Message), true);
        }

        BindAppointments();
    }

    private void UpdateStatus(SqlConnection con, int id, string newStatus)
    {
        using (SqlCommand cmd = new SqlCommand("UPDATE Appointments SET Status = @s WHERE AppointmentId = @id", con))
        {
            cmd.Parameters.AddWithValue("@s", newStatus);
            cmd.Parameters.AddWithValue("@id", id);
            cmd.ExecuteNonQuery();
        }
    }

    private void ShowAlert(string msg, bool isError)
    {
        pnlAlert.Visible = true;
        pnlAlert.CssClass = isError ? "alert alert-danger py-2 small" : "alert alert-success py-2 small";
        litAlert.Text = msg;
    }

    protected string GetBadgeClass(object status)
    {
        string s = Convert.ToString(status);
        if (s == "Confirmed") return "badge-contacted";
        if (s == "Completed") return "badge-resolved";
        if (s == "Cancelled") return "bg-secondary text-white";
        return "badge-new";
    }

    protected string FormatPrefDate(object dt)
    {
        if (dt == null || dt == DBNull.Value) return "-";
        return Convert.ToDateTime(dt).ToString("dd MMM yyyy");
    }

    protected string CleanDigits(object phone)
    {
        string d = Regex.Replace(Convert.ToString(phone), @"\D", "");
        if (d.Length > 10 && d.StartsWith("91")) d = d.Substring(2);
        return d;
    }
}
