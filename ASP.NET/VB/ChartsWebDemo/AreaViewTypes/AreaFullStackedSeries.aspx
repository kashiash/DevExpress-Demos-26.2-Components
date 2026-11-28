<%@ Page Language="vb" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.AreaFullStackedSeries" Codebehind="AreaFullStackedSeries.aspx.vb" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:WebChartControl ID="WebChartControl1" runat="server" Height="400px"
        Width="700px" ClientInstanceName="chart"
        OnCustomCallback="WebChartControl1_CustomCallback" CrosshairEnabled="False"
        ToolTipEnabled="False"
        RenderFormat="Svg"
        DataSourceID="chartDataSource" SeriesDataMember="Company">
        <SeriesTemplate  ArgumentDataMember="SaleDate" ValueDataMembersSerializable="Sales" LabelsVisibility="True"
            CrosshairLabelPattern="{S}: {V}">
            <ViewSerializable>
                <dx:FullStackedAreaSeriesView Transparency="45"></dx:FullStackedAreaSeriesView>
            </ViewSerializable>
            <LabelSerializable>
                <dx:FullStackedAreaSeriesLabel TextPattern="{VP:P0}">
                    </dx:FullStackedAreaSeriesLabel>
            </LabelSerializable>
        </SeriesTemplate>
        <Legend Direction="BottomToTop"></Legend>
        <BorderOptions Visibility="False" />
        <Titles>
            <dx:ChartTitle Text="Market Share Over Time" ></dx:ChartTitle>
        </Titles>
        <DiagramSerializable>
            <dx:XYDiagram>
                <AxisX VisibleInPanesSerializable="-1">
                    <WholeRange AutoSideMargins="False" SideMarginsValue="0"></WholeRange>
                </AxisX>
                <AxisY Title-Text="Axis Y" VisibleInPanesSerializable="-1">
                    <Label TextPattern="{V:P0}">
                    </Label>
                    <WholeRange AutoSideMargins="False" SideMarginsValue="0"></WholeRange>
                </AxisY>
            </dx:XYDiagram>
        </DiagramSerializable>
    </dx:WebChartControl>
    <asp:ObjectDataSource ID="chartDataSource" runat="server" TypeName="DevExpress.Web.Demos.DevAV" DataObjectTypeName="DevAVDataItem" SelectMethod="GetBranchesSales"></asp:ObjectDataSource>
</asp:Content>
<asp:Content ID="ControlOptions" ContentPlaceHolderID="ControlOptionsHolder" runat="server">
    <dx:ASPxFormLayout runat="server" ID="OptionsFormLayout">
        <Items>
            <dx:LayoutGroup Caption="Label Settings">
                <Items>
                    <dx:LayoutItem Caption="Show Labels">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="cbShowLabels" runat="server" ClientInstanceName="chbShowLabels">
                                    <ClientSideEvents CheckedChanged="function(s, e) {
                                        chbValueAsPercent.SetEnabled(chbShowLabels.GetChecked());
                                        chart.PerformCallback(&quot;&quot;);
                                    }" />
                                </dx:ASPxCheckBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Value as Percent">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="cbValueAsPercent" runat="server" ClientInstanceName="chbValueAsPercent">
                                    <ClientSideEvents CheckedChanged="function(s, e) { chart.PerformCallback(&quot;&quot;); }" />
                                </dx:ASPxCheckBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
        </Items>
    </dx:ASPxFormLayout>
</asp:Content>