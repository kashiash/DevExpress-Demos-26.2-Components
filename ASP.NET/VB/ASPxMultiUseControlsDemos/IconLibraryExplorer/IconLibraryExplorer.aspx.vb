Imports System
Imports System.Collections.Generic
Imports System.Web.UI
Imports System.Web.UI.HtmlControls
Imports System.Web.UI.WebControls
Imports DevExpress.Web
Imports DevExpress.Web.Demos
Imports DevExpress.Web.Internal

Namespace DevExpress.Web.Demos
    Partial Public Class Features_IconLibraryExplorer
        Inherits System.Web.UI.Page

        Protected Sub Page_Init(ByVal sender As Object, ByVal e As EventArgs)
            If Not IsPostBack Then
                Session.Clear()
            End If
            cardViewIcons.DataBind()
        End Sub

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(1040)
        End Sub

        Protected Sub cardViewIcons_DataBinding(ByVal sender As Object, ByVal e As EventArgs)
            If Session("ListOfIcons") Is Nothing Then
                Session("ListOfIcons") = IconLibraryDataHelper.GenerateIconList()
            End If
            DirectCast(sender, ASPxCardView).DataSource = Session("ListOfIcons")
        End Sub

        Protected Sub cardViewIconContainer_Init(ByVal sender As Object, ByVal e As EventArgs)
            Dim control As HtmlGenericControl = DirectCast(sender, HtmlGenericControl)
            Dim container As CardViewCardTemplateContainer = TryCast(control.NamingContainer, CardViewCardTemplateContainer)
            If container IsNot Nothing Then
                Dim iconID = DataBinder.Eval(container.DataItem, "FullIconID")
                If iconID IsNot Nothing AndAlso iconID.ToString().ToLower().Contains("svg_white") Then
                    control.Attributes("class") &= " iconContainerGrayBackground"
                End If
            End If
        End Sub

        Protected Sub cardViewIconID_Load(ByVal sender As Object, ByVal e As EventArgs)
            Dim image As ASPxImage = DirectCast(sender, ASPxImage)
            Dim container As CardViewCardTemplateContainer = TryCast(image.NamingContainer, CardViewCardTemplateContainer)
            If container IsNot Nothing Then
                Dim currentDataItem As IconInfo = CType(container.CardView.GetRow(container.VisibleIndex), IconInfo)
                image.EmptyImage.IconID = currentDataItem.FullIconID
            End If
        End Sub

        Protected Sub listBoxIconDetails_Callback(ByVal sender As Object, ByVal e As CallbackEventArgsBase)
            Dim iconDataSource As List(Of IconInfo) = DirectCast(Session("ListOfIcons"), List(Of IconInfo))
            Dim currentIcon As IconInfo = TryCast(cardViewIcons.GetRow(Convert.ToInt32(e.Parameter)), IconInfo)
            If currentIcon IsNot Nothing Then
                Dim availableIDs As New List(Of String)() From {currentIcon.FullIconID}
                availableIDs.AddRange(currentIcon.AdditionalIcons)

                Dim lb As ASPxListBox = DirectCast(sender, ASPxListBox)
                lb.DataSource = availableIDs
                lb.DataBindItems()
            End If
        End Sub

        Protected Sub listBoxItemText_Load(ByVal sender As Object, ByVal e As EventArgs)
            Dim tb As ASPxTextBox = DirectCast(sender, ASPxTextBox)
            Dim container As ListEditItemTemplateContainer = TryCast(tb.NamingContainer, ListEditItemTemplateContainer)
            If container IsNot Nothing Then
                Dim iconID = container.DataItem.ToString()
                tb.Text = iconID
                tb.ClientInstanceName = "listBoxItemText_" & iconID
            End If
            tb.ClientSideEvents.Init = "onIconTextBoxInit"
        End Sub

        Protected Sub listBoxItemIcon_Load(ByVal sender As Object, ByVal e As EventArgs)
            Dim image As ASPxImage = DirectCast(sender, ASPxImage)
            Dim container As ListEditItemTemplateContainer = TryCast(image.NamingContainer, ListEditItemTemplateContainer)
            If container IsNot Nothing Then
                Dim iconID As String = container.DataItem.ToString()
                image.EmptyImage.IconID = iconID

                Dim parentDIV As HtmlGenericControl = TryCast(image.Parent, HtmlGenericControl)
                If parentDIV IsNot Nothing Then
                    parentDIV.Attributes("class") = If(iconID.Contains("32x32"), "height32", "height16")
                    If iconID IsNot Nothing AndAlso iconID.ToString().ToLower().Contains("svg_white") Then
                        parentDIV.Attributes("class") &= " iconContainerGrayBackground"
                    End If
                End If
            End If
        End Sub

        Protected Sub listBoxItemCopyButton_Load(ByVal sender As Object, ByVal e As EventArgs)
            Dim button As ASPxButton = DirectCast(sender, ASPxButton)
            Dim container As ListEditItemTemplateContainer = TryCast(button.NamingContainer, ListEditItemTemplateContainer)
            If container IsNot Nothing Then
                Dim iconID As String = container.DataItem.ToString()
                button.ClientSideEvents.Click = "function (s, e) { listBoxItemText_" & iconID & ".SelectAll(); document.execCommand('copy'); hidePopupWindow(); }"
            End If
        End Sub
    End Class
End Namespace
