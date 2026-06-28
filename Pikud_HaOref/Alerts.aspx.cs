using System;
using System.Web.UI;

namespace Pikud_HaOref
{
    public partial class Alerts : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // Disable Unobtrusive Validation Mode for security constraints
            ValidationSettings.UnobtrusiveValidationMode = UnobtrusiveValidationMode.None;
        }
    }
}