<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.ASPxTrackBar_Features" Codebehind="Features.aspx.cs" %>
<asp:Content ID="Content2" ContentPlaceHolderID="CustomHeadHolder" runat="server">
    <style type="text/css">
        .dxeTBHSys.center {
            margin: 0 auto 20px;            
        }
    </style>
</asp:Content>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="server">
    <%--start highlighted block--%>
    <dx:ASPxTrackBar ID="trackBar" CssClass="center" runat="server" MinValue="0" MaxValue="50" Step="1"
        LargeTickInterval="10" SmallTickFrequency="5" EnableViewState="false" />
    <%--end highlighted block--%>
</asp:Content>
<asp:Content ID="ControlOptions" ContentPlaceHolderID="ControlOptionsHolder" runat="server">
    <dx:ASPxFormLayout runat="server" ID="OptionsFormLayout">
        <Items>
            <dx:LayoutGroup Caption="Options">
                <Items>
                    <dx:LayoutItem Caption="Orientation">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox ID="orientationComboBox" runat="server" AutoPostBack="true" SelectedIndex="0">
                                    <Items>
                                        <dx:ListEditItem Text="Horizontal" Value="1" />
                                        <dx:ListEditItem Text="Vertical" Value="2" />
                                    </Items>
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Direction">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox ID="directionComboBox" runat="server" AutoPostBack="true" SelectedIndex="0">
                                    <Items>
                                        <dx:ListEditItem Text="Normal" Value="1" />
                                        <dx:ListEditItem Text="Reversed" Value="2" />
                                    </Items>
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="ScaleLabelHighlightMode">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox ID="highlightModeComboBox" runat="server" AutoPostBack="true" SelectedIndex="0">
                                    <Items>
                                        <dx:ListEditItem Text="None" Value="1" />
                                        <dx:ListEditItem Text="AlongBarHighlight" Value="2" />
                                        <dx:ListEditItem Text="HandlePosition" Value="3" />
                                    </Items>
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="ScalePosition">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox ID="scalePositionComboBox" runat="server" AutoPostBack="true" SelectedIndex="0">
                                    <Items>
                                        <dx:ListEditItem Text="LeftOrTop" Value="1" />
                                        <dx:ListEditItem Text="RightOrBottom" Value="2" />
                                        <dx:ListEditItem Text="Both" Value="3" />
                                        <dx:ListEditItem Text="None" Value="4" />
                                    </Items>
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="ValueToolTipPosition">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox ID="valueToolTipPositionComboBox" runat="server" AutoPostBack="true" SelectedIndex="0">
                                    <Items>
                                        <dx:ListEditItem Text="LeftOrTop" Value="1" />
                                        <dx:ListEditItem Text="RightOrBottom" Value="2" />
                                        <dx:ListEditItem Text="None" Value="3" />
                                    </Items>
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="ShowDragHandles">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="showDHCheckBox" runat="server" AutoPostBack="true" Checked="true" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="ShowChangeButtons">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="showButtonsCheckBox" runat="server" AutoPostBack="true" Checked="true" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="EqualTickMarks">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="equalizeTickCheckBox" runat="server" AutoPostBack="true" Checked="false" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
        </Items>
    </dx:ASPxFormLayout>
</asp:Content>
