Imports System
Imports System.Collections.Generic
Imports System.Linq
Imports System.Web
Imports System.Web.UI
Imports System.Web.UI.WebControls

Namespace DevExpress.Web.Demos.Bootstrap
    Partial Public Class Navigation_Ribbon
        Inherits System.Web.UI.Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            Dim clientRibbon As String = RibbonClientSideAPI.ClientInstanceName
            CodeSampleEditor.SetCodeSamples( {
                New With {Key .Scenario = "Enable/disable a ribbon item", Key .CodeSnippet = String.Format("{0}.GetItemByName('bold').SetEnabled(!{0}.GetItemByName('bold').GetEnabled())", clientRibbon)},
                New With {Key .Scenario = "Change item's value", Key .CodeSnippet = String.Format("{0}.GetItemByName('bold').SetValue(!{0}.GetItemByName('bold').GetValue())", clientRibbon)},
                New With {Key .Scenario = "Show key tips", Key .CodeSnippet = String.Format("{0}.ShowKeyTips()", clientRibbon)},
                New With {Key .Scenario = "Minimize ribbon", Key .CodeSnippet = String.Format("{0}.SetMinimized(!{0}.GetMinimized())", clientRibbon)},
                New With {Key .Scenario = "Change quick access toolbar item's value", Key .CodeSnippet = String.Format("{0}.GetQuickAccessToolbarItem('bold').SetValue(!{0}.GetQuickAccessToolbarItem('bold').GetValue())", clientRibbon)}
            })
        End Sub
    End Class

End Namespace
