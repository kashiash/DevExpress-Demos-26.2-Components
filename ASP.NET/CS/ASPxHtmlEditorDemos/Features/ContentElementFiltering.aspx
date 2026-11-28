<%@ Page Title="" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Features_ContentElementFiltering" Codebehind="ContentElementFiltering.aspx.cs" %>
<asp:Content runat="server" ContentPlaceHolderID="ControlOptionsHolder">
    <dx:ASPxFormLayout ID="OptionsFormLayout" runat="server" ColCount="3">
        <Items>
            <dx:LayoutGroup GroupBoxDecoration="HeadingLine" Caption="Tag Filter Settings">
                <Items>
                    <dx:LayoutItem Caption="FilterMode" CaptionSettings-Location="Top">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox ID="TagFilterModeComboBox" runat="server" ValueType="System.Int32">
                                    <Items>
                                        <dx:ListEditItem Text="BlackList" Value="0" />
                                        <dx:ListEditItem Text="WhiteList" Value="1" Selected="true" />
                                    </Items>
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Tags" CaptionSettings-Location="Top">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxTokenBox ID="TagTokenBox" runat="server" Tokens="a, div, img, li, p, ul, span, font, table, tbody, td, tr">
                                </dx:ASPxTokenBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
            <dx:LayoutGroup GroupBoxDecoration="HeadingLine" Caption="Attribute Filter Settings">
                <Items>
                    <dx:LayoutItem Caption="FilterMode" CaptionSettings-Location="Top">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox ID="AttributeFilterModeComboBox" runat="server" ValueType="System.Int32">
                                    <Items>
                                        <dx:ListEditItem Text="BlackList" Value="0" />
                                        <dx:ListEditItem Text="WhiteList" Value="1" Selected="true" />
                                    </Items>
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Attributes" CaptionSettings-Location="Top">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxTokenBox ID="AttributeTokenBox" runat="server" Tokens="cellspacing, cellpadding, href, style, src">
                                </dx:ASPxTokenBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
            <dx:LayoutGroup GroupBoxDecoration="HeadingLine" Caption="Style Attribute Filter Settings">
                <Items>
                    <dx:LayoutItem Caption="FilterMode" CaptionSettings-Location="Top">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox ID="StyleAttributeFilterModeComboBox" runat="server" ValueType="System.Int32">
                                    <Items>
                                        <dx:ListEditItem Text="BlackList" Value="0" Selected="true" />
                                        <dx:ListEditItem Text="WhiteList" Value="1" />
                                    </Items>
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="StyleAttributes" CaptionSettings-Location="Top">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxTokenBox ID="StyleAttributeTokenBox" runat="server" Tokens="background-color, float">
                                </dx:ASPxTokenBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
        </Items>
    </dx:ASPxFormLayout>
    <div class="apply-button-container">
        <dx:ASPxButton ID="ApplySettingsButton" runat="server" Text="Apply Settings" Width="140px">
        </dx:ASPxButton>
        <dx:ASPxButton ID="ResetHtmlDocumentButton" runat="server" Text="Reset Html Document" Width="140px" OnClick="ResetHtmlDocumentButton_Click">
        </dx:ASPxButton>
    </div>
</asp:Content>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:ASPxHtmlEditor ID="HtmlEditor" ClientInstanceName="HtmlEditor" runat="server" Width="100%" Height="430px">
        <SettingsHtmlEditing UpdateBoldItalic="false" UpdateDeprecatedElements="false" />
    </dx:ASPxHtmlEditor>
</asp:Content>
