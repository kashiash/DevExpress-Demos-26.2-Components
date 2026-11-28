using System;
using System.Threading;
using System.Web.UI;
using System.Web.UI.WebControls;
using DevExpress.Web.Demos;

namespace DevExpress.Web.Demos {
    public partial class ASPxCaptcha_CustomAppearance : Page {
        protected void Page_Init(object sender, EventArgs e) {
            if(IsPostBack) {
                bool isCaptchaValid = Captcha.Code == Request["TbCode"];
                ValidateCodeMessage.InnerText = String.Format("The submitted code is {0}", isCaptchaValid ? "correct" : "incorrect");
                ValidateCodeMessage.Style.Add(HtmlTextWriterStyle.Color, isCaptchaValid ? "green" : "red");
            }
            if(IsCallback)
                Thread.Sleep(500);  // Intentionally pauses server-side processing, to demonstrate the RefreshButton animation.
        }
        protected void Page_Load(object sender, EventArgs e) {
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Percentage(250);
        }
    }
}
