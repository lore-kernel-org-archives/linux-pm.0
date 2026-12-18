Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797607255;
	b=Gcy/vKCBw79o2XFsyItsAl45FMKnNlKkpPJWX7cITNQ7s+GC+iOhslC7+bSm40clLn20
	 Y9fM/AqbYC6mp5aKNoV1ZxMXnTkYY1RFikB7lZgpK57EXdmtvVNDjsFnfVqpeCo820494
	 pKm4vdDVqVP3LrZcFpPva+fmKIGPUQlwMxuI6Sv55y6RIknMgCo1aCq36VH5T9OZfpptr
	 bF74LnSzYD6b7A6rU9eFJf9aB5aGN+Vtk5ibwCmfUH7hbZ4y8GmqZGajJcNK+jUF92z8Z
	 Hhers683Zt5tMh6E/t4c3iIkXObxNJPOucJ6JedWdP57EG4DzhkLUkLkjW/PtV4hUCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607255;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QfT+Q582IyffMwwxfXIPekt1+BhZTvlPPBwLMtjJPfw=;
	b=jaFUQyt2RnP7U3i1KUXqDje+VgaO5cv2wBHNbbF8cqfwRNmcGKxd8XaZ0QmQ2cGohjEC
	 ICrzmbxSRO+yeX6S+rtsfNPyl8TkewPik940oGiZIDb11zRPdYI9idIDSeL3PX0kBKyc1
	 AtAcwkHOdA5x4c7Rwcp6dCoGLk6nKnIVoskzjs+sqjudc25RHrLDHHcU2JOKoG6avtpSp
	 tmW3aV7U5LRTbVp/5FPY9lUqVULBrKlUNsIRRcsVD6CbEGSc+FrI4zm6dXFV8BW379pn4
	 4Gzq74UWx+3mrt7O+nYD3cMqz70B/A1L9abIhXiVuudX0Ibv5IOwpK3HfnmOghe1rJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xmMHar09;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24FF8606A697
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 15:20:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24FF8606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xmMHar09
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f04f61282dso10208605ad.1
        for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 07:20:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797607254; x=1798212054; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QfT+Q582IyffMwwxfXIPekt1+BhZTvlPPBwLMtjJPfw=;
        b=xmMHar09rhps6R2Gh2Ppotots6l79Uk83C9/H83Q8vfeNXDWVy/6yn62l1oXOAuwgl
         nsKWEOnKgMAQzqp7I951C+cn6JFjUoRulYbxyUNtkUPKFt3k2YaNSMZMejnMLUU10mlt
         zatJ0AVUNsRbdwAxWZ+fG6b4sDC3Ogq8vf80REB4IlBPN49ToGFFPgFHQQSxa0Nk62ev
         m1plSqkHhjl+/VL1cf1M2DopsahKs6vFlqGjesgxoJ7uNn4WHMJR7JsjbKOL2xKZDZbp
         bf/+W69SaVu4HPXF3r8viNHYnwVSYXEIw6Kv1InLdA+JbJUm5FYIc1jRags6FtDMl0ZN
         f98Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797607254; x=1798212054;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QfT+Q582IyffMwwxfXIPekt1+BhZTvlPPBwLMtjJPfw=;
        b=QVbHCQPyg/B2EvpQ1l3lPjqYqsoz5UUTFMqir77pwGO1fqO+tGxZjmxW2Ir9BD5+dV
         2XS+l1rujZxVFFwJQVat1k+nS0PoZ7MRY2ltDzkyDc3eNydGPw/wDOsjtglYTgIZsdRY
         dfHCeXOx13C3KUe6HzVFmSXHmiPh7YrukfH0haH+xQiRyMl6KkQBJeha/P2y39TSPRmn
         K/nSML4YXtBeDxArRzMxd+qAkHUtYpJvKROr8e8VlFas4eLamLPlg4eZ3ivEwo8cNwLd
         CluOXO9xAEMR8v7buInjxUcCn59xsw/dcwoQ7mPFriwSlQ04YfFAKFh/G2+GoynjmZIF
         VLtw==
X-Forwarded-Encrypted: i=1; AL+hErGXlEwaDASoe2qYGnwCeLdL15wIP2S5COQfzTapPYec9qFEbQ/VpzedFIvkTt+dMu/ZoQuY4pZyeA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHFgOm2R7qKtawGHECD/BULCXEPkCNaikhFjp3G6x4vlyj/fQnA
	dG3sJxjzZaJIO2OoXQm4lW39nHFEGVYsTxGh6+fvo+MkCWvY4uDReJco
X-Gm-Gg: AZFdTZfs/Xmjn7105eiHn/VH7BLquy391bChQIcctj+tBsKf9di0TK8Rm4tF1jrwVXq
	mci5YVM/3JAs9k01azwKRUj51TgNJqoAwgmyMQ38tudnuxreM8PJA3jnwlIo9mLIx2U86Rfo9Us
	haBa3+D11y7i8JxSojcCajmzdWGwXhWsIqDqR/KlIhyltKzp5rxjjCgzwS9sVubvkeNzHN8sHpU
	1TVtn1mjmMGqdUaYVyUagByG+V90xT0tVSTjpKXY+EEZSaAg/g/daa5abbOqIv1KQhsyNo7GukF
	7QxQz5JQlYLHeMeUnp4lbp1HfkuhZWdYPrh4OTOjini7ch8vInfL6DNQHPhgXBFH+VXkbnMzzfz
	AhYeADzMsMDC5ogCC7m0yzT0PC/l1AygJDqQXjByZmKvI3r/9npOWJI5sbYXQB2Zx/PWvq8tRdT
	KIXbMBUQ1hznsaWCdUyIccb3ggO1lO38yODWoSSxlsGxh0odyJt67fmlSmWPd2fJv2TCJ8Y4Iqx
	R7ILYJQtan+IYZHGllOq7AMhPR3m5WLzYDtH/1N1ddhbSYH5hxJkHItbyI8+O2aix0q8BKVS1hR
	0GXJM6Y/ZFZAT14AaK6WPljm5lgLvryP+YUNB6raptSJ9daHnn/WY921bHufZWOYBCqn7FSy4Wa
	AgrzVeRmB30+ZRVGCIYpNZ21Ki+reHaC/4IqNZZBbPosoka5Qzf/sYhzhDhw36pdEoslxf1hDq2
	U=
X-Received: by 2002:a17:902:e849:b0:2ed:2b43:483c with SMTP id d9443c01a7336-2f549021370mr57528495ad.38.1797607253926;
        Fri, 18 Dec 2026 07:20:53 -0800 (PST)
Received: from arch.localdomain (ec2-44-229-123-55.us-west-2.compute.amazonaws.com. [44.229.123.55])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a66903sm99931605ad.39.2026.12.18.07.20.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:20:53 -0800 (PST)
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
Subject: [PATCH v4 3/8] mfd: bq257xx: Add SC8886/SC8886S register and type definitions
Date: Fri, 18 Dec 2026 23:20:17 +0800
Message-ID: <20261218152022.13561-4-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218152022.13561-1-jerrysteve1101@gmail.com>
References: <20261218152022.13561-1-jerrysteve1101@gmail.com>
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

The SC8886 and SC8886S share the TI BQ25703A register map. Add their
device types and the register field definitions shared by the MFD core,
charger and regulator drivers: the 12-bit charge and OTG voltage DACs,
the OTG range-select bit, and the manufacturer/device ID values.

The two parts differ in their manufacturer ID and OTG voltage ranges:
the SC8886 reaches 20.80 V in its high range, the SC8886S 24.00 V.
Define the common DAC mapping once and the range limits per part.

Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
Tested-by: Weihong Guan <weihong.guan@gmail.com> # SC8886, RK3588 laptop
---
 include/linux/mfd/bq257xx.h | 33 +++++++++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)

diff --git a/include/linux/mfd/bq257xx.h b/include/linux/mfd/bq257xx.h
index 379ef4ee8291..ff61897add38 100644
--- a/include/linux/mfd/bq257xx.h
+++ b/include/linux/mfd/bq257xx.h
@@ -518,9 +518,42 @@
 #define BQ25792_REG48_PN_MASK			GENMASK(5, 3)
 #define BQ25792_REG48_DEV_REV_MASK		GENMASK(2, 0)
 
+/* SC8886/SC8886S OTG Voltage Control */
+#define SC8886_OTG_VOLT_MASK			GENMASK(13, 2)
+#define SC8886_OTG_VOLT_STEP_UV			8000
+#define SC8886_OTG_VOLT_MIN_UV			3000000
+#define SC8886_OTG_VOLT_OFFSET_UV		1280000
+
+/* SC8886/SC8886S OTG Voltage Low Range Select */
+#define SC8886_OTG_RANGE_LOW			BIT(2)
+
+/* SC8886/SC8886S Charger Voltage Control */
+#define SC8886_MAX_CHARGE_VOLT_MASK		GENMASK(14, 3)
+#define SC8886_VBATREG_STEP_UV			8000
+
+/* SC8886/SC8886S ID Information */
+/* The datasheet lists a default of 0x00, but hardware reports 0x01 */
+#define SC8886_MANUFACT_ID			0x01
+#define SC8886S_MANUFACT_ID			0x03
+#define SC8886_DEV_ID				0x66
+#define SC8886_MANUFACT_ID_MASK			GENMASK(7, 0)
+#define SC8886_DEV_ID_MASK			GENMASK(15, 8)
+
+/* SC8886 OTG Voltage Ranges */
+#define SC8886_OTG_VOLT_LOW_MAX_UV		19520000
+#define SC8886_OTG_VOLT_MAX_UV			20800000
+#define SC8886_OTG_VOLT_NUM_VOLT		2226
+
+/* SC8886S OTG Voltage Ranges */
+#define SC8886S_OTG_VOLT_LOW_MAX_UV		22720000
+#define SC8886S_OTG_VOLT_MAX_UV			24000000
+#define SC8886S_OTG_VOLT_NUM_VOLT		2626
+
 enum bq257xx_type {
 	BQ25703A = 1,
 	BQ25792,
+	SC8886,
+	SC8886S,
 };
 
 struct bq257xx_device {
