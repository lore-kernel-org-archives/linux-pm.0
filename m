Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797607240;
	b=FdprfxTJWQ06aaeJnw8JwngCVcowyIkPKV18DV3inbjIPkQyMRMSzvjrN3sf8QB6gPXk
	 ZDqBv8mXFTRJGpiP2dxniaGoLXUz0MJNaecss35Tliy32gT57IQ6dfKGWeLWFF3vrGgiv
	 U1vAY4y9+CY71XLjTxIXaBKeldrk/GZZmw2W71fsF8WtYOmDdDGzY5uJO+GGGKduQs2FI
	 PPJtqUNd7LYKWZa1woHGuGAEL+WAFVSLaWzZRN0SHKxHW94GasEl88aUstJX+uej9RQLt
	 jEqErDapxhBui1VjpzIG1fdWb8mmKzgulNr+AEHtRuBfO4fIEjfS+JgzZmffkxKRTHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607240;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mwM64OxjPfzf2zUwuAKFVLgzmmjY2X07Sb1vQca99c8=;
	b=4kwtfnFwxHXKsHVVjnZ5HGqeMeUOdIyfHDaL6z3lE7bVR+aAzpiadfVtjVVVxY4+tfMU
	 M00SX1KMe+fMTmBTbzkIDnwUVsL05qFO5w12uhC/+vsFbTG0WIjmE8YCIyRnvP2L7LBb1
	 FeRgxOgb54nDT0NJfv9hSsXx2pxR0sxcWAP5fVqz1vc6poZ6jrVskiRxKDRcozERgjyJw
	 kLEUJsxUJLJdOVvMpPSw4LU0SBppL6hhhbPvz/Uv4/HNBKiC2MIOHcX0O5gPq27nGA/y+
	 qk0ilgg67ne9Uz3l+zjxthvp62UxH8DOceGHHSfYakA0Ud097r974Mh7VACvPjd6uRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u94a2+ML;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6516F606A697
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 15:20:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6516F606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u94a2+ML
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f066274caeso11842065ad.2
        for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 07:20:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797607239; x=1798212039; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mwM64OxjPfzf2zUwuAKFVLgzmmjY2X07Sb1vQca99c8=;
        b=u94a2+ML4IffK58WYslt5QpCRm/Edey/UYIExIAKeg8qhWev+MYQdNbdDc1vVkLzlq
         ZLTPXHQ1FcsFSopSOfLpcj2VgTGnPyn8tDR0Lc+SKX/Q2yHsKcdLAt0DxWKZAzT32e2M
         muk7MfCMY/tntuaWXYa52JW8vyPKELGu5OQ1nLNkgXfX3TJB+Xrn1MfBz9biam6FhHPI
         clc4Ro98Uei1W6uZmzXCPHFvMVJTuJoTQCMwcE0RO6pl652hjSqAxnHI/1WsIySwP/Ai
         wre7mzDOzTFUEUnQeUYI36vazUMd8IBaHi75LyI82Ten1fkHgxJGcZ6LgGFBU5m2VBaB
         hRMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797607239; x=1798212039;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mwM64OxjPfzf2zUwuAKFVLgzmmjY2X07Sb1vQca99c8=;
        b=JhDtCS8Jq2ayanVKRvyB39Plo6He1WMt29YVUBRMowi3/9ZXtvF7Dj9+mu6jq6bg4v
         hNudHRI7yEoGZJVgfNglSQsc8zLU5P7Lx/Cxd027Z4HmT++QARL4uHC2Coh75tKtfCIL
         aK0tCUOQbMVGHpR2GAcTdCFmiXg9ahKbJa0R29Dz4yVufXMJbK7Vj93skPeP/klbE/3P
         5hVPOZe3Lgchs6wqtyKmQwTuFWq6uXdMwFbozTcZ4H5rhceOFSweguOZlF4tuHYWTxHs
         YMoNTtFSuacWkMBNuITXykPIGVa2wk1XCYLsR1POBVnYDzMcPQd/IuWmoktVZa/Tqbfb
         S1Eg==
X-Forwarded-Encrypted: i=1; AL+hErFed275sgrvznKCHgCW4ZVv9Mu+3WvnOeKPXSTt7Bd4qMm91QK7odjqAVeBxbY7bNXEjauQU8bsCw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFNsds1JpYII5vv5AXNqartwM6OPoy05nHrziIQsy9SsZXcbHdm
	9KbJNqEs3fqvkxSUFxv5r0IwvV1Hyz2oPl6xfczX6CU1KiDfTniHeNOw
X-Gm-Gg: AZFdTZc2y7aFuYFJjJLwpeHutiZm1ooMBaWABfjt62/zB+s3d6CRFNg8+OEHicI9n5p
	cRionnf3YjsIkq9I7qt+UKrqQsWbfBsBsDowHLBnqj54pBiD0NWFV7oYojLkni7XQi92sqIUGAY
	gquabCFIcsEYuweJbt5ZCQ+BPPvF7Vq5uPvZjTD7XR5iRUX4yScxPzg4vE1rt0HzTfGKxilMM9u
	0O+3026sFZkV79o51JLsMBHBSBmZ15eOy/9XaZV+ENAI0fzalTCIE0VRKlTkqndY4CAB/bwtucj
	xPdXyNA1WxS8wmo0Njm3AXOJQaWc1gxyYoik7W5wx0+97DsdS49RsVaMOrVOAr+rPqcqpO3s0Zl
	pFfYqnTJErkhVPmDFisj3okPkFpxQhVsucCAXeAPIRfLoLWiJs8iISIlOTcKpT8mjGmbNc12KDR
	oaav43ewsG+qM2rVaUzZ9Kng2F8M5EkN/NT5cHmQMDg/eJrkbKjyjowwo2Z4gFRzVEgq8M3WGyj
	uLJmhMZiBuJGTWw7LvyIwGO9bz1tB4Rz81D0jlK/klmYKcaBoXb13BtzKO289S9dlYIi2lyysC7
	iPN4eDxNbZ0nAxJEhFiBdft0UUNNP7WHTwesl+PquRBSLg2t0UFSl+kdomsXHmnIexKOE+EAgTP
	o/VFQLnS/jMWpm86IeRjUq36HMVA7M/kZ58Rre3RnSCK+bZG77OKr1wsWe2wpg9LrXa1n1/NNZQ
	Sy
X-Received: by 2002:a17:902:d2d2:b0:2e4:a360:fcc6 with SMTP id d9443c01a7336-2f548cb1ebfmr52506455ad.35.1797607238440;
        Fri, 18 Dec 2026 07:20:38 -0800 (PST)
Received: from arch.localdomain (ec2-44-229-123-55.us-west-2.compute.amazonaws.com. [44.229.123.55])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a66903sm99931605ad.39.2026.12.18.07.20.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:20:37 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Weihong Guan <weihong.guan@gmail.com>,
	mfd@lists.linux.dev,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>
Subject: [PATCH v4 0/8] mfd: bq257xx: Add support for the Southchip SC8886/SC8886S
Date: Fri, 18 Dec 2026 23:20:14 +0800
Message-ID: <20261218152022.13561-1-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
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

The SC8886 and SC8886S are register-compatible with the TI BQ25703A
battery charger, though some registers differ. Their charge voltage DAC
is 12 bits at 8 mV per LSB instead of 11 bits at 16 mV, and their OTG
voltage DAC has a wider range with an extra range-select bit. The two
parts differ in the manufacturer ID (0x01 for the SC8886, 0x03 for the
SC8886S) and OTG voltage range (3.00-20.80 V and 3.00-24.00 V).

The first two patches add the Southchip vendor prefix and the DT binding.
Patch 3 adds the register and type definitions shared by the sub-drivers.
Patches 4 and 5 add the part-specific charger and regulator support.
Patch 6 adds the MFD support, including a manufacturer/device ID check so
the SC8886 family can be told apart from the BQ25703A. The last two
patches add platform device ID tables so the sub-devices are auto-loaded.

Changes in v4:
- Return -ENOTRECOVERABLE from the OTG getter for out-of-range DAC codes,
  including the 0x00 reset value.
- Correct the range-switch write-order comments and changelog.
- Add Tested-by tags from Weihong Guan and restore Conor Dooley's Acked-by.
- Link to v3: https://lore.kernel.org/mfd/20261215141210.617139-1-jerrysteve1101@gmail.com

Changes in v3:
- Add support for the SC8886 alongside the SC8886S: same charger and DAC
  layout, manufacturer ID 0x01, OTG ranges 3.00-19.52 V (low) and
  4.28-20.80 V (high).
- Name the shared definitions and functions after the SC8886 family.
- Drop the Acked-by from the binding patch, which changed, and request
  review again.
- Link to v2: https://lore.kernel.org/all/20261210150003.853955-1-jerrysteve1101@gmail.com/

Changes in v2:
- Report the OTG output voltage through .get_voltage instead of mapping
  it to a regulator selector.
- Keep the current OTG voltage range where possible, and order the range
  and DAC writes so changing it cannot overshoot VBUS.
- Document that raising the shared maximum voltage does not affect the
  other devices, as each supported compatible defines its own range.
- Add the Acked-by tags from Conor Dooley to the dt-bindings patches.
- Add Fixes and Cc: stable tags to the platform device ID table patches.
- Link to v1: https://lore.kernel.org/all/20261208150146.591931-1-jerrysteve1101@gmail.com/

Link: https://www.southchip.com/next/tool-file/0b4d6e2e-4867-4dde-bba7-4eb980a4929f?filename=SC8886S_datasheet_v1.2.0_en.pdf
Link: https://archive.org/details/sc-8886-s-datasheet-v-1.2.0-en/SC8886/

Jun Yan (8):
  dt-bindings: vendor-prefixes: Add Southchip prefix
  dt-bindings: mfd: bq25703a: Add Southchip SC8886/SC8886S
  mfd: bq257xx: Add SC8886/SC8886S register and type definitions
  power: supply: bq257xx: Add SC8886/SC8886S support
  regulator: bq257xx: Add SC8886/SC8886S OTG voltage range support
  mfd: bq257xx: Add support for Southchip SC8886/SC8886S
  power: supply: bq257xx: Add platform device ID table
  regulator: bq257xx: Add platform device ID table

 .../devicetree/bindings/mfd/ti,bq25703a.yaml  |  58 ++++-
 .../devicetree/bindings/vendor-prefixes.yaml  |   2 +
 drivers/mfd/bq257xx.c                         |  52 +++++
 drivers/power/supply/bq257xx_charger.c        |  75 +++++-
 drivers/regulator/bq257xx-regulator.c         | 221 +++++++++++++++++-
 include/linux/mfd/bq257xx.h                   |  33 +++
 6 files changed, 437 insertions(+), 4 deletions(-)

