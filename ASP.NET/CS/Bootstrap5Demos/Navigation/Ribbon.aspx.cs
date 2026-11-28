using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace DevExpress.Web.Demos.Bootstrap {
    public partial class Navigation_Ribbon : System.Web.UI.Page {
        protected void Page_Load(object sender, EventArgs e) {
            string clientRibbon = RibbonClientSideAPI.ClientInstanceName;
            CodeSampleEditor.SetCodeSamples(new[] {
                new { Scenario = "Enable/disable a ribbon item", CodeSnippet = string.Format("{0}.GetItemByName('bold').SetEnabled(!{0}.GetItemByName('bold').GetEnabled())", clientRibbon) },
                new { Scenario = "Change item's value", CodeSnippet = string.Format("{0}.GetItemByName('bold').SetValue(!{0}.GetItemByName('bold').GetValue())", clientRibbon) },
                new { Scenario = "Show key tips", CodeSnippet = string.Format("{0}.ShowKeyTips()", clientRibbon) },
                new { Scenario = "Minimize ribbon", CodeSnippet = string.Format("{0}.SetMinimized(!{0}.GetMinimized())", clientRibbon) },
                new { Scenario = "Change quick access toolbar item's value", CodeSnippet = string.Format("{0}.GetQuickAccessToolbarItem('bold').SetValue(!{0}.GetQuickAccessToolbarItem('bold').GetValue())", clientRibbon) }
            });
        }
    }

}
