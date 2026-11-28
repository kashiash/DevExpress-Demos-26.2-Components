Imports System
Imports System.Collections.Generic
Imports System.Linq
Imports System.Web
Imports System.Web.UI
Imports System.Web.UI.WebControls

Namespace DevExpress.Web.Demos
    Partial Public Class LoadingContainer
        Inherits System.Web.UI.UserControl

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            AppIcon.Src = ImageUrl
            AppTitle.InnerText = Title

            AppIcon.Visible = Not String.IsNullOrEmpty(AppIcon.Src)
            AppIcon.Alt = Title
        End Sub

        Public Property ImageUrl() As String
        Public Property Description() As String
        Public Property Title() As String
    End Class
End Namespace
