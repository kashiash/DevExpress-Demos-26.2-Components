Imports System

Namespace DevExpress.Web.Demos
    Partial Public Class Exporting_ExportWithFormatConditions
        Inherits System.Web.UI.Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            GridViewFeaturesHelper.SetupGlobalGridViewBehavior(Grid)
        End Sub
    End Class
End Namespace
