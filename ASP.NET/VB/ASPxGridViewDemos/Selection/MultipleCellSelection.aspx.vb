Imports System
Imports System.Web
Imports System.Web.UI

Namespace DevExpress.Web.Demos
    Partial Public Class Selection_MultipleCellSelection
        Inherits System.Web.UI.Page

        Protected Sub Page_PreInit(ByVal sender As Object, ByVal e As EventArgs)
            HttpContext.Current.Items("ExtraSuiteSpreadsheet") = True
        End Sub
        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            If Not Page.IsPostBack Then
                Spreadsheet.WorksheetDisplayArea.SetSize(0, 10, 30)
            End If
        End Sub
    End Class
End Namespace
