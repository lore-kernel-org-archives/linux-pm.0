Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796131190;
	b=qbnQPhK88kibbcyp0HvqGvYwvS2lWiqgCO6pfuWOq3hVG/ePNzWu5iWiipVfFftRM0+4
	 3NMFMbCyvVlxIal50fwUUYmTOAYvieysWn2fSFMb7jlx7EA2+Gp1oZLvNoSf3mc7YULOJ
	 Sl8EhXWTuGzGZSmYBCrRyuKE+IuPVgYHsGnltENCVDoLqUhwKBVbOLXZWab0+Gw5YWHug
	 HTBKI0lbsrAoZn0xLHnJEbmHI4nD8m2rWzwydGsvs7Q3Vzx+3cNnWgLeK9MddShOF0zqk
	 5FSezreAzv5IwBX8mTwi3lOWT+C6VquThWkWqq64BS0CczIGF98+Q1BkDhQi8XNCxTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796131190;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=KDTnj7+Aw2W2F6tnDXtAGfUU0KSZQ9Oy9xwJ/nArbck=;
	b=0uKmbr/2K0WhOpNy8L4irQCq3CcQdk7tF79gcu65mWZOuU9QxFI1Difuip88fnJiGbrs
	 Kk7ilrcCDomRllf70atbMowGGsBSHpiFHZK/uIDD88nKhUX74sy1zbYZLTNzg6v3vtwQj
	 InjrcQCqq7qT4BGENTxQd2JUpnnE1hL1I0t8qkcmv5rmUN7iGa4YvB3DaXbpeYguFS1B9
	 SQPu/H/17s4KSCIR6Fzn7g5skmOEisSpl0haOgOsAsYBVLK7umgrgk1MKNbbO970EEbas
	 4g/fz9Y0g6O67u/+JVT0bvWEl+oj6zI9QxqQ7GvDBxNiW7AXkGCktcsDzpBUb+Lwp9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ITy0fqaF;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AC81606A692
	for <linux-pm@vger.kernel.org>; Tue,  1 Dec 2026 13:19:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AC81606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ITy0fqaF
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c4203bbb1e9so1994345766b.3
        for <linux-pm@vger.kernel.org>; Tue, 01 Dec 2026 05:19:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796131189; x=1796735989; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KDTnj7+Aw2W2F6tnDXtAGfUU0KSZQ9Oy9xwJ/nArbck=;
        b=ITy0fqaFc5PPqBfcTkVB6JpMBO6J4Qe52RuL9xGbALLM+urZuDkMBeuV19SbuNIWh3
         G3KL20gHfk/Dxj76cR9osQOFQhrkhwx8pLwdE6URViKGls1/1MDHfZ97C8yB+0x9AwrQ
         J98Hyf7Pvmy9YQaRxnb0SO5I/Ik3WCqjWQ16omHp5H7OsRJGLvYvLYspKwsWUJWkQ+2v
         RYar8jXOGTHpkihN+zJxvcP2GTKCUR3euaY23MnWRQnDSq6Gp6yR7+muaYunaKkSekmW
         gzrVeRGx8nIySg0Dk4GL/0SW3k/goDxzO2jZKQSsBG7nZlM23hTamBeOoEsXfsu0vY2S
         19ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796131189; x=1796735989;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KDTnj7+Aw2W2F6tnDXtAGfUU0KSZQ9Oy9xwJ/nArbck=;
        b=jn3zV/JjxTlUXl5eE3Tj+Q9a3aOosZ5ymDcjqzgm2U1QNx+E1cZljX71dY1DtsxBQ2
         sa24N2AESDTiBmb57NEqh/XYWbIGCLgoYfhfp8ouPikzHnJQicOUpwyfr60THGnkbb7s
         olSw9NCDiKdCfayCBEAzU5aF/FRRxAQuDIg3rCIJBW1xSInaxZPXHMrEBVREX5opSWK2
         HuASuj3Y5sLThxmmfxR8NL3TLhpVbDjeAsV4ZE/YYZtEGdqR9eCeSrVuE/bYD2xpraa5
         ICrDs3E7OwDlgyINJvjhi15UpuoJu5jJphByaBdBIkrHkMaH3RhjJEwY/wyzJcLhwlj0
         q/3A==
X-Forwarded-Encrypted: i=1; AL+hErFQ3P3xj2YjA3G8z6k0tzABsp+3lOdn7PcGoOcRL6cHHa02Dm+929FU4BknOWfpH/2I86oqiyq7Ig==@vger.kernel.org
X-Gm-Message-State: APuU4Z/gJIilhg3ARGF88of5mEd9AAT6aKRwScXdYfiX1/lSWCbbXcDZ
	gjlVfMdumf1bShoP1taBnP1Ip9O8e5juzEHCAvB1Ubettu5hq6VV31yBOUFq+rnfIbE=
X-Gm-Gg: AZFdTZex0VSzL4dZkVivTiEkl7fOc8DXqIkGk2omdcmv/peLKJZQ6TWhYW7XEXCLpDS
	8h/gsg+WVJcnwFUDxExszVCE+40hiQgzDj0NzN6Dun/JoQLYuY4UayftypInZPXVoxhSdy9Q+5J
	OFdkGO0HinxLLcfezvvV7ajx8nzd4BF+INL0Pfn/RQzkFLMTI8Y4TiUXr3kx6291tUlxYaf94yM
	YD5GaSoyNJUpkELrQazUpiL1I2MG8DAE9t0ikB6f/7R5VxRIbh3bGARUmX86ZOy45Onii9ouddf
	DmYOr0dWGEbFSIJtUEkuux0ARUThzjgXpnMm3u/ToqvRdx3psftK4AcB2nGcJNuwXvJMLkdTzRa
	zwsTZlYTQfGWgnM3EP0gHu+378jTdF4e00J6dlXS6PLcbaD5Yrj0MGLfyQfK5unoPzQtJKODUIc
	ZcTbHmvrJl3RUmU+ZFwId7ysunipGdu4fdy3TXMhheZ5c+RAtfAmHqjVVEVnl8k71SLE1NZBXqK
	P6nzShnlkOcYKeBTgS28JZkP37wuaffaSthncGc5uipDLTNXnNRGyA/R8CvTw+gAWmjP4uelWs7
	BI48/+FwJP64W/untlMIQIIEsncSSzUX9LuuGllNy7V88ANOZ3d3URlgzNfUBZfyCsHhv3ScSlS
	Ktj6eplnL9KRAQvYPGxddtK744ZOIvLNP+If3S7I=
X-Received: by 2002:a17:906:640d:b0:c50:6bfa:3235 with SMTP id a640c23a62f3a-c513aade1d2mr2430377966b.45.1796131188747;
        Tue, 01 Dec 2026 05:19:48 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afc6fb3sm1243292966b.62.2026.12.01.05.19.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 05:19:48 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Tue, 01 Dec 2026 13:19:47 +0000
Subject: [PATCH 3/4] firmware: samsung: acpm: add TMU set_hysteresis op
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
Message-Id: <20261201-b4-acpm-tmu-irq-storm-v1-3-265039ee23d5@linaro.org>
References: <20261201-b4-acpm-tmu-irq-storm-v1-0-265039ee23d5@linaro.org>
In-Reply-To: <20261201-b4-acpm-tmu-irq-storm-v1-0-265039ee23d5@linaro.org>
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
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.14.3

The ACPM TMU protocol has no helper for the ACPM_TMU_HYSTERESIS (0x16)
command, so all eight threshold slots of a zone keep the firmware's
default hysteresis of 5 K.

When a zone is enabled, the firmware programs the falling comparator of
each slot to threshold - hysteresis. A client enabling a slot's
interrupt therefore always gets a falling interrupt 5 K below its
threshold and cannot adjust it.

Add acpm_tmu_set_hysteresis() and expose it through struct acpm_tmu_ops.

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
index a575caf871b9..2080f0267061 100644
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
2.56.1.839.g22a8290db9-goog

