@echo off
setlocal enabledelayedexpansion
echo Starting all React projects on different ports...

set PROJECTS=component-props employee-list-management event-handling form-handling hoc-example hoc-http-crud hoc-router-example hooks-no-hoc lifecycle-event-demo parent-child-interaction react-app react-hoc-hook react-styling reactapp todo-state-class weather-dashboard

set PORT=3000

for %%p in (%PROJECTS%) do (
    echo Starting %%p on port !PORT!...
    start cmd /k "cd %%p && set PORT=!PORT! && npm start"
    set /a PORT+=1
)

echo All projects started!
pause
