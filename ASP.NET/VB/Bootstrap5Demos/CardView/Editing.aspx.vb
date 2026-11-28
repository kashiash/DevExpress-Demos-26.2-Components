Imports System

Namespace DevExpress.Web.Demos.Bootstrap
    Partial Public Class CardView_Editing
        Inherits System.Web.UI.Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            If Not IsPostBack Then
                CardViewEditingEditForm.StartEdit(0)
                CardViewDataValidation.StartEdit(0)
            End If
        End Sub
    End Class
End Namespace
