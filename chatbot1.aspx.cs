using System;
using System.IO;
using System.Net;

public partial class Chatbot : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        string userMessage = Request.QueryString["message"];

        if (!string.IsNullOrEmpty(userMessage))
        {
            try
            {
                string apiKey = "AIzaSyBLZVFrx6J3Pie81lCKMZhIWqT2hdlVxOg";

                string url = "https://generativelanguage.googleapis.com/v1/models/gemini-2.5-flash:generateContent?key=" + apiKey;

                userMessage = userMessage.Replace("\"", "\\\"");

                string jsonData = "{ \"contents\": [ { \"parts\": [ { \"text\": \"You are a solar assistant. Answer briefly. User: " + userMessage + "\" } ] } ] }";

                var request = (HttpWebRequest)WebRequest.Create(url);
                request.Method = "POST";
                request.ContentType = "application/json";

                using (var writer = new StreamWriter(request.GetRequestStream()))
                {
                    writer.Write(jsonData);
                }

                string result = "";

                using (var response = (HttpWebResponse)request.GetResponse())
                using (var reader = new StreamReader(response.GetResponseStream()))
                {
                    result = reader.ReadToEnd();
                }

                Response.ContentType = "application/json";
                Response.Write(result);
            }
            catch (Exception ex)
            {
                Response.Write("{\"error\":\"" + ex.Message + "\"}");
            }

            Response.End();
        }
    }
}