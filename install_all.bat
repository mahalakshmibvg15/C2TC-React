@echo off
echo Installing dependencies for all React projects...

REM Go to this folder first (make sure this path is correct)
cd /d "C:\Users\asus\OneDrive\Desktop\C2TC_React"

REM List of all project folders (change names only if needed)
for %%p in (
component-props
employee-list-management
event-handling
form-handling
hoc-example
hoc-http-crud
hoc-router-example
hooks-no-hoc
lifecycle-event-demo
parent-child-interaction
react-app
react-hoc-hook
react-styling
reactapp
todo-state-class
weather-dashboard
) do (
    echo ============================================================
    echo Installing for %%p ...
    echo ============================================================
    if exist "%%p\package.json" (
        cd "%%p"
        npm install
        cd ..
    ) else (
        echo ⚠️ Skipped %%p — package.json not found!
    )
)

echo ============================================================
echo ✅ All installations complete!
pause
