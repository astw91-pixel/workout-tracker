@echo off
chcp 65001 > nul
set PATH=C:\Program Files\nodejs;%PATH%
echo.
echo === workout-tracker deploy ===
echo.

cd /d "C:\Users\r-ent\Desktop\ClaudeCode-Test"

echo [1/2] Pushing to GitHub...
git add workout.html
git commit -m "update workout app"
git push workout master
echo.

echo [2/2] Deploying to Vercel...
if not exist "C:\tmp\workout-deploy" mkdir "C:\tmp\workout-deploy"
copy /Y "workout.html" "C:\tmp\workout-deploy\index.html" > nul
cd "C:\tmp\workout-deploy"
npx vercel --prod --yes --token vca_2to5iKTGxcJUsVnfsKVkF5QxUlSY9hYNPBGuauaQ6bufLkKQJV1kS0Mu --scope astw91-pixels-projects
echo.

echo === Deploy complete! ===
echo GitHub Pages : https://astw91-pixel.github.io/workout-tracker/
echo Vercel       : https://workout-deploy-ashy.vercel.app
echo.
pause
