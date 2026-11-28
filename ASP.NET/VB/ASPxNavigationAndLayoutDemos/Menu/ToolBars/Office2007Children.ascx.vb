Imports System
Imports System.Web.UI

Namespace DevExpress.Web.Demos
    Partial Public Class Menu_Toolbars_Office2007Children
        Inherits UserControl
        Implements ITemplate

        Private Sub ITemplate_InstantiateIn(ByVal container As Control) Implements ITemplate.InstantiateIn
            container.Controls.Add(Me)
        End Sub

    End Class
End Namespace
