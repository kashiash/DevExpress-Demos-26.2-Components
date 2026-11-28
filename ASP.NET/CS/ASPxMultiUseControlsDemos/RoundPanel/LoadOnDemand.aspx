<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.RoundPanel_LoadOnDemand" Codebehind="LoadOnDemand.aspx.cs" %>
<asp:Content ID="Css1" ContentPlaceHolderID="CustomHeadHolder" runat="server">
    <style type="text/css">
        .wrapper {
            max-width: 470px;
            width: 100%;
        }
        .photoHolder {
            padding: 6px;
            display: inline-block;
            border: 1px solid #e0e0e0;
            height: 150px;
            width: 150px;
            float: left;
            margin-right: 20px;
        }
        .details {
            vertical-align: top;
            float: left;
        }
        .details > div {
            width: 250px;
        }
        .text {
            padding-top: 15px;
            clear: both;
        }
    </style>
</asp:Content>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="Server">
    <p>Please click the panel header to toggle the panel's expansion state.</p>
    <dx:ASPxRoundPanel ID="ASPxRoundPanel1" ClientInstanceName="roundPanel" runat="server" LoadContentViaCallback="true"
        HeaderText="Contact Information" Collapsed="true" ShowCollapseButton="true" AllowCollapsingByHeaderClick="true" CssClass="wrapper">
        <PanelCollection>
            <dx:PanelContent ID="PanelContent1" runat="server">
                <div class="photoHolder">
                    <img alt="Maria Hernandez" src="../Content/Images/Contacts/Maria_Hernandez.jpg"
                        width="150" height="150" />
                </div>
                <div class="details">
                    <div>
                        <b>Name:</b>
                        <p>
                            Maria Hernandez
                        </p>
                    </div>
                    <div>
                        <b>Email:</b>
                        <p>
                            maria.hernandez@example.com
                        </p>
                    </div>
                    <div>
                        <b>Address:</b>
                        <p>
                            644 North Ranchford, Bangor, USA
                        </p>
                    </div>
                    <div>
                        <b>Phone:</b>
                        <p>
                            1 (207) 555-0032
                        </p>
                    </div>
                </div>
                <div class="text">
                    The content of this round panel control was updated at <b><%= DateTime.Now.ToLongTimeString() %></b>
                </div>
                <div style="text-align: left; padding: 10px 0px;">
                    <dx:ASPxButton ID="refreshButton" VerticalAlign="Middle" ClientInstanceName="refreshButton"
                        runat="server" AutoPostBack="false" Text="Refresh Details">
                        <ClientSideEvents Click="function(s,e){
                                            roundPanel.PerformCallback();
                                        }" />
                    </dx:ASPxButton>
                </div>
            </dx:PanelContent>
        </PanelCollection>
    </dx:ASPxRoundPanel>
</asp:Content>
