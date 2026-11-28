using System;
using System.Threading;

namespace DevExpress.Web.Demos.Bootstrap {
    public partial class Navigation_Tabs : System.Web.UI.Page {
        protected void Page_Load(object sender, EventArgs e) {
            string clientTabControl = TabControlClientSideAPI.ClientInstanceName;
            CodeSampleEditor.SetCodeSamples(new[] {
                new { Scenario = "Enable/disable a tab", CodeSnippet = string.Format("{0}.GetTab(0).SetEnabled(!{0}.GetTab(0).GetEnabled())", clientTabControl) },
                new { Scenario = "Toggle a tab's visibility", CodeSnippet = string.Format("{0}.GetTab(2).SetVisible(!{0}.GetTab(2).GetVisible())", clientTabControl) },
                new { Scenario = "Specify the active tab", CodeSnippet = string.Format("{0}.SetActiveTab({0}.GetTab(2))", clientTabControl) },
                new { Scenario = "Change a tab icon", CodeSnippet = string.Format("{0}.GetActiveTab().SetActiveIconCssClass('fa fa-check-circle')", clientTabControl) },
                new { Scenario = "Specify a tab's text", CodeSnippet = string.Format("{0}.GetActiveTab().SetText('tab page text')", clientTabControl) }
            });
        }
    }

}
