# IntelSST-Everest-ES8336-AudioFix

A lightweight background daemon designed to fix the persistent audio loss issue on laptops equipped with the **Intel Smart Sound Technology (SST)** bus and the **Everest ES8336** audio codec (such as Huawei MateBook 14 2022 KLVF-X, Infinix, Chuwi, etc.).

## The Problem
On certain hardware revisions, the Everest ES8336 audio codec powers down after 4 minutes of audio silence due to aggressive hardware-level power saving. The Intel SST controller fails to wake the codec properly, causing Windows to display a red cross on the volume icon. The audio completely stops working until a full system reboot or manual driver re-initialization.

## The Solution
This utility deploys a lightweight PowerShell script that runs invisibly under the `NT AUTHORITY\SYSTEM` account. It checks the status of the system's sound devices every 3 seconds. If the Everest codec drops off the bus, the daemon automatically forces a power cycle (Disable/Enable) on the Intel SST controller (`DEV_51C8`), restoring audio within 2–3 seconds without interrupting your workflow.

## Installation
1. Download or clone this repository.
2. Right-click on `install.bat` and select **Run as Administrator**.
3. The script will create the `C:\SoundFix` directory, copy the necessary files, and register a hidden Windows Task Scheduler job that triggers automatically upon every system boot.

## Uninstallation
1. Right-click on `uninstall.bat` and select **Run as Administrator**.
2. The script will stop the background process, delete the scheduled task, and completely remove the `C:\SoundFix` folder from your system.

## Project Status (MVP)
This project is currently in its **Minimum Viable Product (MVP)** stage. It is hardcoded to target the `PCI\VEN_8086&DEV_51C8` hardware ID. 

**Current Focus:** I am currently analyzing the Windows Event Viewer logging system and optimizing the codebase to transition from a polling loop (timer) to an event-driven model. Future versions aim to reduce the recovery time from 2 seconds to milliseconds and eliminate the polling overhead.

---

# Русский перевод (Russian Description)

Легковесный фоновый демон для решения проблемы с постоянным пропаданием звука на ноутбуках с аудиошиной **Intel Smart Sound Technology (SST)** и кодеком **Everest ES8336** (Huawei MateBook 14 2022 KLVF-X, Infinix, Chuwi и др.).

## Проблема
Из-за жестких аппаратных настроек энергосбережения кодек Everest ES8336 полностью отключается после 4 минут тишины. Контроллер Intel SST не может корректно пробудить его, из-за чего в Windows загорается крестик на значке громкости, и звук пропадает до перезагрузки ПК.

## Решение
Скрипт работает в фоне от имени системы (`SYSTEM`) и опрашивает аудиоустройства каждые 3 секунды. Если кодек Everest «отвалился», демон принудительно перезагружает питание шины Intel SST (`DEV_51C8`), возвращая звук за 2 секунды в автоматическом режиме.

## Текущий статус (MVP)
Проект находится на стадии минимально жизнеспособного продукта (MVP) и жестко привязан к ИД оборудования `DEV_51C8`. В данный момент я занимаюсь изучением системных прерываний Windows и оптимизацией решения для перехода на событийную модель (Event-driven), чтобы сократить время перезапуска до миллисекунд.
