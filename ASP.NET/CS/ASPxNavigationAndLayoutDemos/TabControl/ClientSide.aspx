<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.TabControl_ClientSide" Codebehind="ClientSide.aspx.cs" %>
<asp:Content ID="localCss" ContentPlaceHolderID="CustomHeadHolder" runat="server">
    <style type="text/css">
        .dxtcFixed {
            max-width: 800px;
            min-width: 300px;
        }
    </style>
</asp:Content>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="Server">
    <div style="height: 140px;">
        <dx:ASPxPageControl Width="100%" ID="ASPxPageControl1" runat="server" ActiveTabIndex="0"
            EnableViewState="False" EnableHierarchyRecreation="True" CssClass="dxtcFixed">
            <ClientSideEvents ActiveTabChanged="function(s, e) { DXEventMonitor.Trace(s, e, 'ActiveTabChanged') }"
                ActiveTabChanging="function(s, e) { DXEventMonitor.Trace(s, e, 'ActiveTabChanging') }"
                Init="function(s, e) { DXEventMonitor.Trace(s, e, 'Init') }" TabClick="function(s, e) { DXEventMonitor.Trace(s, e, 'TabClick') }" />
            <TabPages>
                <dx:TabPage Name="C#" Text="C#">
                    <ContentCollection>
                        <dx:ContentControl runat="server">
                            <pre><code>
protected override void OnLoad(EventArgs e) {
    base.OnLoad(e);
    StyleOptimizer.Instance.RegisterChildControls(Page);
}
                            </code></pre>
                        </dx:ContentControl>
                    </ContentCollection>
                </dx:TabPage>
                <dx:TabPage Name="VB" Text="VB">
                    <ContentCollection>
                        <dx:ContentControl runat="server">
                            <pre><code>
Protected Overrides Sub OnLoad(ByVal e As EventArgs)
    MyBase.OnLoad(e)
    StyleOptimizer.Instance.RegisterChildControls(Page)
End Sub
                            </code></pre>
                        </dx:ContentControl>
                    </ContentCollection>
                </dx:TabPage>
            </TabPages>
        </dx:ASPxPageControl>
    </div>
    <dx:EventMonitor runat="server" ID="EventMonitor" EventNames="Init ActiveTabChanging ActiveTabChanged TabClick" EventLogWidth="540"  />
</asp:Content>
