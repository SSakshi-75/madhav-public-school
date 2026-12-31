using System;
using System.Web.UI;

public partial class MasterPage : System.Web.UI.MasterPage
{
    public string BodyClass { get; set; }

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!string.IsNullOrEmpty(BodyClass) && MasterBody != null)
        {
            MasterBody.Attributes["class"] = BodyClass;
        }
    }
}
