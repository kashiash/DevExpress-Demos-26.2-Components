using System;
using System.Threading;

namespace DevExpress.Web.Demos.Bootstrap {
    public partial class Layout_PageControl : System.Web.UI.Page {
        protected void Page_Load(object sender, EventArgs e) {
            if(PageControlCallbacks.IsCallback)
                Thread.Sleep(1000);
            string clientPageControl = PageControlClientSideAPI.ClientInstanceName;
            CodeSampleEditor.SetCodeSamples(new[] {
                new { Scenario = "Enable/disable a tab", CodeSnippet = string.Format("{0}.GetTab(0).SetEnabled(!{0}.GetTab(0).GetEnabled())", clientPageControl) },
                new { Scenario = "Toggle a tab's visibility", CodeSnippet = string.Format("{0}.GetTab(2).SetVisible(!{0}.GetTab(2).GetVisible())", clientPageControl) },
                new { Scenario = "Specify the active tab", CodeSnippet = string.Format("{0}.SetActiveTab({0}.GetTab(2))", clientPageControl) },
                new { Scenario = "Specify the HTML content of a tab page", CodeSnippet = string.Format("{0}.SetTabContentHTML({0}.GetActiveTab(), '<b>page content</b>')", clientPageControl) },
                new { Scenario = "Change a tab icon", CodeSnippet = string.Format("{0}.GetActiveTab().SetActiveIconCssClass('fa fa-check-circle')", clientPageControl) },
                new { Scenario = "Change a tab's text", CodeSnippet = string.Format("{0}.GetActiveTab().SetText('tab page text')", clientPageControl) }
            });
        }
    }
}
