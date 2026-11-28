Imports System
Imports System.Web.UI
Imports DevExpress.Web
Imports System.Web.UI.WebControls
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos
    Partial Public Class TitleIndex_IndexPanel
        Inherits Page

        Private ReadOnly Property CurrentIndexPanelBehavior() As IndexPanelBehavior
            Get
                Return DirectCast(System.Enum.Parse(GetType(IndexPanelBehavior), ddlBehavior.SelectedItem.Value.ToString()), IndexPanelBehavior)
            End Get
        End Property
        Private ReadOnly Property CurrentIndexPanelPosition() As PagerPosition
            Get
                Return DirectCast(System.Enum.Parse(GetType(PagerPosition), ddlPosition.SelectedItem.Value.ToString()), PagerPosition)
            End Get
        End Property

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            DemoHelper.Instance.PrepareControlOptions(OptionsFormLayout, New ControlOptionsSettings With {.ColumnMinWidth = 380, .RightBlockWidth = 400, .ColumnCountMode = RecalculateColumnCountMode.RootGroup})

            If Not IsPostBack Then
                Return
            End If
            ASPxTitleIndex1.IndexPanel.Behavior = CurrentIndexPanelBehavior
            ASPxTitleIndex1.IndexPanel.Position = CurrentIndexPanelPosition
            ASPxTitleIndex1.ShowBackToTop = cbShowBackToTop.Checked
            ASPxTitleIndex1.Categorized = cbCategorized.Checked
        End Sub

        Protected Sub btnApply_Click(ByVal sender As Object, ByVal e As EventArgs)
            Dim result As Integer = 0
            lblColumnCountError.Visible = (Not Integer.TryParse(tbColumnCount.Text, result)) OrElse result <= 0
            If Not lblColumnCountError.Visible Then
                ASPxTitleIndex1.ColumnCount = CByte(result)
            End If
        End Sub
    End Class
End Namespace
