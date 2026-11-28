Imports System
Imports System.IO
Imports DevExpress.Web

Namespace DevExpress.Web.Demos
    Partial Public Class Exporting_ExportWithDataCellBands
        Inherits System.Web.UI.Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            GridViewFeaturesHelper.SetupGlobalGridViewBehavior(Grid)
        End Sub
        Protected Sub grid_RenderBrick(ByVal sender As Object, ByVal e As ASPxGridViewExportRenderingEventArgs)
            If Not Object.Equals(e.RowType, GridViewRowType.Data) Then
                Return
            End If
            Dim dataColumn = CType(e.Column, GridViewDataColumn)
            If dataColumn.FieldName = "PhotoUrl" Then
                Dim path = MapPath(e.Value.ToString())
                If File.Exists(path) Then
                    e.ImageValue = File.ReadAllBytes(path)
                End If
            End If
        End Sub
    End Class
End Namespace
