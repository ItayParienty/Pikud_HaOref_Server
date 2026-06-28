<%@ Page Title="חמ'ל שליטה מרכזי - פיקוד העורף" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="Pikud_HaOref.DefaultPage" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .dashboard-container {
            text-align: center;
            padding: 5px 0;
            display: flex;
            flex-direction: column;
            gap: 15px;
        }
        .dashboard-header {
            margin-bottom: 5px;
        }
        .dashboard-title {
            color: var(--navy);
            font-size: 20px;
            font-weight: 900;
            margin-bottom: 3px;
        }
        .dashboard-subtitle {
            color: var(--text-mid);
            font-size: 13px;
            max-width: 700px;
            margin: 0 auto;
        }
        
        /* גריד חמ"ל סימטרי ומתוחכם */
        .dashboard-grid {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 12px;
            max-width: 1050px;
            margin: 0 auto;
            width: 100%;
        }

        /* כרטיס איומים ראשי רחב (תופס את כל 4 העמודות) */
        .card-featured {
            grid-column: span 4;
            background: linear-gradient(135deg, #fff 0%, var(--off-white) 100%);
            border: 2px solid var(--orange);
            border-radius: 8px;
            padding: 15px 20px;
            text-align: right;
            display: flex;
            align-items: center;
            justify-content: space-between;
            box-shadow: var(--shadow-sm);
        }
        .featured-info {
            display: flex;
            align-items: center;
            gap: 15px;
        }
        .featured-text-title {
            font-size: 16px;
            font-weight: 900;
            color: var(--navy);
            margin-bottom: 2px;
        }
        .featured-text-desc {
            font-size: 12px;
            color: var(--text-mid);
        }

        /* כרטיסים רגילים בשורה התחתונה (כל אחד תופס עמודה אחת) */
        .dashboard-card {
            background: var(--white);
            border: 1px solid var(--border);
            border-radius: 8px;
            padding: 12px;
            text-align: right;
            box-shadow: var(--shadow-sm);
            transition: transform 0.2s, border-color 0.2s;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
            min-height: 130px;
        }
        .dashboard-card:hover {
            border-color: var(--navy-light);
            transform: translateY(-2px);
            box-shadow: var(--shadow-md);
        }
        .card-top {
            display: flex;
            align-items: center;
            gap: 8px;
            margin-bottom: 6px;
        }
        .card-icon {
            font-size: 18px;
            background: var(--off-white);
            width: 30px;
            height: 30px;
            display: flex;
            align-items: center;
            justify-content: center;
            border-radius: 50%;
            border: 1px solid var(--border);
            flex-shrink: 0;
        }
        .card-title {
            font-size: 14px;
            font-weight: 700;
            color: var(--navy);
        }
        .card-desc {
            font-size: 11px;
            color: var(--text-light);
            line-height: 1.4;
            margin-bottom: 10px;
            flex-grow: 1;
        }

        /* כפתורים וקישורים */
        .card-actions {
            display: flex;
            gap: 6px;
        }
        .btn-card {
            display: block;
            text-align: center;
            padding: 5px;
            font-size: 11px;
            font-weight: 700;
            text-decoration: none;
            border-radius: 4px;
            transition: 0.2s;
            width: 100%;
        }
        .btn-main {
            background: var(--navy-mid);
            color: var(--white) !important;
        }
        .btn-main:hover {
            background: var(--navy-light);
        }
        .btn-featured {
            background: var(--orange);
            color: var(--white) !important;
            padding: 8px 16px;
            font-size: 12px;
        }
        .btn-featured:hover {
            background: var(--orange-hot);
        }
        .btn-sub {
            background: var(--off-white);
            color: var(--text-dark) !important;
            border: 1px solid var(--border);
        }
        .btn-sub:hover {
            background: var(--border);
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="dashboard-container">
        <div class="dashboard-header">
            <div class="dashboard-title">מערכת ניהול ובקרת איומים לאומית</div>
            <div class="dashboard-subtitle">ממשק חמ"ל מרכזי לסנכרון נתוני איומים, ניהול אירועים מורכבים, פריסת צוותים והקצאת משאבים אופרטיבית.</div>
        </div>

        <div class="dashboard-grid">
            
            <div class="card-featured">
                <div class="featured-info">
                    <div class="card-icon" style="border-color: var(--orange); background: rgba(232,93,4,0.05); font-size: 22px; width: 44px; height: 44px;">🚨</div>
                    <div>
                        <div class="featured-text-title">ניהול התרעות ואיומים בזמן אמת (Threat)</div>
                        <div class="featured-text-desc">מוקד הבקרה המרכזי למעקב אחר איומים מדווחים במערכת, סינון נתוני סיכונים לפי חומרה, אזור וסטטוס הפצה.</div>
                    </div>
                </div>
                <div class="card-actions" style="width: auto; gap: 10px;">
                    <a href="Alerts.aspx" class="btn-card btn-main btn-featured">לוח התרעות פעיל</a>
                    <a href="AddAlert.aspx" class="btn-card btn-sub" style="padding: 8px 16px;">➕ הוספת התרעה</a>
                </div>
            </div>

            <div class="dashboard-card">
                <div>
                    <div class="card-top">
                        <div class="card-icon">🔥</div>
                        <div class="card-title">אירועי חירום</div>
                    </div>
                    <div class="card-desc">ריכוז אירועי החירום הפעילים בחמ"ל, זמני פעילות ומעקב טיפול.</div>
                </div>
                <div class="card-actions">
                    <a href="Event.aspx" class="btn-card btn-main">ניהול אירועים (Event)</a>
                </div>
            </div>

            <div class="dashboard-card">
                <div>
                    <div class="card-top">
                        <div class="card-icon">👥</div>
                        <div class="card-title">צוותי כוננות</div>
                    </div>
                    <div class="card-desc">ניהול מחלקות תגובה, כוננות שטח, זמני הגעה (ETA) ומיקומי בסיסים.</div>
                </div>
                <div class="card-actions">
                    <a href="Team.aspx" class="btn-card btn-main">מערך צוותים (Team)</a>
                </div>
            </div>

            <div class="dashboard-card">
                <div>
                    <div class="card-top">
                        <div class="card-icon">📦</div>
                        <div class="card-title">מלאי משאבים</div>
                    </div>
                    <div class="card-desc">בקרה על מחסנים לוגיסטיים, שמישות ציוד וכמויות מלאי זמינות.</div>
                </div>
                <div class="card-actions">
                    <a href="Resources.aspx" class="btn-card btn-main">מלאי משאבים (Resources)</a>
                </div>
            </div>

            <div class="dashboard-card">
                <div>
                    <div class="card-top">
                        <div class="card-icon">🚑</div>
                        <div class="card-title">פעילות כוחות</div>
                    </div>
                    <div class="card-desc">תיעוד דיווחי פעילות מבצעית, נ"צ גיאוגרפי וסנכרון מול האיומים.</div>
                </div>
                <div class="card-actions">
                    <a href="Response.aspx" class="btn-card btn-main">דיווח כוחות (Response)</a>
                </div>
            </div>

        </div>
    </div>
</asp:Content>