Imports System

Namespace DevExpress.Web.Demos.Bootstrap
    Partial Public Class GridView_Export
        Inherits System.Web.UI.Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            If Not IsPostBack Then
                GridViewExportDataAware.ExpandRow(0)
            End If
        End Sub
    End Class
End Namespace
