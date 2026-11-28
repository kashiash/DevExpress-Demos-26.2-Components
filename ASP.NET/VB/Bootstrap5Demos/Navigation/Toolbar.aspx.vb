Imports System
Imports System.Collections.Generic
Imports System.Linq
Imports System.Web
Imports System.Web.UI
Imports System.Web.UI.WebControls

Namespace DevExpress.Web.Demos.Bootstrap
    Partial Public Class Navigation_Toolbar
        Inherits System.Web.UI.Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            Dim clientToolbar As String = ToolbarClientSideAPI.ClientInstanceName
            CodeSampleEditor.SetCodeSamples( {
                New With {Key .Scenario = "Enable/disable a toolbar item", Key .CodeSnippet = String.Format("{0}.GetItem(0).SetEnabled(!{0}.GetItem(0).GetEnabled())", clientToolbar)},
                New With {Key .Scenario = "Toggle a toolbar item's visibility", Key .CodeSnippet = String.Format("{0}.GetItem(3).SetVisible(!{0}.GetItem(3).GetVisible())", clientToolbar)},
                New With {Key .Scenario = "Select an item", Key .CodeSnippet = String.Format("{0}.SetSelectedItem({0}.GetItem(1))", clientToolbar)},
                New With {Key .Scenario = "Change an item's icon", Key .CodeSnippet = String.Format("{0}.GetItem(2).SetIconCssClass('fa fa-cog')", clientToolbar)},
                New With {Key .Scenario = "Change an item's text", Key .CodeSnippet = String.Format("{0}.GetItem(4).SetText('item text')", clientToolbar)}
            })
        End Sub
    End Class
End Namespace
