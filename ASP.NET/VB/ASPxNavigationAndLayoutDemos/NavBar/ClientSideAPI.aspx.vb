Imports System
Imports DevExpress.Web
Imports System.Web.UI
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos
    Partial Public Class NavBar_ClientSideAPI
        Inherits Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            DemoHelper.Instance.ControlAreaMaxWidth = System.Web.UI.WebControls.Unit.Pixel(450)
            DemoHelper.Instance.PrepareControlOptions(OptionsFormLayout, New ControlOptionsSettings With {.ColumnMinWidth = 300, .RightBlockWidth = 332, .ColumnCountMode = RecalculateColumnCountMode.ChildGroups})
            FillGroupsDropDownList(cbGroups, NavBar.Groups)
            cbGroups.SelectedIndex = 0
            cbItems.SelectedIndex = 0
        End Sub

        Private Sub FillGroupsDropDownList(ByVal comboBox As ASPxComboBox, ByVal groups As NavBarGroupCollection)
            comboBox.Items.Clear()
            For i As Integer = 0 To groups.Count - 1
                comboBox.Items.Add(New ListEditItem(groups(i).Text, groups(i).Name))
            Next i
        End Sub
    End Class
End Namespace
