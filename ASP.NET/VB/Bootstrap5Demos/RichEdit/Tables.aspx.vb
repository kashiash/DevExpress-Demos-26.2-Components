Imports System
Imports System.IO
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos.Bootstrap
    Partial Public Class RichEdit_Tables
        Inherits OfficeDemoPage

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            RichEditDemoUtils.HideFileTab(RichEditTables)

            If Not IsPostBack Then
                RichEditTables.Open(Path.Combine(DirectoryManagmentUtils.CurrentDataDirectory, "RichEdit\\Tables.docx"))
            End If
        End Sub
    End Class
End Namespace
