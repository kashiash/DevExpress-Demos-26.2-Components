<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.ASPxButton_Features" Codebehind="Features.aspx.cs" %>
<asp:Content runat="server" ContentPlaceHolderID="CustomHeadHolder">
    <style type="text/css">
        .maxWidth {
            max-width:450px;
        }
        .editor {
            padding-bottom: 8px;
            padding-right: 1px;
            width: 100%;
        }        
        .container {
            display: table;
            width: 100%;
        }
        @media(min-width:500px) {
            .container > * {
                display: table-cell;
                vertical-align: top;
            }
            .editor {
                vertical-align: middle;
                width: 110px;
                padding-right: 10px;
                padding-bottom: 0;
            }
        }
        .lastEditor {
            padding-right: 0; 
            padding-bottom: 0px;
        }
    </style>
    <%--start highlighted block--%>
    <script type="text/javascript">
        function onCheckedChanged(s, e) {
            if (s.GetChecked()) {
                button.SetEnabled(false);
                s.SetText("Enable Button");
            } else {
                button.SetEnabled(true);
                s.SetText("Disable Button");
            }
        }
    </script>
    <%--end highlighted block--%>
</asp:Content>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="server">
    <div class="horizontal-center-aligned maxWidth">
        <dx:ASPxRoundPanel ID="RadioButtonsGroupBox" runat="server" Width="100%" HeaderText="Radio buttons"
            HorizontalAlign="Center">
            <PanelCollection>
                <dx:PanelContent>
                    <div class="container">
                        <div class="editor">
                            <dx:ASPxButton ID="ASPxButton1" runat="server" AutoPostBack="False" Checked="True"
                                GroupName="G" Text="Option 1" Width="100%">
                            </dx:ASPxButton>
                        </div>
                        <div class="editor">
                            <dx:ASPxButton ID="ASPxButton2" runat="server" AutoPostBack="False" GroupName="G"
                                Text="Option 2" Width="100%">
                            </dx:ASPxButton>
                        </div>
                        <div class="editor lastEditor">
                            <dx:ASPxButton ID="ASPxButton3" runat="server" AutoPostBack="False" GroupName="G"
                                Text="Option 3" Width="100%">
                            </dx:ASPxButton>
                        </div>
                    </div>
                </dx:PanelContent>
            </PanelCollection>
        </dx:ASPxRoundPanel>
    </div>
    <div class="Spacer" style="height: 14px;">
    </div>
    <div class="horizontal-center-aligned maxWidth">
        <dx:ASPxRoundPanel ID="ClientSideGroupBox" runat="server" Width="100%" HeaderText="Client-side functionality" CssClass="horizontal-center-aligned"
            HorizontalAlign="Center">
            <PanelCollection>
                <dx:PanelContent>
                    <div class="container">
                        <div class="editor">
                            <dx:ASPxButton ID="ASPxButton4" runat="server" AutoPostBack="False" GroupName="G1"
                                Wrap="False" Text="Disable Button" Width="100%">
                                <ClientSideEvents CheckedChanged="onCheckedChanged" />
                            </dx:ASPxButton>
                        </div>
                        <div class="editor lastEditor">
                            <dx:ASPxButton ID="ASPxButton5" runat="server" AutoPostBack="False" ClientInstanceName="button"
                                Text="Button" Width="100%">
                            </dx:ASPxButton>
                        </div>
                    </div>
                </dx:PanelContent>
            </PanelCollection>
        </dx:ASPxRoundPanel>
    </div>
</asp:Content>
