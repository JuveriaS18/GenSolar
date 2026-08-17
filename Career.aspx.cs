using System;
using System.Text;
using System.Net;
using System.Net.Mail;

public partial class Career : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        // Check if the page is not a postback
        if (!IsPostBack)
        {
            // Your logic for the first page load (if any)
        }
    }
    protected void btnsubmit_Click(object sender, EventArgs e)
    {

        StringBuilder sb = new StringBuilder();
        try
        {
            string mailbody = "";
            System.Net.Mail.MailMessage mailMsg = new System.Net.Mail.MailMessage();
            System.Net.Mail.MailAddress fromAdd = new System.Net.Mail.MailAddress("juveriaphotos18@gmail.com");
            mailMsg.From = fromAdd;

            mailMsg.To.Add("juveriaphotos18@gmail.com"); // Change this to your recipient email
            mailMsg.IsBodyHtml = true;
            mailMsg.Priority = MailPriority.High;

            if (FileUpload1.HasFile)
            {
                mailMsg.Attachments.Add(new Attachment(FileUpload1.PostedFile.InputStream, FileUpload1.FileName));
            }

            mailMsg.Subject = "solar Career Enquiry Detail";
            sb.Append("solar  Career Detail:<br /><br />");
            sb.Append("<table cellspacing='10' style='font-family:Tahoma; color:#000000; font-size: 11pt'>");
            sb.Append("<tr><td> Name : </td><td>" + TextBox1.Text + "</td></tr>");
            sb.Append("<tr><td> Email Id : </td><td>" + TextBox2.Text + "</td></tr>");
            sb.Append("<tr><td> Mobile No : </td><td>" + TextBox3.Text + "</td></tr>");
            sb.Append("<tr><td> Subject : </td><td>" + TextBox4.Text + "</td></tr>");
            sb.Append("<tr><td> Message : </td><td>" + TextBox5.Text + "</td></tr>");



            sb.Append("<tr><td colspan='2'>&nbsp;</td></tr>");
            sb.Append("</table>");

            mailbody = sb.ToString();
            mailMsg.Body = mailbody.Trim();

            System.Net.Mail.SmtpClient smtp = new System.Net.Mail.SmtpClient("smtp.gmail.com", 587);
            smtp.EnableSsl = true;
            smtp.UseDefaultCredentials = false;

            smtp.Credentials = new System.Net.NetworkCredential("juveriaphotos18@gmail.com", "citstcqoekhexihy"); // Replace with valid credentials

            smtp.Send(mailMsg);

            // Clear form fields after successful submission
            TextBox1.Text = "";
            TextBox2.Text = "";
            TextBox3.Text = "";
            TextBox4.Text = "";
            TextBox5.Text = "";




            Response.Write(@"<script language='javascript'>alert('Details Sent Successfully!');</script>");
        }
        catch (Exception ex)
        {
            Response.Write(@"<script language='javascript'>alert('Oops! Please Try Again.');</script>");
        }
    }
}