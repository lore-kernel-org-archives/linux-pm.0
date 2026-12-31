Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798698605;
	b=Gf50t3Q4Jaz7AZKk5TwxBHoJ6wEhPkME/E/rarXeY9oIM9tqyldVh9QXSZifMPtL55++
	 ejfTpzMOHEVBrCpB3QKDynWvGB0zC7y8RR5FVWy6u9ZejoYTLpO1Apv6aCn6RLihZEwo8
	 SN8rT+aG6lfqbRzyUvzgC29t984kXsRVDvvxfGakAcpqYz52pjciyWqk5yR9jyYZKbcdD
	 dKsXlx8wOcMJ1MHRtndL6Fy5I1wz388E8sydPXTmvb1vBGOdAqSnzK69GlT4i3Kd3XvJe
	 TMleTNfZxnL6ku93tEyp5M/F8RNKCVQ1XlMM95LN2LjRifFm/DWZgj8YzUv/FjH7hlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798698605;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=leW2Qgw1AOdOfj8g2FIc/HmxHT2saIGDqm3kS5ZjtaE=;
	b=D4SEQNBtmlF3VWy2s6xfWxJO/1RW6Yrz/9URm88e7wHC2NXrLC2bzwXTq79NMirPAGvq
	 Q9CG+NbxfGEED1nseggZ38fqnt86MDDHK0XwOI2/3anJKc8AJeuCYUNYyfR/yZgswIqxy
	 e56nlxCAPFqKeKDrl7hAWeIRZZyEFzvvaQ+4llqWXb29dB5Y8Hzyf9PLXw7G8eqCenkMO
	 LDEBSkbPNR4+buULswtKs7RVKXtqr0Xg3DVHL5F8DzmAYaNlrfpq14Ue/EmpRZzmOi1sG
	 vBrJAM6jTnhf8EQpDSaNsrppQnF4FDHu4CCBb5wKJN0xYVAxnpNe99HGuL8VdILGQGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xMAcOxAA;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CF30606A31F
	for <linux-pm@vger.kernel.org>; Thu, 31 Dec 2026 06:30:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CF30606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xMAcOxAA
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f715e64388so46838505ad.0
        for <linux-pm@vger.kernel.org>; Wed, 30 Dec 2026 22:30:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798698605; x=1799303405; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=leW2Qgw1AOdOfj8g2FIc/HmxHT2saIGDqm3kS5ZjtaE=;
        b=xMAcOxAAGqfTDDrZq2ghR8xGs+Ab17F9uSJt5fS3ka2PWJ3+DNNTI2pwfpfJ49VYSV
         UsYzw+GqJQk91YS8oL8mT4MIYlEUMBRccnjDwJWUXm4QGKpbmXzaQQIi8yj/ADv2WuI/
         SWoALV6XWOF98VuadtqX1x+VBSiNbq6CL4bPhpng8kncCULSmwnuqw4YZ9qufME+rrrr
         hM863fibDgDxC8v87C7Kk5vs4yWsr00y2krblo6QER/ztrPL6uxoj0CoxvuuQ0J9gK4W
         jIJYwwvaSyQUS0adTu+PDEkriRZ+UDiCUy6tFO+/gtArEjGBYYe4tBzGvJXWKj9PnN9Z
         yM3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798698605; x=1799303405;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=leW2Qgw1AOdOfj8g2FIc/HmxHT2saIGDqm3kS5ZjtaE=;
        b=gCYP81BVDFSiLh7y73l83NbR4RAtdf5BdRyeNDEkMFvE9RydA9fwgcAfl0A40OOVh/
         YCwUh1DVUEM9ci3oGZYWQtDLSbUgn2LrcyGlLePKPGsLlo3+4psHtc6akeirM+5lTR8a
         mE59SDXDiy8OfHKGakY62pmlgO2O9sBDiZCksiEl41UBlyiuzsrCECnLr9LDFqVkydFn
         AWUVeNH8Nk94rTO6wD9nOnSeZaYxQWu0Xs0t+JmKYsiim/PGEv7uDk/p3Op+uBTREYpG
         kvHsn+Pe6jybhQBkdsoxwUNX6F2sjWwPV6+nCpYQ86AKfiuz+tFHt9Eim8UTcC1FhdvC
         /rGg==
X-Forwarded-Encrypted: i=1; AL+hErGFaG/2uLOu+GlSYhuYPx34ba1XNLsZsGN5+4G5OnJktmuUuNpOzbc8WLtqY1OYU92haLqbgkiOYQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFlEVcm3f3iVKTDCGnDrBnAXLtkflUtwDHi94TXBxTTxhJ7MvdG
	co167QRuUQ4v7y0+XeVliGrzYA0s0XRrrLA/QQFXrLLTEkHfm8UcvyiucGDcsRRLP1ylmUux
X-Gm-Gg: AZFdTZeRXD5VVYNcD3HluihuPwRQPO7XE9iWG8Jf2XSJ7+8OGROBb/K/vj8PeNvCxwx
	XuMTCHcm+1BRLSDYRsokBA6zvZsZ8wwDEXS5favqFfxXDpItkgYXAr1kTrBf/bwD9tWdnd1Y2Ph
	pv8v3CYAMzAq9YMComN084aUQNqp7OosDrCEy03RCcl6A84XaM1BXtnqTVI1CaD31dmfUoYkMqg
	3uKgVE/DiLfMVVy4Fe/998/G+b8OjwJdbaTrJ30hYIEn/+JszvRrvWVIyM3UTbevp/UThgOScU5
	tjZpXT/10UmQvVaDs/gVLVLq9IR4XF3eAGUUJUWsWPDrCmsjqZfNy8m4727CijSmY0HwVD6ftFm
	BTwoG6zFyhf9iXS7JTQMhQvhCP4e6msolsXen50LDAYnWilV7sCq2elB2wnlROFpKKGq2Zrqv5/
	oJO/azm+6srOVvZVRgkcvlqvZVMzlGWqwSuWOUTk8CwDkbDq/QazPFsv/rHCgFFx374NC5+tHaq
	cJXyHD/RVdEyIn7t0y/urk5J95MW0oi1az/IORIdEWqXNB+2TRdIC5WisCDcPc21bfG0btiZvUW
	Z1dj4xtRb5R4Y2LGapDLdXJLR7lkVUTjLYHuXwuxfooLOKQB6GE4t5agmYsKa5m6hDuipFEBVK2
	Neknd34oMvSCOv1+X0e1n+1Cy/QuqXU7sGgZpr5E9+AHnA108KwUnyY2j5cfrIVvB+PQujuL5Uf
	q0ZM84hNgLtDifuN+XLNNa
X-Received: by 2002:a17:903:298f:b0:2f7:23a1:d67e with SMTP id d9443c01a7336-2f7722fdd4amr214799565ad.47.1798698604726;
        Wed, 30 Dec 2026 22:30:04 -0800 (PST)
Received: from LAPTOP-OTIGOKOF ([103.172.183.78])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a1a0120sm243924195ad.2.2026.12.30.22.30.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 22:30:04 -0800 (PST)
From: Carson White <carsonwhite060@gmail.com>
To: sre@kernel.org
Cc: wens@kernel.org,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] power: supply: axp20x_battery: Position the AXP717 power-off field
Date: Thu, 31 Dec 2026 15:29:49 +0900
Message-ID: <20261231062950.815-2-carsonwhite060@gmail.com>
X-Mailer: git-send-email 2.54.0.windows.1
In-Reply-To: <20261231062950.815-1-carsonwhite060@gmail.com>
References: <20261231062950.815-1-carsonwhite060@gmail.com>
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

Register 0x24 holds the AXP717 power-off voltage selector in bits
6:4. Using the masked byte as a selector multiplies the step by 16.
For example, selector 4 encodes 3.0 V but reads as 9.0 V. Passing
the unshifted selector to regmap_update_bits() also clears the field
for every legal setting.

Check the voltage against the supported range before subtracting
the minimum, then use FIELD_GET() and FIELD_PREP() to convert
between the selector and its register representation.

Fixes: 6625767049c2 ("power: supply: axp20x_battery: add support for AXP717")
Signed-off-by: Carson White <carsonwhite060@gmail.com>
---
Tested the read and write paths against an in-memory regmap for
all eight encodings, including preservation of unrelated bits.
The Anbernic RG35XX 2024 DT uses this driver. The 3.0 V example
is a test input, not a board default.

Found by code inspection with Coevon. Codex assisted with the fix,
regression tests and write-up. Tested in QEMU on x86_64 and i386
with local KUnit tests. No hardware test.

 drivers/power/supply/axp20x_battery.c | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/drivers/power/supply/axp20x_battery.c b/drivers/power/supply/axp20x_battery.c
index 4af1a209c..6961e7da4 100644
--- a/drivers/power/supply/axp20x_battery.c
+++ b/drivers/power/supply/axp20x_battery.c
@@ -564,7 +564,7 @@ static int axp717_battery_get_prop(struct power_supply *psy,
 			return ret;
 
 		val->intval = AXP717_BAT_VMIN_MIN_UV + AXP717_BAT_VMIN_STEP *
-			(reg & AXP717_V_OFF_MASK);
+			FIELD_GET(AXP717_V_OFF_MASK, reg);
 		return 0;
 
 	case POWER_SUPPLY_PROP_VOLTAGE_NOW:
@@ -756,14 +756,17 @@ static int axp20x_set_voltage_min_design(struct axp20x_batt_ps *axp_batt,
 static int axp717_set_voltage_min_design(struct axp20x_batt_ps *axp_batt,
 					 int min_voltage)
 {
-	int val1 = (min_voltage - AXP717_BAT_VMIN_MIN_UV) / AXP717_BAT_VMIN_STEP;
+	unsigned int selector;
 
-	if (val1 < 0 || val1 > AXP717_V_OFF_MASK)
+	if (min_voltage < AXP717_BAT_VMIN_MIN_UV ||
+	    min_voltage > AXP717_BAT_VMIN_MAX_UV)
 		return -EINVAL;
 
+	selector = (min_voltage - AXP717_BAT_VMIN_MIN_UV) / AXP717_BAT_VMIN_STEP;
+
 	return regmap_update_bits(axp_batt->regmap,
 				  AXP717_VSYS_V_POWEROFF,
-				  AXP717_V_OFF_MASK, val1);
+				  AXP717_V_OFF_MASK, FIELD_PREP(AXP717_V_OFF_MASK, selector));
 }
 
 static int axp20x_battery_set_prop(struct power_supply *psy,
