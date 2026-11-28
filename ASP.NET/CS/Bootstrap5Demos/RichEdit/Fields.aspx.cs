using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using DevExpress.Web.Demos;
using DevExpress.Web.Office;
using DevExpress.XtraRichEdit;

namespace DevExpress.Web.Demos.Bootstrap {
    public partial class RichEdit_Fields : OfficeDemoPage {
        protected void Page_Load(object sender, EventArgs e) {
            RichEditDemoUtils.HideFileTab(RichEditFields);

            if(!IsPostBack)
                RichEditFields.Open(Path.Combine(DirectoryManagmentUtils.CurrentDataDirectory, @"RichEdit\\Fields.docx"));
        }
    }
}
