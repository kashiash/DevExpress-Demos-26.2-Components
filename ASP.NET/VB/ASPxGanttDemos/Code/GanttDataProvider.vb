Imports System
Imports System.Collections.Generic
Imports System.Linq
Imports System.Web
Imports System.Web.SessionState

Namespace DevExpress.Web.Demos
    Public NotInheritable Class GanttDataProvider

        Private Sub New()
        End Sub
        Private Const TasksSessionName As String = "Tasks", DependenciesSessionName As String = "Dependencies", ResourcesSessionName As String = "Resources", ResourceAssignmentsSessionName As String = "ResourceAssignments"

        Private Shared ReadOnly Property Session() As HttpSessionState
            Get
                Return HttpContext.Current.Session
            End Get
        End Property

        Public Shared Function GetTasks() As Object
            Return Tasks
        End Function
        Public Shared Function GetDependencies() As Object
            Return Dependencies
        End Function
        Public Shared Function GetResources() As Object
            Return Resources
        End Function
        Public Shared Function GetResourceAssignments() As Object
            Return ResourceAssignments
        End Function

        Public Shared ReadOnly Property Tasks() As List(Of Task)
            Get
                If Session(TasksSessionName) Is Nothing Then
                    Session(TasksSessionName) = CreateTasks()
                End If
                Return DirectCast(Session(TasksSessionName), List(Of Task))
            End Get
        End Property
        Public Shared ReadOnly Property Dependencies() As List(Of Dependency)
            Get
                If Session(DependenciesSessionName) Is Nothing Then
                    Session(DependenciesSessionName) = CreateDependencies()
                End If
                Return DirectCast(Session(DependenciesSessionName), List(Of Dependency))
            End Get
        End Property
        Public Shared ReadOnly Property Resources() As List(Of Resource)
            Get
                If Session(ResourcesSessionName) Is Nothing Then
                    Session(ResourcesSessionName) = CreateResources()
                End If
                Return DirectCast(Session(ResourcesSessionName), List(Of Resource))
            End Get
        End Property
        Public Shared ReadOnly Property ResourceAssignments() As List(Of ResourceAssignment)
            Get
                If Session(ResourceAssignmentsSessionName) Is Nothing Then
                    Session(ResourceAssignmentsSessionName) = CreateResourceAssignments()
                End If
                Return DirectCast(Session(ResourceAssignmentsSessionName), List(Of ResourceAssignment))
            End Get
        End Property

        Private Shared Function CreateTasks() As List(Of Task)
            Dim result = New List(Of Task)()
            Dim year As Integer = Date.Now.Year
            result.Add(CreateTask("0", "", "Software Development", New Date(year, 2, 21, 8, 0, 0), New Date(year, 7, 4, 15, 0, 0), 31, ""))
            result.Add(CreateTask("1", "0", "Scope", New Date(year, 2, 21, 8, 0, 0), New Date(year, 2, 26, 12, 0, 0), 60, ""))
            result.Add(CreateTask("2", "1", "Determine project scope", New Date(year, 2, 21, 8, 0, 0), New Date(year, 2, 21, 12, 0, 0), 100, "1"))
            result.Add(CreateTask("3", "1", "Secure project sponsorship", New Date(year, 2, 21, 13, 0, 0), New Date(year, 2, 22, 12, 0, 0), 100, "1"))
            result.Add(CreateTask("4", "1", "Define preliminary resources", New Date(year, 2, 22, 13, 0, 0), New Date(year, 2, 25, 12, 0, 0), 60, "2"))
            result.Add(CreateTask("5", "1", "Secure core resources", New Date(year, 2, 25, 13, 0, 0), New Date(year, 2, 26, 12, 0, 0), 0, "2"))
            result.Add(CreateTask("6", "1", "Scope complete", New Date(year, 2, 26, 12, 0, 0), New Date(year, 2, 26, 12, 0, 0), 0, ""))
            result.Add(CreateTask("7", "0", "Analysis/Software Requirements", New Date(year, 2, 26, 13, 0, 0), New Date(year, 3, 18, 12, 0, 0), 80, ""))
            result.Add(CreateTask("8", "7", "Conduct needs analysis", New Date(year, 2, 26, 13, 0, 0), New Date(year, 3, 5, 12, 0, 0), 100, "3"))
            result.Add(CreateTask("9", "7", "Draft preliminary software specifications", New Date(year, 3, 5, 13, 0, 0), New Date(year, 3, 8, 12, 0, 0), 100, "3"))
            result.Add(CreateTask("10", "7", "Develop preliminary budget", New Date(year, 3, 8, 13, 0, 0), New Date(year, 3, 12, 12, 0, 0), 100, "2"))
            result.Add(CreateTask("11", "7", "Review software specifications/budget with team", New Date(year, 3, 12, 13, 0, 0), New Date(year, 3, 12, 17, 0, 0), 100, "2,3"))
            result.Add(CreateTask("12", "7", "Incorporate feedback on software specifications", New Date(year, 3, 13, 8, 0, 0), New Date(year, 3, 13, 17, 0, 0), 70, "3"))
            result.Add(CreateTask("13", "7", "Develop delivery timeline", New Date(year, 3, 14, 8, 0, 0), New Date(year, 3, 14, 17, 0, 0), 0, "2"))
            result.Add(CreateTask("14", "7", "Obtain approvals to proceed (concept, timeline, budget)", New Date(year, 3, 15, 8, 0, 0), New Date(year, 3, 15, 12, 0, 0), 0, "1,2"))
            result.Add(CreateTask("15", "7", "Secure required resources", New Date(year, 3, 15, 13, 0, 0), New Date(year, 3, 18, 12, 0, 0), 0, "2"))
            result.Add(CreateTask("16", "7", "Analysis complete", New Date(year, 3, 18, 12, 0, 0), New Date(year, 3, 18, 12, 0, 0), 0, ""))
            result.Add(CreateTask("17", "0", "Design", New Date(year, 3, 18, 13, 0, 0), New Date(year, 4, 5, 17, 0, 0), 80, ""))
            result.Add(CreateTask("18", "17", "Review preliminary software specifications", New Date(year, 3, 18, 13, 0, 0), New Date(year, 3, 20, 12, 0, 0), 100, "3"))
            result.Add(CreateTask("19", "17", "Develop functional specifications", New Date(year, 3, 20, 13, 0, 0), New Date(year, 3, 27, 12, 0, 0), 100, "3"))
            result.Add(CreateTask("20", "17", "Develop prototype based on functional specifications", New Date(year, 3, 27, 13, 0, 0), New Date(year, 4, 2, 12, 0, 0), 100, "3"))
            result.Add(CreateTask("21", "17", "Review functional specifications", New Date(year, 4, 2, 13, 0, 0), New Date(year, 4, 4, 12, 0, 0), 30, "1"))
            result.Add(CreateTask("22", "17", "Incorporate feedback into functional specifications", New Date(year, 4, 4, 13, 0, 0), New Date(year, 4, 5, 12, 0, 0), 0, "1"))
            result.Add(CreateTask("23", "17", "Obtain approval to proceed", New Date(year, 4, 5, 13, 0, 0), New Date(year, 4, 5, 17, 0, 0), 0, "1,2"))
            result.Add(CreateTask("24", "17", "Design complete", New Date(year, 4, 5, 17, 0, 0), New Date(year, 4, 5, 17, 0, 0), 0, ""))
            result.Add(CreateTask("25", "0", "Development", New Date(year, 4, 8, 8, 0, 0), New Date(year, 5, 7, 15, 0, 0), 42, ""))
            result.Add(CreateTask("26", "25", "Review functional specifications", New Date(year, 4, 8, 8, 0, 0), New Date(year, 4, 8, 17, 0, 0), 100, "4"))
            result.Add(CreateTask("27", "25", "Identify modular/tiered design parameters", New Date(year, 4, 9, 8, 0, 0), New Date(year, 4, 9, 17, 0, 0), 100, "4"))
            result.Add(CreateTask("28", "25", "Assign development staff", New Date(year, 4, 10, 8, 0, 0), New Date(year, 4, 10, 17, 0, 0), 100, "4"))
            result.Add(CreateTask("29", "25", "Develop code", New Date(year, 4, 11, 8, 0, 0), New Date(year, 5, 1, 17, 0, 0), 49, "4"))
            result.Add(CreateTask("30", "25", "Developer testing (primary debugging)", New Date(year, 4, 16, 15, 0, 0), New Date(year, 5, 7, 15, 0, 0), 24, "4"))
            result.Add(CreateTask("31", "25", "Development complete", New Date(year, 5, 7, 15, 0, 0), New Date(year, 5, 7, 15, 0, 0), 0, ""))
            result.Add(CreateTask("32", "0", "Testing", New Date(year, 4, 8, 8, 0, 0), New Date(year, 6, 13, 15, 0, 0), 23, ""))
            result.Add(CreateTask("33", "32", "Develop unit test plans using product specifications", New Date(year, 4, 8, 8, 0, 0), New Date(year, 4, 11, 17, 0, 0), 100, "5"))
            result.Add(CreateTask("34", "32", "Develop integration test plans using product specifications", New Date(year, 4, 8, 8, 0, 0), New Date(year, 4, 11, 17, 0, 0), 100, "5"))
            result.Add(CreateTask("35", "32", "Unit Testing", New Date(year, 5, 7, 15, 0, 0), New Date(year, 5, 28, 15, 0, 0), 0, ""))
            result.Add(CreateTask("36", "35", "Review modular code", New Date(year, 5, 7, 15, 0, 0), New Date(year, 5, 14, 15, 0, 0), 0, "5"))
            result.Add(CreateTask("37", "35", "Test component modules to product specifications", New Date(year, 5, 14, 15, 0, 0), New Date(year, 5, 16, 15, 0, 0), 0, "5"))
            result.Add(CreateTask("38", "35", "Identify anomalies to product specifications", New Date(year, 5, 16, 15, 0, 0), New Date(year, 5, 21, 15, 0, 0), 0, "5"))
            result.Add(CreateTask("39", "35", "Modify code", New Date(year, 5, 21, 15, 0, 0), New Date(year, 5, 24, 15, 0, 0), 0, "5"))
            result.Add(CreateTask("40", "35", "Re-test modified code", New Date(year, 5, 24, 15, 0, 0), New Date(year, 5, 28, 15, 0, 0), 0, "5"))
            result.Add(CreateTask("41", "35", "Unit testing complete", New Date(year, 5, 28, 15, 0, 0), New Date(year, 5, 28, 15, 0, 0), 0, ""))
            result.Add(CreateTask("42", "32", "Integration Testing", New Date(year, 5, 28, 15, 0, 0), New Date(year, 6, 13, 15, 0, 0), 0, ""))
            result.Add(CreateTask("43", "42", "Test module integration", New Date(year, 5, 28, 15, 0, 0), New Date(year, 6, 4, 15, 0, 0), 0, "5"))
            result.Add(CreateTask("44", "42", "Identify anomalies to specifications", New Date(year, 6, 4, 15, 0, 0), New Date(year, 6, 6, 15, 0, 0), 0, "5"))
            result.Add(CreateTask("45", "42", "Modify code", New Date(year, 6, 6, 15, 0, 0), New Date(year, 6, 11, 15, 0, 0), 0, "5"))
            result.Add(CreateTask("46", "42", "Re-test modified code", New Date(year, 6, 11, 15, 0, 0), New Date(year, 6, 13, 15, 0, 0), 0, "5"))
            result.Add(CreateTask("47", "42", "Integration testing complete", New Date(year, 6, 13, 15, 0, 0), New Date(year, 6, 13, 15, 0, 0), 0, ""))
            result.Add(CreateTask("48", "0", "Training", New Date(year, 4, 8, 8, 0, 0), New Date(year, 6, 10, 15, 0, 0), 25, ""))
            result.Add(CreateTask("49", "48", "Develop training specifications for end users", New Date(year, 4, 8, 8, 0, 0), New Date(year, 4, 10, 17, 0, 0), 100, "6"))
            result.Add(CreateTask("50", "48", "Develop training specifications for helpdesk support staff", New Date(year, 4, 8, 8, 0, 0), New Date(year, 4, 10, 17, 0, 0), 100, "6"))
            result.Add(CreateTask("51", "48", "Identify training delivery methodology (computer based training, classroom, etc.)", New Date(year, 4, 8, 8, 0, 0), New Date(year, 4, 9, 17, 0, 0), 100, "6"))
            result.Add(CreateTask("52", "48", "Develop training materials", New Date(year, 5, 7, 15, 0, 0), New Date(year, 5, 28, 15, 0, 0), 0, "6"))
            result.Add(CreateTask("53", "48", "Conduct training usability study", New Date(year, 5, 28, 15, 0, 0), New Date(year, 6, 3, 15, 0, 0), 0, "6"))
            result.Add(CreateTask("54", "48", "Finalize training materials", New Date(year, 6, 3, 15, 0, 0), New Date(year, 6, 6, 15, 0, 0), 0, "6"))
            result.Add(CreateTask("55", "48", "Develop training delivery mechanism", New Date(year, 6, 6, 15, 0, 0), New Date(year, 6, 10, 15, 0, 0), 0, "6"))
            result.Add(CreateTask("56", "48", "Training materials complete", New Date(year, 6, 10, 15, 0, 0), New Date(year, 6, 10, 15, 0, 0), 0, ""))
            result.Add(CreateTask("57", "0", "Documentation", New Date(year, 4, 8, 8, 0, 0), New Date(year, 5, 20, 12, 0, 0), 0, ""))
            result.Add(CreateTask("58", "57", "Develop Help specification", New Date(year, 4, 8, 8, 0, 0), New Date(year, 4, 8, 17, 0, 0), 80, "7"))
            result.Add(CreateTask("59", "57", "Develop Help system", New Date(year, 4, 22, 13, 0, 0), New Date(year, 5, 13, 12, 0, 0), 0, "7"))
            result.Add(CreateTask("60", "57", "Review Help documentation", New Date(year, 5, 13, 13, 0, 0), New Date(year, 5, 16, 12, 0, 0), 0, "7"))
            result.Add(CreateTask("61", "57", "Incorporate Help documentation feedback", New Date(year, 5, 16, 13, 0, 0), New Date(year, 5, 20, 12, 0, 0), 0, "7"))
            result.Add(CreateTask("62", "57", "Develop user manuals specifications", New Date(year, 4, 8, 8, 0, 0), New Date(year, 4, 9, 17, 0, 0), 65, "7"))
            result.Add(CreateTask("63", "57", "Develop user manuals", New Date(year, 4, 22, 13, 0, 0), New Date(year, 5, 13, 12, 0, 0), 0, "7"))
            result.Add(CreateTask("64", "57", "Review all user documentation", New Date(year, 5, 13, 13, 0, 0), New Date(year, 5, 15, 12, 0, 0), 0, "7"))
            result.Add(CreateTask("65", "57", "Incorporate user documentation feedback", New Date(year, 5, 15, 13, 0, 0), New Date(year, 5, 17, 12, 0, 0), 0, "7"))
            result.Add(CreateTask("66", "57", "Documentation complete", New Date(year, 5, 20, 12, 0, 0), New Date(year, 5, 20, 12, 0, 0), 0, ""))
            result.Add(CreateTask("67", "0", "Pilot", New Date(year, 3, 18, 13, 0, 0), New Date(year, 6, 24, 15, 0, 0), 22, ""))
            result.Add(CreateTask("68", "67", "Identify test group", New Date(year, 3, 18, 13, 0, 0), New Date(year, 3, 19, 12, 0, 0), 100, "2"))
            result.Add(CreateTask("69", "67", "Develop software delivery mechanism", New Date(year, 3, 19, 13, 0, 0), New Date(year, 3, 20, 12, 0, 0), 100, ""))
            result.Add(CreateTask("70", "67", "Install/deploy software", New Date(year, 6, 13, 15, 0, 0), New Date(year, 6, 14, 15, 0, 0), 0, "8"))
            result.Add(CreateTask("71", "67", "Obtain user feedback", New Date(year, 6, 14, 15, 0, 0), New Date(year, 6, 21, 15, 0, 0), 0, "8"))
            result.Add(CreateTask("72", "67", "Evaluate testing information", New Date(year, 6, 21, 15, 0, 0), New Date(year, 6, 24, 15, 0, 0), 0, "8"))
            result.Add(CreateTask("73", "67", "Pilot complete", New Date(year, 6, 24, 15, 0, 0), New Date(year, 6, 24, 15, 0, 0), 0, ""))
            result.Add(CreateTask("74", "0", "Deployment", New Date(year, 6, 24, 15, 0, 0), New Date(year, 7, 1, 15, 0, 0), 0, ""))
            result.Add(CreateTask("75", "74", "Determine final deployment strategy", New Date(year, 6, 24, 15, 0, 0), New Date(year, 6, 25, 15, 0, 0), 0, "8"))
            result.Add(CreateTask("76", "74", "Develop deployment methodology", New Date(year, 6, 25, 15, 0, 0), New Date(year, 6, 26, 15, 0, 0), 0, "8"))
            result.Add(CreateTask("77", "74", "Secure deployment resources", New Date(year, 6, 26, 15, 0, 0), New Date(year, 6, 27, 15, 0, 0), 0, "8"))
            result.Add(CreateTask("78", "74", "Train support staff", New Date(year, 6, 27, 15, 0, 0), New Date(year, 6, 28, 15, 0, 0), 0, "8"))
            result.Add(CreateTask("79", "74", "Deploy software", New Date(year, 6, 28, 15, 0, 0), New Date(year, 7, 1, 15, 0, 0), 0, "8"))
            result.Add(CreateTask("80", "74", "Deployment complete", New Date(year, 7, 1, 15, 0, 0), New Date(year, 7, 1, 15, 0, 0), 0, ""))
            result.Add(CreateTask("81", "0", "Post Implementation Review", New Date(year, 7, 1, 15, 0, 0), New Date(year, 7, 4, 15, 0, 0), 0, ""))
            result.Add(CreateTask("82", "81", "Document lessons learned", New Date(year, 7, 1, 15, 0, 0), New Date(year, 7, 2, 15, 0, 0), 0, "2"))
            result.Add(CreateTask("83", "81", "Distribute to team members", New Date(year, 7, 2, 15, 0, 0), New Date(year, 7, 3, 15, 0, 0), 0, "2"))
            result.Add(CreateTask("84", "81", "Create software maintenance team", New Date(year, 7, 3, 15, 0, 0), New Date(year, 7, 4, 15, 0, 0), 0, "2"))
            result.Add(CreateTask("85", "81", "Post implementation review complete", New Date(year, 7, 4, 15, 0, 0), New Date(year, 7, 4, 15, 0, 0), 0, ""))
            result.Add(CreateTask("86", "0", "Software development template complete", New Date(year, 7, 4, 15, 0, 0), New Date(year, 7, 4, 15, 0, 0), 0, ""))

            Return result
        End Function
        Public Shared Function CreateTask(ByVal id As String, ByVal parentid As String, ByVal subject As String, ByVal start As Date, ByVal [end] As Date, ByVal percent As Integer, ByVal resources As String) As Task
            Dim task = New Task()
            task.ID = id
            task.ParentID = parentid
            task.Subject = subject
            task.StartDate = start
            task.EndDate = [end]
            task.PercentComplete = percent
            task.Employees = resources
            Return task
        End Function
        Private Shared Function CreateDependencies() As List(Of Dependency)
            Dim result = New List(Of Dependency)()
            For i As Integer = 0 To Tasks.Count - 1
                Dim task As Task = Tasks(i)
                If Not String.IsNullOrEmpty(task.ParentID) Then
                    result.Add(New Dependency() With {.ID = CreateUniqueId(), .Type = 0, .ParentID = Tasks(i - 1).ID, .DependentID = task.ID})
                End If
            Next i
            Return result
        End Function
        Private Shared Function CreateResources() As List(Of Resource)
            Dim result = New List(Of Resource)()
            result.Add(New Resource() With {.ID = "1", .Name = "Management"})
            result.Add(New Resource() With {.ID = "2", .Name = "Project Manager"})
            result.Add(New Resource() With {.ID = "3", .Name = "Analyst"})
            result.Add(New Resource() With {.ID = "4", .Name = "Developer"})
            result.Add(New Resource() With {.ID = "5", .Name = "Testers"})
            result.Add(New Resource() With {.ID = "6", .Name = "Trainers"})
            result.Add(New Resource() With {.ID = "7", .Name = "Technical Communicators"})
            result.Add(New Resource() With {.ID = "8", .Name = "Deployment Team"})
            Return result
        End Function
        Private Shared Function CreateResourceAssignments() As List(Of ResourceAssignment)
            Dim result = New List(Of ResourceAssignment)()
            For Each task As Task In Tasks
                If Not String.IsNullOrEmpty(task.Employees) Then
                    Dim empIDs() As String = task.Employees.Split(New Char() { ","c }, StringSplitOptions.RemoveEmptyEntries)

                    For i As Integer = 0 To empIDs.Length - 1
                        result.Add(New ResourceAssignment() With {.ID = CreateUniqueId(), .TaskID = task.ID, .ResourceID = empIDs(i)})
                    Next i
                End If
            Next task
            Return result
        End Function

           Public Shared Sub UpdateTask(ByVal task As Task)
                Dim item As Task = Tasks.FirstOrDefault(Function(c) c.ID.Equals(task.ID))
                item.ParentID = task.ParentID
                item.PercentComplete = task.PercentComplete
                item.StartDate= task.StartDate
                item.EndDate= task.EndDate
                item.Subject = task.Subject
           End Sub

            Public Shared Function InsertTask(ByVal task As Task) As String
                task.ID = CreateUniqueId()
                Tasks.Add(task)
                Return task.ID
            End Function
            Public Shared Sub DeleteTask(ByVal task As Task)
                Dim taskToDelete = Tasks.FirstOrDefault(Function(t) t.ID.Equals(task.ID))
                If taskToDelete IsNot Nothing Then
                    Tasks.Remove(taskToDelete)
                End If
            End Sub
            Public Shared Sub DeleteTaskByKey(ByVal key As String)
                Dim taskToDelete = Tasks.FirstOrDefault(Function(t) t.ID.Equals(key))
                If taskToDelete IsNot Nothing Then
                    Tasks.Remove(taskToDelete)
                End If
            End Sub

            Public Shared Function InsertDependency(ByVal dependency As Dependency) As String
                dependency.ID = CreateUniqueId()
                Dependencies.Add(dependency)
                Return dependency.ID
            End Function
            Public Shared Sub DeleteDependency(ByVal dependency As Dependency)
                Dim dependencyToDelete = Dependencies.FirstOrDefault(Function(t) t.ID.Equals(dependency.ID))
                If dependencyToDelete IsNot Nothing Then
                    Dependencies.Remove(dependencyToDelete)
                End If
            End Sub
            Public Shared Sub DeleteDependencyByKey(ByVal key As String)
                Dim dependencyToDelete = Dependencies.FirstOrDefault(Function(t) t.ID.Equals(key))
                If dependencyToDelete IsNot Nothing Then
                    Dependencies.Remove(dependencyToDelete)
                End If
            End Sub

            Public Shared Sub UpdateResource(ByVal resource As Resource)
                Dim item As Resource = Resources.FirstOrDefault(Function(c) c.ID.Equals(resource.ID))
                item.Name = resource.Name
            End Sub

            Public Shared Function InsertResource(ByVal resource As Resource) As String
                resource.ID = CreateUniqueId()
                Resources.Add(resource)
                Return resource.ID
            End Function
            Public Shared Sub DeleteResource(ByVal resource As Resource)
                Dim resourceToDelete = Resources.FirstOrDefault(Function(t) t.ID.Equals(resource.ID))
                If resourceToDelete IsNot Nothing Then
                    Resources.Remove(resourceToDelete)
                End If
            End Sub

            Public Shared Sub DeleteResourceByKey(ByVal key As String)
                Dim resourceToDelete = Resources.FirstOrDefault(Function(t) t.ID.Equals(key))
                If resourceToDelete IsNot Nothing Then
                    Resources.Remove(resourceToDelete)
                End If
            End Sub

            Public Shared Function InsertResourceAssignment(ByVal resourceAssignment As ResourceAssignment) As String
                resourceAssignment.ID = CreateUniqueId()
                ResourceAssignments.Add(resourceAssignment)
                Return resourceAssignment.ID
            End Function
            Public Shared Sub DeleteResourceAssignment(ByVal resourceAssignment As ResourceAssignment)
                Dim itemToDelete = ResourceAssignments.FirstOrDefault(Function(t) t.ID.Equals(resourceAssignment.ID))
                If itemToDelete IsNot Nothing Then
                    ResourceAssignments.Remove(itemToDelete)
                End If
            End Sub

            Public Shared Sub DeleteResourceAssignmentByKey(ByVal key As String)
                Dim itemToDelete = ResourceAssignments.FirstOrDefault(Function(t) t.ID.Equals(key))
                If itemToDelete IsNot Nothing Then
                    ResourceAssignments.Remove(itemToDelete)
                End If
            End Sub

            Private Shared Function CreateUniqueId() As String
                Return Guid.NewGuid().ToString()
            End Function
    End Class


    Public Class Task
        Public Property ID() As String
        Public Property ParentID() As String
        Public Property Subject() As String
        Public Property Description() As String
        Public Property StartDate() As Date
        Public Property EndDate() As Date
        Public Property PercentComplete() As Integer
        Public Property Employees() As String
    End Class
    Public Class Dependency
        Public Property ID() As String
        Public Property ParentID() As String
        Public Property DependentID() As String
        Public Property Type() As Integer
    End Class
    Public Class Resource
        Public Property ID() As String
        Public Property Name() As String
    End Class
    Public Class ResourceAssignment
        Public Property ID() As String
        Public Property TaskID() As String
        Public Property ResourceID() As String

    End Class
End Namespace
