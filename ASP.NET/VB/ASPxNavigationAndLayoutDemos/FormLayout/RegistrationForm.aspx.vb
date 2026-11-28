Imports System
Imports System.Web.UI
Imports DevExpress.Web

Namespace DevExpress.Web.Demos
    Partial Public Class FormLayout_RegistrationForm
        Inherits Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            If IsPostBack AndAlso captcha.IsValid AndAlso ASPxEdit.ValidateEditorsInContainer(Me) Then
                Page.ClientScript.RegisterStartupScript(Me.GetType(), "alert", "<script type=""text/javascript"">setTimeout(()=>{alert('You have successfully registered')},0);</script>")
            End If
        End Sub
    End Class
End Namespace
