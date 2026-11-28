<%@ Page Title="" Language="C#" MasterPageFile="~/Shared/DemoLayout.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.Editors_ComboBox" Codebehind="ComboBox.aspx.cs" %>
<asp:Content ID="ContentHolder" ContentPlaceHolderID="Content" runat="server">
    <demo:BootstrapDemoItem runat="server" ID="DefaultComboBox">
        <dx:BootstrapComboBox ID="ComboBoxDefault" runat="server" SelectedIndex="0">
            <%--BeginHide--%>
            <CssClasses Control="ctrl-fixed-width-lg" />
            <%--EndHide--%>
            <Items>
                <dx:BootstrapListEditItem Text="Item1" Value="Item1" />
                <dx:BootstrapListEditItem Text="Item2" Value="Item2" />
                <dx:BootstrapListEditItem Text="Item3" Value="Item3" />
                <dx:BootstrapListEditItem Text="Item4" Value="Item4" />
                <dx:BootstrapListEditItem Text="Item5" Value="Item5" />
            </Items>
        </dx:BootstrapComboBox>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="DropDownStyle">
        <dx:BootstrapComboBox ID="ComboBoxDropDownStyle" runat="server" SelectedIndex="0" DropDownStyle="DropDown">
            <%--BeginHide--%>
            <CssClasses Control="ctrl-fixed-width-lg" />
            <%--EndHide--%>
            <Items>
                <dx:BootstrapListEditItem Text="Item1" Value="Item1" />
                <dx:BootstrapListEditItem Text="Item2" Value="Item2" />
                <dx:BootstrapListEditItem Text="Item3" Value="Item3" />
                <dx:BootstrapListEditItem Text="Item4" Value="Item4" />
                <dx:BootstrapListEditItem Text="Item5" Value="Item5" />
            </Items>
        </dx:BootstrapComboBox>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="Data_Binding">
        <dx:BootstrapComboBox ID="ComboBoxDataBinding" runat="server" DataSourceID="CountriesDataSource"
            TextField="CountryName" ValueField="CountryName" SelectedIndex="0">
            <%--BeginHide--%>
            <CssClasses Control="ctrl-fixed-width-lg" />
            <%--EndHide--%>
        </dx:BootstrapComboBox>
        <ef:EntityDataSource ID="CountriesDataSource" runat="server" ContextTypeName="DevExpress.Web.Demos.WorldCitiesContextSL"
            EntitySetName="Countries" OrderBy="it.CountryName">
        </ef:EntityDataSource>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="IncrementalFiltering">
        <dx:BootstrapComboBox ID="ComboBoxFiltering" runat="server" DataSourceID="CountriesDataSource"
            TextField="CountryName" ValueField="CountryName" IncrementalFilteringMode="StartsWith">
            <%--BeginHide--%>
            <CssClasses Control="ctrl-fixed-width-lg" />
            <%--EndHide--%>
        </dx:BootstrapComboBox>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="CustomFiltering">
        <dx:BootstrapComboBox ID="ComboBoxCustomFiltering" runat="server" OnCustomFiltering="ComboBoxCustomFiltering_CustomFiltering"
            DataSourceID="CustomersDataSource" ValueField="CustomerID" ValueType="System.String" EnableCallbackMode="true">
            <Fields>
                <dx:BootstrapListBoxField FieldName="CompanyName" />
                <dx:BootstrapListBoxField FieldName="Country" />
            </Fields>
            <%--BeginHide--%>
            <CssClasses Control="ctrl-fixed-width-lg" />
            <%--EndHide--%>
        </dx:BootstrapComboBox>
        <script runat="server">
            protected void ComboBoxCustomFiltering_CustomFiltering(object sender, ListEditCustomFilteringEventArgs e) {
                string[] words = e.Filter.Split(new char[] { ' ' }, StringSplitOptions.RemoveEmptyEntries);
                string[] dataFields = new string[] { "CompanyName", "Country" };
                e.FilterExpression = DevExpress.Data.Filtering.GroupOperator.And(words.Select(w => 
                    DevExpress.Data.Filtering.GroupOperator.Or(
                        dataFields.Select(f => 
                            new DevExpress.Data.Filtering.FunctionOperator(DevExpress.Data.Filtering.FunctionOperatorType.Contains, new DevExpress.Data.Filtering.OperandProperty(f), w)
                        )
                    )
                )).ToString();
                e.CustomHighlighting = dataFields.ToDictionary(f => f, f => words);
            }
        </script>
        <ef:EntityDataSource runat="server" ID="CustomersDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContextSL" EntitySetName="Customers">
        </ef:EntityDataSource>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="LoadItemsOnCallbacks">
        <dx:BootstrapComboBox ID="ComboBoxCallbacks" runat="server" DataSourceID="CountriesDataSource"
            TextField="CountryName" ValueField="CountryName" SelectedIndex="0" CallbackPageSize="25" EnableCallbackMode="true">
            <%--BeginHide--%>
            <CssClasses Control="ctrl-fixed-width-lg" />
            <%--EndHide--%>
        </dx:BootstrapComboBox>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="NullText">
        <dx:BootstrapComboBox ID="ComboBoxNullText" runat="server" DataSourceID="CountriesDataSource" NullText="Select Your Country"
            TextField="CountryName" ValueField="CountryName">
            <%--BeginHide--%>
            <CssClasses Control="ctrl-fixed-width-lg" />
            <%--EndHide--%>
            <ClearButton DisplayMode="Always" />
        </dx:BootstrapComboBox>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="DisplayFormat">
        <dx:BootstrapComboBox ID="ComboBoxDisplayFormat" runat="server" SelectedIndex="0" DisplayFormatString="DXperience Enterprise v{0}">
            <%--BeginHide--%>
            <CssClasses Control="ctrl-fixed-width-lg" />
            <%--EndHide--%>
            <Items>
                <dx:BootstrapListEditItem Text="2017.1" Value="2017.1" />
                <dx:BootstrapListEditItem Text="2016.2" Value="2016.2" />
                <dx:BootstrapListEditItem Text="2016.1" Value="2016.1" />
            </Items>
        </dx:BootstrapComboBox>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="CaptionAndHelpText">
        <dx:BootstrapComboBox ID="ComboBoxCaptionAndHelpText" runat="server" Caption="Country" HelpText="Select your country"
            DataSourceID="CountriesDataSource" TextField="CountryName" ValueField="CountryName">
            <%--BeginHide--%>
            <CssClasses Control="ctrl-fixed-width-lg" />
            <%--EndHide--%>
            <ValidationSettings RequiredField-IsRequired="true"></ValidationSettings>
        </dx:BootstrapComboBox>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="Templates">
        <dx:BootstrapComboBox ID="ComboBoxTemplates" runat="server" DataSourceID="EmployeesDataSource" ValueField="EmployeeID" TextFormatString="{0} {1}" DropDownRows="5">
            <%--BeginHide--%>
            <CssClasses Control="item-pointers ctrl-fixed-width-lg" Item="d-flex" />
            <%--EndHide--%>
            <Fields>
                <dx:BootstrapListBoxField FieldName="FirstName" />
                <dx:BootstrapListBoxField FieldName="LastName" />
            </Fields>
            <ButtonTemplate>
                <span class="dxbs-edit-btn btn btn-secondary dropdown-toggle" data-toggle="dropdown-show">Show More</span>
            </ButtonTemplate>
            <ItemTemplate>
                <div class="d-flex mb-3">
                    <dx:BootstrapBinaryImage runat="server" AlternateText="" Value='<%# Eval("Photo") %>' Width="64" Height="68">
                        <CssClasses Control="me-3" />
                    </dx:BootstrapBinaryImage>
                    <div>
                        <h5 class="mt-0"><%# Eval("FirstName") %> <%# Eval("LastName") %></h5>
                        <%# Eval("Title") %>
                    </div>
                </div>
            </ItemTemplate>
        </dx:BootstrapComboBox>
        <%--BeginHide--%>
        <ef:EntityDataSource runat="server" ID="EmployeesDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContextSL" EntitySetName="Employees">
        </ef:EntityDataSource>
        <%--EndHide--%>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="Adaptivity">
        <demo:IFrameViewer runat="server" DemoUrl="~/Editors/ComboBox_Adaptivity.ascx" Orientation="Vertical" />
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="MultiColumn">
        <dx:BootstrapComboBox ID="MultiColumnComboBox" runat="server" DataSourceID="WWICountriesDataSource" EnableMultiColumn="true" ValueField="CountryID">
            <Fields>
                <dx:BootstrapListBoxField FieldName="IsoAlpha3Code">
                    <SettingsMultiColumn Caption="Code" ToolTip="IsoAlpha3Code" Width="50px" />
                </dx:BootstrapListBoxField>
                <dx:BootstrapListBoxField FieldName="CountryName" />
                <dx:BootstrapListBoxField FieldName="Region" />
                <dx:BootstrapListBoxField FieldName="Subregion" />
            </Fields>
            <%--BeginHide--%>
            <CssClasses Control="ctrl-fixed-width-lg" />
            <%--EndHide--%>
        </dx:BootstrapComboBox>
        <%--BeginHide--%>
        <asp:ObjectDataSource ID="WWICountriesDataSource" runat="server" DataObjectTypeName="DevExpress.Web.Demos.Bootstrap.Country"
            SelectMethod="GetCountries" TypeName="DevExpress.Web.Demos.Bootstrap.CountryProvider" />
        <%--EndHide--%>
    </demo:BootstrapDemoItem>
</asp:Content>
