Imports System
Imports DevExpress.Web.Demos
Imports System.Web.UI

Namespace DevExpress.Web.Demos
    Partial Public Class Ribbon_OneLineMode
        Inherits Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            If IsPostBack Then
                Ribbon.OneLineMode = OneLineModeCheckBox.Checked
            Else
                OneLineModeCheckBox.Checked = Ribbon.OneLineMode
            End If
            OneLineModeCheckBox.Theme = DemoHelper.Instance.Theme
        End Sub
    End Class
End Namespace
