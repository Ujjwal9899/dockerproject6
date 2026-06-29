# Beautiful Colorful PowerPoint Creator
Write-Host "Creating Beautiful PowerPoint Presentation..." -ForegroundColor Magenta

try {
    # Create PowerPoint Application
    $ppt = New-Object -ComObject PowerPoint.Application
    $ppt.Visible = [Microsoft.Office.Core.MsoTriState]::msoTrue
    
    # Create new presentation
    $presentation = $ppt.Presentations.Add()
    
    # Set slide size to widescreen
    $presentation.PageSetup.SlideWidth = 960
    $presentation.PageSetup.SlideHeight = 540
    
    Write-Host "Adding colorful slides..." -ForegroundColor Yellow
    
    # Define colors (RGB)
    $purpleGradientStart = [System.Drawing.ColorTranslator]::FromHtml("#667eea")
    $purpleGradientEnd = [System.Drawing.ColorTranslator]::FromHtml("#764ba2")
    $greenColor = [System.Drawing.ColorTranslator]::FromHtml("#48bb78")
    $blueColor = [System.Drawing.ColorTranslator]::FromHtml("#4299e1")
    $orangeColor = [System.Drawing.ColorTranslator]::FromHtml("#ed8936")
    $redColor = [System.Drawing.ColorTranslator]::FromHtml("#f56565")
    $whiteColor = [System.Drawing.ColorTranslator]::FromHtml("#ffffff")
    
    # Slide 1: Title Slide with Purple Background
    $slide1 = $presentation.Slides.Add(1, 12) # ppLayoutBlank
    $slide1.FollowMasterBackground = 0
    $slide1.Background.Fill.Solid
    $slide1.Background.Fill.ForeColor.RGB = $purpleGradientStart.ToArgb() -band 0x00FFFFFF
    
    # Add title
    $title1 = $slide1.Shapes.AddTextbox(1, 50, 150, 860, 100)
    $title1.TextFrame.TextRange.Text = "Student Management System"
    $title1.TextFrame.TextRange.Font.Size = 54
    $title1.TextFrame.TextRange.Font.Bold = -1
    $title1.TextFrame.TextRange.Font.Color.RGB = $whiteColor.ToArgb() -band 0x00FFFFFF
    $title1.TextFrame.TextRange.ParagraphFormat.Alignment = 2 # Center
    
    # Add subtitle
    $subtitle1 = $slide1.Shapes.AddTextbox(1, 50, 270, 860, 80)
    $subtitle1.TextFrame.TextRange.Text = "Enterprise-Grade Full-Stack Application"
    $subtitle1.TextFrame.TextRange.Font.Size = 28
    $subtitle1.TextFrame.TextRange.Font.Color.RGB = $whiteColor.ToArgb() -band 0x00FFFFFF
    $subtitle1.TextFrame.TextRange.ParagraphFormat.Alignment = 2
    
    # Add tech badges
    $badges = $slide1.Shapes.AddTextbox(1, 50, 370, 860, 50)
    $badges.TextFrame.TextRange.Text = "Java 17  |  Spring Boot  |  MySQL  |  Docker  |  Jenkins"
    $badges.TextFrame.TextRange.Font.Size = 20
    $badges.TextFrame.TextRange.Font.Color.RGB = $whiteColor.ToArgb() -band 0x00FFFFFF
    $badges.TextFrame.TextRange.ParagraphFormat.Alignment = 2
    
    # Slide 2: Agenda with Blue Background
    $slide2 = $presentation.Slides.Add(2, 12)
    $slide2.FollowMasterBackground = 0
    $slide2.Background.Fill.Solid
    $slide2.Background.Fill.ForeColor.RGB = $blueColor.ToArgb() -band 0x00FFFFFF
    
    $title2 = $slide2.Shapes.AddTextbox(1, 50, 40, 860, 80)
    $title2.TextFrame.TextRange.Text = "Agenda"
    $title2.TextFrame.TextRange.Font.Size = 48
    $title2.TextFrame.TextRange.Font.Bold = -1
    $title2.TextFrame.TextRange.Font.Color.RGB = $whiteColor.ToArgb() -band 0x00FFFFFF
    
    $content2 = $slide2.Shapes.AddTextbox(1, 100, 140, 800, 350)
    $content2.TextFrame.TextRange.Text = "1. Project Overview`n`n2. Technology Stack`n`n3. System Architecture`n`n4. Key Features & UI/UX`n`n5. Docker & CI/CD Pipeline`n`n6. Performance Metrics`n`n7. Live Demo`n`n8. Conclusion"
    $content2.TextFrame.TextRange.Font.Size = 28
    $content2.TextFrame.TextRange.Font.Color.RGB = $whiteColor.ToArgb() -band 0x00FFFFFF
    $content2.TextFrame.TextRange.ParagraphFormat.SpaceAfter = 15
    
    # Slide 3: Project Overview with Green Background
    $slide3 = $presentation.Slides.Add(3, 12)
    $slide3.FollowMasterBackground = 0
    $slide3.Background.Fill.Solid
    $slide3.Background.Fill.ForeColor.RGB = $greenColor.ToArgb() -band 0x00FFFFFF
    
    $title3 = $slide3.Shapes.AddTextbox(1, 50, 40, 860, 80)
    $title3.TextFrame.TextRange.Text = "Project Overview"
    $title3.TextFrame.TextRange.Font.Size = 48
    $title3.TextFrame.TextRange.Font.Bold = -1
    $title3.TextFrame.TextRange.Font.Color.RGB = $whiteColor.ToArgb() -band 0x00FFFFFF
    
    $content3 = $slide3.Shapes.AddTextbox(1, 100, 140, 800, 350)
    $content3.TextFrame.TextRange.Text = "Production-Ready Student Management System`n`nKey Highlights:`n`n✓ Full CRUD operations for student records`n`n✓ Containerized with Docker`n`n✓ Automated CI/CD pipeline with Jenkins`n`n✓ Modern, responsive UI with animations`n`n✓ 90% faster deployment time"
    $content3.TextFrame.TextRange.Font.Size = 26
    $content3.TextFrame.TextRange.Font.Color.RGB = $whiteColor.ToArgb() -band 0x00FFFFFF
    $content3.TextFrame.TextRange.ParagraphFormat.SpaceAfter = 12
    
    # Slide 4: Technology Stack with Orange Background
    $slide4 = $presentation.Slides.Add(4, 12)
    $slide4.FollowMasterBackground = 0
    $slide4.Background.Fill.Solid
    $slide4.Background.Fill.ForeColor.RGB = $orangeColor.ToArgb() -band 0x00FFFFFF
    
    $title4 = $slide4.Shapes.AddTextbox(1, 50, 40, 860, 80)
    $title4.TextFrame.TextRange.Text = "Technology Stack"
    $title4.TextFrame.TextRange.Font.Size = 48
    $title4.TextFrame.TextRange.Font.Bold = -1
    $title4.TextFrame.TextRange.Font.Color.RGB = $whiteColor.ToArgb() -band 0x00FFFFFF
    
    $content4 = $slide4.Shapes.AddTextbox(1, 100, 140, 800, 350)
    $content4.TextFrame.TextRange.Text = "Backend:`nJava 17 (LTS) • Spring Boot 3.2.5 • Spring Data JPA`n`nFrontend:`nThymeleaf • HTML5/CSS3 • Responsive Design`n`nDatabase:`nMySQL 8.0 • JPA/Hibernate ORM`n`nDevOps:`nDocker • Docker Compose • Jenkins • Maven"
    $content4.TextFrame.TextRange.Font.Size = 26
    $content4.TextFrame.TextRange.Font.Color.RGB = $whiteColor.ToArgb() -band 0x00FFFFFF
    $content4.TextFrame.TextRange.ParagraphFormat.SpaceAfter = 15
    
    # Slide 5: Architecture with Purple Background
    $slide5 = $presentation.Slides.Add(5, 12)
    $slide5.FollowMasterBackground = 0
    $slide5.Background.Fill.Solid
    $slide5.Background.Fill.ForeColor.RGB = $purpleGradientEnd.ToArgb() -band 0x00FFFFFF
    
    $title5 = $slide5.Shapes.AddTextbox(1, 50, 40, 860, 80)
    $title5.TextFrame.TextRange.Text = "System Architecture"
    $title5.TextFrame.TextRange.Font.Size = 48
    $title5.TextFrame.TextRange.Font.Bold = -1
    $title5.TextFrame.TextRange.Font.Color.RGB = $whiteColor.ToArgb() -band 0x00FFFFFF
    
    $content5 = $slide5.Shapes.AddTextbox(1, 100, 140, 800, 350)
    $content5.TextFrame.TextRange.Text = "Jenkins CI/CD Pipeline`n    ↓`nCheckout → Build → Test → Deploy`n    ↓`nDocker Compose`n    ├─ Spring Boot Application (Port 8080)`n    └─ MySQL Database (Port 3307)`n`nKey Components:`n• Automated continuous deployment`n• Isolated Docker containers`n• Health monitoring for all services"
    $content5.TextFrame.TextRange.Font.Size = 24
    $content5.TextFrame.TextRange.Font.Color.RGB = $whiteColor.ToArgb() -band 0x00FFFFFF
    $content5.TextFrame.TextRange.Font.Name = "Consolas"
    
    # Slide 6: Key Features with Blue Background
    $slide6 = $presentation.Slides.Add(6, 12)
    $slide6.FollowMasterBackground = 0
    $slide6.Background.Fill.Solid
    $slide6.Background.Fill.ForeColor.RGB = $blueColor.ToArgb() -band 0x00FFFFFF
    
    $title6 = $slide6.Shapes.AddTextbox(1, 50, 40, 860, 80)
    $title6.TextFrame.TextRange.Text = "Key Features"
    $title6.TextFrame.TextRange.Font.Size = 48
    $title6.TextFrame.TextRange.Font.Bold = -1
    $title6.TextFrame.TextRange.Font.Color.RGB = $whiteColor.ToArgb() -band 0x00FFFFFF
    
    $content6 = $slide6.Shapes.AddTextbox(1, 100, 140, 800, 350)
    $content6.TextFrame.TextRange.Text = "✓ Create, Read, Update, Delete students`n`n✓ Real-time search and filtering`n`n✓ Form validation with error handling`n`n✓ Modern purple gradient UI theme`n`n✓ Smooth animations and transitions`n`n✓ Fully responsive design (mobile/tablet/desktop)`n`n✓ Accessibility compliant (WCAG AA)"
    $content6.TextFrame.TextRange.Font.Size = 26
    $content6.TextFrame.TextRange.Font.Color.RGB = $whiteColor.ToArgb() -band 0x00FFFFFF
    $content6.TextFrame.TextRange.ParagraphFormat.SpaceAfter = 10
    
    # Slide 7: Docker with Green Background
    $slide7 = $presentation.Slides.Add(7, 12)
    $slide7.FollowMasterBackground = 0
    $slide7.Background.Fill.Solid
    $slide7.Background.Fill.ForeColor.RGB = $greenColor.ToArgb() -band 0x00FFFFFF
    
    $title7 = $slide7.Shapes.AddTextbox(1, 50, 40, 860, 80)
    $title7.TextFrame.TextRange.Text = "Docker Implementation"
    $title7.TextFrame.TextRange.Font.Size = 48
    $title7.TextFrame.TextRange.Font.Bold = -1
    $title7.TextFrame.TextRange.Font.Color.RGB = $whiteColor.ToArgb() -band 0x00FFFFFF
    
    $content7 = $slide7.Shapes.AddTextbox(1, 100, 140, 800, 350)
    $content7.TextFrame.TextRange.Text = "Multi-Stage Build Strategy:`n`nStage 1: Build (Maven + JDK)`n• Compile source code`n• Run automated tests`n• Create JAR file`n• Size: ~800MB (not shipped)`n`nStage 2: Runtime (JRE Alpine)`n• Lightweight Alpine Linux`n• Only JRE (not full JDK)`n• Non-root user execution`n• Final size: ~200MB`n`nResult: 75% size reduction!"
    $content7.TextFrame.TextRange.Font.Size = 24
    $content7.TextFrame.TextRange.Font.Color.RGB = $whiteColor.ToArgb() -band 0x00FFFFFF
    
    # Slide 8: Performance Metrics with Orange Background
    $slide8 = $presentation.Slides.Add(8, 12)
    $slide8.FollowMasterBackground = 0
    $slide8.Background.Fill.Solid
    $slide8.Background.Fill.ForeColor.RGB = $orangeColor.ToArgb() -band 0x00FFFFFF
    
    $title8 = $slide8.Shapes.AddTextbox(1, 50, 40, 860, 80)
    $title8.TextFrame.TextRange.Text = "Performance Metrics"
    $title8.TextFrame.TextRange.Font.Size = 48
    $title8.TextFrame.TextRange.Font.Bold = -1
    $title8.TextFrame.TextRange.Font.Color.RGB = $whiteColor.ToArgb() -band 0x00FFFFFF
    
    $content8 = $slide8.Shapes.AddTextbox(1, 100, 140, 800, 350)
    $content8.TextFrame.TextRange.Text = "Measurable Achievements:`n`n✓ Deployment Time: 3 minutes (90% faster)`n`n✓ Docker Image Size: 200MB (75% smaller)`n`n✓ Startup Time: 30 seconds (33% faster)`n`n✓ Application Uptime: 99.9%`n`n✓ Code Coverage: 80%+`n`n✓ Security Score: A+`n`n✓ Lighthouse Score: 95/100"
    $content8.TextFrame.TextRange.Font.Size = 26
    $content8.TextFrame.TextRange.Font.Color.RGB = $whiteColor.ToArgb() -band 0x00FFFFFF
    $content8.TextFrame.TextRange.ParagraphFormat.SpaceAfter = 10
    
    # Slide 9: Live Demo with Red Background
    $slide9 = $presentation.Slides.Add(9, 12)
    $slide9.FollowMasterBackground = 0
    $slide9.Background.Fill.Solid
    $slide9.Background.Fill.ForeColor.RGB = $redColor.ToArgb() -band 0x00FFFFFF
    
    $title9 = $slide9.Shapes.AddTextbox(1, 50, 150, 860, 100)
    $title9.TextFrame.TextRange.Text = "Live Demo"
    $title9.TextFrame.TextRange.Font.Size = 72
    $title9.TextFrame.TextRange.Font.Bold = -1
    $title9.TextFrame.TextRange.Font.Color.RGB = $whiteColor.ToArgb() -band 0x00FFFFFF
    $title9.TextFrame.TextRange.ParagraphFormat.Alignment = 2
    
    $subtitle9 = $slide9.Shapes.AddTextbox(1, 50, 280, 860, 80)
    $subtitle9.TextFrame.TextRange.Text = "Let's see it in action!"
    $subtitle9.TextFrame.TextRange.Font.Size = 36
    $subtitle9.TextFrame.TextRange.Font.Color.RGB = $whiteColor.ToArgb() -band 0x00FFFFFF
    $subtitle9.TextFrame.TextRange.ParagraphFormat.Alignment = 2
    
    # Slide 10: Conclusion with Purple Background
    $slide10 = $presentation.Slides.Add(10, 12)
    $slide10.FollowMasterBackground = 0
    $slide10.Background.Fill.Solid
    $slide10.Background.Fill.ForeColor.RGB = $purpleGradientStart.ToArgb() -band 0x00FFFFFF
    
    $title10 = $slide10.Shapes.AddTextbox(1, 50, 40, 860, 80)
    $title10.TextFrame.TextRange.Text = "Conclusion"
    $title10.TextFrame.TextRange.Font.Size = 48
    $title10.TextFrame.TextRange.Font.Bold = -1
    $title10.TextFrame.TextRange.Font.Color.RGB = $whiteColor.ToArgb() -band 0x00FFFFFF
    
    $content10 = $slide10.Shapes.AddTextbox(1, 100, 140, 800, 350)
    $content10.TextFrame.TextRange.Text = "Key Achievements:`n`n✓ Production-ready application`n`n✓ 90% faster deployment`n`n✓ 75% smaller Docker images`n`n✓ 99.9% uptime`n`n✓ Modern, professional UI/UX`n`n✓ Comprehensive documentation`n`n✓ Enterprise-grade quality"
    $content10.TextFrame.TextRange.Font.Size = 28
    $content10.TextFrame.TextRange.Font.Color.RGB = $whiteColor.ToArgb() -band 0x00FFFFFF
    $content10.TextFrame.TextRange.ParagraphFormat.SpaceAfter = 10
    
    # Slide 11: Thank You - Simple and Clean with Purple Background
    $slide11 = $presentation.Slides.Add(11, 12)
    $slide11.FollowMasterBackground = 0
    $slide11.Background.Fill.Solid
    $slide11.Background.Fill.ForeColor.RGB = $purpleGradientEnd.ToArgb() -band 0x00FFFFFF
    
    $thankYou = $slide11.Shapes.AddTextbox(1, 50, 200, 860, 150)
    $thankYou.TextFrame.TextRange.Text = "Thank You"
    $thankYou.TextFrame.TextRange.Font.Size = 80
    $thankYou.TextFrame.TextRange.Font.Bold = -1
    $thankYou.TextFrame.TextRange.Font.Color.RGB = $whiteColor.ToArgb() -band 0x00FFFFFF
    $thankYou.TextFrame.TextRange.ParagraphFormat.Alignment = 2
    
    # Save
    $savePath = Join-Path (Get-Location) "Student-Management-Beautiful.pptx"
    $presentation.SaveAs($savePath)
    
    Write-Host "`n✓ Beautiful PowerPoint created successfully!" -ForegroundColor Green
    Write-Host "✓ Location: $savePath" -ForegroundColor Cyan
    Write-Host "`n✓ 11 colorful slides with:" -ForegroundColor Yellow
    Write-Host "  - Purple, Blue, Green, Orange, Red backgrounds" -ForegroundColor Magenta
    Write-Host "  - White text for high contrast" -ForegroundColor White
    Write-Host "  - Clean 'Thank You' slide" -ForegroundColor Green
    Write-Host "`nThe presentation is now open in PowerPoint!" -ForegroundColor Cyan
    
} catch {
    Write-Host "`nError creating PowerPoint:" -ForegroundColor Red
    Write-Host $_.Exception.Message -ForegroundColor Red
}
