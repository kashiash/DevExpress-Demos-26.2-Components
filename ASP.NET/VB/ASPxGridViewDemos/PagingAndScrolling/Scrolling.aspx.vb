Imports System
Imports System.Web.UI
Imports DevExpress.Web
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos
    Partial Public Class PagingAndScrolling_Scrolling
        Inherits Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            GridViewFeaturesHelper.SetupGlobalGridViewBehavior(Grid)

            If Not IsPostBack Then
                For Each name As String In System.Enum.GetNames(GetType(ScrollBarMode))
                    HorzScrollCombo.Items.Add(name)
                    VertScrollCombo.Items.Add(name)
                Next name
                HorzScrollCombo.Text = ScrollBarMode.Hidden.ToString()
                VertScrollCombo.Text = ScrollBarMode.Auto.ToString()
            End If

            Grid.Settings.HorizontalScrollBarMode = DirectCast(System.Enum.Parse(GetType(ScrollBarMode), HorzScrollCombo.Text), ScrollBarMode)
            Grid.Settings.VerticalScrollBarMode = DirectCast(System.Enum.Parse(GetType(ScrollBarMode), VertScrollCombo.Text), ScrollBarMode)

            For i As Integer = 7 To Grid.Columns.Count - 1
                Grid.Columns(i).Visible = Grid.Settings.HorizontalScrollBarMode <> ScrollBarMode.Hidden
            Next i

            VertScrollCombo.Theme = DemoHelper.Instance.Theme
            HorzScrollCombo.Theme = DemoHelper.Instance.Theme
        End Sub
    End Class
End Namespace
