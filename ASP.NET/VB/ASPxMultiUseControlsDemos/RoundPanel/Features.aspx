<%@ Page Language="vb" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.RoundPanel_Features" Codebehind="Features.aspx.vb" %>
<asp:Content ID="Content" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:ASPxRoundPanel ID="ASPxRoundPanel1" ClientInstanceName="roundPanel" HeaderText="ASP.NET WebForms" runat="server" Width="270">
        <PanelCollection>
            <dx:PanelContent>
                <h4>95+ ASP.NET Controls</h4>
                <br />
                The controls that ship as part of the DevExpress ASP.NET Subscription help you create engaging, 
                interactive and touch-enabled web experiences that emulate 
                the capabilities of today’s most popular web applications and 
                maintain the highest performance standards regardless of the demands placed upon 
                your web application by your end-users.
            </dx:PanelContent>
        </PanelCollection>
    </dx:ASPxRoundPanel>
</asp:Content>            
<asp:Content ID="ControlOptions" ContentPlaceHolderID="ControlOptionsHolder" runat="server">
    <dx:ASPxFormLayout runat="server" ID="OptionsFormLayout">
        <Items>
            <dx:LayoutGroup GroupBoxDecoration="None" Caption="View">
                <Items>
                    <dx:LayoutItem ShowCaption="False">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxRadioButtonList ID="rpView" runat="server" AutoPostBack="true" ValueType="System.Int32">
                                    <Items>
                                        <dx:ListEditItem Text="Standard" Value="0" Selected="true" />
                                        <dx:ListEditItem Text="GroupBox" Value="1" />
                                    </Items>
                                    <Border BorderColor="Transparent" />
                                    <Paddings Padding="0" />
                                </dx:ASPxRadioButtonList>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
            <dx:LayoutGroup GroupBoxDecoration="None" Caption="Header Options">
                <Items>
                    <dx:LayoutItem ShowCaption="False">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="rpShowHeader" runat="server" Text="ShowHeader" Checked="true"
                                    AutoPostBack="true">
                                </dx:ASPxCheckBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutGroup GroupBoxDecoration="None" Name="CollapsingSettingsGroup">
                        <Items>
                            <dx:LayoutItem ShowCaption="False">
                                <LayoutItemNestedControlCollection>
                                    <dx:LayoutItemNestedControlContainer>
                                        <dx:ASPxCheckBox ID="rpAllowCollapsingByHeaderClick" Text="AllowCollapsingByHeaderClick" runat="server" Checked="true"
                                            AutoPostBack="true">
                                        </dx:ASPxCheckBox>
                                    </dx:LayoutItemNestedControlContainer>
                                </LayoutItemNestedControlCollection>
                            </dx:LayoutItem>
                            <dx:LayoutItem ShowCaption="False">
                                <LayoutItemNestedControlCollection>
                                    <dx:LayoutItemNestedControlContainer>
                                        <dx:ASPxCheckBox ID="rpShowCollapseButton" Text="ShowCollapseButton" runat="server"
                                            Checked="true" AutoPostBack="true">
                                        </dx:ASPxCheckBox>
                                    </dx:LayoutItemNestedControlContainer>
                                </LayoutItemNestedControlCollection>
                            </dx:LayoutItem>
                            <dx:LayoutItem ShowCaption="False">
                                <LayoutItemNestedControlCollection>
                                    <dx:LayoutItemNestedControlContainer>
                                        <dx:ASPxCheckBox ID="rpEnableAnimation" runat="server" Checked="true" Text="EnableAnimation"
                                            AutoPostBack="true">
                                        </dx:ASPxCheckBox>
                                    </dx:LayoutItemNestedControlContainer>
                                </LayoutItemNestedControlCollection>
                            </dx:LayoutItem>
                        </Items>
                    </dx:LayoutGroup>
                </Items>
            </dx:LayoutGroup>
        </Items>
    </dx:ASPxFormLayout>
</asp:Content>