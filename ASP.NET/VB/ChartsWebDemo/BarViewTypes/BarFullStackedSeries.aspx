<%@ Page Language="vb" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.BarFullStackedSeries" Codebehind="BarFullStackedSeries.aspx.vb" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:WebChartControl ID="WebChartControl1" runat="server" Height="400px"
        Width="700px" ClientInstanceName="chart"
        OnCustomCallback="WebChartControl1_CustomCallback" CrosshairEnabled="False" ToolTipEnabled="False"
        SeriesDataMember="ProductCategory" DataSourceID="chartDataSource" RenderFormat="Svg">
        <SeriesTemplate  ArgumentDataMember="Region" ValueDataMembersSerializable="Sales" LabelsVisibility="True"
            CrosshairLabelPattern="{S}: {V:0.0}">
            <ViewSerializable>
                <dx:FullStackedBarSeriesView></dx:FullStackedBarSeriesView>
            </ViewSerializable>
            <LabelSerializable>
                <dx:FullStackedBarSeriesLabel DXFont="Tahoma, 8pt, style=Bold" TextPattern="{VP:P0}">
                </dx:FullStackedBarSeriesLabel>
            </LabelSerializable>
        </SeriesTemplate>
        <Legend Direction="BottomToTop">
        </Legend>
        <BorderOptions Visibility="False" />
        <Titles>
            <dx:ChartTitle Text="DevAV Sales Mix by Region" DXFont="Tahoma, 14pt"></dx:ChartTitle>
        </Titles>
        <DiagramSerializable>
            <dx:XYDiagram>
                <AxisX VisibleInPanesSerializable="-1"></AxisX>
                <AxisY Title-Text="Percents" VisibleInPanesSerializable="-1">
                    <VisualRange AutoSideMargins="False" SideMarginsValue="0"></VisualRange>
                    <WholeRange Auto="False" MinValueSerializable="0" MaxValueSerializable="1" AutoSideMargins="False" SideMarginsValue="0" ></WholeRange>
                    <Label TextPattern="{V:P2}"/>
                </AxisY>
                <defaultpane>
                    <stackedbartotallabel textpattern="Total
{TV}K">
                    </stackedbartotallabel>
                </defaultpane>
            </dx:XYDiagram>
        </DiagramSerializable>
    </dx:WebChartControl>
    <asp:ObjectDataSource ID="chartDataSource" runat="server" TypeName="DevExpress.Web.Demos.DevAV" DataObjectTypeName="DevAVDataItem" SelectMethod="GetSalesMixByRegion"></asp:ObjectDataSource>
</asp:Content>
<asp:Content ID="ControlOptions" ContentPlaceHolderID="ControlOptionsHolder" runat="server">
    <dx:ASPxFormLayout runat="server" ID="OptionsFormLayout">
        <Items>
            <dx:LayoutGroup Caption="Label Settings">
                <Items>
                    <dx:LayoutItem Caption="Show Labels">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="chbShowLabels" runat="server" ClientInstanceName="chbShowLabels">
                                    <ClientSideEvents CheckedChanged="function(s, e) {
                                        cboxLabelPosition.SetEnabled(chbShowLabels.GetChecked());
                                        cboxTextOrientation.SetEnabled(chbShowLabels.GetChecked());
                                        chbValueAsPercent.SetEnabled(chbShowLabels.GetChecked());
                                        if (cboxLabelPosition.GetValue() == &quot;Top Inside&quot; || cboxLabelPosition.GetValue() == &quot;Bottom Inside&quot;)
                                            spinLabelIndent.SetEnabled(chbShowLabels.GetChecked());
                                        chart.PerformCallback(&quot;ShowLabels&quot;); 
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
                    <dx:LayoutItem Caption="Label Position">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox ID="cbLabelPosition" runat="server" ValueType="System.String" ClientInstanceName="cboxLabelPosition">
                                    <ClientSideEvents SelectedIndexChanged="function(s, e) {
                                        if (cboxLabelPosition.GetValue() == &quot;Center&quot;)
                                            spinLabelIndent.SetEnabled(false);
                                        else
                                            spinLabelIndent.SetEnabled(true);
                                        chart.PerformCallback(&quot;LabelPosition&quot;); 
                                    }" />
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Label Indent">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxSpinEdit ID="spnLabelIndent" runat="server" Number="0" ClientInstanceName="spinLabelIndent" MaxValue="10000" NumberType="Integer">
                                    <ClientSideEvents NumberChanged="function(s, e) { chart.PerformCallback(&quot;LabelIndent&quot;); }" />
                                </dx:ASPxSpinEdit>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Label Orientation">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox ID="cbTextOrientation" runat="server" ValueType="System.String" ClientInstanceName="cboxTextOrientation">
                                    <ClientSideEvents SelectedIndexChanged="function(s, e) { chart.PerformCallback(&quot;TextOrientation&quot;); }" />
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Show Total Labels">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="chbShowTotalLabels" runat="server" ClientInstanceName="chbShowTotalLabels">
                                    <ClientSideEvents CheckedChanged="function(s, e) { chart.PerformCallback(&quot;ShowTotalLabels&quot;); }" />
                                </dx:ASPxCheckBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
        </Items>
    </dx:ASPxFormLayout>
</asp:Content>