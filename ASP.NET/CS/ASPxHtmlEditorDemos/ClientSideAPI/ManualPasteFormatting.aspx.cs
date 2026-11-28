using System;
using System.Collections.Generic;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using DevExpress.Web;
using DevExpress.Web.ASPxHtmlEditor;
using DevExpress.Web.Demos;

namespace DevExpress.Web.Demos {
    public partial class ClientSideAPI_ManualPasteFormatting : System.Web.UI.Page {
        protected void Page_Init(object sender, EventArgs e) {
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(1000);
            DemoHelper.Instance.PrepareControlOptions(OptionsFormLayout, new ControlOptionsSettings {
                ColumnMinWidth = 350,
                ColumnCountMode = RecalculateColumnCountMode.ChildGroups,
            });
        }
        protected void Page_Load(object sender, EventArgs e) {
            if(!IsPostBack)
                HtmlEditorUtils.SetHtml(this, DemoHtmlEditor, "ClientSideAPI/MobileApp.html");
        }
    }
}
