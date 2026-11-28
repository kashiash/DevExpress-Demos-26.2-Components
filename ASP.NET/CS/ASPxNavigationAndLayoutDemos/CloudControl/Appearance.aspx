<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.CloudControl_Appearance" Codebehind="Appearance.aspx.cs" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="Server">
    <asp:PlaceHolder ID="AppearancesPlaceHolder" runat="server" />
</asp:Content>
<asp:Content ID="ControlOptions" ContentPlaceHolderID="ControlOptionsHolder" runat="server">
    <dx:ASPxFormLayout runat="server" ID="OptionsFormLayout">
        <Items>
            <dx:LayoutGroup Caption="Select Appearance">
                <Items>
                    <dx:LayoutItem ShowCaption="False">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxMenu ID="OptionsMenu" EnableViewState="False" runat="server" DataSourceID="AppearanceDataSource"
                                    EncodeHtml="False" Orientation="Vertical" Width="100%">
                                </dx:ASPxMenu>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
        </Items>
    </dx:ASPxFormLayout>
    <asp:XmlDataSource ID="AppearanceDataSource" runat="server" DataFile="~/App_Data/Appearances.xml"
        XPath="/Appearances/AppearanceGroup[@Component='CloudControl']/*" />
</asp:Content>
