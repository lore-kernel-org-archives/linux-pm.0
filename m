Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797180658;
	b=s85iODxaBlD3z37L2Q0U1KoGHhS4AxETf7W5Gk60yDhX3hA3srOYHv2z8mL6b+5dgmaB
	 lNSUskOTYYIuF3Y/aT7KPAWq6HXi9hB2pHwpOfZp+zja4laaVgHBHUft9ZYECd4ij0SJS
	 DPCzrH9AE1hMZWmThxCJaoyIKOcfAB8FpjBU/K3xA7PMj1Jw5Q6fBgn6zwbPiWFylPDoc
	 7HSByFg+SwmIE67p4griOiIijye0ZVUvMXooLqNNMTjy9m38XOVqFc2HFRNFJqCRMmxtZ
	 F6KRdNuaBPFmJMCOauGNdbGdBH20KG+i1k+9SfOQ/TjC00ydt/+TW5ktT8k/WO4y/sA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797180658;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=1gbArwow0KULVN4k+HLzrb38KAfViM0g8YVzfZ0hTKs=;
	b=YfTxCcg6+AWSxGkQzSg8cbP3jxoo04kYk79I09l8oxvYE/JlkEQO6pLtapcz73krX6eP
	 QiEjcr48zrfjy+ERVpRHB8r1OQ4vmF9CWiVJ5u3IZLSUyCF16ya16iWiH//bmsRJPnd4R
	 z0tea25xwtG1aYqQ0LnT0YQHMDN4goKN4fuRs11RDfB763oxGDFmNxLqh1z4IObFx12tS
	 YncFDDQ1GYn+5SKKnr3e/K71fmm+31flxwRme8/tiSE1kBErRr+wCztc79vDBsmONCLQj
	 T5iNp/5Ny9GJtXG43cFtF+qvqhQbeYqVa1uYQ6+lMlhZQ1wRxxbzmUXb4TPv37tC8MA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bPnnYvp1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 011EE60A6F77;
	Sun, 13 Dec 2026 16:50:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bPnnYvp1
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797180657;
	b=zdGeeUbO4bbo5iwostqGetQ3QY6QLifFvcJW9pSG2AW1QvI4NNY+3Cci4laTTMQQcwvs
	 mvAF/32AdjLqXtGMai/TPCf2m9cJ5t9KYYehMhY+KhUcursNURXbE9RVzqJJb2i8KOlYM
	 jmuvcZaeviZzWALEmrsaygT9vkSf9M755yzLm59WAGUJnZzo6PWrOXaDFjILqJZ/0Om15
	 rl1eR8dtT+G00JxEycGAkC2Aux7hnEc3LuchxLEppeXezBT6KL5lCCZiW5Q3bJVKOCWMv
	 wQuzaL1VmVwUbi2gJJjY2WX8IShbc/ZolhywVRjIYtHnMqpeBEzi/btB+fr6weUQpvw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797180657;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=1gbArwow0KULVN4k+HLzrb38KAfViM0g8YVzfZ0hTKs=;
	b=fTXr30v2D6cLie0gFa+CbT3hIj75T+4LjnHUncFI0ucAo9e7vl667YEmOY2/od+7c+Nz
	 yOkNCc4JELiAgD86PPmaWS9TUnVdR0pdGqLJvEewKc2KwHVkZItTEUUSVxv4GnceLEHBH
	 tIUt1HToRAAxK4afDud3DwYmpSZCRMDC+luWoNbMxIwHMI8DRfZ7KzUvbzDk9Hwz1SARh
	 ZUReJ3dAR2LOuv5Q6bsGez9zWIcFilnGGEVN8dSUmp1FOKd6XhxywQojV9O7sFGkQMXz0
	 Ub0mW4NoQ7jCgnmm2wmOCq3Gxz0etNYpol8wssCoGFcWadYusXGraEcNDxilfWQgTog==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4DDA31F0156A;
	Sun, 13 Dec 2026 16:50:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797180657;
	bh=1gbArwow0KULVN4k+HLzrb38KAfViM0g8YVzfZ0hTKs=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=bPnnYvp10ZA+YxAJtcJN1QCjusrocI9ivACfVpav7P1pFZSal2GHQaIyh6zyaFmQH
	 xp8jWRBn3Iyq312H8Gc/KJSbHEhop6GJqXb7S7O0hWO/xsjm9auH97+CLm+RjwhsJs
	 vBt+WTUu0G2fGoxazy146H+rKMfmk4qM/VYebJhN9fJUhr2hkO3VC+CR6n1ZNKBQ+5
	 xoDoRbB2zOuOAXysS5X5FLh5phHaUviKTj0ijGCEIhOrnDbN1f4c9aBQ561AtJgZFL
	 23exY9vTOVVE6zIhRuILHEpr3DU1R7775HgLCbkJGoqCu0hhMgby7QgvCdz08EoeSJ
	 Sggak1DBkn4Dg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D1C4253596;
	Sun, 13 Dec 2026 16:50:54 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Subject: [PATCH v2 00/12] Add the MediaTek MT6375 subPMIC
Date: Sun, 13 Dec 2026 22:20:51 +0530
Message-Id: <20261213-aries-mt6375-v2-0-622da5156ad6@yahoo.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3WNQQ6CMBBFr0JmbU2naBFX3sOwwHawYwIlLRIJ6
 d2luHb5kvffXyFSYIpwLVYINHNkP2ygDgUY1w5PEmw3BiWVRoWlaLMu+kmX1VmYSuMJlTXUIWy
 TMVDHnz13b34c348XmSk3suE4Tj4s+9+M2fuTnlFIQaa2ymrd1Rd5W1rn/dH4HpqU0hdTEfRqu
 gAAAA==
X-Change-ID: 20261213-aries-mt6375-c761412dcef1
To: Sebastian Reichel <sre@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Chunfeng Yun <chunfeng.yun@mediatek.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Lee Jones <lee@kernel.org>, 
 Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, 
 Badhri Jagan Sridharan <badhri@google.com>, 
 Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>
Cc: linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, linux-usb@vger.kernel.org, 
 mfd@lists.linux.dev, linux-iio@vger.kernel.org, phone-devel@vger.kernel.org, 
 Venkat Yadlapati <venkat.yadlapati@yahoo.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797180652; l=5614;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=s8AyPq5Uzbtdjcxhm52brZSSwDmOwjFCN33pySH35D8=;
 b=iKnt5Y2PbEc4ucWZ2DeXnYQ6bp91wRh9dlEAeBk5Lrmyw20zbApRec57pdS/REw529mUjE+S+
 YZ0QNJS/wDoCRYwSlFb56MeLPkX2JwQxc7eem9e6ny6ohI2s/9nbphW
X-Developer-Key: i=venkat.yadlapati@yahoo.com; a=ed25519;
 pk=e8KStCtEMvUP1Se/riB/KVnDAQFEVR2Dw2PcuA8/eME=
X-Endpoint-Received: by B4 Relay for venkat.yadlapati@yahoo.com/20261023
 with auth_id=1303
X-Original-From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Reply-To: venkat.yadlapati@yahoo.com

The MT6375 is the charger and USB Type-C companion PMIC of MediaTek
MT6983 boards such as the OnePlus Pad: buck charger, fuel gauge, ADC and
TCPC with BC1.2 detection. Add bindings and drivers for them, the BC1.2
detection submode of the MediaTek XS-PHY that the TCPC uses, and let
TCPM run BC1.2 detection through the port controller.

On the OnePlus Pad the TCPC sits on an I2C bus whose controller has a
vbus-supply child property for the connector. It needs Roman's patch
"i2c: mediatek: fix probe when vbus supply exists in subnode":
https://lore.kernel.org/r/20261121-6768-i2c-v1-1-98d51691fd8d@protonmail.com

Tested on the OnePlus Pad: charging from a PC (SDP, 500 mA) and from a
wall charger (DCP, 1.5 A), the battery level and status, OTG host and
gadget mode.

I used an LLM-based coding assistant to help write and split these
patches. I reviewed every change and tested them on the OnePlus Pad.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
Changes in v2:
- mfd: drop the OF dependency, only the of_device_id table is needed;
  mod_devicetable.h instead of of.h, and include what is used (Andy).
- mfd: terminator, wrapping and error message fixes in the read and
  write paths, irq_base 0, interrupts acked before they are unmasked
  (Andy, Sashiko).
- mfd: no regmap cache, with a comment why: most registers the function
  drivers use are volatile (Type-C alert and status, ADC results, gauge
  counters, interrupt status), and the few control registers are rarely
  written, so a cache would mostly be a long volatile list over the six
  banks (Andy). I can switch to a maple cache with a volatile table if
  that is preferred.
- adc: includes fixed (array_size.h, device.h, dev_printk.h, errno.h,
  mod_devicetable.h, types.h; fwnode.h instead of the unused
  property.h), MILLI, Kconfig text (Andy).
- adc: the VBAT monitor is read through its own enable bit and report
  register instead of a one-shot conversion, and timeouts are returned
  for all other channels. The ignored timeout came from the downstream
  driver, where it returned stale results after a real timeout (Andy).
- charger: OTG boost and online state under a lock, limits from the
  monitored battery at registration, AICR updates from TCPM (Sashiko).
- gauge: battery data set before registration, optional shunt resistor
  with a 1.0 default, thermistor properties renamed
  mediatek,thermistor-*-ohms, status refreshed when the charger input
  changes (Sashiko, testing).
- tcpci: VBUS from the connector vbus-supply; the workaround for the I2C
  controller taking that regulator is dropped in favour of Roman's I2C
  fix (see the dependency above) (Roman).
- tcpci: ALERT_MASK cleared until the interrupt is requested and on
  remove (Sashiko).
- tcpm: BC1.2 result applied once PD is done or found absent.
- New 9/12: "phy: mediatek: xsphy: Add a BC1.2 detection submode",
  moved here from the MT6983 USB series (Sashiko).
- Link to v1: https://patch.msgid.link/20261213-aries-mt6375-v1-0-ec9d2d66f980@yahoo.com

---
Venkat Yadlapati (12):
      dt-bindings: power: supply: Add MediaTek MT6375 charger
      dt-bindings: power: supply: Add MediaTek MT6375 fuel gauge
      dt-bindings: usb: Add MediaTek MT6375 Type-C port controller
      dt-bindings: mfd: Add MediaTek MT6375 SubPMIC
      mfd: mt6375: Add MediaTek MT6375 SubPMIC
      iio: adc: Add MediaTek MT6375 ADC
      power: supply: Add MediaTek MT6375 charger
      power: supply: Add MediaTek MT6375 fuel gauge
      phy: mediatek: xsphy: Add a BC1.2 detection submode
      usb: typec: tcpm: Support BC1.2 charger detection
      usb: typec: tcpci: Pass the BC1.2 operations through
      usb: typec: tcpci: Add MediaTek MT6375 driver

 .../devicetree/bindings/mfd/mediatek,mt6375.yaml   | 148 +++++
 .../power/supply/mediatek,mt6375-charger.yaml      |  47 ++
 .../power/supply/mediatek,mt6375-gauge.yaml        | 106 ++++
 .../bindings/usb/mediatek,mt6375-tcpc.yaml         |  66 ++
 MAINTAINERS                                        |  13 +
 drivers/iio/adc/Kconfig                            |   9 +
 drivers/iio/adc/Makefile                           |   1 +
 drivers/iio/adc/mt6375-adc.c                       | 313 +++++++++
 drivers/mfd/Kconfig                                |  12 +
 drivers/mfd/Makefile                               |   1 +
 drivers/mfd/mt6375.c                               | 279 ++++++++
 drivers/phy/mediatek/phy-mtk-xsphy.c               |  16 +
 drivers/power/supply/Kconfig                       |  18 +
 drivers/power/supply/Makefile                      |   2 +
 drivers/power/supply/mt6375-charger.c              | 503 +++++++++++++++
 drivers/power/supply/mt6375-gauge.c                | 702 +++++++++++++++++++++
 drivers/usb/typec/tcpm/Kconfig                     |   9 +
 drivers/usb/typec/tcpm/Makefile                    |   1 +
 drivers/usb/typec/tcpm/tcpci.c                     |  19 +
 drivers/usb/typec/tcpm/tcpci_mt6375.c              | 394 ++++++++++++
 drivers/usb/typec/tcpm/tcpm.c                      | 126 +++-
 include/dt-bindings/iio/adc/mediatek,mt6375-adc.h  |  25 +
 include/linux/phy/phy.h                            |   3 +
 include/linux/usb/tcpci.h                          |   6 +
 include/linux/usb/tcpm.h                           |  11 +
 25 files changed, 2827 insertions(+), 3 deletions(-)
---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20261213-aries-mt6375-c761412dcef1

Best regards,
--  
Venkat Yadlapati <venkat.yadlapati@yahoo.com>


