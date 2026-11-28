Imports System
Imports System.IO
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos.Bootstrap
    Partial Public Class RichEdit_ExternalRibbon
        Inherits OfficeDemoPage

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            RichEditExternalRibbon.CreateDefaultRibbonTabs(True)
            RibbonExternal.Tabs(0).Visible = False

            If Not Page.IsPostBack Then
                RichEditExternalRibbon.Open(Path.Combine(DirectoryManagmentUtils.CurrentDataDirectory, "RichEdit\\Overview.rtf"))
            End If
        End Sub
    End Class
End Namespace
