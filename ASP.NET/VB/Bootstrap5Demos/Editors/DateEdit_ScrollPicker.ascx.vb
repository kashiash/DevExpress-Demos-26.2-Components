Imports System
Imports System.Collections.Generic
Imports System.Linq
Imports System.Web
Imports System.Web.UI
Imports System.Web.UI.WebControls

Namespace DevExpress.Web.Demos.Bootstrap
    Partial Public Class Editors_DateEdit_ScrollPicker
        Inherits System.Web.UI.UserControl

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            DateEditScrollPicker.Date = Date.Today
        End Sub
    End Class
End Namespace
