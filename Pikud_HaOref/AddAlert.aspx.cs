using System;
using System.Web.UI;

namespace Pikud_HaOref
{
    public partial class AddAlert : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // Disable Unobtrusive Validation Mode to ensure native validators function properly
            ValidationSettings.UnobtrusiveValidationMode = UnobtrusiveValidationMode.None;
        }

        protected void DetailsView1_PageIndexChanging(object sender, System.Web.UI.WebControls.DetailsViewPageEventArgs e)
        {
            // Event handler required by DetailsView, left empty intentionally
        }
    }
}