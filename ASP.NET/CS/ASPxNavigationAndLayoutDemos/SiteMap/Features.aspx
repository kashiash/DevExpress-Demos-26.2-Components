<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.SiteMap_Features" Codebehind="Features.aspx.cs" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:ASPxSiteMapControl ID="SiteMapControl" runat="server" DataSourceID="SiteMapDataSource"
        Width="100%" MaximumDisplayLevels="2">
        <Columns>
            <dx:SiteMapColumn />
            <dx:SiteMapColumn />
        </Columns>
    </dx:ASPxSiteMapControl>
    <dx:ASPxSiteMapDataSource ID="SiteMapDataSource" runat="server" SiteMapFileName="~/App_Data/SiteMap/Feature.sitemap" />
</asp:Content>
<asp:Content ID="ControlOptions" ContentPlaceHolderID="ControlOptionsHolder" runat="server">
    <dx:ASPxFormLayout ID="OptionsFormLayout" runat="server" >
        <Items>
            <dx:LayoutGroup Caption="Settings">
                <Items>
                    <dx:LayoutItem Caption="RepeatDirection">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox ID="RepeatDirectionComboBox" runat="server" AutoPostBack="True" 
                                    Width="110px" SelectedIndex="0" OnSelectedIndexChanged="RepeatDirectionComboBox_SelectedIndexChanged">
                                    <Items>
                                        <dx:ListEditItem Text="Vertical" Value="Vertical" />
                                        <dx:ListEditItem Text="Horizontal" Value="Horizontal" />
                                    </Items>
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="ColumnCount">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxSpinEdit ID="ColumnCountSpinEdit" runat="server" MinValue="1" MaxValue="5" Number="2" Width="110px" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="MaximumDisplayLevels">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxSpinEdit ID="MaximumDisplayLevelsSpinEdit" runat="server" MinValue="0" MaxValue="4" Number="2" Width="110px"/>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
        </Items>
    </dx:ASPxFormLayout>
    <div class="apply-button-container">
        <dx:ASPxButton ID="ApplyButton" runat="server" Text="Apply" OnClick="ApplyButton_Click"
            CssClass="DemoButton" Width="110px" />
    </div>
</asp:Content>
