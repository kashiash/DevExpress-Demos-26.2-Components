<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.TabControl_EnableCallBacks" Codebehind="EnableCallBacks.aspx.cs" %>
<asp:Content ID="localCss" ContentPlaceHolderID="CustomHeadHolder" runat="server">
    <style type="text/css">
        .dxtcFixed {
            max-width: 600px;
        }
        .dxtcFixed .dxtmImage {
            width: 100%;
            max-width: 600px;
            max-height: 600px;
        }
        .dxtcFixed .dxtcTab {
            min-width: 120px;
        }
    </style>
</asp:Content>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:ASPxPageControl ID="ASPxPageControl1" runat="server" ActiveTabIndex="0" SaveStateToCookies="True" EnableTabScrolling="true"
        TabAlign="Center" TabPosition="Bottom" EnableCallBacks="True" ActivateTabPageAction="MouseOver" Width="100%"
        CssClass="dxtcFixed dxtcAligned horizontal-center-aligned" EnableHierarchyRecreation="True">
        <TabPages>
            <dx:TabPage Text="Original">
                <ContentCollection>
                    <dx:ContentControl runat="server">
                        <div id="Div1" runat="server" style="width: 100%; height: 100%; border: solid 1px #333333;">
                            <dx:ASPxImage ID="Image1" runat="server" CssClass="dxtmImage" ImageUrl="Images/11561_original.jpg" AlternateText="Original photo" />
                        </div>
                    </dx:ContentControl>
                </ContentCollection>
            </dx:TabPage>
            <dx:TabPage Text="Cross-Process">
                <ContentCollection>
                    <dx:ContentControl runat="server">
                        <div id="Div2" runat="server" style="width: 100%; height: 100%; border: solid 1px #333333;">
                            <dx:ASPxImage ID="Image2" runat="server" CssClass="dxtmImage" ImageUrl="Images/11561_C41_E6.jpg" AlternateText="Cross-Process photo (C41-E6)" />
                        </div>
                    </dx:ContentControl>
                </ContentCollection>
            </dx:TabPage>
            <dx:TabPage Text="Sepia">
                <ContentCollection>
                    <dx:ContentControl runat="server">
                        <div id="Div3" runat="server" style="width: 100%; height: 100%; border: solid 1px #333333;">
                            <dx:ASPxImage ID="Image3" runat="server" CssClass="dxtmImage" ImageUrl="Images/11561bw.jpg" AlternateText="Sepia photo" />
                        </div>
                    </dx:ContentControl>
                </ContentCollection>
            </dx:TabPage>
        </TabPages>
        <TabStyle CssClass="dxtcTab">
        </TabStyle>
    </dx:ASPxPageControl>
</asp:Content>
