Imports System

Namespace DevExpress.Web.Demos.Bootstrap
    Partial Public Class GridView_Summary
        Inherits System.Web.UI.Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            If Not IsPostBack Then
                GridViewGroupSummary.ExpandRow(1)
                GridViewCustomSummary.ExpandRow(2)
            End If
        End Sub

    End Class
End Namespace
