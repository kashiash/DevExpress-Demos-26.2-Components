Imports DevExpress.Web.Demos
Imports System
Imports System.Collections.Generic
Imports System.Linq
Imports System.Web
Imports System.Web.UI
Imports System.Web.UI.WebControls

Namespace DevExpress.Web.Demos
    Partial Public Class Ribbon_KeyboardSupport
        Inherits System.Web.UI.Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            ShowKeyTipsButton.Theme = DemoHelper.Instance.Theme
        End Sub
    End Class
End Namespace
