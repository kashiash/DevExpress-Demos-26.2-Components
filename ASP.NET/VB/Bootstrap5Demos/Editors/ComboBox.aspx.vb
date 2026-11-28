Imports System
Imports System.Threading
Imports DevExpress.Web

Namespace DevExpress.Web.Demos.Bootstrap
    Partial Public Class Editors_ComboBox
        Inherits System.Web.UI.Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            If ComboBoxCallbacks.IsCallback OrElse ComboBoxCustomFiltering.IsCallback Then
                Thread.Sleep(500)
            End If
        End Sub
    End Class
End Namespace
