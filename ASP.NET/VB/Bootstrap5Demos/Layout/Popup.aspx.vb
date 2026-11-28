Imports System
Imports System.Threading

Namespace DevExpress.Web.Demos.Bootstrap
    Partial Public Class Navigation_Popup
        Inherits System.Web.UI.Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            If PopupControlCallbacks.IsCallback Then
                Thread.Sleep(1000)
            End If
            Dim clientPopupControl As String = PopupControlClientSideAPI.ClientInstanceName
            CodeSampleEditor.SetCodeSamples( {
                New With {Key .Scenario = "Display the popup window", Key .CodeSnippet = String.Format("{0}.Show()", clientPopupControl)},
                New With {Key .Scenario = "Change the popup window's header text", Key .CodeSnippet = String.Format("{0}.SetHeaderText('some text')", clientPopupControl)},
                New With {Key .Scenario = "Change the popup window content", Key .CodeSnippet = String.Format("{0}.SetContentHtml('<b>some content</b>')", clientPopupControl)},
                New With {Key .Scenario = "Change the popup window's footer text", Key .CodeSnippet = String.Format("{0}.SetFooterText('some text')", clientPopupControl)},
                New With {Key .Scenario = "Hide the popup window", Key .CodeSnippet = String.Format("{0}.Hide()", clientPopupControl)}
            })
        End Sub
    End Class
End Namespace
