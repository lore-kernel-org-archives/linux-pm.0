Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798081875;
	b=Dq+erF6EhoSTqE3GNzM0Igm6SNLgvyBf9wbJdIW93c6GL15HcmesxNqO/zTqi21ZXC9h
	 4BzSG4QRNmE7JpmvVsi2E9Wopjyu57xmCTJh87G+K/5EZ5qbWbDICROhHhxAHYWqtYXyj
	 NzuwpvI67Q6q2vGdsJc2LUcf11NbXG/Gx2sqT1LRTUYhGHiwQmtR7EAmQFgEUNq1XmtqV
	 PanWozOseDKGL+uZWvVuSfsaGlUpuyCUGOUHW2x8d94dWiatPi1zgLSAg+aSxOZ22TPur
	 X/s20Tx9ThiWUu9TcIq5gE6bW0/5/q7GsTwgwq49r806q4bfcOuIdvr/D6Wfkab4OgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798081875;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=1MEOtN2DI/8n5xJXySNjR1yMsHucQhPzelZ3MLyxqnA=;
	b=qmHiusDhrt5ofrWzZ1gU6Armt6DweHgMHikSuVnvvcKsgWUrCvnrEzfCpnd88M7IB1L7
	 QAuEg1xPmp9XOoOdC6OkfjSma+v2lbbEar++5ISrT7+ThZNYXP+1AIuCHWCpDqO5u9LQV
	 rHs63PnncRdaFX48df4YWXDacHDVykowGBC1PzSN3f66ccfM2Sq/meGJvCn9rdVg6/qFb
	 8FN4+1jn2hs4dkDDlK7Fp9wPu2TRgz699eVVtKWo/OLoFvj4jOAHzVs5i06vgUoMAP8W1
	 8m7utvL1cCD91xO2HUtOYquyLsmiHYVcWARzSbTbvcQC81sDCWf0o9UeLoqecrenl9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hcpfEUbN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36A8E606A31A;
	Thu, 24 Dec 2026 03:11:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hcpfEUbN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6650B1F000D9;
	Thu, 24 Dec 2026 03:11:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798081874;
	bh=1MEOtN2DI/8n5xJXySNjR1yMsHucQhPzelZ3MLyxqnA=;
	h=Date:From:To:Cc:Subject;
	b=hcpfEUbNXmgk5v3IOFfx4ALOLqzFBjBWytjLR5a36l1MiD+KtbdbhDFidmSlU+bwD
	 CcssRum9saCzS9UWObI4mk/PVaJyYeYRWAEwso8TozcLbPCoWZyz4BsPY0iyArd9ML
	 1XHSO9ZI4wr3VhM/ihZNg8dqEXVgOCjqR2pJmSsI4Ku6YIMSSS/1OezLroIknZ+cgd
	 lsgekB0HtusQCFIPAVuvcShakNZvdOM+ImrDLTWVoFXMxdcKc5CLjJgNY7znzPET9s
	 PdoTBH3IWtuZ9LlzkKgKyEoyouHwCWJvjty6+VKMUhnnt4LWWFecYOy6krQR/r11Ue
	 Maw9YzBsJqzWA==
Received: by venus (Postfix, from userid 1000)
	id 33EDFDBA334; Thu, 24 Dec 2026 04:11:12 +0100 (CET)
Date: Thu, 24 Dec 2026 04:11:12 +0100
From: Sebastian Reichel <sre@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org
Subject: [GIT PULL] power-supply changes for 7.5
Message-ID: <ayyNEdpSopLaKDtl@saturn>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="ocmy6vpzxlunueag"
Content-Disposition: inline


--ocmy6vpzxlunueag
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: [GIT PULL] power-supply changes for 7.5
MIME-Version: 1.0

Hi Linus,

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/sre/linux-power-supply.gi=
t tags/for-v7.5

for you to fetch changes up to 0573359ca7a313cfe272982d817e128af914aac5:

  power: supply: cw2217: Add support for Cellwise cw2217 (2026-12-07 20:48:=
21 +0100)

----------------------------------------------------------------
power supply and reset changes for the 7.5 series

 * power-supply core
  - add liquid detection support found in some USB-C chips
  - misc. fixes
 * new power-supply drivers
  - Asus Transformers EC
  - Silicon Mitus SM5714 fuel gauge
  - Cellwise CW2217 fuel gauge
  - LT8491 charger
  - GL-E750-MCU battery status
 * power-supply drivers updates
  - bq25630: Add support for liquid detection
  - max77759: fix driver for usage with Pixel 6
  - rk817: fix incorrect state of charge
  - max17040: improve status handling
  - qcom_battmgr: add Xiaomi Taoyao support
  - qcom_battmgr: add USB input current limit support
  - qcom_battmgr: add USB connector temperature support
  - qcom_smbx: improve charger state handling
  - surface-rt-ec: add charge behaviour support
  - s2mu005-battery: add S2MU106 support
  - bq27xxx: update status after external power change
  - gpio-charger: allow multiple instances
  - max8903: support MAX8922L and RT9524 in device tree
  - max17042-battery: infer charge status for missing supplier
  - lots of misc. fixes in many drivers found by LLMs
 * reset drivers
  - convert more drivers to device managed sys_off_handler
    (hisi, ocelot, ep93xx, syscon-reboot)
  - Toradex EC: allow usage on Qualcomm platforms
  - misc. fixes

----------------------------------------------------------------
Abel Vesa (1):
      power: supply: qcom_battmgr: Fix pmic_glink client use-after-free on =
unbind

Adil H=C3=BCsrev Tepe (3):
      dt-bindings: power: supply: samsung,s2mu005-fuel-gauge: add S2MU106
      power: supply: s2mu005-battery: make the alert interrupt optional
      power: supply: s2mu005-battery: add S2MU106 support

Alexandru Andrie=C8=99 (2):
      power: supply: qcom_battmgr: complete ack on callback payload errors
      power: supply: qcom_battmgr: fix negative temperature values

Alexey Charkov (1):
      power: supply: bq27xxx: Recheck the status after an external power ch=
ange

Andr=C3=A9 Draszik (6):
      power: supply: max77759: fix use-after-free of tcpm_psy
      power: supply: max77759: report charge voltage in uV
      power: supply: max77759: disable AUTOIBUS for CHGIN_ILIM
      power: supply: max77759: notify on mode or input limit change
      power: supply: max77759: sync supplier state at probe
      power: supply: max77759: follow the supplier from DT

Andy Shevchenko (1):
      power: supply: charger-manager: Unify the close of the comment block

Arina Kharlamova (4):
      power: supply: ab8500_btemp: cancel the periodic work on unbind
      power: supply: ab8500_chargalg: clear the workqueue pointer on unbind
      power: reset: ep93xx: Use devm_register_sys_off_handler(RESTART)
      power: reset: ocelot: Use devm_register_sys_off_handler(RESTART)

Aryan Sinha (1):
      power: supply: sgm41542: Use secs_to_jiffies()

Chris Morgan (9):
      power: supply: rk817-charger: correct spelling of coulomb
      power: supply: rk817-charger: Fix NVRAM SoC value
      power: supply: rk817-charger: simplify re-initializing coulomb counter
      power: supply: rk817-charger: Resolve boot state of charge from coulo=
mb counter
      power: supply: rk817-charger: Expose boot voltage and OCV values
      power: supply: rk817-charger: Clear SYS_CAN_SD reg by default
      power: supply: rk817-charger: Clear full charge cal on resume
      dt-bindings: power: cw2015: add cw2215, cw2217, and cw2218
      power: supply: cw2217: Add support for Cellwise cw2217

Colin Ian King (1):
      power: supply: Kconfig: Fix two spelling mistakes

David Yang (1):
      power: reset: syscon-reboot: Use devm_register_sys_off_handler(RESTAR=
T)

Derek Ross (1):
      power: supply: max17042_battery: infer the status when no supplier is=
 described

Dmitry Torokhov (1):
      power: supply: sbs-battery: use 4-argument i2c_smbus_read_block_data()

Eliav Farber (1):
      power: supply: cros_pchg: use devm_blocking_notifier_chain_register()

Emanuele Ghidoli (3):
      power: reset: tdx-ec-poweroff: fix return value on command failure
      dt-bindings: power: reset: Document the Toradex Aquila IQ8 EC
      power: reset: tdx-ec-poweroff: Allow building on Qualcomm platforms

Fabricio Akio (3):
      dt-bindings: power: supply: qcom,pmi8998-charger: add chg-state-change
      power: supply: qcom_smbx: report charger state changes
      power: supply: qcom_smbx: read the charging status without the power =
supply

Geert Uytterhoeven (2):
      power: supply: Enable compile-testing for BATTERY_ASUS_TRANSFORMER_EC
      power: supply: BATTERY_GL_E750_MCU should depend on ATH79

Henrik Grimler (1):
      power: supply: bq27xxx: drop dead data memory update code

Hex Lindqvist (1):
      power: supply: bq27xxx: Don't report missing battery properties as in=
valid

Hugo Karlsson (3):
      power: supply: max17040: pass the device fwnode to the power supply c=
ore
      power: supply: max17040: derive status from an online supplier
      power: supply: max17040: clamp the reported capacity to 100 %

Hungyu Lin (1):
      power: supply: qcom_battmgr: return charge threshold write errors

Hyunjung Ko (3):
      power: supply: ltc2941: drain poll work before unregistering the supp=
ly
      power: supply: axp20x_usb_power: drain vbus_detect work before unregi=
stering the supply
      power: supply: mt6360_charger: drain chrdet_work before unregistering=
 the supply

Jerome Berclaz (1):
      power: supply: surface-rt-ec: add charge_behaviour and report "Not ch=
arging"

Jianing Li (2):
      power: supply: max17040: preserve alert threshold on write failure
      power: supply: max17040: fail probe when requesting the alert IRQ fai=
ls

John Erasmus Mari Geronimo (2):
      dt-bindings: power: supply: add adi,lt8491.yaml
      power: supply: add LT8491 battery charger driver

Joonhoe Kim (1):
      power: supply: qcom_battmgr: Allow setting the USB input current limit

Konrad Dybcio (1):
      power: supply: qcom_battmgr: Expose USB connector temperature

Lee Jones (9):
      power: supply: bq27xxx: Check for short i2c_transfer() in bq27xxx_bat=
tery_i2c_read()
      power: supply: generic-adc-battery: Initialise bat_work before regist=
ering supply
      power: supply: bq24190: Manage teardown order with devm to prevent UAF
      power: supply: gpio-charger: Avoid printing uninitialised chargetype
      power: supply: ab8500_btemp: Remove unused global device list
      power: supply: core: Reject empty ocv-capacity-table properties
      power: supply: cpcap-battery: Release battery info in cpcap_battery_u=
pdate_battery_data()
      power: supply: qcom_battmgr: Hold battmgr->lock in qcom_battmgr_enabl=
e_worker()
      power: supply: sbs-battery: Always cancel delayed work on suspend

Markus Elfring (1):
      power: reset: at91: Use devm_clk_get_enabled() in poweroff/reset driv=
ers

Micha=C5=82 Miros=C5=82aw (6):
      mfd: Add driver for ASUS Transformer embedded controller
      input: serio: Add driver for ASUS Transformer dock keyboard and touch=
pad
      input: keyboard: Add driver for ASUS Transformer dock multimedia keys
      leds: Add driver for ASUS Transformer LEDs
      power: supply: Add driver for ASUS Transformer battery
      power: supply: Add charger driver for Asus Transformers

Myeonghun Pak (1):
      power: supply: act8945a: Handle status changes in threaded IRQs

Nizat Mikayilli (2):
      dt-bindings: power: supply: Add Silicon Mitus SM5714 fuel gauge
      power: supply: Add Silicon Mitus SM5714 fuel gauge driver

Patrick Fischer (3):
      dt-bindings: power: supply: summit,smb347: Clarify the USB current li=
mit
      power: supply: smb347: Make the APSD and AICL registers readable
      power: supply: bq24190: Fix NTC status decoding for BQ24193

Pengpeng Hou (2):
      power: supply: bd99954: select REGMAP_I2C
      power: supply: chagall: select REGMAP_I2C

Ricky Sorrell (1):
      power: supply: surface_battery: Defer AC-triggered update across susp=
end

Rinat Muhamedgaliev (1):
      power: supply: bq27xxx: detect bq27541 behind bq27411 compatible

Sebastian Reichel (1):
      Merge tag 'ib-mfd-input-leds-power-v7.5'

Serv Pol (2):
      dt-bindings: power: supply: Add GL.iNet GL-E750 MCU
      power: supply: Add GL.iNet GL-E750 MCU battery driver

Stanislav Zaikin (2):
      dt-bindings: soc: qcom: qcom,pmic-glink: Document Xiaomi taoyao compa=
tible
      power: supply: qcom_battmgr: add Xiaomi taoyao support

Svyatoslav Ryhel (2):
      dt-bindings: embedded-controller: document ASUS Transformer EC
      dt-bindings: power: supply: maxim,max8903: Document MAX8922L and RT95=
24

Thorsten Blum (1):
      power: supply: cw2015: Use ARRAY_SIZE() to set n_yes_ranges

Tian Xuechen (2):
      power: reset: hisi: Manage restart handler and MMIO mapping
      power: supply: core: Fix potential work requeue during unregister

Waqar Hameed (5):
      MAINTAINERS: Add TI BQ25630 battery charger driver
      power: supply: Add sysfs entry for liquid detection control
      power: supply: Add liquid detection to health property enum
      power: supply: bq25630: Add macro define for IRQ cycle time
      power: supply: bq25630: Add support for liquid detection

Weidong Wang (1):
      power: supply: hwmon: reject writes that do not fit in an int

Xu Rao (1):
      power: supply: gpio-charger: Keep properties per device

Zhu Jun (1):
      power: supply: max77705: Propagate battery health read errors

 Documentation/ABI/testing/sysfs-class-power        |  22 +-
 .../embedded-controller/asus,tf201-ec-pad.yaml     | 119 +++
 .../bindings/power/reset/toradex,smarc-ec.yaml     |  11 +-
 .../bindings/power/supply/adi,lt8491.yaml          |  92 +++
 .../bindings/power/supply/cw2015_battery.yaml      |  41 +-
 .../bindings/power/supply/glinet,gl-e750-mcu.yaml  |  37 +
 .../bindings/power/supply/maxim,max8903.yaml       |  10 +-
 .../power/supply/qcom,pmi8998-charger.yaml         |   5 +-
 .../power/supply/samsung,s2mu005-fuel-gauge.yaml   |   1 +
 .../supply/siliconmitus,sm5714-fuel-gauge.yaml     |  47 ++
 .../power/supply/summit,smb347-charger.yaml        |   5 +-
 .../bindings/soc/qcom/qcom,pmic-glink.yaml         |   1 +
 MAINTAINERS                                        |  29 +
 drivers/input/keyboard/Kconfig                     |  10 +
 drivers/input/keyboard/Makefile                    |   1 +
 drivers/input/keyboard/asus-transformer-ec-keys.c  | 216 ++++++
 drivers/input/serio/Kconfig                        |  15 +
 drivers/input/serio/Makefile                       |   1 +
 drivers/input/serio/asus-transformer-ec-kbc.c      | 258 ++++++
 drivers/leds/Kconfig                               |  11 +
 drivers/leds/Makefile                              |   1 +
 drivers/leds/leds-asus-transformer-ec.c            | 114 +++
 drivers/mfd/Kconfig                                |  16 +
 drivers/mfd/Makefile                               |   1 +
 drivers/mfd/asus-transformer-ec.c                  | 551 +++++++++++++
 drivers/power/reset/Kconfig                        |   9 +-
 drivers/power/reset/at91-poweroff.c                |  21 +-
 drivers/power/reset/at91-reset.c                   |  17 +-
 drivers/power/reset/at91-sama5d2_shdwc.c           |  25 +-
 drivers/power/reset/ep93xx-restart.c               |  15 +-
 drivers/power/reset/hisi-reboot.c                  |  61 +-
 drivers/power/reset/ocelot-reset.c                 |  15 +-
 drivers/power/reset/syscon-reboot.c                |  18 +-
 drivers/power/reset/tdx-ec-poweroff.c              |  24 +-
 drivers/power/supply/Kconfig                       |  73 +-
 drivers/power/supply/Makefile                      |   6 +
 drivers/power/supply/ab8500_btemp.c                |  12 +-
 drivers/power/supply/ab8500_chargalg.c             |   5 +
 drivers/power/supply/act8945a_charger.c            |  61 +-
 drivers/power/supply/asus-transformer-ec-battery.c | 289 +++++++
 drivers/power/supply/asus-transformer-ec-charger.c | 208 +++++
 drivers/power/supply/axp20x_usb_power.c            |  10 +-
 drivers/power/supply/bq24190_charger.c             | 148 ++--
 drivers/power/supply/bq25630_charger.c             | 163 +++-
 drivers/power/supply/bq27xxx_battery.c             | 141 +++-
 drivers/power/supply/bq27xxx_battery_i2c.c         |   2 +
 drivers/power/supply/charger-manager.c             |   3 +-
 drivers/power/supply/cpcap-battery.c               |   2 +
 drivers/power/supply/cros_peripheral_charger.c     |  16 +-
 drivers/power/supply/cw2015_battery.c              |   6 +-
 drivers/power/supply/cw2217_battery.c              | 863 +++++++++++++++++=
++++
 drivers/power/supply/generic-adc-battery.c         |  40 +-
 drivers/power/supply/gl-e750-mcu.c                 | 369 +++++++++
 drivers/power/supply/gpio-charger.c                |  29 +-
 drivers/power/supply/lt8491_charger.c              | 430 ++++++++++
 drivers/power/supply/ltc2941-battery-gauge.c       |  10 +-
 drivers/power/supply/max17040_battery.c            |  39 +-
 drivers/power/supply/max17042_battery.c            |  21 +-
 drivers/power/supply/max77705_charger.c            |   5 +-
 drivers/power/supply/max77759_charger.c            | 244 +++---
 drivers/power/supply/mt6360_charger.c              |   7 +-
 drivers/power/supply/power_supply_core.c           |   4 +-
 drivers/power/supply/power_supply_hwmon.c          |   3 +
 drivers/power/supply/power_supply_sysfs.c          |   9 +
 drivers/power/supply/qcom_battmgr.c                | 195 ++++-
 drivers/power/supply/qcom_smbx.c                   |  32 +-
 drivers/power/supply/rk817_charger.c               | 350 +++++++--
 drivers/power/supply/s2mu005-battery.c             |  71 +-
 drivers/power/supply/sbs-battery.c                 |  11 +-
 drivers/power/supply/sgm41542_charger.c            |   4 +-
 drivers/power/supply/sm5714-battery.c              | 221 ++++++
 drivers/power/supply/smb347-charger.c              |   6 +
 drivers/power/supply/surface-rt-ec.c               |  96 ++-
 drivers/power/supply/surface_battery.c             |   7 +-
 include/linux/mfd/asus-transformer-ec.h            | 100 +++
 include/linux/mfd/max77759.h                       |   1 +
 include/linux/mfd/rk808.h                          |   3 +
 include/linux/power/bq27xxx_battery.h              |   1 +
 include/linux/power/charger-manager.h              |   3 +-
 include/linux/power_supply.h                       |   9 +
 80 files changed, 5494 insertions(+), 654 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/embedded-controller/a=
sus,tf201-ec-pad.yaml
 create mode 100644 Documentation/devicetree/bindings/power/supply/adi,lt84=
91.yaml
 create mode 100644 Documentation/devicetree/bindings/power/supply/glinet,g=
l-e750-mcu.yaml
 create mode 100644 Documentation/devicetree/bindings/power/supply/siliconm=
itus,sm5714-fuel-gauge.yaml
 create mode 100644 drivers/input/keyboard/asus-transformer-ec-keys.c
 create mode 100644 drivers/input/serio/asus-transformer-ec-kbc.c
 create mode 100644 drivers/leds/leds-asus-transformer-ec.c
 create mode 100644 drivers/mfd/asus-transformer-ec.c
 create mode 100644 drivers/power/supply/asus-transformer-ec-battery.c
 create mode 100644 drivers/power/supply/asus-transformer-ec-charger.c
 create mode 100644 drivers/power/supply/cw2217_battery.c
 create mode 100644 drivers/power/supply/gl-e750-mcu.c
 create mode 100644 drivers/power/supply/lt8491_charger.c
 create mode 100644 drivers/power/supply/sm5714-battery.c
 create mode 100644 include/linux/mfd/asus-transformer-ec.h

--ocmy6vpzxlunueag
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEE72YNB0Y/i3JqeVQT2O7X88g7+poFAmssjUsACgkQ2O7X88g7
+pro4hAAkjE/9NRGh4g/pPSrdZoyoXYwopDwqWu6w3lD9vbShrYsUZQxIEXwGPBi
Y8PTkAhHdZ97wFd067PKVE7mIkwFr+A6i+mgikEeh/L+bdQxKM+rzI4a5nRShza6
5K/QUb4Z1981RodcwFel0nTXVcShqK71Mwau0GZqPaPJpIqZOwCvlqIZwU+g01Vk
3OnHi7ZXxjs+HY+AVjrFec76FtwAz/z7YiXiD3UWArrGA/jazb4FtLC9t8dd8Em6
Z3Ey1K7tfyCq9eqBXaRA2TAUwq8pzEC7Ezoda1fHV+rNKAxqVbH54NzLU679yW14
zjKCip1711H298OaLeQg9Ow/XtUkUh9kReln4Lxd5aZPBy4CCRdxvvhBbzD4D1xb
PxIQkOIEaXOhRJRYHm8tWP4vj8jC+v2ful+91HKxcjYfyWb9e+npHP0leI6p5+D2
MW09NQ5bxA/vC85cELHxE74dbj+A7t38kN0+tclOe68bSsvTgE33sXIJuZMzolmh
0SBzk2I2iUUCZH5Gf5n9OBEuZC4wW4vG4cBkCBHCmU9wj+NvAnI/47sTv8JlU6sE
8bL9XHMmoyWLS1cpTyQzB+e1VdQKWXTmDZH5a4dy3mJJTiRC0SoDwsnPqByG3dY7
SPsfvlzNnvUXyIgLnEnRMeWstKibdOJK0j5PUpp43JbBqolEjms=
=9f7e
-----END PGP SIGNATURE-----

--ocmy6vpzxlunueag--
