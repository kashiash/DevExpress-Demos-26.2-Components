Imports System
Imports System.IO

Namespace DevExpress.Web.Demos
    Partial Public Class Features_FullScreenMode
        Inherits System.Web.UI.Page

        Public Function GetFullScreenModeStandardUILinkUrl() As String
            Return GetFullscreenViewerUrl("~/Features/FullScreenModeStandardUI.aspx")
        End Function
        Public Function GetFullScreenModeRibbonUILinkUrl() As String
            Return GetFullscreenViewerUrl("~/Features/FullScreenModeRibbonUI.aspx")
        End Function
        Private Function GetFullscreenViewerUrl(ByVal url As String) As String
            Return ResolveClientUrl("~/UserControls/FullScreenViewer.aspx") & "?url=" & ResolveUrl(url)
        End Function

    End Class
End Namespace
