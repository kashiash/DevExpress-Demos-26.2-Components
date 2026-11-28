<%@ Page Title="" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Features_WorksheetProtection" Codebehind="WorksheetProtection.aspx.cs" %>
<asp:Content ID="Content2" runat="server" ContentPlaceHolderID="CustomTopHeadHolder">
    <script type="text/javascript">
        function ApplyProtectionSettings() {
            CallbackPanel.PerformCallback();
        }
    </script>
    <style type="text/css">
        .optionsList {
            border-style: none;
        }
    </style>
</asp:Content>
<asp:Content ID="Content" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:ASPxCallbackPanel runat="server" ID="CallbackPanel" ClientInstanceName="CallbackPanel" OnCallback="CallbackPanel_Callback">
        <PanelCollection>
            <dx:PanelContent>
                <dx:ASPxSpreadsheet ID="Spreadsheet" ClientInstanceName="Spreadsheet" Width="100%" Height="700px" runat="server" ActiveTabIndex="0"
                    ShowConfirmOnLosingChanges="false">
                </dx:ASPxSpreadsheet>
            </dx:PanelContent>
        </PanelCollection>
    </dx:ASPxCallbackPanel>
</asp:Content>
<asp:Content ID="ControlOptions" ContentPlaceHolderID="ControlOptionsHolder" runat="server">
    <dx:ASPxFormLayout ID="OptionsFormLayout" runat="server">
        <Items>
            <dx:LayoutGroup Caption="Actions allowed in the protected worksheet:">
                <Items>
                    <dx:LayoutItem Caption="Format cells">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer runat="server">
                                <dx:ASPxCheckBox ID="CheckBoxFormatcells" runat="server" CheckState="Unchecked">
                                    <ClientSideEvents CheckedChanged="ApplyProtectionSettings" />
                                </dx:ASPxCheckBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Format columns">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer runat="server">
                                <dx:ASPxCheckBox ID="CheckBoxFormatColumns" runat="server" CheckState="Unchecked">
                                    <ClientSideEvents CheckedChanged="ApplyProtectionSettings" />
                                </dx:ASPxCheckBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Format rows">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer runat="server">
                                <dx:ASPxCheckBox ID="CheckBoxFormatRows" runat="server" CheckState="Unchecked">
                                    <ClientSideEvents CheckedChanged="ApplyProtectionSettings" />
                                </dx:ASPxCheckBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Insert columns">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer runat="server">
                                <dx:ASPxCheckBox ID="CheckBoxInsertColumns" runat="server" CheckState="Unchecked">
                                    <ClientSideEvents CheckedChanged="ApplyProtectionSettings" />
                                </dx:ASPxCheckBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Insert rows">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer runat="server">
                                <dx:ASPxCheckBox ID="CheckBoxInsertRows" runat="server" CheckState="Unchecked">
                                    <ClientSideEvents CheckedChanged="ApplyProtectionSettings" />
                                </dx:ASPxCheckBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Insert hyperlinks">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer runat="server">
                                <dx:ASPxCheckBox ID="CheckBoxInsertHyperlinks" runat="server" CheckState="Unchecked">
                                    <ClientSideEvents CheckedChanged="ApplyProtectionSettings" />
                                </dx:ASPxCheckBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Delete columns">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer runat="server">
                                <dx:ASPxCheckBox ID="CheckBoxDeleteColumns" runat="server" CheckState="Unchecked">
                                    <ClientSideEvents CheckedChanged="ApplyProtectionSettings" />
                                </dx:ASPxCheckBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Delete rows">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer runat="server">
                                <dx:ASPxCheckBox ID="CheckBoxDeleteRows" runat="server" CheckState="Unchecked">
                                    <ClientSideEvents CheckedChanged="ApplyProtectionSettings" />
                                </dx:ASPxCheckBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Sort">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer runat="server">
                                <dx:ASPxCheckBox ID="CheckBoxSort" runat="server" CheckState="Unchecked">
                                    <ClientSideEvents CheckedChanged="ApplyProtectionSettings" />
                                </dx:ASPxCheckBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Use AutoFilter">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer runat="server">
                                <dx:ASPxCheckBox ID="CheckBoxAutoFilters" runat="server" CheckState="Unchecked">
                                    <ClientSideEvents CheckedChanged="ApplyProtectionSettings" />
                                </dx:ASPxCheckBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Edit objects">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer runat="server">
                                <dx:ASPxCheckBox ID="CheckBoxObjects" runat="server" CheckState="Unchecked">
                                    <ClientSideEvents CheckedChanged="ApplyProtectionSettings" />
                                </dx:ASPxCheckBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
        </Items>
    </dx:ASPxFormLayout>
</asp:Content>
