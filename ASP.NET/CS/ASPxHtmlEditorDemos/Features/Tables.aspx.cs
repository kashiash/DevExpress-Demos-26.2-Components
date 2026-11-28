using System;
using System.Web.UI;
using DevExpress.Web.ASPxHtmlEditor;
using DevExpress.Web.Demos;
using System.Web.UI.WebControls;

namespace DevExpress.Web.Demos {
    public partial class Features_SpellChecking : Page {
        protected void Page_Init(object sender, EventArgs e) {
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(1000);
        }
        protected void Page_Load(object sender, EventArgs e) {
            if(!IsPostBack) {
                HtmlEditorUtils.SetHtml(this, DemoHtmlEditor, "Features/Tables.html");

                DemoHtmlEditor.Toolbars.Add(HtmlEditorToolbar.CreateStandardToolbar1());
                DemoHtmlEditor.Toolbars.Add(HtmlEditorToolbar.CreateStandardToolbar2());
                DemoHtmlEditor.Toolbars.Add(HtmlEditorToolbar.CreateTableToolbar());

                UpdateVisibility();
            }
            rbTableToolbar.Theme = DemoHelper.Instance.Theme;
            rbTableOperationsBtn.Theme = DemoHelper.Instance.Theme;
        }

        protected void rbTable_CheckedChanged(object sender, EventArgs e) {
            UpdateVisibility();
        }

        protected void UpdateVisibility() {
            bool showTableToolbar = rbTableToolbar.Checked;
            DemoHtmlEditor.Toolbars["TableToolbar"].Visible = showTableToolbar;
            DemoHtmlEditor.Toolbars["StandardToolbar1"].Items.FindByText("Insert Table").Visible = !showTableToolbar;
        }
    }
}
