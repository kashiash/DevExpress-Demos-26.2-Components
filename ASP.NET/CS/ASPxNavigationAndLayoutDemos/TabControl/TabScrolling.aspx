<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.TabControl_TabScrolling" Codebehind="TabScrolling.aspx.cs" %>
<asp:Content ID="localCss" ContentPlaceHolderID="CustomHeadHolder" runat="server">
    <link type="text/css" href="../Content/ComponentList/Styles.css" rel="Stylesheet" />
    <style type="text/css">
        .dxtcFixed {
            max-width: 800px;
        }
        .dxtcFixed td.dxdvItem {
            width: auto !important;
        }
    </style>
</asp:Content>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:ASPxPageControl ID="ASPxPageControl1" runat="server" Width="100%" Height="350px"
        CssClass="dxtcFixed dxtcAligned horizontal-center-aligned" TabAlign="Justify" ActiveTabIndex="4" EnableTabScrolling="true">
        <TabStyle Paddings-PaddingLeft="50px" Paddings-PaddingRight="50px"/>
        <ContentStyle>
            <Paddings PaddingLeft="20px"/>
        </ContentStyle>
        <TabPages>
            <dx:TabPage Text="Scheduling">
                <ContentCollection>
                    <dx:ContentControl ID="ContentControl1" runat="server">
                        <dx:ComponentView ID="ComponentView1" runat="server" ComponentGroupName="Scheduling" />
                    </dx:ContentControl>
                </ContentCollection>
            </dx:TabPage>
            <dx:TabPage Text="Navigation &amp; Layout">
                <ContentCollection>
                    <dx:ContentControl ID="ContentControl3" runat="server">
                        <dx:ComponentView ID="ComponentsView3" runat="server" ComponentGroupName="Navigation &amp; Layout" />
                    </dx:ContentControl>
                </ContentCollection>
            </dx:TabPage>
            <dx:TabPage Text="Data">
                <ContentCollection>
                    <dx:ContentControl ID="ContentControl4" runat="server">
                        <dx:ComponentView ID="ComponentsView4" runat="server" ComponentGroupName="Data" >
                            
                        </dx:ComponentView>
                    </dx:ContentControl>
                </ContentCollection>
            </dx:TabPage>
            <dx:TabPage Text="Components">
                <ContentCollection>
                    <dx:ContentControl ID="ContentControl5" runat="server">
                        <dx:ComponentView ID="ComponentsView5" runat="server" ComponentGroupName="Components" />
                    </dx:ContentControl>
                </ContentCollection>
            </dx:TabPage>
            <dx:TabPage Text="Common Controls">
                <ContentCollection>
                    <dx:ContentControl ID="ContentControl6" runat="server">
                        <dx:ComponentView ID="ComponentsView6" runat="server" ComponentGroupName="Common Controls" />
                    </dx:ContentControl>
                </ContentCollection>
            </dx:TabPage>
        </TabPages>
    </dx:ASPxPageControl>
</asp:Content>
