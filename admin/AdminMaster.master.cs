using System;

public partial class AdminMaster : System.Web.UI.MasterPage
{
    public string PageHeading
    {
        set { litPageHeading.Text = value; }
    }

    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["AdminUser"] == null)
        {
            Response.Redirect("~/admin/login.aspx");
            return;
        }
        litAdminName.Text = Convert.ToString(Session["AdminName"]);
    }
}
