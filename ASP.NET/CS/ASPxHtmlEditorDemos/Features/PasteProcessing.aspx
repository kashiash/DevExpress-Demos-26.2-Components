<%@ Page Language="C#" AutoEventWireup="true" MasterPageFile="~/Site.master" Inherits="DevExpress.Web.Demos.Features_PasteProcessing" Codebehind="PasteProcessing.aspx.cs" %>
<asp:Content runat="server" ContentPlaceHolderID="ControlOptionsHolder">
    <dx:ASPxFormLayout runat="server" ID="OptionsFormLayout">
        <Items>
            <dx:LayoutGroup Caption="Settings">
                <Items>
                    <dx:LayoutItem ShowCaption="False">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox runat="server" ID="AllowSaveBinaryImageToServerCb" AutoPostBack="true" Text="AllowSaveBinaryImageToServer" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem ShowCaption="False">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox runat="server" ID="ProcessRtfContentPastingOnServerCb" AutoPostBack="true" Checked="true" Text="ProcessRtfContentPastingOnServer" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
            <dx:LayoutGroup Caption="Paste Filtering" GroupBoxDecoration="Box">
                <SettingsItemCaptions Location="Top" />
                <Items>
                    <dx:LayoutItem Caption="StyleAttributeFilterMode">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox ID="StyleAttributeFilterModeComboBox" AutoPostBack="true" runat="server" ValueType="System.Int32">
                                    <Items>
                                        <dx:ListEditItem Text="BlackList" Value="0" />
                                        <dx:ListEditItem Text="WhiteList" Value="1" Selected="true" />
                                    </Items>
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="StyleAttributes">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxTokenBox ID="StyleAttributesTokenBox" runat="server" AutoPostBack="true" Tokens="font-size, font-family" AllowCustomTokens="true">
                                </dx:ASPxTokenBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
        </Items>
    </dx:ASPxFormLayout>
</asp:Content>
<asp:Content runat="server" ContentPlaceHolderID="ContentHolder">
    <dx:ASPxHtmlEditor ID="HtmlEditor" runat="server" Width="100%" Height="450px" OnRtfContentPastingProcessed="DemoHtmlEditor_RtfContentPastingProcessed">
    </dx:ASPxHtmlEditor>
</asp:Content>
