Imports DevExpress.Web
Imports DevExpress.Web.Demos
Imports System
Imports System.Collections.Generic
Imports System.Linq
Imports System.Web
Imports System.Web.UI
Imports System.Web.UI.WebControls

Namespace DevExpress.Web.Demos
    Partial Public Class ListEditors_ListBoxFiltering
        Inherits System.Web.UI.Page

        Protected Sub Page_Init()
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(340)
            DemoHelper.Instance.PrepareControlOptions(OptionsFormLayout, New ControlOptionsSettings With {.ColumnMinWidth = 318, .RightBlockWidth = 390, .ColumnCountMode = RecalculateColumnCountMode.ChildGroups})
        End Sub
        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            Dim useCustomFilteringEditor As Boolean = useCustomFilteringEditorCheckBox.Checked
            Dim selectionMode As ListEditSelectionMode = DirectCast(System.Enum.Parse(GetType(ListEditSelectionMode), selectionModeComboBox.Value.ToString()), ListEditSelectionMode)
            Dim enableSelectAll As Boolean = enableSelectAllCheckBox.Checked
            Dim enableCallbackMode As Boolean = enableCallbackModeCheckBox.Checked

            enableSelectAllCheckBox.Enabled = selectionMode.Equals(ListEditSelectionMode.CheckColumn)
            enableCallbackModeCheckBox.Enabled = selectionMode.Equals(ListEditSelectionMode.Single)
            If Not enableSelectAllCheckBox.Enabled Then
                enableSelectAllCheckBox.Checked = False
            End If
            If Not enableCallbackModeCheckBox.Enabled Then
                enableCallbackModeCheckBox.Checked = False
            End If

            listBox.FilteringSettings.CustomEditorID = If(useCustomFilteringEditor, "customFilteringEditor", "")
            listBox.SelectionMode = selectionMode
            listBox.EnableSelectAll = enableSelectAll
            listBox.EnableCallbackMode = enableCallbackMode
            customFilteringEditor.Visible = useCustomFilteringEditor
        End Sub
    End Class
End Namespace
