Public Class LoginForm

    Private reSecond As Integer = 60
    Private Sub Button1_Click(sender As Object, e As EventArgs) Handles Button1.Click
        If TextBox2.Text = "admin" And TextBox1.Text = "1234" Then
            MessageBox.Show("تم تسجيل الدخول بنجاح")
            Timer1.Stop()
            Form1.Show()
            Me.Hide()
        Else
            MessageBox.Show("اسم المستخدم او كلمة المرور غير صحيحة")
        End If
    End Sub

    Private Sub LoginForm_Load(sender As Object, e As EventArgs) Handles MyBase.Load
        reSecond = 60
        Button2.Enabled = False
        Timer1.Start()
    End Sub

    Private Sub Timer1_Tick(sender As Object, e As EventArgs) Handles Timer1.Tick
        reSecond -= 1
        Label4.Text = "الوقت المتبقي: " &
                      reSecond.ToString() &
                      "ثانية"
        If reSecond <= 0 Then
            Timer1.Stop()
            TextBox2.Enabled = False
            TextBox1.Enabled = False
            Button1.Enabled = False
            Button2.Enabled = True
            MessageBox.Show("انتهت مهلة تسجيل دخول")
        End If
    End Sub

    Private Sub Button2_Click(sender As Object, e As EventArgs) Handles Button2.Click
        reSecond = 60
        Label4.Text = "الوقت المتبقي: 60 ثانية"
        TextBox1.Enabled = True
        TextBox2.Enabled = True
        Button1.Enabled = True
        TextBox1.Clear()
        TextBox2.Clear()
        Button2.Enabled = False
        TextBox1.Focus()
        Timer1.Start()
    End Sub
End Class