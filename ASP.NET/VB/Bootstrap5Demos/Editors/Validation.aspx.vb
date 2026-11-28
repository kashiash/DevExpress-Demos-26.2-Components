Imports System

Namespace DevExpress.Web.Demos.Bootstrap
    Partial Public Class Editors_Validation
        Inherits System.Web.UI.Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            Dim formAction As String = "~/Editors/Validation.aspx"
            ButtonOK.PostBackUrl = formAction & "#validation"
            OKButton.PostBackUrl = formAction & "#custom-validation"
        End Sub
    End Class
End Namespace
