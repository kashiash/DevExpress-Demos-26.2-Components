Imports System
Imports System.Collections.Generic
Imports System.Drawing
Imports System.Linq
Imports System.Web
Imports System.Web.SessionState

Namespace DevExpress.Web.Demos
    Public NotInheritable Class AirlineDataProvider

        Private Sub New()
        End Sub
        Private Const FlightsSessionName As String = "DX_Flights", DependenciesSessionName As String = "DX_FlightDependencies", PlanesSessionName As String = "DX_Planes", AssignmentsSessionName As String = "DX_Flight_Planes_Assignmnents"

        Private Shared ReadOnly Property Session() As HttpSessionState
            Get
                Return HttpContext.Current.Session
            End Get
        End Property

        Public Shared Function GetFlights() As Object
            Return Flights
        End Function
        Public Shared Function GetDependencies() As Object
            Return Dependencies
        End Function
        Public Shared Function GetPlanes() As Object
            Return Planes
        End Function
        Public Shared Function GetAssignments() As Object
            Return Assignments
        End Function

        Public Shared ReadOnly Property Flights() As List(Of Flight)
            Get
                If Session(FlightsSessionName) Is Nothing Then
                    Session(FlightsSessionName) = CreateFlights()
                Else
                    UpdateFlightsProgress()
                End If
                Return DirectCast(Session(FlightsSessionName), List(Of Flight))
            End Get
        End Property
        Public Shared ReadOnly Property Dependencies() As List(Of FlightDependency)
            Get
                If Session(DependenciesSessionName) Is Nothing Then
                    Session(DependenciesSessionName) = CreateDependencies()
                End If
                Return DirectCast(Session(DependenciesSessionName), List(Of FlightDependency))
            End Get
        End Property
        Public Shared ReadOnly Property Planes() As List(Of Plane)
            Get
                If Session(PlanesSessionName) Is Nothing Then
                    Session(PlanesSessionName) = CreatePlanes()
                End If
                Return DirectCast(Session(PlanesSessionName), List(Of Plane))
            End Get
        End Property
        Public Shared ReadOnly Property Assignments() As List(Of Assignment)
            Get
                If Session(AssignmentsSessionName) Is Nothing Then
                    Session(AssignmentsSessionName) = CreateAssignments()
                End If
                Return DirectCast(Session(AssignmentsSessionName), List(Of Assignment))
            End Get
        End Property

        Private Shared Function CreateFlights() As List(Of Flight)
            Dim result = New List(Of Flight)()


            ' MIA > LAX
            Dim start = Date.Now.Date.AddHours(0.5)
            result.Add(New Flight("US251", "", "Miami (MIA)", Nothing, "Los-Angeles (LAX)", Nothing, 2540))
            result.Add(New Flight("US253", "US251", "Miami (MIA)", start, "Atlanta (ATL)", start.AddHours(1.5), 600))
            result.Add(New Flight("US255", "US251", "Atlanta (ATL)", start.AddHours(2), "Dallas  (DAL)", start.AddHours(4), 724))
            result.Add(New Flight("US257", "US251", "Dallas  (DAL)", start.AddHours(5.5), "Los-Angeles (LAX)", start.AddHours(8.5), 1216))

            result.Add(New Flight("US101", "", "New York (JFK)", start.AddHours(0.5), "Sydney (SYD)", start.AddHours(19.5), 10072, True))

            'JFK > LAX
            start = Date.Now.Date.AddHours(6)
            result.Add(New Flight("US201", "", "New York (JFK)", Nothing, "Los-Angeles (LAX)", Nothing, 2557))
            result.Add(New Flight("US205", "US201", "New York (JFK)", start, "Chicago (ORD)", start.AddHours(2), 718))
            result.Add(New Flight("US209", "US201", "Chicago (ORD)", start.AddHours(3), "Salt Lake City (SLC)", start.AddHours(6), 1261))
            result.Add(New Flight("US211", "US201", "Salt Lake City (SLC)", start.AddHours(6.5), "Los-Angeles (LAX)", start.AddHours(8), 578))

            ' IAH > SLC
            start = Date.Now.Date.AddHours(4)
            result.Add(New Flight("US217", "", "Houston (IAH)", Nothing, "Salt Lake City (SLC)", Nothing, 1287))
            result.Add(New Flight("US221", "US217", "Houston (IAH)", start, "Oklahoma City (OKC)", start.AddHours(1), 417))
            result.Add(New Flight("US225", "US217", "Oklahoma City (OKC)", start.AddHours(2), "Salt Lake City (SLC)", start.AddHours(3.7), 870))

            ' MIA > YYZ
            start = Date.Now.Date.AddHours(9)
            result.Add(New Flight("US231", "", "Miami (MIA)", Nothing, "Toronto (YYZ)", Nothing, 1582))
            result.Add(New Flight("US235", "US231", "Miami (MIA)", start, "Charleston (CHS)", start.AddHours(1), 482))
            result.Add(New Flight("US237", "US231", "Charleston (CHS)", start.AddHours(2), "Philadelphia (PHL)", start.AddHours(3), 560))
            result.Add(New Flight("US243", "US231", "Philadelphia (PHL)", start.AddHours(4), "Toronto (YYZ)", start.AddHours(5.8), 540, True))

            ' LAX > JFK
            start = Date.Now.Date.AddHours(14)
            result.Add(New Flight("US202", "", "Los-Angeles (LAX)", Nothing, "New York (JFK)", Nothing, 2557))
            result.Add(New Flight("US206", "US202", "Los-Angeles (LAX)", start, "Salt Lake City (SLC)", start.AddHours(2), 578))
            result.Add(New Flight("US210", "US202", "Salt Lake City (SLC)", start.AddHours(3), "Chicago (ORD)", start.AddHours(6), 1261))
            result.Add(New Flight("US212", "US202", "Chicago (ORD)", start.AddHours(8), "New York (JFK)", start.AddHours(10.5), 718))

            start = Date.Now.Date.AddHours(11)
            result.Add(New Flight("US102", "", "Sydney (SYD)", start, "New York (JFK)", start.AddHours(20), 10072, True))

            ' SLC > IAH
            start = Date.Now.Date.AddHours(16)
            result.Add(New Flight("US218", "", "Salt Lake City (SLC)", Nothing, "Houston (IAH)", Nothing, 1287))
            result.Add(New Flight("US222", "US218", "Salt Lake City (SLC)", start, "Oklahoma City (OKC)", start.AddHours(2), 870))
            result.Add(New Flight("US226", "US218", "Oklahoma City (OKC)", start.AddHours(3), "Oklahoma City (OKC)Houston (IAH)", start.AddHours(4), 417))

            ' YYZ > MIA
            start = Date.Now.Date.AddHours(15)
            result.Add(New Flight("US232", "", "Toronto (YYZ)", Nothing, "Miami (MIA)", Nothing, 1582))
            result.Add(New Flight("US244", "US232", "Toronto (YYZ)", start, "Philadelphia (PHL)", start.AddHours(2), 540, True))
            result.Add(New Flight("US238", "US232", "Philadelphia (PHL)", start.AddHours(3), "Charleston (CHS)", start.AddHours(4.5), 560))
            result.Add(New Flight("US236", "US232", "Charleston (CHS)", start.AddHours(5.5), "Miami (MIA)", start.AddHours(6.5), 482))

            ' LAX > MIA
            start = Date.Now.Date.AddHours(18)
            result.Add(New Flight("US252", "", "Los-Angeles (LAX)", Nothing, "Miami (MIA)", Nothing, 2540))
            result.Add(New Flight("US258", "US252", "Los-Angeles (LAX)", start, "Dallas  (DAL)", start.AddHours(3), 1216))
            result.Add(New Flight("US256", "US252", "Dallas  (DAL)", start.AddHours(4), "Atlanta (ATL)", start.AddHours(6), 724))
            result.Add(New Flight("US254", "US252", "Atlanta (ATL)", start.AddHours(7), "Miami (MIA)", start.AddHours(10.5), 600))

            Return result
        End Function

        Private Shared Sub UpdateFlightsProgress()

            Dim flights_Renamed = TryCast(Session(FlightsSessionName), List(Of Flight))
            If flights_Renamed IsNot Nothing Then
                For Each flight As Flight In flights_Renamed
                    flight.UpdateProgress()
                Next flight
            End If
        End Sub


        Private Shared Function CreateDependencies() As List(Of FlightDependency)
            Dim result = New List(Of FlightDependency)()

            result.Add(New FlightDependency() With {.PrevFlightId = "US205", .NexFlightId = "US209", .Type = 0})
            result.Add(New FlightDependency() With {.PrevFlightId = "US209", .NexFlightId = "US211", .Type = 0})

            result.Add(New FlightDependency() With {.PrevFlightId = "US221", .NexFlightId = "US225", .Type = 0})

            result.Add(New FlightDependency() With {.PrevFlightId = "US235", .NexFlightId = "US237", .Type = 0})
            result.Add(New FlightDependency() With {.PrevFlightId = "US237", .NexFlightId = "US243", .Type = 0})

            result.Add(New FlightDependency() With {.PrevFlightId = "US253", .NexFlightId = "US255", .Type = 0})
            result.Add(New FlightDependency() With {.PrevFlightId = "US255", .NexFlightId = "US257", .Type = 0})

            result.Add(New FlightDependency() With {.PrevFlightId = "US206", .NexFlightId = "US210", .Type = 0})
            result.Add(New FlightDependency() With {.PrevFlightId = "US210", .NexFlightId = "US212", .Type = 0})

            result.Add(New FlightDependency() With {.PrevFlightId = "US222", .NexFlightId = "US226", .Type = 0})

            result.Add(New FlightDependency() With {.PrevFlightId = "US244", .NexFlightId = "US238", .Type = 0})
            result.Add(New FlightDependency() With {.PrevFlightId = "US238", .NexFlightId = "US236", .Type = 0})

            result.Add(New FlightDependency() With {.PrevFlightId = "US258", .NexFlightId = "US256", .Type = 0})
            result.Add(New FlightDependency() With {.PrevFlightId = "US256", .NexFlightId = "US254", .Type = 0})

            Return result
        End Function

        Private Shared Function CreatePlanes() As List(Of Plane)
            Dim result = New List(Of Plane)()
            result.Add(New Plane() With {.SideNumber = "VQ-BPR", .Model = "Boeing 737"})
            result.Add(New Plane() With {.SideNumber = "VQ-BOK", .Model = "Boeing 737"})
            result.Add(New Plane() With {.SideNumber = "VQ-BHL", .Model = "Boeing 737"})

            result.Add(New Plane() With {.SideNumber = "VQ-BHP", .Model = "Boeing 767"})
            result.Add(New Plane() With {.SideNumber = "VQ-BPL", .Model = "Boeing 767"})

            result.Add(New Plane() With {.SideNumber = "VQ-BBM", .Model = "Boeing 777"})
            result.Add(New Plane() With {.SideNumber = "VQ-BER", .Model = "Boeing 777"})
            result.Add(New Plane() With {.SideNumber = "VQ-BSQ", .Model = "Boeing 777"})

            result.Add(New Plane() With {.SideNumber = "VP-BMP", .Model = "Airbus A319"})
            result.Add(New Plane() With {.SideNumber = "VP-BPQ", .Model = "Airbus A319"})

            result.Add(New Plane() With {.SideNumber = "VP-BKW", .Model = "Airbus A320"})
            result.Add(New Plane() With {.SideNumber = "VP-BLR", .Model = "Airbus A320"})

            result.Add(New Plane() With {.SideNumber = "VP-BRN", .Model = "Airbus A350"})
            result.Add(New Plane() With {.SideNumber = "VP-BAM", .Model = "Airbus A350"})

            result.Add(New Plane() With {.SideNumber = "VP-BSK", .Model = "Airbus A380"})

            Return result
        End Function
        Private Shared Function CreateAssignments() As List(Of Assignment)
            Dim result = New List(Of Assignment)()
            result.Add(New Assignment() With {.FigntID = "US101", .PlaneID = "VP-BSK"})
            result.Add(New Assignment() With {.FigntID = "US102", .PlaneID = "VP-BSK"})

            result.Add(New Assignment() With {.FigntID = "US201", .PlaneID = "VQ-BBM"})
            result.Add(New Assignment() With {.FigntID = "US202", .PlaneID = "VQ-BBM"})
            result.Add(New Assignment() With {.FigntID = "US205", .PlaneID = "VQ-BBM"})
            result.Add(New Assignment() With {.FigntID = "US206", .PlaneID = "VQ-BBM"})
            result.Add(New Assignment() With {.FigntID = "US209", .PlaneID = "VQ-BBM"})
            result.Add(New Assignment() With {.FigntID = "US210", .PlaneID = "VQ-BBM"})
            result.Add(New Assignment() With {.FigntID = "US211", .PlaneID = "VQ-BBM"})
            result.Add(New Assignment() With {.FigntID = "US212", .PlaneID = "VQ-BBM"})

            result.Add(New Assignment() With {.FigntID = "US217", .PlaneID = "VP-BMP"})
            result.Add(New Assignment() With {.FigntID = "US218", .PlaneID = "VP-BMP"})
            result.Add(New Assignment() With {.FigntID = "US221", .PlaneID = "VP-BMP"})
            result.Add(New Assignment() With {.FigntID = "US222", .PlaneID = "VP-BMP"})
            result.Add(New Assignment() With {.FigntID = "US225", .PlaneID = "VP-BMP"})
            result.Add(New Assignment() With {.FigntID = "US226", .PlaneID = "VP-BMP"})

            result.Add(New Assignment() With {.FigntID = "US231", .PlaneID = "VQ-BPR"})
            result.Add(New Assignment() With {.FigntID = "US232", .PlaneID = "VQ-BPR"})
            result.Add(New Assignment() With {.FigntID = "US235", .PlaneID = "VQ-BPR"})
            result.Add(New Assignment() With {.FigntID = "US236", .PlaneID = "VQ-BPR"})
            result.Add(New Assignment() With {.FigntID = "US237", .PlaneID = "VQ-BPR"})
            result.Add(New Assignment() With {.FigntID = "US238", .PlaneID = "VQ-BPR"})
            result.Add(New Assignment() With {.FigntID = "US243", .PlaneID = "VQ-BPR"})
            result.Add(New Assignment() With {.FigntID = "US244", .PlaneID = "VQ-BPR"})

            result.Add(New Assignment() With {.FigntID = "US251", .PlaneID = "VQ-BSQ"})
            result.Add(New Assignment() With {.FigntID = "US252", .PlaneID = "VQ-BSQ"})
            result.Add(New Assignment() With {.FigntID = "US253", .PlaneID = "VQ-BSQ"})
            result.Add(New Assignment() With {.FigntID = "US254", .PlaneID = "VQ-BSQ"})
            result.Add(New Assignment() With {.FigntID = "US255", .PlaneID = "VQ-BSQ"})
            result.Add(New Assignment() With {.FigntID = "US256", .PlaneID = "VQ-BSQ"})
            result.Add(New Assignment() With {.FigntID = "US257", .PlaneID = "VQ-BSQ"})
            result.Add(New Assignment() With {.FigntID = "US258", .PlaneID = "VQ-BSQ"})

            Return result
        End Function

    End Class

    Public Class Flight
        Public Property FligntNumber() As String
        Public Property CompositeFLightNumber() As String
        Public Property DepartFrom() As String
        Public Property ArriveTo() As String
        Public Property FlightStart() As Date?
        Public Property FlightEnd() As Date?
        Public Property International() As Boolean
        Public Property Miles() As Double

        Public Property Progress() As Integer
        Public Property State() As Color?
        Public Property Title() As String
            Get
                Return String.Concat(DepartFrom, "- ", ArriveTo)
            End Get
            Set(ByVal value As String)
            End Set
        End Property

        Public Sub New()
        End Sub
        Public Sub New(ByVal id As String, ByVal compositeFLight As String, ByVal departCity As String, ByVal start? As Date, ByVal arriveCity As String, ByVal [end]? As Date, ByVal spread As Double, Optional ByVal intlFLight As Boolean = False)
            FligntNumber = id
            If Not String.IsNullOrEmpty(compositeFLight) Then
                CompositeFLightNumber = compositeFLight
            End If
            FlightStart = start
            FlightEnd = [end]

            DepartFrom = departCity
            ArriveTo = arriveCity

            Miles = spread
            International = intlFLight

            Progress = GetCurrentProgress()
            State = GetCurrentState()
        End Sub

        Private Function GetCurrentProgress() As Integer
            If (Not FlightStart.HasValue) OrElse (Not FlightEnd.HasValue) Then
                Return 0
            End If


            Dim progress_Renamed = CInt((Math.Ceiling((Date.Now.Subtract(FlightStart.Value)).TotalMilliseconds / (FlightEnd.Value.Subtract(FlightStart.Value)).TotalMilliseconds * 100)))
            progress_Renamed = Math.Min(progress_Renamed, 100)
            progress_Renamed = Math.Max(progress_Renamed, 0)
            Return progress_Renamed
        End Function

        Private Function GetCurrentState() As Color?
            If (Not FlightStart.HasValue) OrElse (Not FlightEnd.HasValue) Then
                Return Nothing
            End If

            If Progress = 100 Then
                Return ColorTranslator.FromHtml("#4caf50")
            End If
            If Progress = 0 Then
                Return ColorTranslator.FromHtml("#e53935")
            End If
            Return ColorTranslator.FromHtml("#f9a825")
        End Function
        Public Sub UpdateProgress()
            Progress = GetCurrentProgress()
            State = GetCurrentState()
        End Sub
    End Class

    Public Class Plane
        Public Property Model() As String
        Public Property SideNumber() As String
        Public ReadOnly Property Title() As String
            Get
                Return String.Format(Model & " ({0})", SideNumber)
            End Get
        End Property
    End Class
    Public Class Assignment
        Public Sub New()
            ID = Guid.NewGuid().ToString()
        End Sub
        Public Property ID() As String
        Public Property FigntID() As String
        Public Property PlaneID() As String

    End Class
    Public Class FlightDependency
        Public Sub New()
            ID = Guid.NewGuid().ToString()
        End Sub
        Public Property ID() As String
        Public Property PrevFlightId() As String
        Public Property NexFlightId() As String
        Public Property Type() As Integer
    End Class
End Namespace
