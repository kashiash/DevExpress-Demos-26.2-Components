Imports System
Imports System.Collections
Imports System.Collections.Concurrent
Imports System.Collections.Generic
Imports System.Data.Entity
Imports System.Data.Entity.Infrastructure
Imports System.Linq
Imports System.Linq.Expressions
Imports System.Threading.Tasks
Imports System.Web
Imports DevExpress.Data.Utils

Namespace DataContext

    Public Class DataGenerator

        Public MustInherit Class SeedDataTaskWrapper
            Public MustOverride Function GetTask() As Task
        End Class

        Private Class SeedDataTaskWrapper(Of T As Class)
            Inherits SeedDataTaskWrapper

            Private Const BatchSize As Integer = 500
            Private lazyData As Lazy(Of Task(Of List(Of T)))

            Public ReadOnly Overloads Property Data() As Task(Of List(Of T))
                Get
                    Return lazyData.Value
                End Get
            End Property
            Public Overrides Function GetTask() As Task
                Return Data
            End Function

            Public Sub New(ByVal generator As DataGenerator, ByVal getTable As Func(Of SalesContext, DbSet(Of T)), ByVal getSeedFunc As Func(Of Task(Of List(Of T))))

                Dim data_Renamed As List(Of T) = Nothing
                lazyData = New Lazy(Of Task(Of List(Of T)))(Async Function()
                    If data_Renamed Is Nothing Then
                        data_Renamed = Await getSeedFunc()
                        generator.AddTotalRows(data_Renamed.Count)
                        Using context = New SalesContext()
                            Dim table = getTable(context)
                            context.Configuration.AutoDetectChangesEnabled = False
                            context.Configuration.ValidateOnSaveEnabled = False
                            context.Configuration.ProxyCreationEnabled = False
                            Dim batch = New List(Of T)()
                            Dim copyData = data_Renamed.ToList()
                            batch = copyData.Take(BatchSize).ToList()
                            Do While batch .Any()
                                table.AddRange(batch)
                                Await context.SaveChangesAsync()
                                generator.AddInsertedRows(batch.Count)
                                copyData = copyData.Skip(batch.Count).ToList()
                                batch = copyData.Take(BatchSize).ToList()
                            Loop
                        End Using
                    End If
                    Return data_Renamed
                End Function)
            End Sub
        End Class

        Private privateTableToGeneratorMappings As ConcurrentDictionary(Of Type, SeedDataTaskWrapper)
        Protected Property TableToGeneratorMappings() As ConcurrentDictionary(Of Type, SeedDataTaskWrapper)
            Get
                Return privateTableToGeneratorMappings
            End Get
            Private Set(ByVal value As ConcurrentDictionary(Of Type, SeedDataTaskWrapper))
                privateTableToGeneratorMappings = value
            End Set
        End Property
        Private privateUpdateProgress As Action(Of Integer)
        Protected Property UpdateProgress() As Action(Of Integer)
            Get
                Return privateUpdateProgress
            End Get
            Private Set(ByVal value As Action(Of Integer))
                privateUpdateProgress = value
            End Set
        End Property
        Private privateTotalRows As Integer
        Protected Property TotalRows() As Integer
            Get
                Return privateTotalRows
            End Get
            Private Set(ByVal value As Integer)
                privateTotalRows = value
            End Set
        End Property
        Private privateInsertedRows As Integer
        Protected Property InsertedRows() As Integer
            Get
                Return privateInsertedRows
            End Get
            Private Set(ByVal value As Integer)
                privateInsertedRows = value
            End Set
        End Property

        Public Sub New(ByVal update As Action(Of Integer))
            TableToGeneratorMappings = New ConcurrentDictionary(Of Type, SeedDataTaskWrapper)()
            UpdateProgress = update
        End Sub
        Public Sub AddInsertedRows(ByVal count As Integer)
            InsertedRows += count
            UpdateProgressValue()
        End Sub
        Public Sub AddTotalRows(ByVal count As Integer)
            TotalRows += count
            UpdateProgressValue()
        End Sub
        Protected Sub UpdateProgressValue()
            Dim safeTotal As Integer = Math.Max(1, TotalRows)
            Dim safeInserted As Integer = Math.Min(safeTotal, InsertedRows)
            Dim progressValue As Double = safeInserted / CDbl(safeTotal)
            UpdateProgress()(CInt(Math.Max(0, Math.Min(100, progressValue * 100))))
        End Sub
        Public Function MapTableToSeedMethod(Of T As Class)(ByVal table As Func(Of SalesContext, DbSet(Of T)), ByVal seed As Func(Of DataGenerator, Task(Of List(Of T)))) As DataGenerator
            TableToGeneratorMappings.TryAdd(GetType(T), New SeedDataTaskWrapper(Of T)(Me, table, Function() seed(Me)))
            Return Me
        End Function
        Public Sub Generate()
            Task.WaitAll(TableToGeneratorMappings.Select(Function(x) x.Value.GetTask()).ToArray())
        End Sub
        Protected Async Function EnsureRelatedEntities(Of T As Class)() As Task(Of List(Of T))
            Dim d As SeedDataTaskWrapper = Nothing
            TableToGeneratorMappings.TryGetValue(GetType(T), d)
            Return await(CType(d, SeedDataTaskWrapper(Of T))).Data
        End Function
        Public Async Function CreateSales() As Task(Of List(Of Sale))
            Dim products = Await EnsureRelatedEntities(Of Product)()
            Dim regionCityCount() As Integer = { 15, 9, 10, 10, 7, 10 }
            Dim companiesCount As Integer = 22

            Dim today = Date.Today
            Dim startDate = New Date(today.AddYears(-2).Year, 1, 1, 8, 0, 0)
            Dim endDate = New Date(today.Year, 12, 31, 17, 0, 0)
            Dim curDate = startDate
            Dim result As New List(Of Sale)()
            Dim rnd = DevExpress.Data.Utils.NonCryptographicRandom.Default

            Dim sectorsWeights = New Integer() { 5, 3, 3, 2, 1, 1 }
            Dim productsWeights = New Integer() { 12, 20, 17, 23, 15, 13 }
            Dim regionsWeights = New Integer() { 12, 2, 7, 4, 5, 1 }
            Dim channelsWeights = New Integer() { 5, 2, 2, 3, 4 }
            Dim citiesWeights = New Integer() { 10, 9, 8, 7, 6, 5, 4, 3, 2, 1, 6, 9, 8, 7, 6 }
            Dim companiesWeights = New Integer() { 5, 3, 2, 4, 5, 3, 2, 4, 5, 3, 2, 4, 5, 3, 2, 4, 5, 3, 2, 4, 5, 3 }

            Dim minSalesCurveParams1 = InitSaleCurveFunction(2, 4, 5, 0.7)
            Dim maxSalesCurveParams1 = InitSaleCurveFunction(6, 8, 11, 0.7)

            Dim minSalesCurveParams2 = InitSaleCurveFunction(3, 6, 7, 0.7)
            Dim maxSalesCurveParams2 = InitSaleCurveFunction(6, 9, 12, 0.7)

            Dim minSalesCurveParams3 = InitSaleCurveFunction(2, 5, 6, 0.8)
            Dim maxSalesCurveParams3 = InitSaleCurveFunction(5, 9, 13, 0.8)

            Do While curDate <= endDate
                If curDate.Hour < 8 OrElse curDate.Hour > 17 OrElse (curDate.Hour = 17 AndAlso curDate.Minute <> 0) Then
                    curDate = curDate.AddMinutes(15)
                    Continue Do
                End If
                Dim minSalesCurveParams = If(curDate.Day < 10, minSalesCurveParams1, (If(curDate.Day < 20, minSalesCurveParams2, minSalesCurveParams3)))
                Dim maxSalesCurveParams = If(curDate.Day < 10, maxSalesCurveParams1, (If(curDate.Day < 20, maxSalesCurveParams2, maxSalesCurveParams3)))
                Dim minSalesCount = CalculateSalesCount(minSalesCurveParams, curDate)
                Dim maxSalesCount = CalculateSalesCount(maxSalesCurveParams, curDate)

                Dim salesCount = rnd.Next(minSalesCount, maxSalesCount)
                For i = 0 To salesCount - 1
                    Dim prodId = GetRankRandom(rnd, getWeightsFromMonth(curDate.Month Mod 3, 6))
                    Dim regionId As Integer = GetRankRandom(rnd, regionsWeights)
                    Dim cityId As Integer = GetRankRandom(rnd, citiesWeights.Take(regionCityCount(regionId)).ToArray())
                    Dim companyIdentifier As Integer = GetRankRandom(rnd, companiesWeights.Take(companiesCount).ToArray()) + 1
                    Dim channelId As Integer = GetRankRandom(rnd, getWeightsFromMonth(curDate.Month, 5))
                    Dim sectorId As Integer = GetRankRandom(rnd, getWeightsFromMonth(curDate.Month + 2, 6))
                    Dim sale As Sale = New Sale With {.SaleDate = curDate, .RegionId = regionId + 1, .ChannelId = channelId + 1, .SectorId = sectorId + 1, .Units = rnd.Next(1, 5), .Discount = rnd.Next(5, 75) * 10, .ProductId = prodId + 1, .CustomerId = companyIdentifier}
                    sale.TotalCost = sale.Units * products(prodId).ListPrice - sale.Discount

                    result.Add(sale)
                Next i
                curDate = curDate.AddMinutes(15)
            Loop
            Return Await Task.FromResult(result)
        End Function
        Public Function CalculateSalesCount(ByVal parameters As IList(Of Double), ByVal x As Date) As Integer
            Dim xx = CDbl(x.Hour * 60 + x.Minute - 480) / 540.0
            Return CInt((Math.Round(parameters(0) * Math.Pow(xx, 6) + parameters(1) * Math.Pow(xx, 4) + parameters(2) * Math.Pow(xx, 2) + parameters(3))))
        End Function

        Public Function InitSaleCurveFunction(ByVal a As Integer, ByVal b As Integer, ByVal c As Integer, ByVal p As Double) As Double()
            Dim t As Double
            Dim r1 = New Integer() { 1, 1, 1, b - a }

            t = p * p
            Dim s As Double = t
            Dim r2 = New Double() { t, t * s, t * s * s, c - a }
            t = p
            Dim r3 = New Double() { 2 * t, 4 * (t * s), 6 * (t * s * s), 0 }

            t = r2(0) / r1(0)
            r2 = New Double() { 0, r2(1) - t * r1(1), r2(2) - t * r1(2), r2(3) - t * r1(3) }
            t = r3(0) / r1(0)
            r3 = New Double() { 0, r3(1) - t * r1(1), r3(2) - t * r1(2), r3(3) - t * r1(3) }
            t = r3(1) / r2(1)
            r3 = New Double() { 0, 0, r3(2) - t * r2(2), r3(3) - t * r2(2) }

            Dim res = New Double(3) { r3(3) / r3(2), 0, 0, 0 }
            res(1) = (r2(3) - r2(2) * res(0)) / r2(1)
            res(2) = (r1(3) - r1(2) * res(0) - r1(1) * res(1)) / r1(0)
            res(3) = a

            Return res
        End Function

        Public Function GetRankRandom(ByVal rnd As NonCryptographicRandom, ByVal weights() As Integer) As Integer
            Dim coords = New Integer(weights.Length - 1){}
            Dim summ = 0
            For i = 0 To weights.Length - 1
                summ += weights(i)
                coords(i) = summ
            Next i

            Dim [next] = rnd.Next(summ)

            For i = 0 To coords.Length - 1
                If [next] < coords(i) Then
                    Return i
                End If
            Next i
            Throw New InvalidOperationException()
        End Function

        Private Function getWeightsFromMonth(ByVal monthOfYear As Integer, ByVal weightsNumber As Integer) As Integer()
            Dim weights(weightsNumber - 1) As Integer
            For i As Integer = 0 To weightsNumber - 1
                weights(i) = CInt((Math.Pow(((Math.Sin(monthOfYear \ 2 - i / 3.14)) * 7), 2))) + 1
            Next i
            Return weights
        End Function


        Public Async Function CreateProducts() As Task(Of List(Of Product))
            Await EnsureRelatedEntities(Of Plant)()
            Await EnsureRelatedEntities(Of Contact)()
            Dim result = New List(Of Product)()
            result.Add(New Product() With {.Id = 1, .Name = "Eco Max", .Description = "Low pollution industrial air cleaner", .BaseCost = 2400, .ListPrice = 2500, .UnitsInInventory = 289, .PlantId = 1, .ProjectManagerId = 1, .SupportManagerId = 2, .UnitsInManufacturing = 11})
            result.Add(New Product() With {.Id = 2, .Name = "Eco Supreme", .Description = "High-output air cleaner powered by solar", .BaseCost = 1850, .ListPrice = 2000, .UnitsInInventory = -14, .PlantId = 2, .ProjectManagerId = 3, .SupportManagerId = 4, .UnitsInManufacturing = 54})
            result.Add(New Product() With {.Id = 3, .Name = "EnviroCare", .Description = "Consumer air filtration and vent system", .BaseCost = 1600, .ListPrice = 1750, .UnitsInInventory = 50, .PlantId = 3, .ProjectManagerId = 5, .SupportManagerId = 6, .UnitsInManufacturing = 40})
            result.Add(New Product() With {.Id = 4, .Name = "EnviroCare Max", .Description = "Industrial environmental control system", .BaseCost = 2700, .ListPrice = 2800, .UnitsInInventory = 150, .PlantId = 4, .ProjectManagerId = 7, .SupportManagerId = 8, .UnitsInManufacturing = 13})
            result.Add(New Product() With {.Id = 5, .Name = "SolarOne", .Description = "Environmentally friendly power generation", .BaseCost = 1350, .ListPrice = 1500, .UnitsInInventory = 100, .PlantId = 5, .ProjectManagerId = 9, .SupportManagerId = 10, .UnitsInManufacturing = 14})
            result.Add(New Product() With {.Id = 6, .Name = "SolarMax", .Description = "Consumer targeted solar power cell", .BaseCost = 1150, .ListPrice = 2250, .UnitsInInventory = 67, .PlantId = 6, .ProjectManagerId = 11, .SupportManagerId = 12, .UnitsInManufacturing = 6})
            Return Await Task.FromResult(result)

        End Function

        Public Async Function CreatePlants() As Task(Of List(Of Plant))
            Await EnsureRelatedEntities(Of City)()
            Dim result As New List(Of Plant)()
            result.Add(New Plant() With {.Id = 1, .CityId = 63, .Name = "Harrisburg", .Zip = "00098", .Address = "188 Market Street"})
            result.Add(New Plant() With {.Id = 2, .CityId = 64, .Name = "Las Vegas", .Zip = "89120", .Address = "1445 Las Vegas Blvd"})
            result.Add(New Plant() With {.Id = 3, .CityId = 2, .Name = "Los Angeles", .Zip = "90020", .Address = "8247 Sunset Blvd"})
            result.Add(New Plant() With {.Id = 4, .CityId = 65, .Name = "San Francisco", .Zip = "90311", .Address = "4242 Hill Street"})
            result.Add(New Plant() With {.Id = 5, .CityId = 1, .Name = "New York", .Zip = "00092", .Address = "628 Broadway"})
            result.Add(New Plant() With {.Id = 6, .CityId = 62, .Name = "Atlanta", .Zip = "20092", .Address = "289 Olympic Road"})
            Return Await Task.FromResult(result)
        End Function

        Public Async Function CreateCustomers() As Task(Of List(Of Customer))
            Await EnsureRelatedEntities(Of City)()
            Dim result As New List(Of Customer)()
            result.Add(New Customer With {.FullName = "Johnson & Assoc", .Address = "2379 Broadway", .CityId = 1, .Zip = "10024", .Fax = "(718) 917-6839", .Phone = "(718) 917-6839"})
            result.Add(New Customer With {.FullName = "McCord Builders", .Address = "10756 Ashton Ave", .CityId = 2, .Zip = "90024", .Fax = "(410) 418-9108", .Phone = "(410) 418-9108"})
            result.Add(New Customer With {.FullName = "Building Management Inc", .Address = "107 S State St", .CityId = 3, .Zip = "60603", .Fax = "(773) 260-8071", .Phone = "(773) 260-8071"})
            result.Add(New Customer With {.FullName = "System Integrators", .Address = "5215 W 34th St", .CityId = 4, .Zip = "77092", .Fax = "(707) 220-9114", .Phone = "(707) 220-9114"})
            result.Add(New Customer With {.FullName = "Discovery Systems", .Address = "2620 Dean Rd", .CityId = 5, .Zip = "32216", .Fax = "(847) 371-1555", .Phone = "(847) 371-1555"})
            result.Add(New Customer With {.FullName = "Arthur & Sons", .Address = "2331 Lewis Ave", .CityId = 6, .Zip = "59101", .Fax = "(561) 843-3972", .Phone = "(561) 843-3972"})
            result.Add(New Customer With {.FullName = "Smith & Co", .Address = "1823 SW Spring St", .CityId = 7, .Zip = "97201", .Fax = "(973) 312-3977", .Phone = "(973) 312-3977"})
            result.Add(New Customer With {.FullName = "Beacon Systems", .Address = "1435 Wazee St #102", .CityId = 8, .Zip = "80202", .Fax = "(567) 644-4728", .Phone = "(567) 644-4728"})
            result.Add(New Customer With {.FullName = "Gemini Stores", .Address = "1401 S May Ave", .CityId = 9, .Zip = "73108", .Fax = "(817) 308-0853", .Phone = "(817) 308-0853"})
            result.Add(New Customer With {.FullName = "Columbia Solar", .Address = "1933 Shearwood Forest Drive", .CityId = 10, .Zip = "95126", .Fax = "(860) 205-1690", .Phone = "(860) 205-1691"})
            result.Add(New Customer With {.FullName = "Renewable Supplies", .Address = "484 Broome St", .CityId = 1, .Zip = "10002", .Fax = "(804) 615-5863", .Phone = "(804) 615-5863"})
            result.Add(New Customer With {.FullName = "Supply Warehous", .Address = "2239 W 29th Pl", .CityId = 2, .Zip = "90018", .Fax = "(315) 924-8962", .Phone = "(315) 924-8962"})
            result.Add(New Customer With {.FullName = "Get Solar Inc", .Address = "500 W Madison St", .CityId = 3, .Zip = "60606", .Fax = "(954) 718-3876", .Phone = "(954) 718-3876"})
            result.Add(New Customer With {.FullName = "Solar Warehouse", .Address = "1510 Polk St", .CityId = 4, .Zip = "77002", .Fax = "(775) 202-0360", .Phone = "(775) 202-0360"})
            result.Add(New Customer With {.FullName = "Green Energy Inc", .Address = "6045 Greenland Rd", .CityId = 5, .Zip = "32256", .Fax = "(541) 286-0792", .Phone = "(541) 286-0792"})
            result.Add(New Customer With {.FullName = "Energy Systems", .Address = "PO Box 31156", .CityId = 6, .Zip = "59116", .Fax = "(724) 255-0997", .Phone = "(724) 255-0997"})
            result.Add(New Customer With {.FullName = "Apollo Inc", .Address = "1221 SW Yamhill St", .CityId = 7, .Zip = "97204", .Fax = "(804) 264-8719", .Phone = "(804) 264-8713"})
            result.Add(New Customer With {.FullName = "Mercury Solar", .Address = "851 S Santa Fe Ave", .CityId = 8, .Zip = "80292", .Fax = "(731) 451-8686", .Phone = "(731) 451-8686"})
            result.Add(New Customer With {.FullName = "Global Services", .Address = "8300 Greystone Ave", .CityId = 9, .Zip = "73116", .Fax = "(916) 992-6492", .Phone = "(916) 992-6492"})
            result.Add(New Customer With {.FullName = "Market Eco", .Address = "1602 The Alameda # 1013", .CityId = 10, .Zip = "95126", .Fax = "(619) 946-9413", .Phone = "(619) 946-9413"})
            result.Add(New Customer With {.FullName = "Environment Solar", .Address = "185 Columbus Ave", .CityId = 1, .Zip = "10023", .Fax = "(601) 534-6561", .Phone = "(601) 534-6561"})
            result.Add(New Customer With {.FullName = "Health Plus Inc", .Address = "8001 Sunset Blvd", .CityId = 2, .Zip = "90046", .Fax = "(603) 214-8741", .Phone = "(603) 214-8741"})
            Return Await Task.FromResult(result)
        End Function

        Public Async Function CreateContacts() As Task(Of List(Of Contact))
            Await EnsureRelatedEntities(Of City)()
            Dim result As New List(Of Contact)()
            result.Add(New Contact() With {.FullName = "John Smith", .CityId = 63, .Address = "188 Market Street", .Zip = "00098", .Phone = "(212) 555-2321", .Email = "jsmith@harrisburg.com"})
            result.Add(New Contact() With {.FullName = "Jeff Hall", .Email = "jeffh@harrisburg.com"})
            result.Add(New Contact() With {.FullName = "Kent Hardy", .CityId = 62, .Address = "1445 Las Vegas Blvd", .Zip = "89120", .Phone = "(702) 555-2321", .Email = "khardy@lasvegas.com"})
            result.Add(New Contact() With {.FullName = "Brent Moffat", .Email = "brentf@lasvegas.com"})
            result.Add(New Contact() With {.FullName = "Jenny James", .CityId = 2, .Address = "8247 Sunset Blvd", .Zip = "90020", .Phone = "(415) 555-2321", .Email = "jennyj@losangeles.com"})
            result.Add(New Contact() With {.FullName = "Carter Smith", .Email = "carterc@losangeles.com"})
            result.Add(New Contact() With {.FullName = "Dirk Porter", .Address = "4242 Hill Street", .CityId = 64, .Zip = "90311", .Phone = "(415) 555-2321", .Email = "dirkp@sanfran.com"})
            result.Add(New Contact() With {.FullName = "Angela Vega", .Email = "angelav@sanfran.com"})
            result.Add(New Contact() With {.FullName = "Paul Heart", .CityId = 1, .Address = "628 Broadway", .Zip = "00092", .Phone = "(212) 555-2321", .Email = "paulh@nyc.com"})
            result.Add(New Contact() With {.FullName = "Karen McCarthy", .Email = "karenm@nyc.com"})
            result.Add(New Contact() With {.FullName = "Mike Arthur", .CityId = 60, .Address = "289 Olympic Road", .Zip = "20092", .Phone = "(404) 555-2321", .Email = "mikea@atl.com"})
            result.Add(New Contact() With {.FullName = "Robert Jones", .Email = "robertj@atl.com"})
            Return Await Task.FromResult(result)
        End Function

        Public Async Function CreateSectors() As Task(Of List(Of Sector))
            Dim result As New List(Of Sector)()
            result.Add(New Sector() With {.Name = "Energy"})
            result.Add(New Sector() With {.Name = "Manufacturing"})
            result.Add(New Sector() With {.Name = "Telecom"})
            result.Add(New Sector() With {.Name = "Insurance"})
            result.Add(New Sector() With {.Name = "Banking"})
            result.Add(New Sector() With {.Name = "Health"})
            Return Await Task.FromResult(result)
        End Function

        Public Async Function CreateChannels() As Task(Of List(Of Channel))
            Dim result As New List(Of Channel)()
            result.Add(New Channel() With {.Name = "Direct"})
            result.Add(New Channel() With {.Name = "VARs"})
            result.Add(New Channel() With {.Name = "Consultants"})
            result.Add(New Channel() With {.Name = "Resellers"})
            result.Add(New Channel() With {.Name = "Retail"})
            Return Await Task.FromResult(result)
        End Function

        Public Async Function CreateRegions() As Task(Of List(Of Region))
            Dim result As New List(Of Region)()
            result.Add(New Region() With {.Name = "North America"})
            result.Add(New Region() With {.Name = "South America"})
            result.Add(New Region() With {.Name = "Europe"})
            result.Add(New Region() With {.Name = "Asia"})
            result.Add(New Region() With {.Name = "Australia"})
            result.Add(New Region() With {.Name = "Africa"})
            Return Await Task.FromResult(result)
        End Function

        Public Async Function CreateCities() As Task(Of List(Of City))
            Dim result As New List(Of City)()
            result.Add(New City() With {.Name = "New York", .Latitude = 40.66, .Longitude = -74.03, .Country = "United States", .State = "NY", .Map = "usa"})
            result.Add(New City() With {.Name = "Los Angeles", .Latitude = 34.02, .Longitude = -118.41, .Country = "United States", .State = "CA", .Map = "usa"})
            result.Add(New City() With {.Name = "Chicago", .Latitude = 41.83, .Longitude = -87.73, .Country = "United States", .State = "IL", .Map = "usa"})
            result.Add(New City() With {.Name = "Houston", .Latitude = 29.78, .Longitude = -95.38, .Country = "United States", .State = "TX", .Map = "usa"})
            result.Add(New City() With {.Name = "Jacksonville", .Latitude = 30.337, .Longitude = -81.66, .Country = "United States", .State = "FL", .Map = "usa"})
            result.Add(New City() With {.Name = "Billings", .Latitude = 45.78, .Longitude = -108.56, .Country = "United States", .State = "MT", .Map = "usa"})
            result.Add(New City() With {.Name = "Portland", .Latitude = 45.54, .Longitude = -122.65, .Country = "United States", .State = "OR", .Map = "usa"})
            result.Add(New City() With {.Name = "Denver", .Latitude = 39.76, .Longitude = -104.85, .Country = "United States", .State = "CO", .Map = "usa"})
            result.Add(New City() With {.Name = "Oklahoma Cities", .Latitude = 35.48, .Longitude = -97.47, .Country = "United States", .State = "OK", .Map = "usa"})
            result.Add(New City() With {.Name = "San Jose", .Latitude = 37.29, .Longitude = -121.81, .Country = "United States", .State = "CA", .Map = "usa"})
            result.Add(New City() With {.Name = "Ottawa", .Latitude = 45.6, .Longitude = -75.7, .Country = "Canada", .State = "Ontario", .Map = "canada"})
            result.Add(New City() With {.Name = "Winnipeg", .Latitude = 49.88, .Longitude = -97.14, .Country = "Canada", .State = "Manitoba", .Map = "canada"})
            result.Add(New City() With {.Name = "Edmonton", .Latitude = 53.54, .Longitude = -113.49, .Country = "Canada", .State = "Alberta", .Map = "canada"})
            result.Add(New City() With {.Name = "Vancouver", .Latitude = 49.25, .Longitude = -123, .Country = "Canada", .State = "British Columbia", .Map = "canada"})
            result.Add(New City() With {.Name = "Halifax", .Latitude = 44.69, .Longitude = -63.56, .Country = "Canada", .State = "Nova Scotia", .Map = "canada"})
            result.Add(New City() With {.Name = "Rio de Janeiro", .Latitude = -22.91, .Longitude = -43.44, .Country = "Brazil", .State = "", .Map = ""})
            result.Add(New City() With {.Name = "Buenos Aires", .Latitude = -34.61, .Longitude = -58.43, .Country = "Argentina", .State = "", .Map = ""})
            result.Add(New City() With {.Name = "Manaus", .Latitude = -3.1, .Longitude = -60.02, .Country = "Brazil", .State = "", .Map = ""})
            result.Add(New City() With {.Name = "Asuncion", .Latitude = -25.27, .Longitude = -57.62, .Country = "Paraguay", .State = "", .Map = ""})
            result.Add(New City() With {.Name = "La Paz", .Latitude = -16.5, .Longitude = -68.14, .Country = "Bolivia", .State = "", .Map = ""})
            result.Add(New City() With {.Name = "Quito", .Latitude = -0.21, .Longitude = -78.51, .Country = "Ecuador", .State = "", .Map = ""})
            result.Add(New City() With {.Name = "Lima", .Latitude = -12.05, .Longitude = -77.07, .Country = "Peru", .State = "", .Map = ""})
            result.Add(New City() With {.Name = "Santiago", .Latitude = -33.45, .Longitude = -70.61, .Country = "Chile", .State = "", .Map = ""})
            result.Add(New City() With {.Name = "Bogota", .Latitude = 4.59, .Longitude = -74.08, .Country = "Colombia", .State = "", .Map = ""})
            result.Add(New City() With {.Name = "London", .Latitude = 51.5, .Longitude = -0.12, .Country = "United Kingdom", .State = "", .Map = "europe"})
            result.Add(New City() With {.Name = "Berlin", .Latitude = 52.52, .Longitude = 13.41, .Country = "Germany", .State = "", .Map = "europe"})
            result.Add(New City() With {.Name = "MadrId", .Latitude = 40.41, .Longitude = -3.7, .Country = "Spain", .State = "", .Map = "europe"})
            result.Add(New City() With {.Name = "Rome", .Latitude = 41.91, .Longitude = 12.53, .Country = "Italy", .State = "", .Map = "europe"})
            result.Add(New City() With {.Name = "Lyon", .Latitude = 45.75, .Longitude = 4.83, .Country = "France", .State = "", .Map = "europe"})
            result.Add(New City() With {.Name = "Vienna", .Latitude = 48.2, .Longitude = 16.37, .Country = "Austria", .State = "", .Map = "europe"})
            result.Add(New City() With {.Name = "Sofia", .Latitude = 42.69, .Longitude = 23.32, .Country = "Bulgaria", .State = "", .Map = "europe"})
            result.Add(New City() With {.Name = "Athens", .Latitude = 37.97, .Longitude = 23.71, .Country = "Greece", .State = "", .Map = "europe"})
            result.Add(New City() With {.Name = "Moscow", .Latitude = 55.75, .Longitude = 37.61, .Country = "Russia", .State = "", .Map = "europe"})
            result.Add(New City() With {.Name = "Oslo", .Latitude = 59.91, .Longitude = 10.73, .Country = "Norway", .State = "", .Map = "europe"})
            result.Add(New City() With {.Name = "Tokio", .Latitude = 35.673343, .Longitude = 139.710388, .Country = "Japan", .State = "", .Map = "eurasia"})
            result.Add(New City() With {.Name = "Beijing", .Latitude = 39.9, .Longitude = 116.39, .Country = "China", .State = "", .Map = "eurasia"})
            result.Add(New City() With {.Name = "Jerusalem", .Latitude = 31.78, .Longitude = 35.2, .Country = "Israel", .State = "", .Map = "eurasia"})
            result.Add(New City() With {.Name = "Singapore", .Latitude = 1.28, .Longitude = 103.85, .Country = "Malaysia", .State = "", .Map = "eurasia"})
            result.Add(New City() With {.Name = "Seoul", .Latitude = 37.51, .Longitude = 126.98, .Country = "South Korea", .State = "", .Map = "eurasia"})
            result.Add(New City() With {.Name = "Abu Dhabi", .Latitude = 24.47, .Longitude = 54.37, .Country = "United Arab Emirates", .State = "", .Map = "eurasia"})
            result.Add(New City() With {.Name = "Sanaa", .Latitude = 15.35, .Longitude = 44.2, .Country = "Yemen", .State = "", .Map = "eurasia"})
            result.Add(New City() With {.Name = "Kuwait Cities(){", .Latitude = 29.37, .Longitude = 47.98, .Country = "Kuwait", .State = "", .Map = "eurasia"})
            result.Add(New City() With {.Name = "Dhaka", .Latitude = 23.71, .Longitude = 90.39, .Country = "Bangladesh", .State = "", .Map = "eurasia"})
            result.Add(New City() With {.Name = "Ulan Bator", .Latitude = 47.91, .Longitude = 106.92, .Country = "Mongolia", .State = "", .Map = "eurasia"})
            result.Add(New City() With {.Name = "Sydney", .Latitude = -33.79, .Longitude = 150.92, .Country = "Australia", .State = "", .Map = ""})
            result.Add(New City() With {.Name = "Brisbane", .Latitude = -27.47, .Longitude = 153.02, .Country = "Australia", .State = "", .Map = ""})
            result.Add(New City() With {.Name = "Perth", .Latitude = -31.96, .Longitude = 115.93, .Country = "Australia", .State = "", .Map = ""})
            result.Add(New City() With {.Name = "Melbourne", .Latitude = -37.86, .Longitude = 145.08, .Country = "Australia", .State = "", .Map = ""})
            result.Add(New City() With {.Name = "AdelaIde", .Latitude = -34.92, .Longitude = 138.58, .Country = "Australia", .State = "", .Map = ""})
            result.Add(New City() With {.Name = "Hobart", .Latitude = -42.88, .Longitude = 147.32, .Country = "Australia", .State = "", .Map = ""})
            result.Add(New City() With {.Name = "Darwin", .Latitude = -12.59, .Longitude = 131, .Country = "Australia", .State = "", .Map = ""})
            result.Add(New City() With {.Name = "Pretoria", .Latitude = -25.98, .Longitude = 28.21, .Country = "South Africa", .State = "", .Map = "africa"})
            result.Add(New City() With {.Name = "Cairo", .Latitude = 30.05, .Longitude = 31.26, .Country = "Egypt", .State = "", .Map = "africa"})
            result.Add(New City() With {.Name = "Mogadishu", .Latitude = 2.05, .Longitude = 45.3, .Country = "Somalia", .State = "", .Map = "africa"})
            result.Add(New City() With {.Name = "AbIdjan", .Latitude = 5.34, .Longitude = -3.97, .Country = "Ivory Coast", .State = "", .Map = "africa"})
            result.Add(New City() With {.Name = "Casablanca", .Latitude = 33.57, .Longitude = -7.58, .Country = "Morocco", .State = "", .Map = "africa"})
            result.Add(New City() With {.Name = "Cape Town", .Latitude = -33.91, .Longitude = 18.65, .Country = "South Africa", .State = "", .Map = "africa"})
            result.Add(New City() With {.Name = "N’Djamena", .Latitude = 12.12, .Longitude = 15.05, .Country = "Chad", .State = "", .Map = "africa"})
            result.Add(New City() With {.Name = "Nairobi", .Latitude = -1.3, .Longitude = 36.84, .Country = "Kenya", .State = "", .Map = "africa"})
            result.Add(New City() With {.Name = "Kano", .Latitude = 11.99, .Longitude = 8.52, .Country = "Nigeria", .State = "", .Map = "africa"})
            result.Add(New City() With {.Name = "Dakar", .Latitude = 14.73, .Longitude = -17.38, .Country = "Senegal", .State = "", .Map = "africa"})
            result.Add(New City() With {.Name = "Atlanta", .Latitude = 34.45, .Longitude = -84.52, .Country = "United States", .State = "GA", .Map = "usa"})
            result.Add(New City() With {.Name = "Harrisburg", .Latitude = 40.16, .Longitude = -76.52, .Country = "United States", .State = "PA", .Map = "usa"})
            result.Add(New City() With {.Name = "Las Vegas", .Latitude = 36.10, .Longitude = -115.08, .Country = "United States", .State = "NV", .Map = "usa"})
            result.Add(New City() With {.Name = "San Francisco", .Latitude = 37.47, .Longitude = -122.25, .Country = "United States", .State = "CA", .Map = "usa"})
            Return Await Task.FromResult(result)
        End Function
    End Class
End Namespace
