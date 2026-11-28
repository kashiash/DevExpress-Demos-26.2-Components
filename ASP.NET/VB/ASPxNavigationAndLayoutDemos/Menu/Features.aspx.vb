Imports System
Imports System.Web.UI
Imports System.Web.UI.WebControls
Imports DevExpress.Web
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos
    Partial Public Class Menu_Features
        Inherits Page

        Private ReadOnly Property CurrentAutoSeparatorMode() As AutoSeparatorMode
            Get
                Return DirectCast(System.Enum.Parse(GetType(AutoSeparatorMode), ddlAutoSeparators.SelectedItem.Value.ToString()), AutoSeparatorMode)
            End Get
        End Property

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(600)
            DemoHelper.Instance.PrepareControlOptions(OptionsFormLayout, New ControlOptionsSettings With {.ColumnMinWidth = 300, .RightBlockWidth = 332, .ColumnCountMode = RecalculateColumnCountMode.ChildGroups})

            mMain.AllowSelectItem = cbAllowSelectItem.Checked
            mMain.AutoPostBack = cbAutoPostBack.Checked
            mMain.EnableAnimation = cbEnableAnimation.Checked
            mMain.EnableHotTrack = cbEnableHotTrack.Checked
            mMain.AutoSeparators = CurrentAutoSeparatorMode

            mMain.AppearAfter = Integer.Parse(tbAppearAfter.Text)
            mMain.DisappearAfter = Integer.Parse(tbDisappearAfter.Text)
            mMain.MaximumDisplayLevels = Integer.Parse(tbMaximumDisplayLevels.Text)
            mMain.Opacity = Integer.Parse(tbOpacity.Text)

            btnApply.Theme = DemoHelper.Instance.Theme
        End Sub
    End Class
End Namespace
