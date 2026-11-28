<%@ Page Language="vb" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.BarStackedSeries" Codebehind="BarStackedSeries.aspx.vb" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:WebChartControl ID="WebChartControl1" runat="server" Height="400px"
        Width="700px" ClientInstanceName="chart"
        OnCustomCallback="WebChartControl1_CustomCallback" CrosshairEnabled="False" ToolTipEnabled="False"
        SeriesDataMember="Age" RenderFormat="Svg">
        <SeriesTemplate  ArgumentDataMember="Country" ValueDataMembersSerializable="Population" LabelsVisibility="True"
            CrosshairLabelPattern="Age: {S}<br/>Population: {V:0,,.0}M">
            <ViewSerializable>
                <dx:StackedBarSeriesView></dx:StackedBarSeriesView>
            </ViewSerializable>
            <LabelSerializable>
                <dx:StackedBarSeriesLabel DXFont="Tahoma, 8pt, style=Bold" TextPattern="{V:0,,.0}">
                </dx:StackedBarSeriesLabel>
            </LabelSerializable>
        </SeriesTemplate>
        <Legend Direction="BottomToTop">
        </Legend>
        <BorderOptions Visibility="False" />
        <Titles>
            <dx:ChartTitle Text="Male Age Structure"></dx:ChartTitle>
            <dx:ChartTitle Dock="Bottom" Alignment="Far" Text="From www.cia.gov" DXFont="Tahoma, 8pt" TextColor="Gray"></dx:ChartTitle>
        </Titles>
        <DiagramSerializable>
            <dx:XYDiagram Rotated="True">
                <AxisX VisibleInPanesSerializable="-1">
                </AxisX>
                <AxisY Title-Text="Millions" Title-Visibility="True" VisibleInPanesSerializable="-1">
                    <Label TextPattern="{V:0,,}"/>
                    <GridLines MinorVisible="True"></GridLines>
                </AxisY>
                <defaultpane>
                    <stackedbartotallabel textpattern="Total
{TV:0,,.0}" visible="True">
                    </stackedbartotallabel>
                </defaultpane>
            </dx:XYDiagram>
        </DiagramSerializable>
    </dx:WebChartControl>
</asp:Content>
<asp:Content ID="ControlOptions" ContentPlaceHolderID="ControlOptionsHolder" runat="server">
    <dx:ASPxFormLayout runat="server" ID="OptionsFormLayout">
        <Items>
            <dx:LayoutGroup Caption="Label Settings">
                <Items>
                    <dx:LayoutItem Caption="Show Labels">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="chbShowLabels" runat="server" ClientInstanceName="chbShowLabels" Wrap="False" >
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
                                    <ClientSideEvents   NumberChanged="function(s, e) { chart.PerformCallback(&quot;LabelIndent&quot;); }" />
                                </dx:ASPxSpinEdit>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Label Orientation">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox ID="cbTextOrientation" runat="server" ValueType="System.String" ClientInstanceName="cboxTextOrientation">
                                    <ClientSideEvents  SelectedIndexChanged="function(s, e) { chart.PerformCallback(&quot;TextOrientation&quot;); }" />
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Show Total Labels">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="chbShowTotalLabels" runat="server" CheckState="Checked" ClientInstanceName="chbShowTotalLabels" Wrap="False" Checked="True">
                                    <clientsideevents checkedchanged="function(s, e) { 
                                        chart.PerformCallback(&quot;ShowTotalLabels&quot;); 
                                    }" />
                                </dx:ASPxCheckBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
        </Items>
    </dx:ASPxFormLayout>
</asp:Content>