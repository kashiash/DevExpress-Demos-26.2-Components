using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using DevExpress.Web.Demos;
using DevExpress.Web.Office;
using DevExpress.XtraRichEdit;

namespace DevExpress.Web.Demos.Bootstrap {
    public partial class RichEdit_MailMerging : OfficeDemoPage {
        protected void Page_Load(object sender, EventArgs e) {
            if(!IsPostBack) {
                RichEditMailMerging.WorkDirectory = Path.Combine(DirectoryManagmentUtils.CurrentDataDirectory, @"RichEdit\\MailMergeResults");
                RichEditMailMerging.Open(Path.Combine(DirectoryManagmentUtils.CurrentDataDirectory, @"RichEdit\\MailMergeTemplate.docx"));
            }
        }
    }
}
