Imports System
Imports System.Collections.Generic
Imports System.IO
Imports System.Linq
Imports DevExpress.Web.Demos
Imports DevExpress.Web.Office
Imports DevExpress.XtraRichEdit

Namespace DevExpress.Web.Demos.Bootstrap
    Partial Public Class RichEdit_DocumentVariables
        Inherits OfficeDemoPage

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            RichEditDemoUtils.HideFileTab(RichEditDocumentVariables)

            If Not IsPostBack Then
                RichEditDocumentVariables.Open(Path.Combine(DirectoryManagmentUtils.CurrentDataDirectory, "RichEdit\\NORTHWIND.docx"))
            End If
        End Sub
    End Class
End Namespace
