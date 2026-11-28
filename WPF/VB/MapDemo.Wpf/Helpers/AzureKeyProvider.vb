Imports DevExpress.Xpf.DemoBase.DemoTesting

Namespace MapDemo

    Public Module AzureKeyProvider

        Const key As String = "AZthBVr2CdN1VgoW5WzajBPnSbUTFyPnFAgAzSbWTlLLTTk0g2pxJQQJ99BEACYeBjFllM6LAAAgAZMP1zAs"

        Const testKey As String = "TestKey"

        Public ReadOnly Property AzureKey As String
            Get
                Return If(DemoTestingHelper.IsTesting, testKey, key)
            End Get
        End Property
    End Module
End Namespace
