<%@ Page Language="vb" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.BarSeries" Codebehind="BarSeries.aspx.vb" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:WebChartControl ID="WebChartControl1" runat="server" Height="400px"
        Width="700px" ClientInstanceName="chart"
        OnCustomCallback="WebChartControl1_CustomCallback" CrosshairEnabled="False"
        EnableClientSideAPI="True" ToolTipEnabled="False"
        SeriesDataMember = "Year" DataSourceID="chartDataSource" RenderFormat="Svg">
        <SeriesTemplate  ArgumentDataMember="Region" ValueDataMembersSerializable="Sales" LabelsVisibility="True"
            CrosshairLabelPattern="Year: {S}<br/>GSP:   ${V}M">
            <LabelSerializable>
                <dx:SideBySideBarSeriesLabel TextPattern="${V:F2}">
                </dx:SideBySideBarSeriesLabel>
            </LabelSerializable>
        </SeriesTemplate>
        <BorderOptions Visibility="False" />
        <Titles>
            <dx:ChartTitle Text="DevAV Sales by Regions"></dx:ChartTitle>
        </Titles>
        <Legend AlignmentHorizontal="Right" MarkerMode="CheckBox"/>
        <DiagramSerializable>
            <dx:XYDiagram>
                <AxisX VisibleInPanesSerializable="-1">
                </AxisX>
                <AxisY Title-Text="Millions of Dollars" Title-Visibility="True" VisibleInPanesSerializable="-1" Interlaced="True">
                    <NumericScaleOptions AutoGrid="False" GridSpacing="1"/>
                </AxisY>
            </dx:XYDiagram>
        </DiagramSerializable>
    </dx:WebChartControl>
    <asp:ObjectDataSource ID="chartDataSource" runat="server" TypeName="DevExpress.Web.Demos.DevAV" DataObjectTypeName="DevAVDataItem" SelectMethod="GetSales"></asp:ObjectDataSource>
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
                                        if (cboxLabelPosition.GetValue() == &quot;Top Inside&quot; || cboxLabelPosition.GetValue() == &quot;Bottom Inside&quot;){
                                            spinLabelIndent.SetEnabled(chbShowLabels.GetChecked());
                                        }
                                        chart.PerformCallback(&quot;ShowLabels&quot;);
                                    }" />
                                </dx:ASPxCheckBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Label Position">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox ID="cbLabelPosition" runat="server" ClientInstanceName="cboxLabelPosition" ValueType="System.String">
                                    <ClientSideEvents  SelectedIndexChanged="function(s, e) {
                                        if (cboxLabelPosition.GetValue() == &quot;Top&quot; || cboxLabelPosition.GetValue() == &quot;Center&quot;)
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
                                    <ClientSideEvents   NumberChanged="function(s, e) { chart.PerformCallback(&quot;LabelIndent&quot;); }" />
                                </dx:ASPxSpinEdit>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Orientation">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox ID="cbTextOrientation" runat="server" ValueType="System.String" ClientInstanceName="cboxTextOrientation">
                                    <ClientSideEvents  SelectedIndexChanged="function(s, e) { chart.PerformCallback(&quot;TextOrientation&quot;); }" />
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
        </Items>
    </dx:ASPxFormLayout>
</asp:Content>