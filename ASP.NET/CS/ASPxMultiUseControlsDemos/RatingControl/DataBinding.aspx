<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.RatingControl_DataBinding" Codebehind="DataBinding.aspx.cs" %>
<asp:Content ID="HeaderStyles" ContentPlaceHolderID="CustomHeadHolder" runat="Server">
    <style>
        .rating-row > div {
            float:right;
        }
        .rating-row > span {
            font-size: 18pt;
        }
        .text-row {
            padding: 5px 5px 0 0;
        }
    </style>
</asp:Content>
<asp:Content ID="Content" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:ASPxRoundPanel ID="ratingPanel" runat="server" Width="100%" ShowHeader="false" CssClass="horizontal-center-aligned">
        <PanelCollection>
            <dx:PanelContent runat="server">
                <dx:ASPxDataView ID="ASPxDataView1" runat="server" Width="100%" SkinID="EmptySkin" 
                    DataSourceID="XmlDataSource1" SettingsTableLayout-ColumnCount="1" AllowPaging="false" ItemSpacing="25">
                    <ItemTemplate>
                        <div class="rating-row">
                            <dx:ASPxLabel ID="lbName" runat="server" Text='<%# Eval("Name") %>' />
                            <dx:ASPxRatingControl ID="rating" runat="server" ReadOnly="true" Value='<%# GetRatingValue(Eval("Value")) %>' />
                        </div>
                        <div class="text-row">
                            <dx:ASPxLabel ID="lbDescription" runat="server" Text='<%# Eval("Description") %>' />
                        </div>
                    </ItemTemplate>
                    <Paddings Padding="5" />
                    <ItemStyle Width="100%" CssClass="NoStyle"/>
                </dx:ASPxDataView>
            </dx:PanelContent>
        </PanelCollection>
    </dx:ASPxRoundPanel>
    <asp:XmlDataSource ID="XmlDataSource1" runat="server" DataFile="~/App_Data/ControlRatings.xml"
        XPath="/Controls/*" />
</asp:Content>
