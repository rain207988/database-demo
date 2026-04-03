# PowerShell脚本 - 一键执行所有SQL脚本
# 文件: run_all_scripts.ps1

# 配置参数
$MySQLPath = "mysql"  # MySQL命令路径，如果不在PATH中，请修改为完整路径，如"C:\Program Files\MySQL\MySQL Server 8.0\bin\mysql.exe"
$Username = "root"
$Database = "club_management_system"
$ScriptPath = ".\sql"

Write-Host "========================================" -ForegroundColor Green
Write-Host "社团管理系统数据库自动部署脚本" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Green
Write-Host ""

# 提示输入密码
$Password = Read-Host "请输入MySQL root用户密码" -AsSecureString
$BSTR = [System.Runtime.InteropServices.Marshal]::SecureStringToBSTR($Password)
$PlainPassword = [System.Runtime.InteropServices.Marshal]::PtrToStringAuto($BSTR)

Write-Host ""
Write-Host "开始执行SQL脚本..." -ForegroundColor Yellow
Write-Host ""

# 获取所有SQL文件并排序
$sqlFiles = Get-ChildItem -Path $ScriptPath -Filter "*.sql" | Sort-Object Name

$successCount = 0
$failCount = 0

foreach ($file in $sqlFiles) {
    Write-Host "正在执行: $($file.Name)" -ForegroundColor Cyan
    
    try {
        # 对于第一个文件（创建数据库），不指定数据库名
        if ($file.Name -eq "01_schema.sql") {
            $output = & $MySQLPath -u $Username -p"$PlainPassword" 2>&1 < $file.FullName
        } else {
            $output = & $MySQLPath -u $Username -p"$PlainPassword" $Database 2>&1 < $file.FullName
        }
        
        # 检查是否有错误
        if ($LASTEXITCODE -eq 0) {
            Write-Host "  ✓ 执行成功" -ForegroundColor Green
            $successCount++
        } else {
            Write-Host "  ✗ 执行失败" -ForegroundColor Red
            Write-Host "  错误信息: $output" -ForegroundColor Red
            $failCount++
        }
    }
    catch {
        Write-Host "  ✗ 执行失败: $($_.Exception.Message)" -ForegroundColor Red
        $failCount++
    }
    
    Write-Host ""
}

# 显示执行结果
Write-Host "========================================" -ForegroundColor Green
Write-Host "执行完成！" -ForegroundColor Green
Write-Host "成功: $successCount 个脚本" -ForegroundColor Green
if ($failCount -gt 0) {
    Write-Host "失败: $failCount 个脚本" -ForegroundColor Red
}
Write-Host "========================================" -ForegroundColor Green

# 验证数据库
Write-Host ""
Write-Host "验证数据库..." -ForegroundColor Yellow

try {
    $tables = & $MySQLPath -u $Username -p"$PlainPassword" -e "SHOW TABLES;" $Database 2>&1
    Write-Host ""
    Write-Host "数据库表列表:" -ForegroundColor Cyan
    Write-Host $tables
    
    Write-Host ""
    Write-Host "数据统计:" -ForegroundColor Cyan
    $stats = & $MySQLPath -u $Username -p"$PlainPassword" -e "
        SELECT '用户数' AS 统计项, COUNT(*) AS 数量 FROM users
        UNION ALL SELECT '社团数', COUNT(*) FROM clubs
        UNION ALL SELECT '成员关系数', COUNT(*) FROM memberships
        UNION ALL SELECT '活动数', COUNT(*) FROM activities
        UNION ALL SELECT '报名记录数', COUNT(*) FROM registrations;
    " $Database 2>&1
    Write-Host $stats
}
catch {
    Write-Host "验证失败: $($_.Exception.Message)" -ForegroundColor Red
}

Write-Host ""
Write-Host "部署完成！您现在可以使用以下用户登录测试：" -ForegroundColor Green
Write-Host "  管理员: club_admin / Admin@123456" -ForegroundColor Yellow
Write-Host "  社长:   club_president / President@123" -ForegroundColor Yellow
Write-Host "  社员:   club_member / Member@123" -ForegroundColor Yellow
Write-Host ""

Read-Host "按回车键退出"
