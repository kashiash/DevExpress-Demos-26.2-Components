Imports System
Imports System.Web.UI
Imports DevExpress.Web
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos
    Partial Public Class Menu_ClientSideAPI
        Inherits Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            DemoHelper.Instance.ControlAreaMaxWidth = System.Web.UI.WebControls.Unit.Pixel(600)
            DemoHelper.Instance.PrepareControlOptions(OptionsFormLayout, New ControlOptionsSettings With {.ColumnMinWidth = 300, .RightBlockWidth = 332, .ColumnCountMode = RecalculateColumnCountMode.ChildGroups})

            cbItems.Items.Clear()
            FillComboBox(cbItems, menu.Items)
            cbItems.SelectedIndex = 0
        End Sub
        Private Sub FillComboBox(ByVal comboBox As ASPxComboBox, ByVal items As MenuItemCollection)
            For i As Integer = 0 To items.Count - 1
                comboBox.Items.Add(items(i).Text, items(i).Name)
            Next i
        End Sub
    End Class
End Namespace
