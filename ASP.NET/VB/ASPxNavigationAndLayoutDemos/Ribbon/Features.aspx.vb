Imports System
Imports System.Web.UI
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos
    Partial Public Class Ribbon_Features
        Inherits Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            PrepareDemoLayout()
            If IsPostBack Then
                Ribbon.AllowMinimize = AllowMinimizeCheckBox.Checked
                Ribbon.ShowFileTab = ShowFileTabCheckBox.Checked
                Ribbon.ShowTabs = ShowTabsCheckBox.Checked
                Ribbon.ShowGroupLabels = ShowGroupNamesCheckBox.Checked
            Else
                ShowFileTabCheckBox.Checked = Ribbon.ShowFileTab
                ShowTabsCheckBox.Checked = Ribbon.ShowTabs
                AllowMinimizeCheckBox.Checked = Ribbon.AllowMinimize
                ShowGroupNamesCheckBox.Checked = Ribbon.ShowGroupLabels
            End If
        End Sub

        Protected Sub PrepareDemoLayout()
            DemoHelper.Instance.PrepareControlOptions(OptionsFormLayout, New ControlOptionsSettings With {.ColumnMinWidth = 280, .RightBlockWidth = 300, .ColumnCountMode = RecalculateColumnCountMode.ChildGroups})
        End Sub
    End Class
End Namespace
