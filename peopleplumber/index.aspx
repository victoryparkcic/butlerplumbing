<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="index.aspx.cs" Inherits="butlerplumbing.index" %>

       <html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Plumbing & Heating Services | AC Heating & Plumbing</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <style>
        /* Basic reset */
        *, *::before, *::after {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
        }

        body {
            font-family: Arial, Helvetica, sans-serif;
            line-height: 1.6;
            color: #333;
            background-color: #ffffff;
        }

        a {
            color: #005d9b;
            text-decoration: none;
        }

        a:hover {
            text-decoration: underline;
        }

        /* Logo container at top */
        .logo-container {
            text-align: center;
            padding: 20px 10px;
            background: #fff;
        }

        .logo-container img {
            max-width: 90%;
            height: auto;
            width: 200px;
            max-height: 280px;
        }

        /* Header */
        .top-bar {
            background: #005d9b;
            color: #fff;
            padding: 4px 10px;
            font-size: 0.9rem;
            text-align: right;
        }

        .top-bar a {
            color: #fff;
        }

        /* Navigation Bar */
        .navbar {
            background: #fff;
            border-bottom: 2px solid #005d9b;
            padding: 15px 20px;
            position: relative;
            z-index: 10;
        }

        .navbar-content {
            max-width: 1200px;
            margin: 0 auto;
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 20px;
        }

        .navbar-logo {
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .navbar-logo img {
            height: 50px;
            width: auto;
        }

        .logo-text {
            font-size: 1.5rem;
            font-weight: bold;
            color: #005d9b;
            text-transform: uppercase;
        }

        .navbar-contact {
            display: flex;
            gap: 30px;
            align-items: center;
            flex-wrap: wrap;
        }

        .contact-item {
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .contact-item i {
            color: #005d9b;
            font-size: 1.2rem;
        }

        .contact-item a {
            color: #333;
            font-weight: 600;
            font-size: 0.95rem;
        }

        .contact-item a:hover {
            color: #005d9b;
            text-decoration: none;
        }

header {
    position: relative;
    overflow: hidden;
    height: 300px; /* ← change this value */
}

header .header-bg {
    position: absolute;
    top: 0;
    left: 0;
    width: 100%;
    height: 100%; /* fills the header height */
    object-fit: cover;
    z-index: 1;
}

        /* Nav */
        nav ul {
            list-style: none;
            display: flex;
            gap: 15px;
            font-size: 0.95rem;
            flex-wrap: wrap;
        }

        nav li {
            position: relative;
        }

        nav a {
            font-weight: bold;
            text-transform: uppercase;
            font-size: 0.9rem;
        }

        /* Main layout */
        main {
            max-width: 1100px;
            margin: 0 auto;
            padding: 20px 10px 40px;
        }

        .page-title {
            margin-bottom: 10px;
        }

        .page-title h1 {
            font-size: 2rem;
            color: #333;
        }

        .call-today {
            margin-bottom: 25px;
            font-size: 0.95rem;
        }

        .call-today strong {
            font-size: 1.1rem;
            color: #005d9b;
        }

        /* Intro section */
        .intro {
            margin-bottom: 30px;
        }

        .intro h2 {
            font-size: 1.5rem;
            margin-bottom: 5px;
        }

        .intro h5 {
            text-transform: uppercase;
            font-size: 0.9rem;
            color: #777;
            margin-bottom: 10px;
        }

        .intro p {
            margin-bottom: 8px;
        }

        /* Services grid */
        .services-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(260px, 1fr));
            gap: 25px;
            margin-bottom: 40px;
        }

        .service-card {
            border: 1px solid #eee;
            padding: 15px;
            background: #fafafa;
        }

        .service-card h3 a {
            font-size: 1.1rem;
            color: #005d9b;
        }

        .service-card p {

            margin: 10px 0;
            font-size: 0.95rem;
        }

        .service-card .service-cta {
            margin-top: 8px;
            font-size: 0.9rem;
            color: #555;
        }

        /* Hire an expert */
        .hire-expert {
            border-top: 1px solid #eee;
            padding-top: 20px;
            margin-top: 10px;
            margin-bottom: 30px;
        }

        .hire-expert h4 {
            margin-bottom: 5px;
            font-size: 1.05rem;
            text-transform: uppercase;
        }

        .hire-expert strong {
            font-size: 1.1rem;
            color: #005d9b;
        }

        /* Sidebar / footer style block (simple) */
        .bottom-services {
            border-top: 1px solid #eee;
            padding-top: 20px;
            margin-top: 20px;
        }

        .bottom-services h3 {
            margin-bottom: 10px;
        }

        .bottom-services ul {
            list-style: none;
            columns: 2;
            column-gap: 40px;
            max-width: 500px;
        }

        .bottom-services li {
            margin-bottom: 6px;
            font-size: 0.95rem;
        }

        footer {
            margin-top: 40px;
            border-top: 1px solid #ddd;
            padding: 15px 10px;
            font-size: 0.85rem;
            color: #555;
            text-align: center;
        }

        footer a {
            color: #005d9b;
        }

        /* Responsive tweaks */
        @media (max-width: 700px) {
            .logo-container {
                padding: 15px 10px;
            }

            .logo-container img {
                width: 220px;
                max-height: 220px;
            }

            .navbar-content {
                flex-direction: column;
                align-items: flex-start;
                gap: 15px;
            }

            .navbar-contact {
                flex-direction: column;
                gap: 10px;
                align-items: flex-start;
            }

            .header-inner {
                flex-direction: column;
                align-items: flex-start;
                gap: 10px;
            }

            nav ul {
                gap: 10px;
            }

            .bottom-services ul {
                columns: 1;
            }

            .page-title h1 {
                font-size: 1.6rem;
            }

            .logo-text {
                font-size: 1.2rem;
            }
        }
    </style>
</head>
<body>

    <!-- Logo at top center -->
    <div class="logo-container">
        <img src="images/bp_logo4.png" alt="Butler Plumbing Logo" />
    </div>

    <!-- Contact Bar -->
    <div class="top-bar">
        <span>📞</span>
        <a href="tel:07979844854">07979 844 854</a><br/>
        <span>📧</span>
        <a href="mailto:info@butlerplumbing.co.uk">info@butlerplumbing.co.uk</a>
    </div>

<header>
    <img class="header-bg" src="images/bath1.jpg" alt="">
    <div class="header-inner">
    </div>
</header>
      
        <div class="top-bar">
    </div>

    <main id="content">

        <section class="page-title">
            <h1>Plumbing &amp; Heating Services</h1>
        </section>



        <section class="intro">
            <h5><a href="#">Professionals You Can Rely On</a></h5>
            <p>
                At Butler Plumbing & Heating, we provide high‑quality plumbing, heating, and gas engineering services. Whether you’re planning a new bathroom, need a boiler installation, or require fast, reliable repairs, our fully qualified and Gas Safe registered engineer delivers workmanship you can trust.
            </p>
            <p>
                We take pride in offering clear communication, honest advice, and a friendly, professional service from start to finish. If you have a question about any of our services—or you can’t find exactly what you’re looking for, we’re always happy to provide expert guidance tailored to your needs.
            </p>
        </section>

        <section class="services-grid">

    <article class="service-card">
        <img src="images/boiler.jpg" alt="Boiler servicing" style="width:100%; height:auto; margin-bottom:10px;">
        <h3><a href="#">Boiler Servicing</a></h3>
        <p>
            Annual boiler servicing helps keep your system running safely and efficiently.
            We check key components and highlight any issues before they become costly problems.
        </p>
        <p class="service-cta">
            Call us today to discuss boiler servicing with AC Heating &amp; Plumbing.
        </p>
    </article>

    <article class="service-card">
        <img src="images/boiler2.png" alt="Boiler replacement" style="width:100%; height:auto; margin-bottom:10px;">
        <h3><a href="boilersevice.aspx">Boiler Replacement</a></h3>
        <p>
            If your boiler is old, unreliable or keeps breaking down, it may be time for a replacement.
            We supply and fit modern, efficient boilers to suit your home and budget.
        </p>
        <p class="service-cta">
            Call us today to discuss boiler replacement with AC Heating &amp; Plumbing.
        </p>
    </article>

    <article class="service-card">
        <img src="images/bathroom.png" alt="Bathroom fitting" style="width:100%; height:auto; margin-bottom:10px;">
        <h3><a href="#">Bathroom Fitting</a></h3>
        <p>
            From simple updates to complete refurbishments, we offer a full bathroom installation service.
            We handle plumbing, fixtures and finishes to create a space that works for you.
        </p>
        <p class="service-cta">
            Call us today to discuss bathroom fitting with AC Heating &amp; Plumbing.
        </p>
    </article>

    <article class="service-card">
        <img src="images/plumbing1.png" alt="General plumbing" style="width:100%; height:auto; margin-bottom:10px;">
        <h3><a href="#">General Plumbing</a></h3>
        <p>
            Dripping taps, broken toilets, noisy pipes or leaks – no job is too small.
            Our plumbers can quickly diagnose and repair everyday plumbing problems.
        </p>
        <p class="service-cta">
            Call us today to discuss general plumbing with AC Heating &amp; Plumbing.
        </p>
    </article>

    <article class="service-card">
        <img src="images/underfloor.png" alt="Underfloor heating" style="width:100%; height:auto; margin-bottom:10px;">
        <h3><a href="#">Underfloor Heating</a></h3>
        <p>
            Underfloor heating offers comfortable, even warmth and frees up wall space.
            We can design and install systems for new builds, extensions and refurbishments.
        </p>
        <p class="service-cta">
            Call us today to discuss underfloor heating with AC Heating &amp; Plumbing.
        </p>
    </article>

    <article class="service-card">
        <img src="images/powerflush.png" alt="Power flushing" style="width:100%; height:auto; margin-bottom:10px;">
        <h3><a href="#">Power Flushing</a></h3>
        <p>
            Cold spots on radiators or noisy systems can be signs of sludge and debris.
            A power flush cleans your central heating to improve performance and efficiency.
        </p>
        <p class="service-cta">
            Call us today to discuss power flushing with AC Heating &amp; Plumbing.
        </p>
    </article>


    <article class="service-card">
        <img src="images/smartheating.png" alt="Smart thermostats" style="width:100%; height:auto; margin-bottom:10px;">
        <h3><a href="#">Smart Thermostats</a></h3>
        <p>
            Take control of your heating from your phone with a smart thermostat.
            We can install and set up systems that work with your existing boiler.
        </p>
        <p class="service-cta">
            Call us today to discuss smart heating controls.
        </p>
    </article>

    <article class="service-card">
        <img src="images/watersoftener.png" alt="Water softeners" style="width:100%; height:auto; margin-bottom:10px;">
        <h3><a href="#">Water Softeners</a></h3>
        <p>
            Hard water can cause limescale in pipes, boilers and appliances.
            A water softener helps protect your system and can make cleaning easier.
        </p>
        <p class="service-cta">
            Call us today to discuss water softener installation.
        </p>
    </article>

</section>

            <div class="top-bar">
        <span>Call us today: <a href="tel:07979844854">07979 844 854</a> </span>
    </div>




		<!--	<div class="container-fluid px-0 background--9 py-5" style="text-align: center">
                    <div class="container " style="">
                        <div class="storefront row justify-content-center">
                            <div class="col-11 col-lg-10 col-xl-8"></BR>
                           <div class="trustpilot-widget" data-locale="en-GB" data-template-id="5419b6a8b0d04a076446a9ad" data-businessunit-id="61696f75a308ed001d65026c" data-style-height="40px" data-style-width="100%" data-theme="light" data-min-review-count="50">

  <a href="https://uk.trustpilot.com/review/peoplemortgage.co.uk" target="_blank" ><img src="images/trustpilot2.png" ; style="height: 100px" ; /></a>
</div>
								</BR></br>

                            </div>
                        </div>
                    </div>
                </div>-->
			<div class="spacer"></div>
			<div class="spacer hidden-xs"></div>
	

	<!--	<div class="background--white">
			<div class="spacer visible-xs"></div>
			<div class="spacer--1 hidden-xs"></div>

			<div class="container-fluid">
				<div class="row">
					<div class="col-xs-12">
						<h2>Quick &amp; Simple Mortgage Advice - Online &amp; Over The Phone</h2>
						<div class="row">
							<div class="col-xs-12 col-sm-4">
								<p>
									Do you want a mortgage but don't want to spend hours on comparison sites and still
									not know if you have the best deal? Do you want the best rate available but don't
									want to spend hours traipsing up and down the high street? Do you want professional
									advice but don't want to spend hours being interrogated by a bank?
								</p>
							</div>
							<div class="col-xs-12 col-sm-4">
								<p>
									At onlinemortgageadvice.co.uk we will get you mortgage quotes and a decision in
									principle within a matter of minutes – completely free of charge! We will handle
									your enquiry immediately as we discuss your options over the phone and via email so
									there is no need to wait weeks for an appointment.
								</p>
							</div>
							<div class="col-xs-12 col-sm-4">
								<p>
									If you like your quote, we'll send you the mortgage documentation and start
									processing your application immediately. You will receive the same expert advice as
									you would receive in person but managing the process online and over the phone
									ensures the process is much simpler and, more importantly, quicker.
								</p>
							</div>
						</div>
					</div>
				</div>
			</div>

			<div class="spacer visible-xs"></div>
			<div class="spacer--1 hidden-xs"></div>
		</div>
			-->
				

	</main>


	<footer class="footer" id="footer" role="contentinfo">
	<div class="container-fluid">
		<div class="row">
			<div class="col-xs-12 col-sm-12">
				<h4>&copy; BUTLER PLUMBING| Tel: <a href="tel:07979844854">07979 844 854</a> |
					Email: <a color: white; href="mailto:info@butlerplumbing.co.uk">info@butlerplumbing.co.uk</a>
				
				</h4>

				<p>BUTLER PLUMBING AND HEATING - Fully qualified plumbing, heating and gas engineers.</p>

				<p>&nbsp;</p>

			<!--	<p><a href="/index.html">Privacy Policy</a></p>-->
			</div>
		</div>
	</div>
</footer>


	

<%--	      <script src="https://www.google.com/recaptcha/api.js?onload=renderRecaptcha&render=explicit" async defer></script>
    <script type="text/javascript">
        var your_site_key = '6Lchn3UlAAAAAPqN2i7v4CT5o90VmsAtdqzTj9hI';
        var renderRecaptcha = function () {
            grecaptcha.render('ReCaptchContainer', {
                'sitekey': '6Lchn3UlAAAAAPqN2i7v4CT5o90VmsAtdqzTj9hI',
                'callback': reCaptchaCallback,
                theme: 'light', //light or dark
                type: 'image',// image or audio
                size: 'normal'//normal or compact
            });
        };
        var reCaptchaCallback = function (response) {
            if (response !== '') {
                document.getElementById('lblMessage1').innerHTML = "";
            }
        };
    </script>--%>


</body>
</html>





