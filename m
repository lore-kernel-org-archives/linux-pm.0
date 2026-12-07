Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796662393;
	b=00JE8wLhswKaFknGoLDIao3ZouZCqEW465+6c9S0GJvayAllfDIqz2a12yYsq4slmHul
	 +Q6bP+vSohOLD9guBlnQtaa1dX1Pou8R9I/CJmxb3LBB+SKPG4sH9ANkdcpT6sYKJBo8b
	 qZSBmaVnqc9cRELX1E1EE1m3tg+xkRc/1Pnt60TmTIWpa69gfRgwDhAP1diA/gTIf6amm
	 2D4eynBXuAnJ4m5kC4GmQlcwgb2ac/LiSuVXYMyawWLgiWOwDdxOlSmQd2OJcwKaB6dgK
	 +IzEE04MpEayKQ0dlHtBg1P14Tfp3AtOzq5781WT90xYu2ig2eOb9eIcwcwNyRh2eAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662393;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=nu4ymHyKef7yNnw1EVIF5WdsATqwOR3tHHntKKPYH/s=;
	b=GI20JWTWS8yCgUZ4n4xoFrV7IFgbprYu4Re/CADdP23KHoZqPjUFpwoudx1bLO2Z7aWw
	 3G6+OfrxICXNtdQgueTZpsQvlnkobEnP1c/L3UTJL5o32diZUEYUB3iuUYIyC+7q0Sp+x
	 Mp849RlgLcJv+njTT58J2fu+8dzAU0k3kVINt74BJkiFS/5oklXOjB+qTjTZ10E+XX5R9
	 V9TNGBpRrfZdI7nJgXPUySTu7EPFAIcIQ88FSOEtD+SFW+YoGQkN6yHTLt+lpn+jEO0Rb
	 3PD5L+1p/AUxpU7HHYbxkA4iGDaLjK71lE024It4QhJHTsKQjpXN5pCh6IdZXwTxNKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=TVkbRIWy;
	arc=none smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2648606A684
	for <linux-pm@vger.kernel.org>; Mon,  7 Dec 2026 16:53:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2648606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=TVkbRIWy
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6ba12b00c76so3719357a12.0
        for <linux-pm@vger.kernel.org>; Mon, 07 Dec 2026 08:53:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796662391; x=1797267191; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nu4ymHyKef7yNnw1EVIF5WdsATqwOR3tHHntKKPYH/s=;
        b=TVkbRIWyLx3m9qf5wsIcTXB/JON8Uns820W0gPrF/fqXcyjVecrWKAayhPNEmDTGob
         hNPp4pgejOHJcvqbGnrVeD3Cdbt5s0HLccO3/8G4701jrRIFC/bf++L9A891lJ+ssTfV
         cBQxrPAnnBAEHUtAGmqqhyBlj4qRFMZrJjKNtnYWGKhSbiOYIA/9lUO/0p/0eoGJ8xNK
         qdQ+Yoxenl35OSSSz5O4UUFSZEE/sKTy8QnSGPxLKMmnPvUjsLvtVDolyneBU6Sqak3g
         N1UL4kSKYSMvfHvqV7b2ZEcDlIrPn05CJFL839MluPgjs3NcuMClYj/a4EoBgLg1vWN4
         jCVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796662391; x=1797267191;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nu4ymHyKef7yNnw1EVIF5WdsATqwOR3tHHntKKPYH/s=;
        b=JS0UrXggNd+l4munPojpsly3jIHghwglZ2qEfhhtYC/rnxjcdSrsIzr209UFEkdDkT
         oW/M47BuzgzK/vEamVSiaaDRhdrkS71+i+c8OyRf8JaY/dUPGkBqvMaDo47oJfWEaKhJ
         6BtX5P2GC7Lkq5fNK3OJfzx1wmnK4kwuBztmivTIX8vI6MuobUSBRELAReBD5QfAUcxz
         L9iKOrN7KUMrGSRKg+Lxh0Z0GxsHA6mexyYR1vpy18QsykAhkJTZmXCK69z6u0bF3L7N
         rrVTZ0b2fqXb1RDituhKGnQYgwqlyFzhXmMAS4YFXCKyiS78pL3BHhLzhmLfV7s8vAus
         hFCw==
X-Forwarded-Encrypted: i=1; AL+hErEFbebKASUT2KbbrxigSos4GxPndZSwoaK0VXCOmO59Zg3BvUDhkiNhQU+GuTEhnURdOrkYdTDdLg==@vger.kernel.org
X-Gm-Message-State: AB4q+uErkvGlHkEQaEPm8pTBe1sT2ghonlBH+AXiYyNy5GzYT1drBtU7
	RDgpfJWYyyTdZlydhVA68WW53OwId/roGKc6+6RulVV2MZWq7AAdkeZbFOIQagE+0ck=
X-Gm-Gg: AZFdTZfX3PeujQzvJEpcoleJaWtuzks+CqzWzkZPo1W9nzKkHsOM96+qa3sr4HNvDaS
	vpZuOluN8oMtV4YJaE04G4LXS7MOih3AEe5takAK02sZoTsX7qKOy9Njfm9pnFdQAfqgqUN/fbB
	VStNg5PlIei6+iA6d/z0DwqfNvjaaX4XWHx1j01628ELDswJ7v/Ndxo4QFnDo13E7M5XPSrPmUV
	PWwr7Se7/2vtTrLuVBx0i9KHgml7N3ovzFOc24XSrRTp9P3UqzhEBe7yHcWhXZp/Egu97gWj9rc
	I6/XnLLxVP8b0NSewwNwlh50NF/UfULm9YLLI70Z2LZ5TADFyqlNEnuEwPzPov+EFu1QhGtzC56
	HaBgvZ+8IBLYnSY+Vi09klpenNgPMQcCw7svWH4JZ9fIn2vJY6TpjoXFg/jokhGd3nN8Nakxs5s
	+J6zpMX88e6uGWyHAN2yVIE7uoLtIhQPbhygENGdwj8v30YOzEoir6fjKFHBGYYvnMSrWmHSHx0
	qZ7shpGkYpA0mpEDXHPzzWtH4/He+uM0H7p3AhnS4F6FgmBYkpKZIl660+NlLcZ0gZZPHR5Dtxs
	SlwaPmNf1J98jeJ5XIvCnD4Spe6LwBRC9mNdwzaiVffv0BeTknEOkYExE5U8RCpW8PN0juobQFc
	xLdrOIo0QdsPEDDC8aA==
X-Received: by 2002:a05:6402:4443:b0:6bc:550e:f9ae with SMTP id 4fb4d7f45d1cf-6bcc1645d72mr6251335a12.19.1796662391081;
        Mon, 07 Dec 2026 08:53:11 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbc00ed87sm3419771a12.34.2026.12.07.08.53.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:53:09 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Mon, 07 Dec 2026 16:53:03 +0000
Subject: [PATCH v3 3/7] firmware: samsung: acpm: add TMU set_hysteresis op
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261207-b4-acpm-tmu-irq-storm-v3-3-cf7a288d17cb@linaro.org>
References: <20261207-b4-acpm-tmu-irq-storm-v3-0-cf7a288d17cb@linaro.org>
In-Reply-To: <20261207-b4-acpm-tmu-irq-storm-v3-0-cf7a288d17cb@linaro.org>
To: Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, 
 Bartlomiej Zolnierkiewicz <bzolnier@gmail.com>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Alexey Klimov <alexey.klimov@linaro.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Christian Loehle <christian.loehle@arm.com>, 
 linux-samsung-soc@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 stable@vger.kernel.org
X-Mailer: b4 0.14.3

The ACPM TMU protocol has no helper for the ACPM_TMU_HYSTERESIS (0x16)
command, so all eight threshold slots of a zone keep the firmware's
default hysteresis of 5 K.

When a zone is enabled, the firmware programs the falling comparator of
each slot to threshold - hysteresis. A client enabling a slot's
interrupt therefore always gets a falling interrupt 5 K below its
threshold and cannot adjust it.

Add acpm_tmu_set_hysteresis() and expose it through struct acpm_tmu_ops.
"thermal/drivers/samsung: acpm-tmu: fix IRQ storm" needs it, so this is
marked for stable as well.

Cc: stable@vger.kernel.org
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/firmware/samsung/exynos-acpm-tmu.c         | 29 +++++++++++++++++-----
 drivers/firmware/samsung/exynos-acpm-tmu.h         |  3 +++
 drivers/firmware/samsung/exynos-acpm.c             |  1 +
 .../linux/firmware/samsung/exynos-acpm-protocol.h  |  3 +++
 4 files changed, 30 insertions(+), 6 deletions(-)

diff --git a/drivers/firmware/samsung/exynos-acpm-tmu.c b/drivers/firmware/samsung/exynos-acpm-tmu.c
index c68d60b4c0b3..c92ab9a00e2a 100644
--- a/drivers/firmware/samsung/exynos-acpm-tmu.c
+++ b/drivers/firmware/samsung/exynos-acpm-tmu.c
@@ -26,6 +26,7 @@
 #define ACPM_TMU_INTEN		0x12
 #define ACPM_TMU_CONTROL	0x13
 #define ACPM_TMU_IRQ_CLEAR	0x14
+#define ACPM_TMU_HYSTERESIS	0x16
 
 #define ACPM_TMU_TX_DATA_LEN	8
 #define ACPM_TMU_RX_DATA_LEN	7
@@ -115,20 +116,20 @@ int acpm_tmu_read_temp(struct acpm_handle *handle, unsigned int acpm_chan_id,
 	return 0;
 }
 
-int acpm_tmu_set_threshold(struct acpm_handle *handle,
-			   unsigned int acpm_chan_id, u8 tz,
-			   const u8 temperature[8], size_t tlen)
+static int acpm_tmu_set_data(struct acpm_handle *handle,
+			     unsigned int acpm_chan_id, u8 type, u8 tz,
+			     const u8 *data, size_t len)
 {
 	union acpm_tmu_msg msg = {0};
 	struct acpm_xfer xfer;
 	int ret;
 
-	if (tlen > ACPM_TMU_TX_DATA_LEN)
+	if (len > ACPM_TMU_TX_DATA_LEN)
 		return -EINVAL;
 
-	msg.tx.type = ACPM_TMU_THRESHOLD;
+	msg.tx.type = type;
 	msg.tx.tzid = tz;
-	memcpy(msg.tx.data, temperature, tlen);
+	memcpy(msg.tx.data, data, len);
 
 	acpm_set_xfer(&xfer, msg.data, ARRAY_SIZE(msg.data), acpm_chan_id,
 		      true);
@@ -140,6 +141,22 @@ int acpm_tmu_set_threshold(struct acpm_handle *handle,
 	return acpm_tmu_to_linux_err(msg.rx.ret);
 }
 
+int acpm_tmu_set_threshold(struct acpm_handle *handle,
+			   unsigned int acpm_chan_id, u8 tz,
+			   const u8 temperature[8], size_t tlen)
+{
+	return acpm_tmu_set_data(handle, acpm_chan_id, ACPM_TMU_THRESHOLD,
+				 tz, temperature, tlen);
+}
+
+int acpm_tmu_set_hysteresis(struct acpm_handle *handle,
+			    unsigned int acpm_chan_id, u8 tz,
+			    const u8 hysteresis[8], size_t hlen)
+{
+	return acpm_tmu_set_data(handle, acpm_chan_id, ACPM_TMU_HYSTERESIS,
+				 tz, hysteresis, hlen);
+}
+
 int acpm_tmu_set_interrupt_enable(struct acpm_handle *handle,
 				  unsigned int acpm_chan_id, u8 tz, u8 inten)
 {
diff --git a/drivers/firmware/samsung/exynos-acpm-tmu.h b/drivers/firmware/samsung/exynos-acpm-tmu.h
index 8b89f29fda67..960bbc86afc8 100644
--- a/drivers/firmware/samsung/exynos-acpm-tmu.h
+++ b/drivers/firmware/samsung/exynos-acpm-tmu.h
@@ -17,6 +17,9 @@ int acpm_tmu_read_temp(struct acpm_handle *handle, unsigned int acpm_chan_id,
 int acpm_tmu_set_threshold(struct acpm_handle *handle,
 			   unsigned int acpm_chan_id, u8 tz,
 			   const u8 temperature[8], size_t tlen);
+int acpm_tmu_set_hysteresis(struct acpm_handle *handle,
+			    unsigned int acpm_chan_id, u8 tz,
+			    const u8 hysteresis[8], size_t hlen);
 int acpm_tmu_set_interrupt_enable(struct acpm_handle *handle,
 				  unsigned int acpm_chan_id, u8 tz, u8 inten);
 int acpm_tmu_tz_control(struct acpm_handle *handle, unsigned int acpm_chan_id,
diff --git a/drivers/firmware/samsung/exynos-acpm.c b/drivers/firmware/samsung/exynos-acpm.c
index 15d2f708b0c7..383b27235eb9 100644
--- a/drivers/firmware/samsung/exynos-acpm.c
+++ b/drivers/firmware/samsung/exynos-acpm.c
@@ -689,6 +689,7 @@ static const struct acpm_ops exynos_acpm_driver_ops = {
 		.init = acpm_tmu_init,
 		.read_temp = acpm_tmu_read_temp,
 		.set_threshold = acpm_tmu_set_threshold,
+		.set_hysteresis = acpm_tmu_set_hysteresis,
 		.set_interrupt_enable = acpm_tmu_set_interrupt_enable,
 		.tz_control = acpm_tmu_tz_control,
 		.clear_tz_irq = acpm_tmu_clear_tz_irq,
diff --git a/include/linux/firmware/samsung/exynos-acpm-protocol.h b/include/linux/firmware/samsung/exynos-acpm-protocol.h
index c6b35c0ff300..8d4d3f5a33a8 100644
--- a/include/linux/firmware/samsung/exynos-acpm-protocol.h
+++ b/include/linux/firmware/samsung/exynos-acpm-protocol.h
@@ -41,6 +41,9 @@ struct acpm_tmu_ops {
 	int (*set_threshold)(struct acpm_handle *handle,
 			     unsigned int acpm_chan_id, u8 tz,
 			     const u8 temperature[8], size_t tlen);
+	int (*set_hysteresis)(struct acpm_handle *handle,
+			      unsigned int acpm_chan_id, u8 tz,
+			      const u8 hysteresis[8], size_t hlen);
 	int (*set_interrupt_enable)(struct acpm_handle *handle,
 				    unsigned int acpm_chan_id, u8 tz, u8 inten);
 	int (*tz_control)(struct acpm_handle *handle, unsigned int acpm_chan_id,

-- 
2.56.1.915.g69d5ec7298-goog

