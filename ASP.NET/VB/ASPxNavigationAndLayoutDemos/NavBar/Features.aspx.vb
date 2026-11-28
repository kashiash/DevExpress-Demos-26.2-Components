Imports System
Imports System.Web.UI
Imports System.Web.UI.WebControls
Imports DevExpress.Web
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos
    Partial Public Class NavBar_Features
        Inherits Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(450)
            DemoHelper.Instance.PrepareControlOptions(OptionsFormLayout, New ControlOptionsSettings With {.ColumnMinWidth = 300, .RightBlockWidth = 332, .ColumnCountMode = RecalculateColumnCountMode.ChildGroups})

            If IsPostBack Then
                nbMain.AllowExpanding = cbAllowExpanding.Checked
                nbMain.AllowSelectItem = cbAllowSelectItem.Checked
                nbMain.AutoCollapse = cbAutoCollapse.Checked
                nbMain.AutoPostBack = cbAutoPostBack.Checked
                nbMain.EnableHotTrack = cbEnableHotTrack.Checked
                nbMain.EnableAnimation = cbEnableAnimation.Checked
            End If
        End Sub
    End Class
End Namespace
