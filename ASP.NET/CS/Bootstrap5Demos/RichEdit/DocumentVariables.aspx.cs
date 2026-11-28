using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using DevExpress.Web.Demos;
using DevExpress.Web.Office;
using DevExpress.XtraRichEdit;

namespace DevExpress.Web.Demos.Bootstrap {
    public partial class RichEdit_DocumentVariables : OfficeDemoPage {
        protected void Page_Load(object sender, EventArgs e) {
            RichEditDemoUtils.HideFileTab(RichEditDocumentVariables);

            if(!IsPostBack) 
                RichEditDocumentVariables.Open(Path.Combine(DirectoryManagmentUtils.CurrentDataDirectory, @"RichEdit\\NORTHWIND.docx"));
        }
    }
}
