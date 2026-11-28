Imports System
Namespace DevExpress.Web.Demos.Bootstrap
    Partial Public Class GridView_Editing
        Inherits System.Web.UI.Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            If Not IsPostBack Then
                GridViewEditingEditForm.StartEdit(1)
                GridViewInlineEditing.StartEdit(1)
                GridViewCascadingComboBoxes.StartEdit(3)
                GridViewDataValidation.StartEdit(0)
                GridViewEditFormLayout.StartEdit(2)
            End If
        End Sub

        Public Sub GridViewDataValidation_CommandButtonInitialize(ByVal sender As Object, ByVal e As DevExpress.Web.Bootstrap.BootstrapGridViewCommandButtonEventArgs)
            If e.ButtonType = DevExpress.Web.ColumnCommandButtonType.Update OrElse e.ButtonType = DevExpress.Web.ColumnCommandButtonType.Cancel Then
                e.Visible = False
            End If
        End Sub
    End Class
End Namespace
