Imports System
Imports System.Web.UI
Imports System.Web.UI.WebControls
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos
    Partial Public Class SiteMap_Features
        Inherits Page

        Private ReadOnly Property CurrentRepeatDirection() As RepeatDirection
            Get
                Return DirectCast(System.Enum.Parse(GetType(RepeatDirection), RepeatDirectionComboBox.SelectedItem.Value.ToString()), RepeatDirection)
            End Get
        End Property

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            DemoHelper.Instance.PrepareControlOptions(OptionsFormLayout, New ControlOptionsSettings With {.ColumnMinWidth = 322, .RightBlockWidth = 342, .ColumnCountMode = RecalculateColumnCountMode.ChildGroups})
            ApplyButton.Theme = DemoHelper.Instance.Theme
        End Sub

        Protected Sub ApplyButton_Click(ByVal sender As Object, ByVal e As EventArgs)
            SetProperties()
        End Sub

        Protected Sub RepeatDirectionComboBox_SelectedIndexChanged(ByVal sender As Object, ByVal e As EventArgs)
            SetProperties()
        End Sub

        Protected Sub SetProperties()
            SiteMapControl.ColumnCount = Convert.ToByte(ColumnCountSpinEdit.Value)
            SiteMapControl.MaximumDisplayLevels = Convert.ToByte(MaximumDisplayLevelsSpinEdit.Value)
            SiteMapControl.RepeatDirection = CurrentRepeatDirection
        End Sub
    End Class
End Namespace
