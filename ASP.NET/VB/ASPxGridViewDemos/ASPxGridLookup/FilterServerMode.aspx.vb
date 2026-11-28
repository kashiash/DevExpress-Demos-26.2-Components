Imports System
Imports System.Web.UI
Imports System.Web.UI.WebControls
Imports DevExpress.Xpo
Imports DevExpress.Web.Demos
Imports DevExpress.Web

Namespace DevExpress.Web.Demos
    Partial Public Class ASPxGridLookup_FilterServerMode
        Inherits Page

        Shared Sub New()
            PersonDataGenerator.Register()
        End Sub
        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            DemoHelper.Instance.ControlAreaMinHeight = Unit.Pixel(330)
            DemoHelper.Instance.PrepareControlOptions(OptionsFormLayout, New ControlOptionsSettings With {.ColumnMinWidth = 480, .RightBlockWidth = 500, .ColumnCountMode = RecalculateColumnCountMode.RootGroup})
            UpdateFilteringMode()
            GridLookup.GridView.Width = 370
        End Sub
        Protected Sub ASPxGridLookup_Init(ByVal sender As Object, ByVal e As EventArgs)
            Dim ready As Boolean = DatabaseGenerator.IsReady(CreateDatabaseControl.TableKey)
            CreateDatabaseControl.Visible = Not ready
            Demo.Visible = ready
            OptionsFormLayout.Visible = ready

            Dim session_Renamed As Session = XpoHelper.GetNewSession()
            XpoDataSource.Session = session_Renamed
        End Sub
        Protected Sub UpdateFilteringMode()
            Select Case rblFiltering.SelectedItem.Value.ToString()
                Case "StartsWith"
                    GridLookup.IncrementalFilteringMode = IncrementalFilteringMode.StartsWith
                    GridLookup.GridViewProperties.Settings.ShowFilterRow = False
                    GridLookupCaptionLabel.Text = "Start typing to invoke filtering:"
                Case "Contains"
                    GridLookup.IncrementalFilteringMode = IncrementalFilteringMode.Contains
                    GridLookup.GridViewProperties.Settings.ShowFilterRow = False
                    GridLookupCaptionLabel.Text = "Start typing to invoke filtering:"
                Case "Filter Row"
                    GridLookup.IncrementalFilteringMode = IncrementalFilteringMode.None
                    GridLookup.GridViewProperties.Settings.ShowFilterRow = True
                    GridLookupCaptionLabel.Text = "Type within the grid filter row to start filtering:"
            End Select
        End Sub
    End Class





End Namespace
