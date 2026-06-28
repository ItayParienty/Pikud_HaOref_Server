using System;
using System.Web.UI;

namespace Pikud_HaOref
{
    public partial class EventPage : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // Disable Unobtrusive Validation Mode to avoid control conflicts
            ValidationSettings.UnobtrusiveValidationMode = UnobtrusiveValidationMode.None;
        }
    }
}