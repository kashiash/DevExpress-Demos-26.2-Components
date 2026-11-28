using System;
using System.Threading;

namespace DevExpress.Web.Demos.Bootstrap {
    public partial class Navigation_Accordion : System.Web.UI.Page {
        protected void Page_Load(object sender, EventArgs e) {
            if (!IsPostBack)
                AccordionRenderOption.Groups[2].Expanded = true;

            if (AccordionCallbacks.IsCallback)
                Thread.Sleep(1000);

            string clientAccordion = AccordionClientSideAPI.ClientInstanceName;
            CodeSampleEditor.SetCodeSamples(new[] {
                new { Scenario = "Expand all groups", CodeSnippet = string.Format("{0}.ExpandAll()", clientAccordion) },
                new { Scenario = "Toggle a group’s expanded state", CodeSnippet = string.Format("{0}.GetGroup(1).SetExpanded(!{0}.GetGroup(1).GetExpanded())", clientAccordion) },
                new { Scenario = "Toggle a group’s visibility", CodeSnippet = string.Format("{0}.GetGroup(2).SetVisible(!{0}.GetGroup(2).GetVisible())", clientAccordion) },
                new { Scenario = "Select an item", CodeSnippet = string.Format("{0}.SetSelectedItem({0}.GetGroup(0).GetItem(0))", clientAccordion) },
                new { Scenario = "Change an item’s icon", CodeSnippet = string.Format("{0}.GetGroup(0).GetItem(2).SetIconCssClass('fa fa-cog')", clientAccordion) },
                new { Scenario = "Change a group header’s text", CodeSnippet = string.Format("{0}.GetGroup(0).SetText('group text')", clientAccordion) }
            });
        }
    }
}
