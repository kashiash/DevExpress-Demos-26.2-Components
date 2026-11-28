using System;
using System.Threading;

namespace DevExpress.Web.Demos.Bootstrap {
    public partial class Navigation_Popup : System.Web.UI.Page {
        protected void Page_Load(object sender, EventArgs e) {
            if(PopupControlCallbacks.IsCallback)
                Thread.Sleep(1000);
            string clientPopupControl = PopupControlClientSideAPI.ClientInstanceName;
            CodeSampleEditor.SetCodeSamples(new[] {
                new { Scenario = "Display the popup window", CodeSnippet = string.Format("{0}.Show()", clientPopupControl) },
                new { Scenario = "Change the popup window's header text", CodeSnippet = string.Format("{0}.SetHeaderText('some text')", clientPopupControl) },
                new { Scenario = "Change the popup window content", CodeSnippet = string.Format("{0}.SetContentHtml('<b>some content</b>')", clientPopupControl) },
                new { Scenario = "Change the popup window's footer text", CodeSnippet = string.Format("{0}.SetFooterText('some text')", clientPopupControl) },
                new { Scenario = "Hide the popup window", CodeSnippet = string.Format("{0}.Hide()", clientPopupControl) }
            });
        }
    }
}
