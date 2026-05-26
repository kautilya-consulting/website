$template = @"
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>{{TITLE}} - Kautilya Consulting</title>
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link href="https://fonts.googleapis.com/css2?family=Cormorant+Garamond:ital,wght@0,300;0,400;0,600;0,700;1,300;1,400&family=DM+Sans:wght@300;400;500;600&display=swap" rel="stylesheet">
  <style>
    :root {
      --gold: #C9A84C;
      --navy: #0A1628;
      --navy-mid: #112240;
      --white: #F5F3EE;
      --text: #C8C2B4;
    }
    *, *::before, *::after { box-sizing: border-box; margin: 0; padding: 0; }
    body { background: var(--navy); color: var(--white); font-family: 'DM Sans', sans-serif; line-height: 1.6; }
    nav { padding: 1.5rem 4rem; display: flex; align-items: center; justify-content: space-between; border-bottom: 1px solid rgba(201, 168, 76, 0.12); background: rgba(10, 22, 40, 0.95); }
    .nav-logo { display: flex; align-items: center; gap: 0.8rem; text-decoration: none; }
    .nav-logo-mark { width: 38px; height: 38px; border: 2px solid var(--gold); transform: rotate(45deg); display: flex; align-items: center; justify-content: center; }
    .nav-logo-mark span { width: 14px; height: 14px; background: var(--gold); display: block; }
    .nav-logo-text { font-family: 'Cormorant Garamond', serif; font-size: 1.3rem; font-weight: 600; color: var(--white); }
    .nav-logo-text span { color: var(--gold); }
    .btn-back { color: var(--gold); text-decoration: none; text-transform: uppercase; font-size: 0.8rem; letter-spacing: 0.1em; }
    
    header { padding: 6rem 4rem; text-align: center; background: radial-gradient(ellipse 60% 60% at center, rgba(30, 58, 95, 0.4) 0%, transparent 100%); }
    .badge { display: inline-block; padding: 0.4rem 1rem; border: 1px solid var(--gold); color: var(--gold); font-size: 0.75rem; text-transform: uppercase; letter-spacing: 0.15em; margin-bottom: 2rem; border-radius: 20px; }
    h1 { font-family: 'Cormorant Garamond', serif; font-size: 3.5rem; font-weight: 300; margin-bottom: 1rem; }
    .desc { font-size: 1.1rem; color: var(--text); max-width: 600px; margin: 0 auto; font-weight: 300; }
    
    .content-area { max-width: 800px; margin: 4rem auto; padding: 0 2rem; min-height: 50vh; }
    .content-area h2 { font-family: 'Cormorant Garamond', serif; font-size: 2rem; color: var(--gold); margin-bottom: 1rem; }
    .content-area p { margin-bottom: 1.5rem; color: var(--text); }
  </style>
</head>
<body>
  <nav>
    <a href="../index.html" class="nav-logo">
      <div class="nav-logo-mark"><span></span></div>
      <div class="nav-logo-text">KAUTILYA<span>.</span></div>
    </a>
    <a href="../index.html#expertise" class="btn-back">← Back to Expertise</a>
  </nav>

  <header>
    <div class="badge">{{BADGE}}</div>
    <h1>{{TITLE}}</h1>
    <p class="desc">{{DESC}}</p>
  </header>

  <main class="content-area">
    <h2>Overview</h2>
    <p>Detailed information and consulting services regarding {{TITLE}} will be populated here.</p>
    <p>Our deep expertise enables banks to leverage the full potential of this module through optimal configurations, customized workflows, and robust integrations.</p>
  </main>

</body>
</html>
"@

$topics = @(
  @{ file="core-banking.html"; title="Core Banking (FCUBS)"; desc="Customer Accounts, Deposits, Loans, General Ledger, Standing Instructions"; badge="Flagship Module" },
  @{ file="trade-finance.html"; title="Trade Finance"; desc="Letters of Credit, Guarantees, Documentary Collections, Bills"; badge="Complex Transactions" },
  @{ file="treasury-fx.html"; title="Treasury & FX"; desc="FX Deals, Money Market, Securities, Derivatives, Repo"; badge="Capital Markets" },
  @{ file="payments.html"; title="Payments (OBPM)"; desc="SWIFT, SEPA, RTGS, ACH, Faster Payments, ISO 20022"; badge="Payment Hubs" },
  @{ file="islamic-banking.html"; title="Islamic Banking"; desc="Murabaha, Ijara, Musharaka, Wakala, AAOIFI Compliance"; badge="Shariah Compliant" },
  @{ file="retail-sme-lending.html"; title="Retail & SME Lending"; desc="Origination, Scoring, Disbursement, Collection, NPA Management"; badge="End-to-End" },
  @{ file="elcm-limits.html"; title="ELCM & Limits"; desc="Enterprise Limits & Collateral Management, Credit Risk"; badge="Risk Module" },
  @{ file="oracle-obdx-obapis.html"; title="Oracle OBDX / OBAPIs"; desc="Digital Banking Experience, Open APIs, Mobile & Internet Banking"; badge="Digital Layer" }
)

foreach ($t in $topics) {
  $content = $template.Replace("{{TITLE}}", $t.title).Replace("{{DESC}}", $t.desc).Replace("{{BADGE}}", $t.badge)
  Set-Content -Path "e:\Kautilya\Final\topics\$($t.file)" -Value $content -Encoding UTF8
}
