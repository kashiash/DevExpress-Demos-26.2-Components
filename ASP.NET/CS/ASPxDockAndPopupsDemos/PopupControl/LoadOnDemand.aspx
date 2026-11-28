<%@ Page Language="C#" AutoEventWireup="true" MasterPageFile="~/Site.master" Inherits="DevExpress.Web.Demos.PopupControl_LoadOnDemand" Codebehind="LoadOnDemand.aspx.cs" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="Server">
    <div class="horizontal-center-aligned" style="height:150px; max-width:185px;">
        <dx:ASPxButton ID="ShowButton" runat="server" Text="Show Popup Window" AutoPostBack="False" />
    </div>
    <dx:ASPxPopupControl ID="PopupControl" runat="server" CloseAction="OuterMouseClick" LoadContentViaCallback="OnFirstShow"
                         PopupElementID="ShowButton" PopupVerticalAlign="Below" PopupHorizontalAlign="LeftSides" AllowDragging="True"
                         ShowFooter="True" Width="310px" Height="160px" HeaderText="Updatable content" ClientInstanceName="ClientPopupControl">
        <ContentCollection>
            <dx:PopupControlContentControl ID="PopupControlContentControl" runat="server">
                <div style="vertical-align:middle">
                    The content of this popup control was updated at<br /> <b> <%= DateTime.Now.ToLongTimeString() %></b>
                </div>
            </dx:PopupControlContentControl>
        </ContentCollection>
        <FooterTemplate>
            <div style="display: table; margin-left: auto; padding: 6px;">
                <dx:ASPxButton ID="UpdateButton" runat="server" Text="Update Content" AutoPostBack="False" 
                    ClientSideEvents-Click="function(s, e) { ClientPopupControl.PerformCallback(); }"/>
            </div>
        </FooterTemplate>
    </dx:ASPxPopupControl>
</asp:Content>
