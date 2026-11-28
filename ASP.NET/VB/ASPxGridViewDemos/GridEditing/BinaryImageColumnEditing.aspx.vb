Imports System

Namespace DevExpress.Web.Demos
    Partial Public Class GridEditing_BinaryImageColumnEditing
        Inherits System.Web.UI.Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            GridViewFeaturesHelper.SetupGlobalGridViewBehavior(GridView)

            If Not IsPostBack Then
                GridView.StartEdit(0)
            End If
        End Sub
    End Class
End Namespace
