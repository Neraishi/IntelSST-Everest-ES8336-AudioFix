$InstanceID = 'PCI\VEN_8086&DEV_51C8*'

while ($true) {
    # Проверяем наличие активных звуковых устройств
    $AudioDevices = Get-CimInstance -ClassName Win32_SoundDevice -ErrorAction SilentlyContinue
    
    # Если звук пропал
    if (-not $AudioDevices) {
        # Находим встроенную шину Intel SST
        $TargetDevice = Get-PnpDevice -InstanceId $InstanceID -ErrorAction SilentlyContinue
        
        if ($TargetDevice) {
            # Принудительно выключаем устройство на уровне системы
            Disable-PnpDevice -InstanceId $TargetDevice.InstanceId -Confirm:$false -ErrorAction SilentlyContinue
            Start-Sleep -Seconds 1
            
            # Включаем устройство обратно
            Enable-PnpDevice -InstanceId $TargetDevice.InstanceId -Confirm:$false -ErrorAction SilentlyContinue
            
            # Даем 4 секунды на инициализацию звука чипом Everest
            Start-Sleep -Seconds 4
        }
    }
    
    # Проверка каждые 3 секунды
    Start-Sleep -Seconds 3
}
