Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796378729;
	b=ax6I62ZKyZ9sUqSWlhMjUmOr64jWuOJLlUoJ56ICvmo1QeeGPXBueopsPIiNKJmI9WWN
	 6Yezixr7AeGf+41zRc8gb4ndmbMWjOzg4tNDdx5PT/IIFQTfboxQmzkngqElg9b17sTS8
	 HdNSxq/IywM3Qq8ChooBnrgLEpIbLxc/Nmpdo0tsYspLN0/8rGZbACCdm82fghbhEOSky
	 r4F5XIQDNm5LxYXr2MA8t78KVU/UgarneBGNfisJkdXkDCbV1HwiIJbWaldtxqcIip0oG
	 AzbfEH/iNIg3gCL7C9gTNmF9EoME+ng6l9AG6WSw3g7PegYa519N+96k4Kp1od2SUfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796378729;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Jj4zbigrIJUiqQJfCinejQiXmC4HvKrpHgRDl8tDuUM=;
	b=Y3vQInRI+/EZ7vtaZgwjHEJjv5y2g/StbsQobZleKLHL2Tz+vdRkusc1k9LCXo1S/ymc
	 qNgIOC36G9iGW+w9XexJ1Fk6rGujFk6RGV2glkjASAeHJZHl1DEv22OwXO/pgrNSioItW
	 M1mJV5BTQ0zwhC3U/qzsyqJWDorv4bXylgiyq3x4hlTeg04tXdBQe/ZP02ECUxFnYsvsr
	 Emz6DIL8C/68AVs/cwww5L4WS25cNrXmy1Kj/V1L0Hlh04WCrhq4xN7dPfa6zusKLdoUo
	 2Giuxvm5exjx0hENwDiEwlsB9PfRi2/s/8pAQ1H/c7sp+4hGLDTdRvHWzasajVGFu0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=w7qdH78H;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CA08606A6AE
	for <linux-pm@vger.kernel.org>; Fri,  4 Dec 2026 10:05:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CA08606A6AE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=w7qdH78H
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c4cb6834eaaso130379566b.2
        for <linux-pm@vger.kernel.org>; Fri, 04 Dec 2026 02:05:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796378728; x=1796983528; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Jj4zbigrIJUiqQJfCinejQiXmC4HvKrpHgRDl8tDuUM=;
        b=w7qdH78HImvA7MyILWdE0dv7jGR4wm8XEBaNFzj/pAgfokKBx+IViAn9A5elWXv0wM
         3BdjPbYOCgbM/emYwOs3RslQ8hg4TO+fkKMnGFyLxQbv51icvSIPaJuax4MGT6DxHb4o
         4lnMvgylKehBuZTaUvX5J00m5agtW7btQD/RZTUP6CNx1ZTRzofcgwJKM8qZP01IfNv4
         hK0iwNCa4uQMmZd6hZVL5eduUQYHwBiWYGG8phihd1lEbjUgUtOIGa4xW+Ebwz3zBpwE
         j4SLjpnBAGiOYJqbHQDBIhwaO0k3OnEqAE4RRxDkqXAnQP2N8d4sNcapvG2JlFqdOJKc
         k50Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796378728; x=1796983528;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Jj4zbigrIJUiqQJfCinejQiXmC4HvKrpHgRDl8tDuUM=;
        b=2KPos3NMlyFUNbJlLZGoZOhfNO99QzSyXjyHjcC3xgZC1TUMR2FYf17jYKTW01cLHK
         yKOIovnPu4zTrdl3vfTytQVE4wzcUA/29wV43flIbBQNs1g6+4U2A4ga+3DtbWtYkyQ6
         F2CzLnXS4r7gcH45Wn1pkmJBkyvtUEdpxjTw8lyIQGS+7ZOZOiuCbJDTGlde5iPwIbYp
         ZL10/lDKx+AIlmCYGnG4fcWux100o1JEO3WliYbMDPw8Utr77GL/hCQFxcx7PrhLIJb6
         1w1fU9oR1R+/oJkvj+I6655lFmgJ410su2UjTHYvoxNOi5TfnCMQ1Ym8eOf1KAYQT06S
         AE7g==
X-Forwarded-Encrypted: i=1; AL+hErFdj+0nXpSu85ZxuQ/5GRldiSlSqybRElMEr6Xu9qA7kgZUiSQS7ZZaj2YkUcjpXLkjzo1eMCyZKg==@vger.kernel.org
X-Gm-Message-State: APuU4Z+BwaKK9JWarxFqe/yAc1SRouvUi3ARDVVkFZVUcnwvW6MvnRuW
	F4rO7i3P5vXp7JU5yMh9Gh0iq7+4R8ja/seDzGMGsvSyDnpKe8zqDaLtVc/Bt2ldfOE=
X-Gm-Gg: AZFdTZcMQEMDZT96pc3cDT6zEUG1nYN0FiDFb7h9Vy+esGmAuIcRP+kiigr3cDn/t6y
	yOQKxun7fX5bUUPnOhg3s57YA81rTIOaOHtHMw5QJX6PfLbHApg6vMVb/Akj/3lPEtPRDu7z2W9
	j8e5Iqa2HDYCs593K5LsKwbDHadFvgS6t7dAIslyG7iXX+Nu81uWMC2752qrm3kVZpdFt+X/EMz
	984n3Bt6G17VMwahqD/bcd6ZCfCI7sXH+XlNoBKfG84JhoEDZV/PzXlXlLSa+YD3Jz6uKO0Sg5h
	2TZKttAadLTMqaDzg/lNRYKR43OG279xfh8iDCUnxSwI3SgdoF78smDuDR2Su0bb7DxRsNc97Da
	shVUoM8ofmUuSwk/xCRlOrE3bwP/oRRV7aLaqteLGlxmgO1ahe9876nOv2jrskxGaJqhBnAKLXz
	+WvzPikvzy6G4IiGkHEr17UhJMH9atWQ9Yil3d6GExQeKAJVnKohsgdLfKuvFaV8fzuIbgNniSK
	+eB0av5xaMPdwDdb4UF4pSvsa2DRX9JVpxioHrn84jJmzNxOB2JYVrbyY/EDJrEU8zFrn8Y7xj+
	eG9n848HWPsMKhGMzVM6cSrnuDO2hX51fDGf5e6AR6LQpqvPPh2moOKSnwt9mPx15hjddm6oSPj
	8zch8BwTXCSvmKraDvg==
X-Received: by 2002:a17:907:a4cb:b0:c52:5bf1:f240 with SMTP id a640c23a62f3a-c5262544c41mr90376566b.31.1796378727949;
        Fri, 04 Dec 2026 02:05:27 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b42be89sm96229666b.59.2026.12.04.02.05.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:05:27 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Fri, 04 Dec 2026 10:05:26 +0000
Subject: [PATCH v2 4/6] thermal/drivers/samsung: acpm-tmu: OR pending bits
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
Message-Id: <20261204-b4-acpm-tmu-irq-storm-v2-4-614fe39140ce@linaro.org>
References: <20261204-b4-acpm-tmu-irq-storm-v2-0-614fe39140ce@linaro.org>
In-Reply-To: <20261204-b4-acpm-tmu-irq-storm-v2-0-614fe39140ce@linaro.org>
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

Each probe of a sensor group has its own pending register, so stopping
at the first non-zero probe in acpm_tmu_clear_pending_irq() prevents
the interrupt handler from seeing which comparators fired across the
group.

OR the pending registers of all probes of the group and return the
result. No functional change intended: the handler still clears the
interrupt and notifies the thermal core if any bit is pending.
"thermal/drivers/samsung: acpm-tmu: fix IRQ storm" uses the returned
bits to decide whether to notify the thermal core.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/thermal/samsung/acpm-tmu.c | 19 ++++++++-----------
 1 file changed, 8 insertions(+), 11 deletions(-)

diff --git a/drivers/thermal/samsung/acpm-tmu.c b/drivers/thermal/samsung/acpm-tmu.c
index 08856d713d5d..56f0b6c70519 100644
--- a/drivers/thermal/samsung/acpm-tmu.c
+++ b/drivers/thermal/samsung/acpm-tmu.c
@@ -393,12 +393,12 @@ static const struct thermal_zone_device_ops acpm_tmu_sensor_ops = {
 	.set_trip_temp = acpm_tmu_set_trip_temp,
 };
 
-static bool acpm_tmu_clear_pending_irq(struct acpm_tmu_sensor *sensor)
+static u32 acpm_tmu_clear_pending_irq(struct acpm_tmu_sensor *sensor)
 {
 	struct acpm_tmu_priv *priv = sensor->priv;
 	const struct acpm_tmu_ops *ops = &priv->handle->ops->tmu;
 	unsigned long mask = sensor->group->mask;
-	bool pending_irq = false;
+	u32 pending = 0;
 	int i, ret;
 	u32 val;
 
@@ -407,16 +407,13 @@ static bool acpm_tmu_clear_pending_irq(struct acpm_tmu_sensor *sensor)
 	for_each_set_bit(i, &mask, EXYNOS_TMU_SENSORS_MAX_COUNT) {
 		ret = regmap_field_read(priv->regmap_fields[i], &val);
 		if (ret)
-			return false;
+			return 0;
 
-		if (val) {
-			pending_irq = true;
-			break;
-		}
+		pending |= val;
 	}
 
-	if (!pending_irq)
-		return false;
+	if (!pending)
+		return 0;
 
 	ret = ops->clear_tz_irq(priv->handle, priv->mbox_chan_id,
 				sensor->group->id);
@@ -424,10 +421,10 @@ static bool acpm_tmu_clear_pending_irq(struct acpm_tmu_sensor *sensor)
 		dev_err_ratelimited(priv->dev,
 				    "Sensor %u: failed to clear IRQ (%d)\n",
 				    sensor->group->id, ret);
-		return false;
+		return 0;
 	}
 
-	return true;
+	return pending;
 }
 
 static irqreturn_t acpm_tmu_thread_fn(int irq, void *id)

-- 
2.56.1.915.g69d5ec7298-goog

