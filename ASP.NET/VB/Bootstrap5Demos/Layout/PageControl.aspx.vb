Imports System
Imports System.Threading

Namespace DevExpress.Web.Demos.Bootstrap
    Partial Public Class Layout_PageControl
        Inherits System.Web.UI.Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            If PageControlCallbacks.IsCallback Then
                Thread.Sleep(1000)
            End If
            Dim clientPageControl As String = PageControlClientSideAPI.ClientInstanceName
            CodeSampleEditor.SetCodeSamples( {
                New With {Key .Scenario = "Enable/disable a tab", Key .CodeSnippet = String.Format("{0}.GetTab(0).SetEnabled(!{0}.GetTab(0).GetEnabled())", clientPageControl)},
                New With {Key .Scenario = "Toggle a tab's visibility", Key .CodeSnippet = String.Format("{0}.GetTab(2).SetVisible(!{0}.GetTab(2).GetVisible())", clientPageControl)},
                New With {Key .Scenario = "Specify the active tab", Key .CodeSnippet = String.Format("{0}.SetActiveTab({0}.GetTab(2))", clientPageControl)},
                New With {Key .Scenario = "Specify the HTML content of a tab page", Key .CodeSnippet = String.Format("{0}.SetTabContentHTML({0}.GetActiveTab(), '<b>page content</b>')", clientPageControl)},
                New With {Key .Scenario = "Change a tab icon", Key .CodeSnippet = String.Format("{0}.GetActiveTab().SetActiveIconCssClass('fa fa-check-circle')", clientPageControl)},
                New With {Key .Scenario = "Change a tab's text", Key .CodeSnippet = String.Format("{0}.GetActiveTab().SetText('tab page text')", clientPageControl)}
            })
        End Sub
    End Class
End Namespace
