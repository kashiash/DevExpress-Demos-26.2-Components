Imports System
Imports System.IO
Imports System.Web.UI.WebControls
Imports DevExpress.Web
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos
    Partial Public Class Exporting_ExportWithFormatConditions
        Inherits System.Web.UI.Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Percentage(100)
        End Sub

        Protected Sub cardView_RenderBrick(ByVal sender As Object, ByVal e As ASPxCardViewExportRenderingEventArgs)
            If e.Column.FieldName = "PhotoUrl" Then
                Dim path = MapPath(e.Value.ToString())
                If File.Exists(path) Then
                    e.ImageValue = File.ReadAllBytes(path)
                End If
            End If
        End Sub
    End Class
End Namespace
