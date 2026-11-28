using System;
using System.Web.UI;
using DevExpress.Web;
using DevExpress.Web.ASPxHtmlEditor;
using System.Linq;
using DevExpress.Web.Demos;
using System.Web.UI.WebControls;

namespace DevExpress.Web.Demos {
    public partial class Features_Placeholders: Page {
        const int SelectedIndex = 1;

        protected void Page_Init(object sender, EventArgs e) {
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(1000);
            DemoHelper.Instance.PrepareControlOptions(OptionsFormLayout, new ControlOptionsSettings {
                ColumnMinWidth = 350,
                RightBlockWidth = 200,
                ColumnCountMode = RecalculateColumnCountMode.RootGroup
            });
        }
        protected void Page_Load(object sender, EventArgs e) {
            if(!IsPostBack) {
                HtmlEditor.Html = HtmlEditorUtils.GetHtml(this, "Features/TemplateHtml.html");
                HtmlEditor.Settings.AllowPreview = false;
                InitListBox(ListBox);
            }
        }
        protected void RoundPanel_ContentCallback(object source, RoundPanelContentCallbackEventArgs e) {
            var context = new NorthwindContext();
            Employee employee = context.Employees.First(s=> s.FirstName == e.Parameter);
            var html = ASPxHtmlEditor.ASPxHtmlEditor.ReplacePlaceholders(HtmlEditor.Html, employee);
            RoundPanel.Controls.Add(new LiteralControl(html));
        }

        void InitListBox(ASPxListBox ListBox) {
            var context = new NorthwindContext();
            foreach(Employee employee in context.Employees)
                ListBox.Items.Add(string.Format("{0}: {1}", employee.FirstName, employee.HomePhone), employee.FirstName);
            ListBox.ClientEnabled = false;
            ListBox.SelectedIndex = SelectedIndex;
        }
    }
}
