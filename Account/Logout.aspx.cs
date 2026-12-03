using System;
using System.Web.UI;
using BRIK.Common;
using BRIK.Security;

namespace BRIK.Account
{
    public partial class Logout : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            FormsAuthHelper.SignOut(Context);
            Flash.Set(Context, FlashType.Info, "Bạn đã đăng xuất.");
            Response.Redirect("~/", false);
            Context.ApplicationInstance.CompleteRequest();
        }
    }
}
