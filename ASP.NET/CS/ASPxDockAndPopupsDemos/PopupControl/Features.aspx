<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.PopupControl_Features" Codebehind="Features.aspx.cs" %>
<asp:Content runat="server" ContentPlaceHolderID="CustomHeadHolder">
    <style>
        .image {
            max-width: 100%;
        }
    </style>
    <script>
        function SetPCVisible(value) {
            var popupControl = GetPopupControl();
            if(value)
                popupControl.Show();
            else
                popupControl.Hide();
        }
        function SetImageState(value) {
            var img = document.getElementById('imgButton');
            var imgSrc = value ? 'Images/Buttons/pcButtonPress.gif' : 'Images/Buttons/pcButton.gif';
            img.src = imgSrc;
        }
        function GetPopupControl() {
            return ASPxPopupClientControl;
        }
    </script>
</asp:Content>
<asp:Content ID="ControlOptions" ContentPlaceHolderID="ControlOptionsHolder" runat="server">
    <dx:ASPxFormLayout runat="server" ID="OptionsFormLayout">
        <Items>
            <dx:LayoutGroup Caption="Layout">
                <Items>
                    <dx:LayoutItem Caption="ShowCloseButton">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="cbShowCloseButton" runat="server" AutoPostBack="True" Checked="True" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="ShowShadow">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="cbShowShadow" runat="server" AutoPostBack="True" Checked="True" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="ShowHeader">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="cbShowHeader" runat="server" AutoPostBack="True" Checked="True" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="ShowFooter">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="cbShowFooter" runat="server" AutoPostBack="True" Checked="True" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="PopupHorizontalAlign">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox SelectedIndex="2" ID="ddlPopupHorizontalAlign" runat="server"
                                    AutoPostBack="True">
                                    <Items>
                                        <dx:ListEditItem Value="NotSet" Text="NotSet" />
                                        <dx:ListEditItem Value="OutsideLeft" Text="OutsideLeft" />
                                        <dx:ListEditItem Value="LeftSides" Text="LeftSides" />
                                        <dx:ListEditItem Value="Center" Text="Center" />
                                        <dx:ListEditItem Value="RightSides" Text="RightSides" />
                                        <dx:ListEditItem Value="OutsideRight" Text="OutsideRight" />
                                        <dx:ListEditItem Value="WindowCenter" Text="WindowCenter" />
                                    </Items>
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="PopupVerticalAlign">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox SelectedIndex="5" ID="ddlPopupVerticalAlign" runat="server"
                                    AutoPostBack="True">
                                    <Items>
                                        <dx:ListEditItem Value="NotSet" Text="NotSet" />
                                        <dx:ListEditItem Value="Above" Text="Above" />
                                        <dx:ListEditItem Value="TopSides" Text="TopSides" />
                                        <dx:ListEditItem Value="Middle" Text="Middle" />
                                        <dx:ListEditItem Value="BottomSides" Text="BottomSides" />
                                        <dx:ListEditItem Value="Below" Text="Below" />
                                        <dx:ListEditItem Value="WindowCenter" Text="WindowCenter" />
                                    </Items>
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="PopupHorizontalOffset (px)">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxTextBox ID="tbPopupHorizontalOffset" runat="server" Width="50px"
                                    Text="0" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="PopupVerticalOffset (px)">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxTextBox ID="tbPopupVerticalOffset" runat="server" Width="50px"
                                    Text="0" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Opacity (%)">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxTextBox ID="tbOpacity" runat="server" Width="50px" Text="100" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
            <dx:LayoutGroup Caption="Behavior">
                <Items>
                    <dx:LayoutItem Caption="PopupAnimationType">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox SelectedIndex="0" ID="ddlPopupAnimationType" runat="server"
                                    AutoPostBack="True">
                                    <Items>
                                        <dx:ListEditItem Value="Slide" Text="Slide" />
                                        <dx:ListEditItem Value="Fade" Text="Fade" />
                                        <dx:ListEditItem Text="None" Value="None" />
                                    </Items>
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="CloseAnimationType">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox SelectedIndex="2" ID="ddlCloseAnimationType" runat="server"
                                    AutoPostBack="True">
                                    <Items>
                                        <dx:ListEditItem Value="Slide" Text="Slide" />
                                        <dx:ListEditItem Value="Fade" Text="Fade" />
                                        <dx:ListEditItem Text="None" Value="None" />
                                    </Items>
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="AllowDragging">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="cbAllowDragging" runat="server" AutoPostBack="True" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="DragElement">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox SelectedIndex="0" ID="ddlDragElement" runat="server"
                                    AutoPostBack="True">
                                    <Items>
                                        <dx:ListEditItem Value="Header" Text="Header" />
                                        <dx:ListEditItem Value="Window" Text="Window" />
                                    </Items>
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="AllowResize">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="cbAllowResize" runat="server" AutoPostBack="True" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="ResizingMode">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox SelectedIndex="1" ID="ddlResizeMode" runat="server"
                                    AutoPostBack="True">
                                    <Items>
                                        <dx:ListEditItem Value="Postponed" Text="Postponed" />
                                        <dx:ListEditItem Value="Live" Text="Live" />
                                    </Items>
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="ShowSizeGrip">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox SelectedIndex="0" ID="ddlShowSizeGrip" runat="server"
                                    AutoPostBack="True">
                                    <Items>
                                        <dx:ListEditItem Value="Auto" Text="Auto" />
                                        <dx:ListEditItem Value="True" Text="True" />
                                        <dx:ListEditItem Value="False" Text="False" />
                                    </Items>
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="ScrollBars">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox SelectedIndex="0" ID="ddlScrollBars" runat="server"
                                    AutoPostBack="True" OnSelectedIndexChanged="ddlScrollBars_SelectedIndexChanged">
                                    <Items>
                                        <dx:ListEditItem Value="None" Text="None" />
                                        <dx:ListEditItem Value="Horizontal" Text="Horizontal" />
                                        <dx:ListEditItem Value="Vertical" Text="Vertical" />
                                        <dx:ListEditItem Value="Both" Text="Both" />
                                        <dx:ListEditItem Value="Auto" Text="Auto" />
                                    </Items>
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="CloseAction">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox SelectedIndex="2" ID="ddlCloseAction" runat="server"
                                    AutoPostBack="True" OnSelectedIndexChanged="ddlCloseAction_SelectedIndexChanged">
                                    <Items>
                                        <dx:ListEditItem Value="None" Text="None" />
                                        <dx:ListEditItem Value="CloseButton" Text="CloseButton" />
                                        <dx:ListEditItem Value="OuterMouseClick" Text="OuterMouseClick" />
                                        <dx:ListEditItem Value="MouseOut" Text="MouseOut" />
                                    </Items>
                                </dx:ASPxComboBox>
                                <dx:ASPxHyperLink ID="hlHide" runat="server" Visible="False" NavigateUrl="javascript:SetPCVisible(false);"
                                    CssClass="LinkButton" Text="Hide" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="CloseOnEscape">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="cbCloseOnEscape" runat="server" AutoPostBack="True" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="PopupAction">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox SelectedIndex="1" ID="ddlPopupAction" runat="server"
                                    AutoPostBack="True" OnSelectedIndexChanged="ddlPopupAction_SelectedIndexChanged">
                                    <Items>
                                        <dx:ListEditItem Value="None" Text="None" />
                                        <dx:ListEditItem Value="LeftMouseClick" Text="LeftMouseClick" />
                                        <dx:ListEditItem Value="RightMouseClick" Text="RightMouseClick" />
                                        <dx:ListEditItem Value="MouseOver" Text="MouseOver" />
                                    </Items>
                                </dx:ASPxComboBox>
                                <dx:ASPxHyperLink ID="hlShow" runat="server" Visible="False" NavigateUrl="javascript:SetPCVisible(true);"
                                    CssClass="LinkButton" Text="Show" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="AppearAfter (ms)">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxTextBox ID="tbAppearAfter" runat="server" Width="50px"
                                    Text="300" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="DisappearAfter (ms)">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxTextBox ID="tbDisappearAfter" runat="server" Width="50px"
                                    Text="500" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem ShowCaption="False">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxLabel EnableViewState="False" ID="lblPopupHorizontalOffsetError" runat="server"
                                    Font-Size="9px" ForeColor="Red" Text="PopupHorizontalOffset value isn't valid"
                                    Visible="False" />
                                <dx:ASPxLabel EnableViewState="False" ID="lblPopupVerticalOffsetError" runat="server"
                                    Font-Size="9px" ForeColor="Red" Text="PopupVerticalOffset value isn't valid"
                                    Visible="False" />
                                <dx:ASPxLabel EnableViewState="False" ID="lblAppearAfterError" runat="server" Font-Size="9px"
                                    ForeColor="Red" Text="AppearAfter value isn't valid" Visible="False" />
                                <dx:ASPxLabel EnableViewState="False" ID="lblDisappearAfterError" runat="server"
                                    Font-Size="9px" ForeColor="Red" Text="DisappearAfter value isn't valid" Visible="False" />
                                <dx:ASPxLabel EnableViewState="False" ID="lblOpacityError" runat="server" Font-Size="9px"
                                    ForeColor="Red" Text="Opacity value isn't valid" Visible="False" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
        </Items>
    </dx:ASPxFormLayout>
    <div class="apply-button-container">
        <dx:ASPxButton runat="server" ID="btnApply" Text="Apply Changes" AutoPostBack="true" OnClick="btnApply_Click" Width="200"></dx:ASPxButton>
    </div>
</asp:Content>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:ASPxPopupControl ClientInstanceName="ASPxPopupClientControl" Width="310px" Height="250px"
        MaxWidth="800px" MaxHeight="800px" MinHeight="150px" MinWidth="150px" ID="pcMain"
        ShowFooter="True" FooterText="Runtime: 142 min" PopupElementID="imgButton" HeaderText="Area of Countries"
        runat="server" EnableViewState="false" PopupHorizontalAlign="LeftSides" PopupVerticalAlign="Below" EnableHierarchyRecreation="True">
        <ContentCollection>
            <dx:PopupControlContentControl runat="server">
                <asp:Panel ID="Panel1" runat="server">
                    <table>
                        <tr>
                            <td>
                                <dx:ASPxImage ImageUrl="~/PopupControl/Images/CountriesArea.png" ID="ASPxImage1" runat="server" CssClass="image" />
                            </td>
                        </tr>
                        <tr>
                            <td style="color: #666666; font-family: Tahoma; font-size: 10px;">This is the Pie 3D series view, which is useful when it's necessary to compare the percentage 
                                   values of different point arguments in the same series, and to show these values as easy 
                                   to understand pie slices.
                            </td>
                        </tr>
                    </table>
                </asp:Panel>
            </dx:PopupControlContentControl>
        </ContentCollection>
        <ClientSideEvents CloseUp="function(s, e) { SetImageState(false); }" PopUp="function(s, e) { SetImageState(true); }" />
    </dx:ASPxPopupControl>
    <div style="float: left; width: 56%; margin-right: 2%">
        <span runat="server" enableviewstate="False" id="lblCursor" style="cursor: pointer;">
            <img id="imgButton" alt="" src="Images/Buttons/pcButton.gif" style="width: 103px; height: 28px;" />
        </span>
    </div>
</asp:Content>
