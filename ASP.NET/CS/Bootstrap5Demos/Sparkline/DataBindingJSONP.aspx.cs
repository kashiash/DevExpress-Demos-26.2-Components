using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.IO;
using System.Text.RegularExpressions;

namespace DevExpress.Web.Demos.Bootstrap {
    public partial class Sparkline_DataBindingJSONP: System.Web.UI.Page
    {
        static readonly Regex SafeCallbackParameter = new Regex(@"^jQuery[0-9_]*$", RegexOptions.Compiled);

        protected void Page_Load(object sender, EventArgs e) {
            ProcessChartRequest();
        }
        private void ProcessChartRequest() {
            string callBackSignature = Request.QueryString["callBack"];
            if(!string.IsNullOrEmpty(callBackSignature) && SafeCallbackParameter.IsMatch(callBackSignature)) {
                string filePath = Server.MapPath(@"~\jsondata\medals.json");
                string jsFunction = string.Format("{0}({1});", callBackSignature, File.ReadAllText(filePath));
                Response.ContentType = "text/javascript; charset=utf-8";
                Response.Write(jsFunction);
                Response.End();
            }
        }
    }
}
