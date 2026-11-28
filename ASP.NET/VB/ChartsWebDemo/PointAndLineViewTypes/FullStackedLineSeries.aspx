<%@ Page Language="vb" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.FullStackedLineSeries" Codebehind="FullStackedLineSeries.aspx.vb" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:WebChartControl ID="WebChartControl1" runat="server" Height="400px" Width="700px"
        ClientInstanceName="chart" OnCustomCallback="WebChartControl1_CustomCallback"
        DataSourceID="chartDataSource" SeriesDataMember="Company" RenderFormat="Svg">
        <SeriesTemplate  ArgumentDataMember="SaleDate" ValueDataMembersSerializable="Sales" LabelsVisibility="False"
            CrosshairLabelPattern="{S}: {V}">
            <ViewSerializable>
                <dx:FullStackedLineSeriesView></dx:FullStackedLineSeriesView>
            </ViewSerializable>
            <LabelSerializable>
                <dx:StackedLineSeriesLabel TextPattern="{VP:P0}">
                    </dx:StackedLineSeriesLabel>
            </LabelSerializable>
        </SeriesTemplate>        
        <DiagramSerializable>
            <dx:XYDiagram>
                <AxisX Title-Text="Country" VisibleInPanesSerializable="-1">
                    <WholeRange/>
                    <Label>
                    </Label>
                </AxisX>
                <AxisY Title-Text="Percent" VisibleInPanesSerializable="-1">
                    <WholeRange Auto="False" MaxValueSerializable="1" MinValueSerializable="0"/>
                    <Label TextPattern="{V:P0}">
                    </Label>
                </AxisY>
            </dx:XYDiagram>
        </DiagramSerializable>
        <BorderOptions Visibility="False"></BorderOptions>
        <Legend Direction="BottomToTop"></Legend>
        <Titles>
            <dx:ChartTitle Text="Market Share Over Time"></dx:ChartTitle>
        </Titles>
    </dx:WebChartControl>
    <asp:ObjectDataSource ID="chartDataSource" runat="server" TypeName="DevExpress.Web.Demos.DevAV" DataObjectTypeName="DevAVDataItem" SelectMethod="GetBranchesSales"></asp:ObjectDataSource>
</asp:Content>
<asp:Content ID="ControlOptions" ContentPlaceHolderID="ControlOptionsHolder" runat="server">
    <dx:ASPxFormLayout runat="server" ID="OptionsFormLayout">
        <Items>
            <dx:LayoutGroup Caption="Series Settings">
                <Items>
                     <dx:LayoutItem Caption="Marker Size">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox ID="cbMarkerSize" runat="server">
                                    <ClientSideEvents SelectedIndexChanged="function(s, e) { chart.PerformCallback(&quot;MarkerSize&quot;); }" />
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                     <dx:LayoutItem Caption="Marker Kind">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox ID="cbMarkerKind" runat="server">
                                    <ClientSideEvents SelectedIndexChanged="function(s, e) { chart.PerformCallback(&quot;MarkerKind&quot;); }" />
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
                                <dx:ASPxCheckBox ID="cbShowLabels" runat="server" ClientInstanceName="chbShowLabels">
                                    <ClientSideEvents CheckedChanged="function(s, e) {
                                        chart.PerformCallback(&quot;ShowLabels&quot;);
                                        chbValueAsPercent.SetEnabled(chbShowLabels.GetChecked()); 
                                    }" />
                                </dx:ASPxCheckBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Value as Percent">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="cbValueAsPercent" runat="server" ClientInstanceName="chbValueAsPercent">
                                    <ClientSideEvents CheckedChanged="function(s, e) { chart.PerformCallback(&quot;ValueAsPercent&quot;); }" />
                                </dx:ASPxCheckBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
        </Items>
    </dx:ASPxFormLayout>
</asp:Content>