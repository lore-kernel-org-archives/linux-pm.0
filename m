Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796662395;
	b=lFBSBvbHRcXHrYcAFO5fImw2jBvVd02fe6+YgtOPuN+/mfU74VaKRzl33RxD4KBDJC2v
	 iHh7TNzRYxlAlGgLRl2OTqTK4It29vzwEuW+Et/h80JWATbRDCt/fGtqHgOFAnnt/az46
	 pxWZjwaakLbitInJ73baLCfo7+itv1O0w/nHAVy3qVpVGyg8vA0QGHEIxUEiqbRGM1bxw
	 WbPaVgBSfiTPCRycj2ICZNNe3WgKv5nH6O2JOca5lwvKm3qu3Sw+Yrk+sFQS97zZt2pTl
	 lsZY+XnMiQjloIGcE3CemxIyX4ZLIGYF8EpWT2AEooHLjAtcG/s86cjUNsD7RQ7kB5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662395;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Y5sPyjrXRYRfdqUvdxFZm4YrjB6b04SXsoeAWYGOMho=;
	b=ZRJ4F2SIsmBZwTfugjtii0WzCFzn9aBhN580bGAWsWJEY5O/WxZJi1g7YxGu1CcNkFg9
	 OmhG5N124rCSJNHnud1zvhITxq2AuN6pVmZy4xnHl8Qv0qnl1aVgUA1RN2zNI0NnzX46d
	 dQDeBgkR6rn/YOf8qTCwBhQoPBPC3dsPkIcw9944lSP5jwriP7AmNpwN0a8U0TKkFFEtY
	 3xsqCrzV/bBG7KXkThnpCOH3xdusMPSL5bzZKstuxxXI0YiM7uRzFaovvyKJYkYo6Qw7V
	 SxUn4x46/fygK8dzemNfp8rVMY4h0ufPezSLUp3LaGkiLuUY0z1GHDkyVR2aGj5RFiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=jVgOzlle;
	arc=none smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A385B606A6B3
	for <linux-pm@vger.kernel.org>; Mon,  7 Dec 2026 16:53:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A385B606A6B3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=jVgOzlle
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6b587538a37so4250476a12.2
        for <linux-pm@vger.kernel.org>; Mon, 07 Dec 2026 08:53:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796662393; x=1797267193; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y5sPyjrXRYRfdqUvdxFZm4YrjB6b04SXsoeAWYGOMho=;
        b=jVgOzlleY9W6T3nn8CNl0j1nRm50vOdnQ3DeNciagtdC72NPyxSZDGMulau72eUfZk
         1zC7+Eyj1xmfnELuCsYiMGaJEMJnVuCxm6NqoT0u5u38jGyJsxvJbVj2GKii82JzL6oU
         V1dAwFUska+A7GX2IHXAK4D1Ki85ypI35MocIKRmv+qhoGQMlNNzKwLWR6GhFD2cIam+
         gOh9yZB5NWhnj/ap9yWzwjO3nvMCUwJbiZSHEoeaoJtwvlPlJ1ixl0kUcDHFZwjQF2NX
         7DWhIm51uOAknvyizg56fsOBRhUH5VJLWG0bVV3iQy1PJP+Emw9cgQWGF1Ik3rl8j+R8
         YuGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796662393; x=1797267193;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y5sPyjrXRYRfdqUvdxFZm4YrjB6b04SXsoeAWYGOMho=;
        b=kD/X9nDBUgKSjfAxzzBs+bSmoiZ339XwzU1fR5dv5JNcGnEy99dQ05latMSwm5oy/f
         K1Mh76C//gpVEeS6yrEaSYTea8KiLvK6tPSJK6ta7thKbHZE+e+QSv3hFgcqlPpdHsLL
         Qaf8Ux9zOaywt6Jp8jS0YMw389S+VbVaj6ailhjWc9neo+B7YY8pMbtAhm4z8ZBPYKcW
         3H/U3dSf05frMhnyvuXH5V/g6TuKRGO4Spxx9heldAXWyHa7X+HnxJgFyqR+iIdTMatM
         xltFExUiCpzUq3Grf64M1EaUSwMoThf21j1JBrDoif7F+oTD2R6xHOSKginrZX6kB+RU
         H1kw==
X-Forwarded-Encrypted: i=1; AL+hErFyFTb69HuTNJTFOkJyxOHHB7FpkOKI8S3wtqhMY0bsOytJ185d5rQttybAaATraUVexV7OcJUUXw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHs3jypnrXmgLzcid7Ua/RHUKFvgF3W/MREZU6VmazODjM4EIJr
	g3tzpcdceTiK5tZ5weGu+nAzkJZBmTukAAqi+hJJ/MDcEzpHfvR+Ej/X8JrodZsxVvs=
X-Gm-Gg: AZFdTZexcU4XHiCC70J1mPLgwcbi2is72Ugt3vKQ6cyXFSMRNF0RBBOiUSGkQvG4UgI
	sdhFtpbdIsyS053rwj7RPUQDYp6JLpcfzBillB2mHFknxjFFTV0H/QDJZbzXmhRPI7MF5os7yXY
	ktQXmqetATrYYtMRHnEfUhKysa1RER7mIKRhphccxl0eZTFuWujNnss6PCwiEpEmwrq4fhfOJ+2
	ynyKwinnXX14jIvqBY34o7QujKGpZIef7R485IuotdYMrMAS2eU0UQznMcPVr9O1pKglL687hyE
	ACcOrY3jWaR9r7mkYbhrxY6YS6NCtYcaBOVkgRt7E3pLtdfG+w3uyQiJTgP8DIJtYx/zK8TXRhS
	5vru7ai5GGQz9PXDvAwrq3t8VZdXnQYldp9N+5iVkm8mGZ5WhZd5afr+YqdIRkQZiIhVCG4rFnu
	5bD2Cx9fSPeOYNDiM9FsowDJ858fQ/vpfvlhDXr+cXN3RGhig6rH7autMqYN38TaoHFOKrZxAfP
	IfGz4xU9SCFaKtm1NAA6YdG6Z+UVv9ppgPjdsueAhN6kKtS2+TSMubAn0yRW3Dbh7Jn/+6WUZTT
	WqajARiEPMQsVpby3S38PrwXi1ua86rf7n1CljxoYNM8DwQsQ5n1I/rathYzgqz8FPPakCynSHa
	d2GiHuSJv6mc+fDSBiPY=
X-Received: by 2002:a05:6402:24a0:b0:6b7:cb04:7370 with SMTP id 4fb4d7f45d1cf-6bcc0c4d1d2mr6491316a12.12.1796662393127;
        Mon, 07 Dec 2026 08:53:13 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbc00ed87sm3419771a12.34.2026.12.07.08.53.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:53:12 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Mon, 07 Dec 2026 16:53:04 +0000
Subject: [PATCH v3 4/7] thermal/drivers/samsung: acpm-tmu: OR pending bits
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
Message-Id: <20261207-b4-acpm-tmu-irq-storm-v3-4-cf7a288d17cb@linaro.org>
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

Each probe of a sensor group has its own pending register, so stopping
at the first non-zero probe in acpm_tmu_clear_pending_irq() prevents
the interrupt handler from seeing which comparators fired across the
group.

OR the pending registers of all probes of the group and return the
result. No functional change intended: the handler still clears the
interrupt and notifies the thermal core if any bit is pending.
"thermal/drivers/samsung: acpm-tmu: fix IRQ storm" uses the returned
bits to decide whether to notify the thermal core, so this is marked
for stable as well.

Cc: stable@vger.kernel.org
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

