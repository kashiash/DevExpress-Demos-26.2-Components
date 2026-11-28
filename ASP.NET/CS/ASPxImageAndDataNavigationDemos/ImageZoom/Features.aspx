<%@ Page Title="" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.ImageZoom_Features" Codebehind="Features.aspx.cs" %>
<asp:Content ContentPlaceHolderID="CustomHeadHolder" runat="server">
    <link href="css/Styles.css" rel="Stylesheet" type="text/css" />
</asp:Content>
<asp:Content ContentPlaceHolderID="ContentHolder" runat="server">
    <dx:ASPxImageZoom ID="zoom" runat="server" ImageUrl="~/Content/Images/ZoomImages/headphones_124696717_small.jpg" 
        LargeImageUrl="~/Content/Images/ZoomImages/headphones_124696717.jpg"
        ExpandWindowText="Expand window text" ZoomWindowText="Zoom window text" />
</asp:Content>
<asp:Content ContentPlaceHolderID="ControlOptionsHolder" runat="server">
    <dx:ASPxFormLayout runat="server" ID="OptionsFormLayout">
        <Items>
            <dx:LayoutGroup Caption="Options">
                <Items>
                    <dx:LayoutItem Caption="ShowHint">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="chShowHint" runat="server" Checked="true" AutoPostBack="true" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="EnableExpandMode">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="chEnableExpandMode" runat="server" AutoPostBack="true" Checked="true" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="ZoomWindowPosition">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox ID="ddlZoomWindowPosition" runat="server" AutoPostBack="True" Width="134px" ValueType="System.Int32" SelectedIndex="0">
                                    <Items>
                                        <dx:ListEditItem Value="0" Text="Right" />
                                        <dx:ListEditItem Value="1" Text="Bottom" />
                                        <dx:ListEditItem Value="2" Text="Left" />
                                        <dx:ListEditItem Value="3" Text="Top" />
                                        <dx:ListEditItem Value="4" Text="Inside" />
                                    </Items>
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="MouseBoxOpacityMode">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox ID="ddlMouseBoxOpacityMode" runat="server" AutoPostBack="True" Width="134px" ValueType="System.Int32" SelectedIndex="0">
                                    <Items>
                                        <dx:ListEditItem Value="0" Text="Inside" />
                                        <dx:ListEditItem Value="1" Text="Outside" />
                                    </Items>
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="LargeImageLoadMode">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox ID="ddlLargeImageLoadMode" runat="server" AutoPostBack="True" Width="134px" ValueType="System.Int32" SelectedIndex="0">
                                    <Items>
                                        <dx:ListEditItem Value="0" Text="Direct" />
                                        <dx:ListEditItem Value="1" Text="OnPageLoad" />
                                        <dx:ListEditItem Value="2" Text="OnFirstShow" />
                                    </Items>
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
        </Items>
    </dx:ASPxFormLayout>
</asp:Content>
