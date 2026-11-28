<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.SeriesTemplateBinding" Codebehind="SeriesTemplateBinding.aspx.cs" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:WebChartControl ID="WebChartControl1" runat="server" Height="400px" Width="700px" CrosshairEnabled="False" RenderFormat="Svg"
        DataSourceID="chartDataSource" SeriesDataMember="Year"
        ClientInstanceName="chart" OnCustomCallback="WebChartControl1_CustomCallback" AlternateText="The US Regions Gross State Product chart.">
        <Titles>
            <dx:ChartTitle Text="G7 GDP, billions of US$"></dx:ChartTitle>
            <dx:ChartTitle Dock="Bottom" Alignment="Far" Text="The World Bank: GDP (current US$)" DXFont="Tahoma, 8pt" TextColor="Gray"></dx:ChartTitle>
        </Titles>
        <SeriesTemplate LabelsVisibility="False"
            ArgumentDataMember="Country" ValueDataMembersSerializable="Product"
            CrosshairLabelPattern = "{S} : {V:F3}">
            <ViewSerializable>
                <dx:SideBySideBarSeriesView></dx:SideBySideBarSeriesView>
            </ViewSerializable>
            <LabelSerializable>
                <dx:SideBySideBarSeriesLabel TextPattern="{V:N2}">
                </dx:SideBySideBarSeriesLabel>
            </LabelSerializable>
        </SeriesTemplate>
        <DiagramSerializable>
            <dx:XYDiagram>
                <AxisX VisibleInPanesSerializable="-1">
                    <Label Staggered="True"></Label>                    
                </AxisX>
                <AxisY VisibleInPanesSerializable="-1">                    
                    <GridLines MinorVisible="True"></GridLines>
                </AxisY>
            </dx:XYDiagram>
        </DiagramSerializable>
        <BorderOptions Visibility="False" />
        <CrosshairOptions>
            <CrosshairLabelTextOptions DXFont="Tahoma, 10pt" />
            <GroupHeaderTextOptions DXFont="Tahoma, 10pt, style=Bold"/>
        </CrosshairOptions>
    </dx:WebChartControl>
    <asp:ObjectDataSource ID="chartDataSource" runat="server" TypeName="DevExpress.Web.Demos.GDPofG7" SelectMethod="GetData"></asp:ObjectDataSource>
</asp:Content>
<asp:Content ID="ControlOptions" ContentPlaceHolderID="ControlOptionsHolder" runat="server">
    <dx:ASPxFormLayout runat="server" ID="OptionsFormLayout">
        <Items>
            <dx:LayoutGroup Caption="Data Settings">
                <Items>
                     <dx:LayoutItem Caption="Series Data Member">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                               <dx:ASPxComboBox ID="cbSeriesDataMember" runat="server">
                                    <ClientSideEvents SelectedIndexChanged="function(s, e) { chart.PerformCallback(&quot;SeriesDataMember&quot;); }" />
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
                                    <ClientSideEvents CheckedChanged="function(s, e) { chart.PerformCallback(&quot;ShowLabels&quot;); }" />
                                </dx:ASPxCheckBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
        </Items>
    </dx:ASPxFormLayout>
</asp:Content>
