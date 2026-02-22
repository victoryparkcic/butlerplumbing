using MimeKit;
using System;
using MailKit.Net.Smtp;
using MailKit;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using Newtonsoft.Json.Linq;
using System.Configuration;
using System.Net;
using System.IO;


namespace butlerplumbing
{
    public partial class index : System.Web.UI.Page

    {

        public string errMsg = "";

        protected void Page_Load(object sender, EventArgs e)
        { }

        protected void BtnGetMortgage_Click(object sender, EventArgs e)
        {

        }


        //public bool IsReCaptchValid()
        //{
        //    var result = false;
        //    var captchaResponse = Request.Form["g-recaptcha-response"];
        //    var secretKey = "6Lchn3UlAAAAAC-ifbroLw2ZuXP5YGpj8FkhuupD";
        //    var apiUrl = "https://www.google.com/recaptcha/api/siteverify?secret={0}&response={1}";
        //    var requestUri = string.Format(apiUrl, secretKey, captchaResponse);
        //    var request = (HttpWebRequest)WebRequest.Create(requestUri);

        //    using (WebResponse response = request.GetResponse())
        //    {
        //        using (StreamReader stream = new StreamReader(response.GetResponseStream()))
        //        {
        //            JObject jResponse = JObject.Parse(stream.ReadToEnd());
        //            var isSuccess = jResponse.Value<bool>("success");
        //            result = (isSuccess) ? true : false;
        //        }
        //    }
        //    return result;
        //}


    }


}