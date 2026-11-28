<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.TabControl_Features" Codebehind="Features.aspx.cs" %>
<asp:Content ID="localCss" ContentPlaceHolderID="CustomHeadHolder" runat="server">
    <link href="../Content/TabControl/Features.css" rel="stylesheet" />
</asp:Content>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="Server">
    <%--start highlighted block--%>
    <dx:ASPxPageControl ID="citiesTabPage" Width="100%" runat="server" CssClass="dxtcFixed" ActiveTabIndex="0" EnableHierarchyRecreation="True" >
        <TabPages>
            <dx:TabPage Text="London">
                <ContentCollection>
                    <dx:ContentControl ID="ContentControl1" runat="server">
                        <dx:ASPxImage runat="server" ID="dxImage_London" ImageUrl="~/Content/TabControl/Images/Cities/TowerBridge.jpg"  CssClass="dxtc-image-london"/>
                    </dx:ContentControl>
                </ContentCollection>
            </dx:TabPage>
            <dx:TabPage Text="New-York">
                <ContentCollection>
                    <dx:ContentControl ID="ContentControl2" runat="server">
                        <dx:ASPxImage runat="server" ID="dxImage_NewYork" ImageUrl="~/Content/TabControl/Images/Cities/BrooklynBridge.jpg"  CssClass="dxtc-image-newyork" />
                    </dx:ContentControl>
                </ContentCollection>
            </dx:TabPage>
            <dx:TabPage Text="Tokyo">
                <ContentCollection>
                    <dx:ContentControl ID="ContentControl3" runat="server">
                        <dx:ASPxImage runat="server" ID="dxImage_Tokyo" ImageUrl="~/Content/TabControl/Images/Cities/TokyoTower.jpg"  CssClass="dxtc-image-tokyo" />
                    </dx:ContentControl>
                </ContentCollection>
            </dx:TabPage>
        </TabPages>
    </dx:ASPxPageControl>
    <%--end highlighted block--%>
</asp:Content>
<asp:Content ID="ControlOptions" ContentPlaceHolderID="ControlOptionsHolder" runat="server">
    <dx:ASPxFormLayout runat="server" ID="OptionsFormLayout">
        <Items>
            <dx:LayoutGroup Caption="Layout Settings">
                <Items>
                    <dx:LayoutItem Caption="TabAlign">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox SelectedIndex="0" ID="ddlTabAlign" runat="server" CssClass="DemoEdit" AutoPostBack="True">
                                    <Items>
                                        <dx:ListEditItem Value="Left" Text="Left" />
                                        <dx:ListEditItem Value="Center" Text="Center" />
                                        <dx:ListEditItem Value="Right" Text="Right" />
                                        <dx:ListEditItem Value="Justify" Text="Justify" />
                                    </Items>
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="TabPosition">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox SelectedIndex="0" ID="ddlTabPosition" runat="server" CssClass="DemoEdit" AutoPostBack="True">
                                    <Items>
                                        <dx:ListEditItem Value="Top" Text="Top" />
                                        <dx:ListEditItem Value="Bottom" Text="Bottom" />
                                        <dx:ListEditItem Value="Left" Text="Left" />
                                        <dx:ListEditItem Value="Right" Text="Right" />
                                    </Items>
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="ActivateTabPageAction">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox SelectedIndex="0" ID="ddlActivateTabPageAction" runat="server" AutoPostBack="True">
                                    <Items>
                                        <dx:ListEditItem Value="Click" Text="Click" />
                                        <dx:ListEditItem Value="MouseOver" Text="MouseOver" />
                                    </Items>
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="AutoPostBack">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="cbAutoPostBack" runat="server" AutoPostBack="True" CssClass="DemoCheckBox" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="EnableHotTrack">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="cbEnableHotTrack" runat="server" AutoPostBack="True" Checked="True"
                                    CssClass="DemoCheckBox" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
        </Items>
    </dx:ASPxFormLayout>
</asp:Content>
