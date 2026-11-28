using System;
using System.IO;
using DevExpress.Web.Demos;

namespace DevExpress.Web.Demos.Bootstrap {
    public partial class RichEdit_BulletsAndNumbering : OfficeDemoPage {
        protected void Page_Load(object sender, EventArgs e) {
            RichEditDemoUtils.HideFileTab(RichEditBulletsAndNumbering);

            if(!IsPostBack) {
                RichEditBulletsAndNumbering.Open(Path.Combine(DirectoryManagmentUtils.CurrentDataDirectory, @"RichEdit\\BulletsAndNumbering.rtf"));
            }
        }
    }
}
