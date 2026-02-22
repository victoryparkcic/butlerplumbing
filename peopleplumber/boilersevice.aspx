<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="boilersevice.aspx.cs" Inherits="butlerplumbing.boilersevice" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="UTF-8">
    <title>Boiler Service | Butler Plumbing &amp; Heating</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <meta name="description" content="Full boiler service by Butler Plumbing & Heating. Safe, efficient and reliable heating with clear, upfront pricing.">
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
    
    <style>
        :root {
            --primary: #0b2b4c;
            --accent: #f58220;
            --light: #f5f7fa;
            --text: #222;
        }

        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
        }

        body {
            font-family: Arial, Helvetica, sans-serif;
            color: var(--text);
            background: #ffffff;
            line-height: 1.6;
        }

        header {
            background: var(--primary);
            color: #fff;
            padding: 1.5rem 1rem;
        }

            header .container {
                max-width: 1100px;
                margin: 0 auto;
                display: flex;
                flex-wrap: wrap;
                align-items: center;
                justify-content: space-between;
                gap: 1rem;
            }

            header h1 {
                font-size: 1.6rem;
                letter-spacing: 0.05em;
            }

            header p {
                font-size: 0.95rem;
                opacity: 0.9;
            }

        .cta-phone {
            font-weight: bold;
            font-size: 1rem;
        }

            .cta-phone a {
                color: #fff;
                text-decoration: none;
            }

        .hero {
            background: var(--light);
            padding: 2.5rem 1rem;
        }

            .hero .container {
                max-width: 1100px;
                margin: 0 auto;
                display: grid;
                grid-template-columns: minmax(0, 2fr) minmax(0, 1.5fr);
                gap: 2rem;
                align-items: center;
            }

            .hero h2 {
                font-size: 2rem;
                color: var(--primary);
                margin-bottom: 0.75rem;
            }

            .hero h3 {
                font-size: 1.1rem;
                color: var(--accent);
                margin-bottom: 1rem;
            }

            .hero p {
                margin-bottom: 1rem;
            }

            .hero ul {
                margin: 0.5rem 0 1.5rem;
                padding-left: 1.2rem;
            }

            .hero li {
                margin-bottom: 0.4rem;
            }

        .btn-primary {
            display: inline-block;
            background: var(--accent);
            color: #fff;
            padding: 0.8rem 1.4rem;
            border-radius: 4px;
            text-decoration: none;
            font-weight: bold;
            font-size: 0.95rem;
        }

            .btn-primary:hover {
                opacity: 0.9;
            }

        .price-box {
            background: #fff;
            border-radius: 8px;
            padding: 1.5rem;
            box-shadow: 0 4px 12px rgba(0,0,0,0.06);
        }

            .price-box h4 {
                font-size: 1.2rem;
                margin-bottom: 0.75rem;
                color: var(--primary);
            }

        .price {
            font-size: 2rem;
            font-weight: bold;
            color: var(--accent);
            margin-bottom: 0.25rem;
        }

        .price-note {
            font-size: 0.9rem;
            color: #666;
            margin-bottom: 1rem;
        }

        .badge {
            display: inline-block;
            background: #e3f2ff;
            color: var(--primary);
            padding: 0.25rem 0.6rem;
            border-radius: 999px;
            font-size: 0.8rem;
            margin-bottom: 0.75rem;
        }

        section {
            padding: 2.5rem 1rem;
        }

            section .container {
                max-width: 1100px;
                margin: 0 auto;
            }

            section h2 {
                font-size: 1.6rem;
                color: var(--primary);
                margin-bottom: 1rem;
            }

        .grid-3 {
            display: grid;
            grid-template-columns: repeat(3, minmax(0, 1fr));
            gap: 1.5rem;
        }

        .card {
            background: #fff;
            border-radius: 8px;
            padding: 1.5rem;
            box-shadow: 0 2px 8px rgba(0,0,0,0.04);
        }

            .card h3 {
                font-size: 1.1rem;
                margin-bottom: 0.5rem;
                color: var(--primary);
            }

            .card p {
                font-size: 0.95rem;
            }

        .highlight {
            border-left: 4px solid var(--accent);
            padding-left: 0.75rem;
            margin-top: 1rem;
        }

        .contact-strip {
            background: var(--primary);
            color: #fff;
            text-align: center;
            padding: 1.8rem 1rem;
        }

            .contact-strip p {
                margin-bottom: 0.75rem;
            }

            .contact-strip a {
                color: #fff;
                text-decoration: none;
                font-weight: bold;
            }

        footer {
            text-align: center;
            font-size: 0.8rem;
            color: #777;
            padding: 1.5rem 1rem 2rem;
        }

        @media (max-width: 800px) {
            .hero .container {
                grid-template-columns: 1fr;
            }

            .grid-3 {
                grid-template-columns: 1fr;
            }

            header .container {
                flex-direction: column;
                align-items: flex-start;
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
        }
        
    </style>

</head>
<body>
    <div class="logo-container">
        <img src="images/bp_logo4.png" alt="Butler Plumbing Logo" />
    </div>
    <form id="form1" runat="server">
        <header>

            <div class="container">
                <div>
                    <h1>Butler Plumbing &amp; Heating</h1>
                    <p>Fully qualified plumber &amp; Gas Safe registered engineer in Addlestone and surrounding areas.</p>
                </div>
                <div class="cta-phone">
                    Call today: <a href="tel:07979844854">07979844854</a>
                </div>
            </div>
        </header>

        <section class="hero">
            <div class="container">
                <div>
                    <h2>Full Boiler Service</h2>
                    <h3>Keep your home safe, efficient and warm all year round</h3>
                    <p>
                        A regular boiler service helps prevent breakdowns, keeps your energy bills under control,
                        and ensures your system is running safely. At Butler Plumbing &amp; Heating, every service
                        is carried out by a fully qualified, Gas Safe registered engineer.
                    </p>
                    <p><strong>Your boiler service typically includes:</strong></p>
                    <ul>
                        <li>Visual inspection of boiler and flue</li>
                        <li>Safety checks for gas and water leaks</li>
                        <li>Cleaning of key components where required</li>
                        <li>Combustion and efficiency testing</li>
                        <li>Checks against manufacturer guidelines</li>
                        <li>Advice on any issues or future maintenance</li>
                    </ul>
                    <a class="btn-primary" href="mailto:info@butlerplumbing.co.uk?subject=Boiler%20Service%20Enquiry">
                        Book your boiler service
                    </a>
                </div>
                <div>
                    <div class="price-box">
                        <span class="badge">Fixed price boiler service</span>
                        <h4>Clear, upfront cost</h4>
                        <p class="price">£110</p>
                        <p class="price-note">Price for a standard domestic boiler service. No hidden call‑out fees.</p>
                        <p>
                            This includes all standard checks, testing and documentation. If any additional parts
                            or repairs are needed, we’ll always discuss options and costs with you first.
                        </p>
                        <div class="highlight">
                            <p><strong>Gas Safe registered</strong> for your peace of mind.</p>
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <section>
            <div class="container">
                <h2>Why service your boiler?</h2>
                <div class="grid-3">
                    <div class="card">
                        <h3>Safety first</h3>
                        <p>
                            Regular servicing helps identify potential issues early, reducing the risk of gas leaks
                            and carbon monoxide problems.
                        </p>
                    </div>
                    <div class="card">
                        <h3>Save on bills</h3>
                        <p>
                            An efficient boiler uses less energy, which can help keep your heating bills under control.
                        </p>
                    </div>
                    <div class="card">
                        <h3>Reduce breakdowns</h3>
                        <p>
                            Spotting wear and tear early can prevent inconvenient and costly breakdowns in the colder months.
                        </p>
                    </div>
                </div>
            </div>
        </section>

        <section>
            <div class="container">
                <h2>Local, reliable and professional</h2>
                <p>
                    Based in Addlestone, Butler Plumbing &amp; Heating provides a friendly, reliable service across the local area.
                    We pride ourselves on clear communication, tidy workmanship and honest advice.
                </p>
                <p style="margin-top:0.75rem;">
                    If you’re unsure whether your boiler is due a service, or you’d like to discuss any heating or plumbing concerns,
                    please get in touch and we’ll be happy to advise.
                </p>
            </div>
        </section>

        <div class="contact-strip">
            <p>Ready to book your boiler service?</p>
            <p>
                Call <a href="tel:07979844854">07979844854</a> or email
                <a href="mailto:info@butlerplumbing.co.uk">info@butlerplumbing.co.uk</a>
            </p>
        </div>

        <footer>
            &copy; Butler Plumbing &amp; Heating – Boiler Service Information Page
        </footer>

    </form>
</body>
</html>
