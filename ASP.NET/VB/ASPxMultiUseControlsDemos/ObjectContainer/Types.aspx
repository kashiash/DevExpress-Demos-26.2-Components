<%@ Page Language="vb" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.ObjectContainer_Types" Codebehind="Types.aspx.vb" %>
<asp:Content ID="Content" ContentPlaceHolderID="ContentHolder" runat="Server">
    <asp:PlaceHolder ID="phAppearances" runat="server" EnableViewState="False" />
</asp:Content>

<asp:Content ID="ControlOptions" ContentPlaceHolderID="ControlOptionsHolder" runat="server">
    <asp:XmlDataSource ID="XmlDataSource1" runat="server" DataFile="~/App_Data/ObjectContainerObjectTypes.xml" XPath="//Type" />

    <dx:ASPxFormLayout runat="server" ID="OptionsFormLayout">
        <Items>
            <dx:LayoutGroup Caption="Select ObjectType">
                <Items>
                    <dx:LayoutItem ShowCaption="False">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxMenu ID="mSelector" EnableViewState="False" runat="server" DataSourceID="XmlDataSource1"
                                    EncodeHtml="False" Orientation="Vertical" Width="100%">
                                </dx:ASPxMenu>    
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
        </Items>
    </dx:ASPxFormLayout>

</asp:Content>