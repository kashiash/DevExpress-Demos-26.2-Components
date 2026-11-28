Imports System

Namespace DevExpress.Web.Demos.Bootstrap
    Partial Public Class Navigation_Menu
        Inherits System.Web.UI.Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            Dim clientMenu As String = MenuClientSideAPI.ClientInstanceName
            CodeSampleEditor.SetCodeSamples( {
                New With {Key .Scenario = "Enable/disable an item", Key .CodeSnippet = String.Format("{0}.GetItem(0).SetEnabled(!{0}.GetItem(0).GetEnabled())", clientMenu)},
                New With {Key .Scenario = "Toggle an item's visibility", Key .CodeSnippet = String.Format("{0}.GetItem(4).SetVisible(!{0}.GetItem(4).GetVisible())", clientMenu)},
                New With {Key .Scenario = "Select an item", Key .CodeSnippet = String.Format("{0}.SetSelectedItem({0}.GetItem(1))", clientMenu)},
                New With {Key .Scenario = "Change an item’s icon", Key .CodeSnippet = String.Format("{0}.GetItem(2).SetIconCssClass('fa fa-cog')", clientMenu)},
                New With {Key .Scenario = "Change an item's text", Key .CodeSnippet = String.Format("{0}.GetItem(3).SetText('item text')", clientMenu)}
            })
        End Sub
    End Class
End Namespace
