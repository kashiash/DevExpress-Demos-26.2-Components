<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Multiselection" Codebehind="Multiselection.aspx.cs" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="Server">
    <script type="text/javascript">
        var prm = Sys.WebForms.PageRequestManager.getInstance();
        prm.add_initializeRequest(prm_InitializeRequest);
        prm.add_endRequest(prm_EndRequest);
        function prm_InitializeRequest(sender, args) {
            lp.Show();
        }
        function prm_EndRequest(sender, args) {
            lp.Hide();
        }
    </script>
    <dx:ASPxLoadingPanel ID="lp" runat="server" Modal="True" ClientInstanceName="lp"></dx:ASPxLoadingPanel>
    <asp:ScriptManager ID="ScriptManager" runat="server"></asp:ScriptManager>
    <asp:UpdatePanel ID="UpdatePanel1" runat="server">
        <ContentTemplate>
            <dx:WebChartControl ID="WebChartControlPie" EnableCallBacks="False" runat="server" Height="250px" Width="700px" CrosshairEnabled="False" RenderFormat="Svg"
                ClientInstanceName="chartTotal" OnObjectSelected="WebChartControlPie_ObjectSelected" DataSourceID="chartDataSource1"
                SelectionMode="Multiple" SeriesSelectionMode="Point" OnSelectedItemsChanged="WebChartControlPie_SelectedItemsChanged" > 
                <titles>
                    <dx:ChartTitle Text="The DevAV Company Sales Comparison"></dx:ChartTitle>
                </titles>
                <seriesserializable>
                    <dx:Series 
                        LabelsVisibility="False"
                        ArgumentDataMember="Region" 
                        ValueDataMembersSerializable="Sales"
                        ToolTipPointPattern="{A} : {V:c2}M ({VP:P2})"
                        LegendTextPattern = "{A} {VP:P}">
                        <QualitativeSummaryOptions SummaryFunction="SUM([Sales])" />
                        <ViewSerializable>
                            <dx:PieSeriesView></dx:PieSeriesView>
                        </ViewSerializable>
                    </dx:Series>
                </seriesserializable>
                <legend visibility="True"></legend>
                <diagramserializable>
                    <dx:SimpleDiagram></dx:SimpleDiagram>
                </diagramserializable>
                <borderoptions visibility="False" />
            </dx:WebChartControl>
            <dx:WebChartControl ID="WebChartControlBars" runat="server" Height="400px" Width="700px" CssClass="TopLargeMargin" CrosshairEnabled="False"
                DataSourceID="chartDataSource2" SeriesDataMember="Region" OnBoundDataChanged="WebChartControlBars_BoundDataChanged"
                ClientInstanceName="chart" SettingsLoadingPanel-Enabled="false" RenderFormat="Svg">
                <seriestemplate LabelsVisibility="False" ArgumentScaleType="Qualitative" CrosshairLabelPattern="{S} : {V:c2}M"
                    argumentdatamember="Year" valuedatamembersserializable="Sales">
                    <ViewSerializable>
                        <dx:SideBySideBarSeriesView></dx:SideBySideBarSeriesView>
                    </ViewSerializable>
                    <LabelSerializable>
                        <dx:SideBySideBarSeriesLabel TextPattern="{V:N2}">
                        </dx:SideBySideBarSeriesLabel>
                    </LabelSerializable>
                </seriestemplate>
                <legend visibility="False"></legend>
                <diagramserializable>
                    <dx:XYDiagram>
                        <AxisX VisibleInPanesSerializable="-1">
                        </AxisX>
                        <AxisY Title-Text="Millions of Dollars" Title-Visibility="True" VisibleInPanesSerializable="-1">                    
                            <GridLines MinorVisible="True"></GridLines>
                        </AxisY>
                    </dx:XYDiagram>
                </diagramserializable>
                <emptycharttext text="" />
                <borderoptions visibility="False" />
                <SettingsLoadingPanel Enabled="False" />
            </dx:WebChartControl>
        </ContentTemplate>
    </asp:UpdatePanel>
    <asp:ObjectDataSource ID="chartDataSource1" runat="server" TypeName="DevExpress.Web.Demos.DevAV" DataObjectTypeName="DevAVDataItem" SelectMethod="GetSales"></asp:ObjectDataSource>
    <asp:ObjectDataSource ID="chartDataSource2" runat="server" TypeName="DevExpress.Web.Demos.DevAV" DataObjectTypeName="DevAVDataItem" SelectMethod="GetSales"></asp:ObjectDataSource>
</asp:Content>
<asp:Content ID="ControlOptions" ContentPlaceHolderID="ControlOptionsHolder" runat="server">
    <dx:ASPxFormLayout runat="server" ID="OptionsFormLayout">
        <Items>
            <dx:LayoutGroup Caption="Selection Settings">
                <Items>
                     <dx:LayoutItem Caption="Selection Mode">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox ID="cbSelectionMode" runat="server">
                                   <ClientSideEvents SelectedIndexChanged="function(s, e) { chartTotal.PerformCallback(); }" />
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
            <dx:LayoutGroup Caption="Label Settings">
                <Items>
                    <dx:LayoutItem Caption="Show Labels">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="cbShowLabels" runat="server">
                                    <ClientSideEvents CheckedChanged="function(s, e) { chartTotal.PerformCallback(); }" />
                                </dx:ASPxCheckBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
        </Items>
    </dx:ASPxFormLayout>
</asp:Content>
