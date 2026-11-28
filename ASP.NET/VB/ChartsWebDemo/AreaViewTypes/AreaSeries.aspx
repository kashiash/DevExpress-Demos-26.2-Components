<%@ Page Language="vb" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.AreaSeries" Codebehind="AreaSeries.aspx.vb" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:WebChartControl ID="WebChartControl1" runat="server" Height="400px"
        Width="700px" ClientInstanceName="chart"
        RenderFormat="Svg"
        OnCustomCallback="WebChartControl1_CustomCallback" CrosshairEnabled="True"
        ToolTipEnabled="False" SeriesDataMember = "Company" DataSourceID="chartDataSource">
        <CrosshairOptions   GroupHeaderPattern="Year: {A:yyyy}">
            <CommonLabelPositionSerializable>
                <dx:CrosshairFreePosition DockCorner="RightTop" OffsetX="20" OffsetY="60">
                </dx:CrosshairFreePosition>
            </CommonLabelPositionSerializable>
        </CrosshairOptions>
        <Titles>
            <dx:ChartTitle Text="Outside Vendor Costs"></dx:ChartTitle>
        </Titles>
        <SeriesTemplate  ArgumentDataMember="SaleDate" ValueDataMembersSerializable="Cost" LabelsVisibility="False"
            CrosshairLabelPattern="{S}: ${V:0.0}K">
            <ViewSerializable>
                <dx:AreaSeriesView></dx:AreaSeriesView>
            </ViewSerializable>
        </SeriesTemplate>
        <DiagramSerializable>
            <dx:XYDiagram>
                <AxisX VisibleInPanesSerializable="-1">
                    <WholeRange AutoSideMargins="False" SideMarginsValue="0"></WholeRange>
                    <DateTimeScaleOptions MeasureUnit="Year" GridAlignment="Year" />
                </AxisX>
                <AxisY Interlaced="True"
                    Title-Text="Thousands US$" Title-Visibility="True" 
                    VisibleInPanesSerializable="-1">
                    <WholeRange AlwaysShowZeroLevel="False" Auto="False" MaxValueSerializable="390" MinValueSerializable="125"/>
                    <Label TextPattern="{V:G}">
                    </Label>
                    <VisualRange Auto="False" MinValueSerializable="125" MaxValueSerializable="390"></VisualRange>
                    <WholeRange AlwaysShowZeroLevel="False" Auto="False" MinValueSerializable="125" MaxValueSerializable="390"></WholeRange>
                    <NumericScaleOptions GridSpacing="75" AutoGrid="False" />
                </AxisY>
            </dx:XYDiagram>
        </DiagramSerializable>
        <Legend AlignmentHorizontal="Center" AlignmentVertical="BottomOutside" Direction="LeftToRight"></Legend>
        <BorderOptions Visibility="False" />
    </dx:WebChartControl>
    <asp:ObjectDataSource ID="chartDataSource" runat="server" TypeName="DevExpress.Web.Demos.DevAV" DataObjectTypeName="DevAVDataItem" SelectMethod="GetOutsideVendorCosts"></asp:ObjectDataSource>
</asp:Content>
<asp:Content ID="ControlOptions" ContentPlaceHolderID="ControlOptionsHolder" runat="server">
    <dx:ASPxFormLayout runat="server" ID="OptionsFormLayout">
        <Items>
            <dx:LayoutGroup Caption="Series Settings">
                <Items>
                    <dx:LayoutItem Caption="Transparency">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox ID="cbTransparency" runat="server">
                                    <ClientSideEvents SelectedIndexChanged="function(s, e) { chart.PerformCallback(&quot;Transparency&quot;); }" />
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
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
                                <dx:ASPxComboBox ID="cbMarkerKind" runat="server" >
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
                                        cmbLabelAngle.SetEnabled(chbShowLabels.GetChecked());
                                    }" />
                                </dx:ASPxCheckBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Label Angle">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox ID="cbLabelAngle" runat="server" ValueType="System.String" ClientInstanceName="cmbLabelAngle">
                                    <ClientSideEvents SelectedIndexChanged="function(s, e) { chart.PerformCallback(&quot;LabelAngle&quot;); }" />
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
        </Items>
    </dx:ASPxFormLayout>
</asp:Content>