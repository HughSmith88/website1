from playwright.sync_api import sync_playwright

def run(playwright):
    browser = playwright.chromium.launch(headless=True)
    context = browser.new_context()
    page = context.new_page()

    # The Flutter app runs on a dynamic port, so we need to get it from the logs.
    # For now, I'll assume a common port, but this may need adjustment.
    # I will check the logs to get the correct port.
    page.goto("http://localhost:3000") # Placeholder port

    # Take a screenshot of the login screen
    page.screenshot(path="jules-scratch/verification/login_screen.png")

    # Fill in the email and password
    page.get_by_label("Email address").fill("test@test.com")
    page.get_by_label("Password").fill("password")

    # Click the login button
    page.get_by_role("button", name="Login").click()

    # Wait for navigation to the home screen
    page.wait_for_url("**/") # Adjust this if the home screen has a different URL

    # Take a screenshot of the home screen
    page.screenshot(path="jules-scratch/verification/home_screen.png")

    context.close()
    browser.close()

with sync_playwright() as playwright:
    run(playwright)
