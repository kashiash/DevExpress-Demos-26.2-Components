Imports System
Imports System.Threading

Namespace DevExpress.Web.Demos.Bootstrap
    Partial Public Class Navigation_Accordion
        Inherits System.Web.UI.Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            If Not IsPostBack Then
                AccordionRenderOption.Groups(2).Expanded = True
            End If

            If AccordionCallbacks.IsCallback Then
                Thread.Sleep(1000)
            End If

            Dim clientAccordion As String = AccordionClientSideAPI.ClientInstanceName
            CodeSampleEditor.SetCodeSamples( {
                New With {Key .Scenario = "Expand all groups", Key .CodeSnippet = String.Format("{0}.ExpandAll()", clientAccordion)},
                New With {Key .Scenario = "Toggle a group’s expanded state", Key .CodeSnippet = String.Format("{0}.GetGroup(1).SetExpanded(!{0}.GetGroup(1).GetExpanded())", clientAccordion)},
                New With {Key .Scenario = "Toggle a group’s visibility", Key .CodeSnippet = String.Format("{0}.GetGroup(2).SetVisible(!{0}.GetGroup(2).GetVisible())", clientAccordion)},
                New With {Key .Scenario = "Select an item", Key .CodeSnippet = String.Format("{0}.SetSelectedItem({0}.GetGroup(0).GetItem(0))", clientAccordion)},
                New With {Key .Scenario = "Change an item’s icon", Key .CodeSnippet = String.Format("{0}.GetGroup(0).GetItem(2).SetIconCssClass('fa fa-cog')", clientAccordion)},
                New With {Key .Scenario = "Change a group header’s text", Key .CodeSnippet = String.Format("{0}.GetGroup(0).SetText('group text')", clientAccordion)}
            })
        End Sub
    End Class
End Namespace
