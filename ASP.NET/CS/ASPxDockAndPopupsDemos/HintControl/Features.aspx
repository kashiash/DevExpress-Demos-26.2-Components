<%@ Page Title="" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.HintControl_Features" Codebehind="Features.aspx.cs" %>
<asp:Content ID="ControlOptions" ContentPlaceHolderID="ControlOptionsHolder" runat="server">
    <dx:ASPxFormLayout runat="server" ID="OptionsFormLayout">
        <Items>
            <dx:LayoutGroup Caption="Options">
                <Items>
                    <dx:LayoutItem Caption="ShowCallout">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="chShowCallout" runat="server" Checked="true" AutoPostBack="true"></dx:ASPxCheckBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Animation">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="chAnimation" runat="server" Checked="true" AutoPostBack="true"></dx:ASPxCheckBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="ShowTitle">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="chShowTitle" runat="server" Checked="false" AutoPostBack="true"></dx:ASPxCheckBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="TriggerAction">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox ID="ddlTrigger" runat="server" AutoPostBack="True" SelectedIndex="1" Width="124">
                                    <Items>
                                        <dx:ListEditItem Value="None" Text="None" />
                                        <dx:ListEditItem Value="Hover" Text="Hover" />
                                        <dx:ListEditItem Value="HoverAndFocus" Text="HoverAndFocus" />
                                        <dx:ListEditItem Value="Click" Text="Click" />
                                    </Items>
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="AppearAfter (ms)">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxTextBox ID="tbAppearAfter" runat="server" Width="50px" Text="100" AutoPostBack="true">
                                    <MaskSettings Mask="000" />
                                </dx:ASPxTextBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="DisappearAfter (ms)">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxTextBox ID="tbDisappearAfter" runat="server" Width="50px" Text="100" AutoPostBack="true">
                                    <MaskSettings Mask="000" />
                                </dx:ASPxTextBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
        </Items>
    </dx:ASPxFormLayout>
</asp:Content>
<asp:Content ID="Content2" runat="Server" ContentPlaceHolderID="ContentHolder">
    <dx:ASPxButton ID="btnLeft" runat="server" AutoPostBack="false" Text="Hint on left" CssClass="left"></dx:ASPxButton>
    <dx:ASPxButton ID="btnTop" runat="server" AutoPostBack="false" Text="Hint on top" CssClass="top"></dx:ASPxButton>
    <dx:ASPxButton ID="btnBottom" runat="server" AutoPostBack="false" Text="Hint on bottom" CssClass="bottom"></dx:ASPxButton>
    <dx:ASPxButton ID="btnRight" runat="server" AutoPostBack="false" Text="Hint on right" CssClass="right"></dx:ASPxButton>
    <dx:ASPxHint ID="hintLeft" runat="server" TargetSelector=".left" Position="left" Content="Hint from left side" />
    <dx:ASPxHint ID="hintRight" runat="server" TargetSelector=".right" Position="Right" Content="Hint from right side" />
    <dx:ASPxHint ID="hintTop" runat="server" TargetSelector=".top" Position="Top" Content="Hint from top side" />
    <dx:ASPxHint ID="hintBottom" runat="server" TargetSelector=".bottom" Position="Bottom" Content="Hint from bottom side" />
</asp:Content>
