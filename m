Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796485063;
	b=pRX5yIsr5p+5Qyqkh6GUsG/n8yYcLAHPeng54qHmOMoSZ2CVvYiLk5jxQfvwlMAJ0LDu
	 /++kRBFw7hEB7y6hICwAD+JO9tsLqA73LzEA8HlGyWM1XCpKix+pUluz+1cly8NcCVzet
	 CZfX+hiE/bCefOgYFX+2nTqj5FXytMBXDg3/yi4T66SEpgRe5UcLSTHFJfiqflTRUoAat
	 jRHv30vhn/ZnP3lVORxbSkvxlH2rArDdAVd2Dr4r5Wes/e2QGxIIg7wq8vTWNOmjfbhSa
	 HXWBgZzJWBzfOp+j74Cs9GzjFurLtusHNMYl94KM9qPOKyPW2vbcxIqppxYhVgVo4+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796485063;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Hmf8RdjyCBcV86sCHk6kcYmSlYMNPLur7xdABgVa1EI=;
	b=ssAjQs8D6XjOeAKvEnJXIkX1kT6ByK9fYQLw4q9mqClhWq6iIdp29Daic0aEczSdcobN
	 Fc2Wl7jziyptkVpa6XVZ7nqyD9crfraZ0hw0d4GPdkHlEqvjOUuAKYLFJKj8sCIggPJc7
	 ilxv/sZ743V2hkck/K2KTd6ov3AqBwLd+S2N5Ds4wEyP2fBDa94SYn/pe4fYrXebNZISM
	 Zs8bUp1kcJFABo7ndFZPiCWz2ZAjvw33t6zel9HUc8UzoVsXLHqmMaWw9S/btB5YMD9oL
	 tJgViQn336iXyFPTi3Kml3OfVT/Gx90nkAY7p24ddEOioeS1O/+Cb8ZxJuBcG0FRM6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mgcrea.io;
	spf=pass smtp.mailfrom=mg-crea.com;
	dkim=pass header.d=mgcrea.io header.i=@mgcrea.io header.a=rsa-sha256 header.s=google header.b=r1etbY3m;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56330606A32F
	for <linux-pm@vger.kernel.org>; Sat,  5 Dec 2026 15:37:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56330606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mgcrea.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mg-crea.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mgcrea.io header.i=@mgcrea.io header.a=rsa-sha256 header.s=google header.b=r1etbY3m
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4c4b8e58cfeso1628819f8f.3
        for <linux-pm@vger.kernel.org>; Sat, 05 Dec 2026 07:37:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mgcrea.io; s=google; t=1796485062; x=1797089862; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Hmf8RdjyCBcV86sCHk6kcYmSlYMNPLur7xdABgVa1EI=;
        b=r1etbY3mByzWUbBvyx1eZ5YbVjTNrfwK1YXy8D87JOtA4RhHdjMYPBNRFjreEEWptR
         rEFbTrCS6QD2X0X77kCQb9gqCKLZ8HD39DkkkY+UvkQvPhWrIwIqDnCT7gk8WEYAPnQf
         3g/Sa/bZGPTEpty9BPfU0b2b5z/mTJGPDXBRUT/Sb5B5suZxiuEEEU7Lf5VDEQ2ma0EP
         04hUfCXjhXkYZ1e4VBLCu/RgJijYeb8f6gZQfE5whI+SeQgGu0MkG6hoKChE6Ci7oKu+
         EeugpVPzKAqBu37Fjfj61aWncjhKup1HF2oNdbu2ti/iL86K3MVUr1ijN7NeyiG9bO0K
         Gisg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796485062; x=1797089862;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Hmf8RdjyCBcV86sCHk6kcYmSlYMNPLur7xdABgVa1EI=;
        b=kOeX8Oql13gSp3lQFqBhlqRLdr8bB9WZ86IzVegqZYGVQJvLfbgROc7ycNDWyBQJbO
         3kgrZIpUl0u3vEVBsxM45T3a+mQbCsdZebCd2U7RRSToNHWob9VmITCJNFmeo0elQLjm
         K54TZEehKFO0lBBs5MURklMsh74rTOx54U1yeNM1g8P3cPRPxohWxaFlxgg/IbUm7Uxo
         5xkqFDQgxB2sQrNz+fzDn0CyczU3XJWXktTeW6lfFrtDf1mCJi/ky23tdrU93UcOqXx9
         HIwZcmM7/frz3POvPPgqpfWGgB9z55ahLaRe3rNNMgp8MDk95C4bHgDViDLr82OseaIe
         X75w==
X-Forwarded-Encrypted: i=1; AL+hErHmwBxznEiTKYlhYc/6e6Pg4uwwhUf75lNAXmF1vMyJMzx5H/zWyfNYhespBMGnQPFHGeja8i1/mA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEhVYUdkQXdkNsY+JhaTvjFeBGL4z+pyBtAbfxvOIWgFK+BPIi6
	gK7oD9GJkJVF2PDkuCC/DRXujETFoRGduLnpTfRYZkgAfNlqeEObngI1MGAP+LmRGo8=
X-Gm-Gg: AZFdTZcTZt9f40oEWbRz+ev51O52P4Ww4bSuP1z26s8ARnE0gUSORYXiDxE2e7lEtmh
	F5u7k/T/hK8RhJcIN4wb20/8BTbeRKk78Sw5QpSMpuY3kKdWn3opaYETG3H1NS1fb2UB6F4CDZ+
	czg4ZVQINJ2Gbd+sziZ3RpaNXZrKUbh5zVmbJJe9o4GfGjuV1wzGa5Wz0PDQdPRatXUapzOZ0wl
	PI44zbxZD6NXOp7IBc1/fxehaw8vOyct4aauJcOpi/E/lODIK5CAfxPU2Pwml3p9Kj5ykqDbQLA
	64zTE2OxdFnTJ+RQpj8bIcDbQKIfUhFnQp0QKd/A9EROgjTk3RTPWjHpuf+QYgm2Spm83tE7NL1
	BfPXiMhrPHLDX6x7gKAK2njA2lPLjh0ksybQ9+KqAgtdLaQdL0SLuFKGDcyu3mL0aqEvh5rMbys
	0HzlYtnKIV3Yj11BmYjob4sbM7amNKmp2wQ2TJeqphutN7pkYSzemr0u/vbbKOXZ+LKquzALJfz
	i6gcV+nViN+kZ+knZFZb3QwU++MefuvDJYYotJYJTU4X8adG45ofUj9XnyRsJCUUzo/NbJWN08N
	QGd+pvrX+47gAV6PpaJsCX6NyiG3z+TW7/7FudUczFpT7LdvkbhYS6DVPD4QBQUJbHQ98wNtEIQ
	Srs6folno
X-Received: by 2002:a05:6000:4310:b0:4aa:bcd2:c3ff with SMTP id ffacd0b85a97d-4d1ea1d5eaemr10294074f8f.31.1796485061686;
        Sat, 05 Dec 2026 07:37:41 -0800 (PST)
Received: from localhost.localdomain ([2a01:e0a:9d2:5a71:51b0:ac1f:5c10:21da])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174ef2372sm12196506f8f.59.2026.12.05.07.37.40
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 05 Dec 2026 07:37:41 -0800 (PST)
From: Olivier Louvignes <olivier@mgcrea.io>
To: Lee Jones <lee@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>
Cc: Olivier Louvignes <olivier@mgcrea.io>,
	Conor Dooley <conor+dt@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org,
	mfd@lists.linux.dev
Subject: [PATCH v3 0/7] Add support for the X-Powers AXP2101 PMIC
Date: Sat,  5 Dec 2026 16:36:17 +0100
Message-ID: <20261205153625.21329-1-olivier@mgcrea.io>
X-Mailer: git-send-email 2.54.0
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

This adds the AXP2101 to the axp20x drivers: the MFD core with its
registers and interrupts, the regulators, the USB power supply and the
battery charger. The PMIC is on the HiBy R1, a music player built on an
Ingenic X1600. It follows how the AXP717 was added: the existing
drivers are extended, and the two power supplies get their own
compatibles because their registers differ.

Chen-Yu found the datasheets [1], and v3 is checked against them. The
AXP2101 comes in two variants. This series handles the linear charge
one (AXP2101 datasheet V1.0), whose SW pin drives DCDC5 and whose
charge current goes to 1 A. The switch charge variant uses that pin for
its charger's buck, has no DCDC5, and charges at up to 1.5 A; it is not
handled. The R1 has the linear charge variant: DCDC5's voltage
register (0x86), which the switch charge variant does not have, holds
its default 0x13 and reads back what is written to it.

Not handled yet: the PMIC's own fuel gauge (the R1 uses a CW2015, and the
AXP2101's reads 0% without a battery model), the power key, the ADC
channels, the TS pin, and writing the input current limit.

Tested on the R1, on v7.3 with out-of-tree board patches, again with
v3's register map, DLDO1 and termination current changes:
- The rails the stock firmware turns on (DCDC1-4 at 3.3, 1.1, 1.8 and
  1.2 V, ALDO2 3.3 V, ALDO3 1.1 V, ALDO4 3.3 V, BLDO1 and BLDO2 2.8 V)
  read back at their stock voltages, and the regulator registers
  0x80-0x9a stay byte for byte as the stock firmware left them. No
  voltage was changed from Linux. BLDO1 and BLDO2 (2.8 V, the LCD
  supplies) are switched on and off from Linux by the panel driver,
  through bits 4 and 5 of register 0x90. DCDC5, ALDO1, DLDO1-2 and
  CPUSLDO are off on the R1 and only come from the register map.
- "poweroff -f" turns the R1 off, through COMM_CFG.
- Unplugging and replugging USB gives one VBUS_REMOVAL and one
  VBUS_PLUGIN interrupt, and the USB supply goes online 1, 0, 1.
- The charger registers read back as the stock firmware's values after
  boot, and the battery status is Full on USB, Discharging unplugged and
  Charging after a replug.
- With v3, the PMIC registers 0x10-0x1b, 0x61-0x64 and 0x80-0x9a read
  the same after boot as with v2, and regmap's debugfs shows COMM_CFG,
  GAUGE_RESET, WDT_CTRL and SLEEP_WAKEUP as volatile.

The series is on for-mfd-next (93360adf2793, v7.4-rc2), builds with
W=1 at each patch, and passes checkpatch --strict. The bindings are
unchanged since v2.

Changes since v2:
- mfd: the register map checked against the datasheet (Chen-Yu):
  - the writeable and volatile ranges split at their holes;
  - COMM_CFG, GAUGE_RESET, WDT_CTRL and SLEEP_WAKEUP made volatile;
  - TTE_H and TTF_L dropped, and DCDC_MODE_CTRL (0x87) with them: none
    is in the datasheet;
  - JEITA_CFG3, THERM_REG and CHG_TIMEOUT added, so that the writeable
    ranges follow the datasheet's registers.
- mfd: every AXP2101 object placed between the AXP8xx ones and the
  AXP15060's, in the header too (Chen-Yu).
- mfd: the commit message names the variant and the datasheet, instead
  of the hiby-custom-kernel driver the v1 and v2 register map came from.
- mfd: the i2c_device_id entry uses .name, as its neighbours now do
  (rebase, and the Sashiko review).
- regulator: DLDO1 goes to 3.3 V, not 3.4 V, per the datasheet.
- battery: the termination and precharge currents capped at 200 mA;
  the datasheet marks selectors 9 to 15 reserved.
- Acked-by from Krzysztof on the three bindings, and from Sebastian on
  the power supply patches.
- Rebased on for-mfd-next after v7.4-rc2.

Changes since v1:
- mfd binding: axp2101 placed by the order each allOf list already
  follows (Krzysztof).
- usb-power binding: the AXP2101's input-current-limit-microamp
  constrained to the six values it has (Krzysztof, and the Sashiko
  review).
- mfd: axp2101_cells is const (Sashiko review).
- Acked-by from Mark Brown on the regulator patch and from Krzysztof on
  the battery binding.
- Rebased on for-mfd-next after v7.4-rc1; no change to the code.

[1] https://github.com/eggfly/AXP2101

v2: https://lore.kernel.org/all/20261115171150.64431-1-olivier@mgcrea.io/
v1: https://lore.kernel.org/all/20261023100401.67592-1-olivier@mgcrea.io/

Olivier Louvignes (7):
  dt-bindings: mfd: x-powers,axp152: Add the AXP2101
  mfd: axp20x: Add support for the AXP2101
  regulator: axp20x: Add support for the AXP2101
  dt-bindings: power: supply: axp20x-usb-power: Add the AXP2101
  power: supply: axp20x_usb_power: Add support for the AXP2101
  dt-bindings: power: supply: axp20x-battery: Add the AXP2101
  power: supply: axp20x_battery: Add support for the AXP2101

 .../bindings/mfd/x-powers,axp152.yaml         |   3 +
 .../x-powers,axp20x-battery-power-supply.yaml |   1 +
 .../x-powers,axp20x-usb-power-supply.yaml     |  12 +
 drivers/mfd/axp20x-i2c.c                      |   2 +
 drivers/mfd/axp20x.c                          | 117 ++++++++-
 drivers/power/supply/axp20x_battery.c         | 222 ++++++++++++++++++
 drivers/power/supply/axp20x_usb_power.c       |  86 +++++++
 drivers/regulator/axp20x-regulator.c          |  88 +++++++
 include/linux/mfd/axp20x.h                    | 114 +++++++++
 9 files changed, 643 insertions(+), 2 deletions(-)


base-commit: 93360adf279353f5518e4afdc79a67c256dd352a
-- 
2.39.5

