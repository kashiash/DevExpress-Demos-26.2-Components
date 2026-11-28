Imports System
Imports System.Web.UI
Imports System.Web.UI.WebControls
Imports DevExpress.Web
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos
    Partial Public Class TabControl_Features
        Inherits Page

        Private ReadOnly Property CurrentTabAlign() As TabAlign
            Get
                Return DirectCast(System.Enum.Parse(GetType(TabAlign), ddlTabAlign.SelectedItem.Value.ToString()), TabAlign)
            End Get
        End Property

        Private ReadOnly Property CurrentTabPosition() As TabPosition
            Get
                Return DirectCast(System.Enum.Parse(GetType(TabPosition), ddlTabPosition.SelectedItem.Value.ToString()), TabPosition)
            End Get
        End Property

        Private ReadOnly Property CurrentActivateTabPageAction() As ActivateTabPageAction
            Get
                Return DirectCast(System.Enum.Parse(GetType(ActivateTabPageAction), ddlActivateTabPageAction.SelectedItem.Value.ToString()), ActivateTabPageAction)
            End Get
        End Property

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(750)
            DemoHelper.Instance.PrepareControlOptions(OptionsFormLayout, New ControlOptionsSettings With {.ColumnMinWidth = 320, .RightBlockWidth = 450, .ColumnCountMode = RecalculateColumnCountMode.ChildGroups})


            If Not IsPostBack Then
                Return
            End If
            citiesTabPage.AutoPostBack = cbAutoPostBack.Checked
            citiesTabPage.EnableHotTrack = cbEnableHotTrack.Checked
            citiesTabPage.TabAlign = CurrentTabAlign
            citiesTabPage.TabPosition = CurrentTabPosition
            citiesTabPage.ActivateTabPageAction = CurrentActivateTabPageAction
        End Sub
    End Class
End Namespace
