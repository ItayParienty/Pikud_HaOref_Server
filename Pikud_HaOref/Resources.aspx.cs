using System;
using System.Web.UI;

namespace Pikud_HaOref
{
    public partial class Resources : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // Disable Unobtrusive Validation Mode to avoid validation engine issues
            ValidationSettings.UnobtrusiveValidationMode = UnobtrusiveValidationMode.None;
        }
    }
}