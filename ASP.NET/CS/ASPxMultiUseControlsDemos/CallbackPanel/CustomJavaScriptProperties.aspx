<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.CallbackPanel_CustomJavaScriptProperties" Codebehind="CustomJavaScriptProperties.aspx.cs" %>
<asp:Content runat="server" ContentPlaceHolderID="CustomHeadHolder">
    <style>
        .contaiter {
            display: table;
        }
        .custom-footer {
            margin-top: 10px;
        }
        .custom-footer > span {
            margin-right: 15px;
        }
        .custom-footer > div {
            margin-right: 5px;
        }
        .custom-image {
            float: left;
            width: 118px;
            height: 168px;
            margin-right: 10px;
        }
        .custom-description > span {
            color: #333333;
        }
    </style>
    <%--start highlighted block--%>
    <script>
        function ShowPrevPage() {
            PerformCallback('prev');
        }
        function ShowNextPage() {
            PerformCallback('next');
        }
        function PerformCallback(command) {
            CallbackPanel.PerformCallback(CallbackPanel.cpPageIndex + ':' + command);
        }
        function UpdatePager() {
            var pageNumber = CallbackPanel.cpPageIndex + 1;
            var isFirst = (CallbackPanel.cpPageIndex == 0);
            var isLast = (CallbackPanel.cpPageIndex == (CallbackPanel.cpPageCount - 1));
            lbPageInfo.SetText('Page: ' + pageNumber + ' of ' + CallbackPanel.cpPageCount);
            btPrev.SetEnabled(!isFirst);
            btNext.SetEnabled(!isLast);
        }
    </script>
    <%--end highlighted block--%>
</asp:Content>
<asp:Content ID="Content" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:ASPxRoundPanel CssClass="horizontal-center-aligned" ID="rpFilmCollection" runat="server" Width="400px" ShowHeader="False">
        <PanelCollection>
            <dx:PanelContent runat="server">
                <div class="contaiter">
                    <dx:ASPxCallbackPanel runat="server" ID="CallbackPanel" ClientInstanceName="CallbackPanel"
                        Width="100%" OnCallback="CallbackPanel_Callback" OnCustomJSProperties="rpFilmCollection_CustomJSProperties">
                        <PanelCollection>
                            <dx:PanelContent runat="server">
                                <asp:MultiView ID="MultiView" runat="server" ActiveViewIndex="0">
                                    <asp:View ID="View1" runat="server">
                                        <dx:ASPxImage ID="Image1" runat="server" AlternateText="Hercules Unchained" ImageUrl="~/CallbackPanel/Images/Hercules.jpg" CssClass="custom-image" ShowLoadingImage="true" />
                                        <span class="custom-description">
                                            <span><b>Directed by:</b> Pietro Francisci<br />
                                                <b>Year:</b> 1959<br />
                                            </span>
                                            <br />
                                            <span>While negotiating peace between two brothers contesting the throne of Thebes, an amnesiac Hercules is seduced by the evil Queen Omphale.
                                            </span>
                                        </span>
                                    </asp:View>
                                    <asp:View ID="View2" runat="server">
                                        <dx:ASPxImage ID="ASPxImage1" runat="server" AlternateText="Meet John Doe" ImageUrl="~/CallbackPanel/Images/MeetJohnDoe.jpg" CssClass="custom-image" ShowLoadingImage="true" />
                                        <span class="custom-description">
                                            <span><b>Directed by:</b> Pietro Francisci<br />
                                                <b>Year:</b> 1941<br />
                                            </span>
                                            <br />
                                            <span>A man needing money agrees to impersonate a nonexistent person who said he'd be committing suicide as a protest, and a political movement begins.
                                            </span>
                                        </span>
                                    </asp:View>
                                    <asp:View ID="View3" runat="server">
                                        <dx:ASPxImage ID="ASPxImage2" runat="server" AlternateText="Meet John Doe" ImageUrl="~/CallbackPanel/Images/QueenAmazons.jpg" CssClass="custom-image" ShowLoadingImage="true" />
                                        <span class="custom-description">
                                            <span><b>Directed by:</b> Pietro Francisci<br />
                                                <b>Year:</b> 1947<br />
                                            </span>
                                            <br />
                                            <span>A woman's husband has disappeared on an expedition into the jungle. She hires a guide to take her into the jungle to find him. However, they discover that he has been captured by a savage female tribe.
                                            </span>
                                        </span>
                                    </asp:View>
                                </asp:MultiView>
                            </dx:PanelContent>
                        </PanelCollection>
                        <ClientSideEvents Init="function(s, e) { UpdatePager(); }" EndCallback="function(s, e){ UpdatePager(); }"></ClientSideEvents>
                    </dx:ASPxCallbackPanel>
                </div>
                <div class="custom-footer">
                    <dx:ASPxLabel ID="lbPageInfo" runat="server" Text="" ClientInstanceName="lbPageInfo">
                    </dx:ASPxLabel>
                    <dx:ASPxButton ID="btPrev" runat="server" Text="Prev" AutoPostBack="False" ClientInstanceName="btPrev">
                        <ClientSideEvents Click="function(s, e) { ShowPrevPage(); }"></ClientSideEvents>
                    </dx:ASPxButton>
                    <dx:ASPxButton ID="btNext" runat="server" Text="Next" AutoPostBack="False" ClientInstanceName="btNext">
                        <ClientSideEvents Click="function(s, e) { ShowNextPage(); }"></ClientSideEvents>
                    </dx:ASPxButton>
                </div>
            </dx:PanelContent>
        </PanelCollection>
    </dx:ASPxRoundPanel>
</asp:Content>
