using System;
using System.Web.UI;

namespace Pikud_HaOref
{
    public partial class DefaultPage : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // Disable Unobtrusive Validation Mode for structural layout operation
            ValidationSettings.UnobtrusiveValidationMode = UnobtrusiveValidationMode.None;

            if (!IsPostBack)
            {

            }
        }
    }
}