<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.TabControl_ServerSide" Codebehind="ServerSide.aspx.cs" %>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:ASPxPageControl Width="100%" ID="ASPxPageControl1" runat="server" ActiveTabIndex="0"
        AutoPostBack="True" OnActiveTabChanged="ASPxPageControl1_ActiveTabChanged" OnActiveTabChanging="ASPxPageControl1_ActiveTabChanging"
        EnableHierarchyRecreation="True">
        <Paddings Padding="0" />
        <TabPages>
            <dx:TabPage Name="html" Text="HTML">
                <ContentCollection>
                    <dx:ContentControl ID="ContentControl1" runat="server">
                        <pre><code id="HtmlCodeHolder" runat="server"></code></pre>
                    </dx:ContentControl>
                </ContentCollection>
            </dx:TabPage>
            <dx:TabPage Name="css" Text="CSS">
                <ContentCollection>
                    <dx:ContentControl ID="ContentControl2" runat="server">
                        <pre><code id="CssCodeHolder" runat="server"></code></pre>
                    </dx:ContentControl>
                </ContentCollection>
            </dx:TabPage>
        </TabPages>
    </dx:ASPxPageControl>
    <br/>
    <dx:ServerEventMonitor runat="server" ID="EventMonitor" EventNames="ActiveTabChanging ActiveTabChanged" EventLogWidth="540" />
</asp:Content>
<asp:Content ID="ControlOptions" ContentPlaceHolderID="ControlOptionsHolder" runat="server">
    <dx:ASPxFormLayout runat="server" ID="OptionsFormLayout">
        <Items>
            <dx:LayoutGroup Caption="Tab Settings">
                <Items>
                    <dx:LayoutItem Caption="Choose page">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox AutoPostBack="true" ID="ddlTabs" runat="server" Width="90px"
                                    OnSelectedIndexChanged="ddlTabs_SelectedIndexChanged" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Enable">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox AutoPostBack="true" ID="cbEnable" Checked="true" runat="server"
                                    OnCheckedChanged="cbEnable_CheckedChanged" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Visible">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox AutoPostBack="true" ID="cbVisible" Checked="true" runat="server"
                                    OnCheckedChanged="cbVisible_CheckedChanged" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Active">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox AutoPostBack="true" ID="cbActive" Checked="true" runat="server"
                                    OnCheckedChanged="cbActive_CheckedChanged" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
        </Items>
    </dx:ASPxFormLayout>
</asp:Content>
