Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797339456;
	b=KbrM42pZm4cx8aBuEAOdjSlhDTD7ok/sxYq8B6zGRbkiczxeCz3X1mLVYLK/xLSgOgfv
	 1LIfFsvlNBqCbJOQS+Y4vDbBbnjl+TpdRvksnPvhoq8SxAND6bGhmyZ9uH4ludoNXNFP2
	 P20hMA3/MqMcc0ajItPZf2A5teMPMiEerNfpo24903t2AIhw1dQGB5gWU6KFvUiOB1U3+
	 VBMSYmjcI6gS2hSq5wxttb968AHUT6fqn5aeTMm8OV6wBAGZq+h8ctnuIcyekUC9dKOX6
	 x3/hlL1vCnkZ94EkAICyLGxTxM6NmW1TCS6tC/knQz/fCQmHLo+EYLhAdsJqWnbBM6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797339456;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=wz6Xb0RR4+l4Bq4EhLoG9QL7dwVITCphIb7tutDEAos=;
	b=NEL2wB7fh/wzTiarFO83J/HE48JQ9+9nlYm3ZUOo4e1ugr8xcwd4heIqp/7bzDw2mx8+
	 01w1CTAHqtA5VQamLafwwFST1M/9SAOvw+UYyMYa6H3JunZcUL+bE60Jq/+qQgt9pLT7s
	 q2P/f5DvSfQrbtxTLvCQTA294prvH9U0nhl8y1QEPZKilB+0ywYXl+z3WKPwKNJ5T3Reh
	 YcbNme2NIEXxDhd09uw6RSK/Zm3aMLKf7npzmdLwh8HX10bjwVYjpLY6rhnDt7d4ahtYe
	 6FvLYsykI+OsqS5aWrVQRAPs6uiuFl6Duf+bO/g8cAZyriCuJo3+pJpBX197dS5MfUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=dR8WtBdq;
	arc=none smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 729A1606A338
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 12:57:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 729A1606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=dR8WtBdq
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6b894a5ce3dso734588a12.2
        for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 04:57:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797339455; x=1797944255; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wz6Xb0RR4+l4Bq4EhLoG9QL7dwVITCphIb7tutDEAos=;
        b=dR8WtBdqC5WShi+2sZA5af5cPyT5w31XItBI7+dQZSCXdmlAAgsuJgT76sBZ2VnAET
         StXf4yRV0KiZU8DNyLDfJ86te6oiABwmDbqsYf7ZB70AxnxYVkuyuoAScWMGg5KR1kc/
         W0iuBOiAVtrGAJvASnOW11A7c8MCXkI8gbFFvQEtQ6urZvKvlwWvp3mipa7W+Q2AE5lT
         EV5F6j1xMk4thlrDmSuZ/NljQe3RPji3L6jbNGqLjnxLEjk2vHVfbTQoyYyrLd+iiyvP
         j5je+IeZphBqj9cYNrYGcAEHTc6IJJG9FxawQAN414UWTsNv/iraE8uP27FO1We1v5Ub
         vs1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797339455; x=1797944255;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wz6Xb0RR4+l4Bq4EhLoG9QL7dwVITCphIb7tutDEAos=;
        b=bkr2VtvLp68yVNji4r8wD5xf1pNBXb1FuXOzM9FrV8Fl7fUv3AM1HpLyuZ2KQeVscA
         Mu52oodFa8JoHxPrWyGTq7a6ORg/kX9aA1hfiGD38bVmqnGHFlekYM/S5v0sZoEs8Iyv
         ei/fkN+amO91PMMfzGgVZZJsD6k7XCiTXnPe5Vlp3+VZtn6D+IGsv1vtoH7F7f76Ytbs
         AuhxMhckibBn6RfCJKsbnxAum2lblNxaqQ6lTf5Ymny9q1W3Ey/ooC/ZVbpG0dg/cfub
         TsWeshnNjsFqj/XQrJauh7l+SL9YL4oAFc7Ze6w5DKbeitHj6Y9WFK0FBgjVK0oSuTtg
         6FrQ==
X-Forwarded-Encrypted: i=1; AL+hErHEtafNPFoGc8s+6mEytEZFFdb37iNSu5aEIMMualWYLW/fpmToQfL3Ht1Ij6C7lEIderprXoui0A==@vger.kernel.org
X-Gm-Message-State: AB4q+uG5+ecItlQ/Pn/RuLZhQ7DKfSrEFxUCNGEAMjKMiKYz6ShhaB8a
	mAyKBz8zuIxA3hO5Hylq+mTc1OYce7wJVq9eC6gZtRqaSLcaEZehmWXB5bFn42uGKFk=
X-Gm-Gg: AZFdTZfPpeFH/DV0sGyBMEwGtY1G/h+kT1+1FsdxD1PaUVEhizbZ2g8wgtoHGy0KKnb
	Pj0c95r9SXLT6I7e7XICRWaYlXJguJnKIVtz++jWxDnTOyzfsv0XlZRYnbhYITVfUrzMQcnZyOT
	KsUmRNKxbs8Jubj71JKBhpa7xPF/8FNOuRB/PEMEU5vmbr7Y5tJ5ltNf+/fmoQ/3LQcuQXSNrn6
	CjfeCC12UttjORcpkfjY9Cp6i34guj28igidA5BKGlVFq8d7BuPVq/KbtJdSbwkgrhss86bbBs+
	zMESDWWvBNWKZMoID1bXnT+1rl/WtVpPwotRkMHNnUaSyEshmstJrRri7lDqRgfhqQW6kygjf62
	5FtPIXP51ZgAmfHJJrclCzPq0yvqcmCbEnmAJYN2W6mSlBUSQo2TlT6uwo2x5tIA2D0M2bQXspp
	s/WwOXDczH/IYJfLarHI0X8M4y+N5WWl+9aQ2jhDCjtUyBCVSBpfCJjWvw9Ok66u2VfvQehb3lX
	mqgA1Hr2y1QkF7eBlIztxDWed8Bso+mZJqh2iuvgLzhIyhGGcPhFKGKNzucj+vXHnDSZuCcSBDC
	dxj01uhHDcqU0DqaV/xPlOTnjE1YSmw+7Fy65vIkXOGU6El5DazjXvql4KFE5ONo1iv5UFcXvtl
	tQ4xgMV9wFp60j0OifTxDt+HulB+U+kKG48BOwYC5N4n/v1aNh/8u11ZKINa4
X-Received: by 2002:a05:6402:ce52:10b0:6bb:1354:220f with SMTP id 4fb4d7f45d1cf-6c7fae8209cmr965433a12.36.1797339454471;
        Tue, 15 Dec 2026 04:57:34 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805650f89sm617405a12.12.2026.12.15.04.57.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:57:34 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Tue, 15 Dec 2026 12:57:30 +0000
Subject: [PATCH v4 5/7] thermal/drivers/samsung: acpm-tmu: OR pending bits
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
Message-Id: <20261215-b4-acpm-tmu-irq-storm-v4-5-46402d9fa4d8@linaro.org>
References: <20261215-b4-acpm-tmu-irq-storm-v4-0-46402d9fa4d8@linaro.org>
In-Reply-To: <20261215-b4-acpm-tmu-irq-storm-v4-0-46402d9fa4d8@linaro.org>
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
 Juan Yescas <jyescas@google.com>, kernel-team@android.com, 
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
index 4490602fa182..00e43746945d 100644
--- a/drivers/thermal/samsung/acpm-tmu.c
+++ b/drivers/thermal/samsung/acpm-tmu.c
@@ -419,12 +419,12 @@ static const struct thermal_zone_device_ops acpm_tmu_sensor_ops = {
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
 
@@ -433,16 +433,13 @@ static bool acpm_tmu_clear_pending_irq(struct acpm_tmu_sensor *sensor)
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
@@ -450,10 +447,10 @@ static bool acpm_tmu_clear_pending_irq(struct acpm_tmu_sensor *sensor)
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
2.56.1.987.g2ec0ab4260-goog

