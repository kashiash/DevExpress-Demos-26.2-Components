Imports System
Imports System.Collections.Generic
Imports System.Linq
Imports System.Web
Imports System.Web.UI
Imports System.Web.UI.WebControls

Namespace DevExpress.Web.Demos.Bootstrap
    Partial Public Class Adaptivity_AdaptiveLayoutWithAdaptiveFormLayout
        Inherits System.Web.UI.UserControl

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            If Not IsPostBack Then
                GridViewAdaptiveLayoutWithAFL.ExpandRow(0)
            End If
        End Sub
    End Class
End Namespace
