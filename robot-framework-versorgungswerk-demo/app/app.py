from flask import Flask, redirect, render_template, request, session, url_for

app = Flask(__name__)
app.secret_key = "portfolio-demo-secret"

USERNAME = "testuser"
PASSWORD = "password123"

members = {}
contributions = []


def login_required():
    return session.get("logged_in") is True


@app.route("/")
def index():
    if login_required():
        return redirect(url_for("members_page"))
    return redirect(url_for("login"))


@app.route("/login", methods=["GET", "POST"])
def login():
    error = None
    if request.method == "POST":
        username = request.form.get("username", "")
        password = request.form.get("password", "")
        if username == USERNAME and password == PASSWORD:
            session["logged_in"] = True
            return redirect(url_for("members_page"))
        error = "Benutzername oder Passwort ist falsch."
    return render_template("login.html", error=error)


@app.route("/logout")
def logout():
    session.clear()
    return redirect(url_for("login"))


@app.route("/test/reset")
def reset_test_data():
    # Hilft Robot-Tests, reproduzierbar mit leerem Datenbestand zu starten.
    members.clear()
    contributions.clear()
    session.clear()
    return redirect(url_for("login"))


@app.route("/members", methods=["GET", "POST"])
def members_page():
    if not login_required():
        return redirect(url_for("login"))

    error = None
    success = None
    found_member = None

    if request.method == "POST":
        action = request.form.get("action")

        if action == "create":
            first_name = request.form.get("first_name", "").strip()
            last_name = request.form.get("last_name", "").strip()
            profession = request.form.get("profession", "").strip()
            member_number = request.form.get("member_number", "").strip()

            if not all([first_name, last_name, profession, member_number]):
                error = "Bitte alle Pflichtfelder ausfüllen."
            elif member_number in members:
                error = "Mitgliedsnummer ist bereits vergeben."
            else:
                members[member_number] = {
                    "first_name": first_name,
                    "last_name": last_name,
                    "profession": profession,
                    "member_number": member_number,
                }
                success = "Mitglied wurde angelegt."

        elif action == "search":
            member_number = request.form.get("search_member_number", "").strip()
            found_member = members.get(member_number)
            if not found_member:
                error = "Kein Mitglied mit dieser Mitgliedsnummer gefunden."

    return render_template(
        "members.html",
        error=error,
        success=success,
        found_member=found_member,
        members=members.values(),
    )


@app.route("/members/<member_number>/edit", methods=["GET", "POST"])
def edit_member(member_number):
    if not login_required():
        return redirect(url_for("login"))

    member = members.get(member_number)
    if not member:
        return redirect(url_for("members_page"))

    error = None
    if request.method == "POST":
        first_name = request.form.get("first_name", "").strip()
        last_name = request.form.get("last_name", "").strip()
        profession = request.form.get("profession", "").strip()

        if not all([first_name, last_name, profession]):
            error = "Bitte alle Pflichtfelder ausfüllen."
        else:
            member["first_name"] = first_name
            member["last_name"] = last_name
            member["profession"] = profession
            return redirect(url_for("members_page"))

    return render_template("edit_member.html", member=member, error=error)


@app.route("/contributions", methods=["GET", "POST"])
def contributions_page():
    if not login_required():
        return redirect(url_for("login"))

    error = None
    success = None

    if request.method == "POST":
        member_number = request.form.get("member_number", "").strip()
        amount = request.form.get("amount", "").strip()
        month = request.form.get("month", "").strip()
        payment_status = request.form.get("payment_status", "").strip()

        if not all([member_number, amount, month, payment_status]):
            error = "Bitte alle Beitragsfelder ausfüllen."
        elif member_number not in members:
            error = "Beitrag kann nur für ein vorhandenes Mitglied erfasst werden."
        else:
            contributions.append(
                {
                    "id": len(contributions) + 1,
                    "member_number": member_number,
                    "amount": amount,
                    "month": month,
                    "payment_status": payment_status,
                }
            )
            success = "Beitrag wurde erfasst."

    return render_template(
        "contributions.html",
        error=error,
        success=success,
        contributions=contributions,
    )


@app.route("/contributions/<int:contribution_id>/status", methods=["POST"])
def update_contribution_status(contribution_id):
    if not login_required():
        return redirect(url_for("login"))

    new_status = request.form.get("payment_status")
    for contribution in contributions:
        if contribution["id"] == contribution_id:
            contribution["payment_status"] = new_status
            break
    return redirect(url_for("contributions_page"))


if __name__ == "__main__":
    app.run(debug=True)
