<%@ Page Language="C#" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Adaptivity_AdaptiveLayoutWithFormLayoutPage" Codebehind="AdaptiveLayoutWithFormLayoutPage.aspx.cs" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta name="viewport" content="width=device-width, user-scalable=no, maximum-scale=1.0, minimum-scale=1.0" />
    <title>Adaptive Layout with Form Layout - ASP.NET GridView Control</title>
    <style>
        body, form
        {
            padding: 0;
            margin: 0;
            overflow: hidden;
            min-height: 200px;
            min-width: 400px;
        }
        .grid 
        {
            margin: 0 auto;
        }
        .checkBoxStyle span 
        {
            margin-left: 0px !important;
        }
    </style>
    <script type="text/javascript">
        function UpdateGridHeight() {
            sampleGrid.SetHeight(0);
            var containerHeight = ASPxClientUtils.GetDocumentClientHeight();
            if(document.body.scrollHeight > containerHeight)
                containerHeight = document.body.scrollHeight;
            sampleGrid.SetHeight(containerHeight);
        }
        window.addEventListener('resize', function (evt) {
            if(window.ASPxClientUtils && !ASPxClientUtils.androidPlatform)
                return;
            var activeElement = document.activeElement;
            if(activeElement && (activeElement.tagName === "INPUT" || activeElement.tagName === "TEXTAREA") && activeElement.scrollIntoViewIfNeeded)
                window.setTimeout(function() { activeElement.scrollIntoViewIfNeeded(); }, 0);
        });
    </script>
</head>
<body>
    <form id="form1" runat="server">
        <dx:ASPxGridView runat="server" Width="100%" ID="ASPxGridView1" ClientInstanceName="sampleGrid" CssClass="grid"
            AutoGenerateColumns="False" DataSourceID="DemoDataSource1" KeyFieldName="ProductID" EnableRowsCache="false">
            <Settings VerticalScrollBarMode="Visible" VerticalScrollableHeight="500" ShowGroupPanel="true" ShowFooter="true" />
            <SettingsAdaptivity AdaptivityMode="HideDataCellsWindowLimit" HideDataCellsAtWindowInnerWidth="800" AllowOnlyOneAdaptiveDetailExpanded="true">
                <AdaptiveDetailLayoutProperties>
                    <Items>
                        <dx:GridViewLayoutGroup Width="100%" GroupBoxDecoration="None">
                            <GridSettings StretchLastItem="true">
                                <Breakpoints>
                                    <dx:LayoutBreakpoint MaxWidth="600" ColumnCount="4" Name="S" />
                                    <dx:LayoutBreakpoint MaxWidth="800" ColumnCount="4" Name="M" />
                                </Breakpoints>
                            </GridSettings>
                            <Items>
                                <dx:GridViewLayoutGroup Name="commandColumnsGroup" Width="100%" GroupBoxDecoration="None" ColumnCount="2" UseDefaultPaddings="false">
                                    <SpanRules>
                                        <dx:SpanRule ColumnSpan="2" RowSpan="1" BreakpointName="S"></dx:SpanRule>
                                        <dx:SpanRule ColumnSpan="1" RowSpan="1" BreakpointName="M"></dx:SpanRule>
                                    </SpanRules>
                                    <Items>
                                        <dx:EditModeCommandLayoutItem Name="commandColumnEdit" />
                                        <dx:EditModeCommandLayoutItem Name="commandColumnDelete" />
                                    </Items>
                                </dx:GridViewLayoutGroup>
                                <dx:GridViewLayoutGroup Name="dataColumnsGroup" Width="100%" GroupBoxDecoration="None" UseDefaultPaddings="false" AlignItemCaptions="true">
                                    <SpanRules>
                                        <dx:SpanRule ColumnSpan="4" RowSpan="1" BreakpointName="S"></dx:SpanRule>
                                        <dx:SpanRule ColumnSpan="4" RowSpan="1" BreakpointName="M"></dx:SpanRule>
                                    </SpanRules>
                                    <GridSettings StretchLastItem="true">
                                        <Breakpoints>
                                            <dx:LayoutBreakpoint MaxWidth="600" ColumnCount="1" Name="S" />
                                            <dx:LayoutBreakpoint MaxWidth="800" ColumnCount="2" Name="M" />
                                        </Breakpoints>
                                    </GridSettings>
                                    <Items>
                                        <dx:GridViewColumnLayoutItem ColumnName="ProductName">
                                            <SpanRules>
                                                <dx:SpanRule ColumnSpan="1" RowSpan="1" BreakpointName="S"></dx:SpanRule>
                                                <dx:SpanRule ColumnSpan="2" RowSpan="1" BreakpointName="M"></dx:SpanRule>
                                            </SpanRules>
                                        </dx:GridViewColumnLayoutItem>
                                        <dx:GridViewColumnLayoutItem ColumnName="CategoryID">
                                            <SpanRules>
                                                <dx:SpanRule ColumnSpan="1" RowSpan="1" BreakpointName="S"></dx:SpanRule>
                                                <dx:SpanRule ColumnSpan="2" RowSpan="1" BreakpointName="M"></dx:SpanRule>
                                            </SpanRules>
                                        </dx:GridViewColumnLayoutItem>
                                        <dx:GridViewColumnLayoutItem ColumnName="QuantityPerUnit" />
                                        <dx:GridViewColumnLayoutItem ColumnName="UnitPrice" />
                                        <dx:GridViewColumnLayoutItem ColumnName="UnitsInStock" />
                                        <dx:GridViewColumnLayoutItem ColumnName="Discontinued">
                                            <NestedControlCellStyle CssClass="checkBoxStyle" />
                                        </dx:GridViewColumnLayoutItem>
                                    </Items>
                                </dx:GridViewLayoutGroup>
                            </Items>
                        </dx:GridViewLayoutGroup>
                    </Items>
                </AdaptiveDetailLayoutProperties>
            </SettingsAdaptivity>
            <EditFormLayoutProperties>
                <SettingsAdaptivity SwitchToSingleColumnAtWindowInnerWidth="600" AdaptivityMode="SingleColumnWindowLimit" />
            </EditFormLayoutProperties>
            <Columns>
                <dx:GridViewCommandColumn Name="commandColumnEdit" ShowEditButton="true" Width="70" ShowNewButtonInHeader="true" />
                <dx:GridViewDataTextColumn FieldName="ProductName" MinWidth="230" MaxWidth="450" Width="30%">
                </dx:GridViewDataTextColumn>
                <dx:GridViewDataComboBoxColumn FieldName="CategoryID" Caption="Category Name" AdaptivePriority="1" MinWidth="150" MaxWidth="200">
                    <PropertiesComboBox DataSourceID="CategoriesDataSource" ValueType="System.Int32" ValueField="CategoryID" TextField="CategoryName" />
                </dx:GridViewDataComboBoxColumn>
                <dx:GridViewDataTextColumn FieldName="QuantityPerUnit" AdaptivePriority="1" MinWidth="150" MaxWidth="200" Width="20%" />
                <dx:GridViewDataSpinEditColumn FieldName="UnitPrice" MinWidth="100" MaxWidth="150" Width="16%">
                    <PropertiesSpinEdit DisplayFormatString="c" DisplayFormatInEditMode="true" MinValue="0" MaxValue="60000">
                        <ValidationSettings Display="Dynamic" RequiredField-IsRequired="true" />
                    </PropertiesSpinEdit>
                </dx:GridViewDataSpinEditColumn>
                <dx:GridViewDataSpinEditColumn FieldName="UnitsInStock" MinWidth="100" MaxWidth="150" Width="16%">
                    <PropertiesSpinEdit MinValue="0" MaxValue="10000" />
                </dx:GridViewDataSpinEditColumn>
                <dx:GridViewDataCheckColumn FieldName="Discontinued" MinWidth="100" MaxWidth="150" Width="18%" AdaptivePriority="2">
                    <PropertiesCheckEdit AllowGrayed="true" AllowGrayedByClick="false" />
                </dx:GridViewDataCheckColumn>
                <dx:GridViewCommandColumn Name="commandColumnDelete" ShowDeleteButton="true" Width="70" />
            </Columns>
            <TotalSummary>
                <dx:ASPxSummaryItem SummaryType="Count" FieldName="ProductName" />
                <dx:ASPxSummaryItem SummaryType="Min" FieldName="UnitPrice" />
                <dx:ASPxSummaryItem SummaryType="Max" FieldName="UnitPrice" />
            </TotalSummary>
            <SettingsPager PageSize="16" NumericButtonCount="6" />
            <Styles>
                <Cell Wrap="False" />
            </Styles>
        </dx:ASPxGridView>
        <script type="text/javascript">
            // <![CDATA[
            ASPxClientControl.GetControlCollection().ControlsInitialized.AddHandler(function(s, e) {
                UpdateGridHeight();
            });
            ASPxClientControl.GetControlCollection().BrowserWindowResized.AddHandler(function(s, e) {
                UpdateGridHeight();
            });
            ASPxClientControl.GetControlCollection().EndCallback.AddHandler(function(s, e) {
                UpdateGridHeight();
            });
        // ]]> 
        </script>
        <demo:DemoDataSource runat="server" ID="DemoDataSource1" IdentityKey="ProductID" DataSourceID="ProductsDataSource" IsSiteMode="True"></demo:DemoDataSource>
        <ef:EntityDataSource runat="server" ID="ProductsDataSource"
            ContextTypeName="DevExpress.Web.Demos.NorthwindContext"
            EnableDelete="True" EnableInsert="True" EnableUpdate="True"
            EntitySetName="Products">
        </ef:EntityDataSource>
        <ef:EntityDataSource runat="server" ID="CategoriesDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContext" EntitySetName="Categories"></ef:EntityDataSource>
    </form>
</body>
</html>
