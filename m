Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436068;
	b=kbZhS/J9w3fxC1doVMfvi808pQUtuP8c831UvBxhuZvIWasTFZeAXywaoEfTMuTr9Laz
	 2iSsGrDaXYZNPOF8BoykBdJmWUwS1GTdZlSHa+RQRJ6LkvbQFeb1oLguydkBuAe7NfW6k
	 EjYijrkVQETGJH8kKbydWnoJhk27Eg9ZT4MVyYlxQg/pShG1ZidSIhUnPkb5B1RqBkahc
	 1Htg2uPQzEPDUM3qCCMDgktCKeDRKhPaa8h5O1uuGJY6+MYK6/NrkgGOtwev3GwSZ2MLQ
	 ngu2QiZkCZ3A5yQLEc8QWStI/mCKc18orVGPLaqhyzr7L/ElvCvJPM/9EWnKVCTtC6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436068;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=mJJfYm8ISbZppAo1r/iyKGD8Rv7EAAdUZhPOxnctC+I=;
	b=CETpp4qrP0mvcdKbkAmI1hjUfX7dodlblOxrrFkgtJwtOo976cVxBYqvmPPLxpWuh5Qu
	 ipyY0WmkPnP65XQFJXQaGAXEV9xfQeZFdgAmtDN8B69XHZjv8dyr8PYAY9bsyP7YbTvg3
	 VASBSQClnEKkX3OBMm3A1jMVHhb5s4MOyYKvV1dgO6hW+57RLKdWjSeXvl82rn+qwKkBA
	 I++pfTVlpxR/WKCz7FAXKHveMXR81mlXAd+5w/MZoTcPrjWBx3f9/qUJw54aNFNJ626tV
	 eW5LDyWDLt6VCeZLSUd4G4NbxmE+yzu/EYpOba0Us5+pFRaI+yDo1GTzelc0xJP0/ZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=LWdRW10W;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 729F2606A320
	for <linux-pm@vger.kernel.org>; Wed, 16 Dec 2026 15:47:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 729F2606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=LWdRW10W
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4deb7e5518aso1613953f8f.2
        for <linux-pm@vger.kernel.org>; Wed, 16 Dec 2026 07:47:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797436067; x=1798040867; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mJJfYm8ISbZppAo1r/iyKGD8Rv7EAAdUZhPOxnctC+I=;
        b=LWdRW10W6NfEviaA4sgFDe4YqneXoZekeX86gPitJ1NTp2ouH2Dg88sRwnHuYjHal4
         dZAms/z0UBqsnYcrHnlEkDsA11XiLpqCo+oD92Mwz+l/j4runXpjT9X5AavpgH5hJ81C
         k1E3aJc3IL+vbT67xN8wkcOyfAexrzQxfBL713jBRA5qkTK8mRf6fEcLhF9Xp8RYmUhN
         ezOTiyUgIFx47dmh5+cSYUOuHnyH0aCd8cGfYDcqAG9PHvsuVKqkt4tnh+tJt9HkYH6m
         WD+vJJqWcvxThF04mSu7qh43GYzy0rIA0ClaHAcckshwNz4uDQNG+pbfMgEvSosyrm/f
         19+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436067; x=1798040867;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mJJfYm8ISbZppAo1r/iyKGD8Rv7EAAdUZhPOxnctC+I=;
        b=R8PZNB4YkCg+CvRAEUdg3aYpYdDCwy86oWViCD3lGUrunz+KXYGGL2lxjHTeXC5TM0
         5ku9Y3Qdy0gyn1d8qxFzoYZdhnDrl3tVJ4yi6Blyqi97OzInm3bqzSEXyatJwg7Znnw0
         32uzO+glB2+5/P75zM2bInHJd1tZaZrgYD4NG81wOnmILboB9Y1euO7nKRnszl+TBNos
         /FRksAGeFL8O4jzfPJu715hXQumBRz8hEe4Nfocq0gc3/AOZNqt4QA4rxDvGipByENdw
         zn8V0nts1Q6Kiw7oT6lIaOmPx74SPCzUx4plNu281B7asy3TrFnIWBskYguH2ffRv84B
         3r4w==
X-Forwarded-Encrypted: i=1; AL+hErG4kdppaQXB/K1TnD/tKY8sc+4BYQaXWEbUxsdzz8go9h0RnigHZ8Rth14mTYz7iAyB4RncjI/eTQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGLeA2q/wLa5NdYio5fv/bjIiq/P6/07A5ExFyAA7X39wmqxzbi
	tbNfaiVKkXJS4u4aVN4sXy+BoDrsnvE0eUiMj3HFvIk5IMckhdvlNPd+EdtmHx57haw=
X-Gm-Gg: AZFdTZdqjx3XT9P1ByokhOZl+oG1tkJMVo8gYZ/Wg8dx9cr/kiwmm7LZjSEpEpd9rOn
	GL8gDA/fdtBMQi30qmv/H+Hgx2isUJSHFVHsmQfkuBRM0aam6HKbQittWNwlDrx3O0zajhShO2k
	sjYjZF4b1JDmCtUTeR1LLdJkXFDFiFRgPdMXz7oxhZ+6OepAnQULgPwoa1ROJZ01YkKZSeg98EH
	EfImtaogM9cCs27/J9g6bJdKYkM0QujnrYitYRGpjV87ukc4dLtsU0pbf83hdglChe6usopRuqr
	5eoQI2Qb+2uANHlY1nxmHUhF83ELeoixZ6nDXbGoMZriOeUl7mBepG55L8OV2PL5TQLmKzeL4jZ
	79e7pKmDBloSis8Ls4dtBglVJ1i3fKk1EcyTDbqMnxussEVRR+ucLBHAH7d2P2l62sxLBTt01+R
	LZZFhWdPfmgB0vTpnCUDpGkMeTmL/1OhvMiNYI2Ab5dwQgq69KooQVye800SASqTRZ8kH2aeGNz
	EWoNh7mgzR68OrMI+fKMvIRoTsCj/sTATXigGUiJAwQyEQJ6ioUoi05GNrvl3JjDnHgdgrxHeiK
	oA3Bx3OR8PCfsz92sb3jrfavy8jcefBYW/C2kiL+GYq4ZleyWLadofb6dFkGaoDOvGlRdMBDIaj
	RYQOllvohGCHbYk9GtkkYPwE=
X-Received: by 2002:adf:e011:0:10b0:4eb:d1b:e51f with SMTP id ffacd0b85a97d-4eb0d1be7a1mr2607067f8f.23.1797436066741;
        Wed, 16 Dec 2026 07:47:46 -0800 (PST)
Received: from [127.0.1.1] (82-230-44-19.subs.proxad.net. [82.230.44.19])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4ea5c7f2715sm6529341f8f.49.2026.12.16.07.47.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:47:46 -0800 (PST)
From: Alexandre Mergnat <amergnat@baylibre.com>
Date: Wed, 16 Dec 2026 15:47:40 +0000
Subject: [PATCH v3 3/3] thermal/drivers/mediatek: Add GPUEB thermal driver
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
Message-Id: <20261216-mtk-mfg-thermal-v3-3-46e033a34aa2@baylibre.com>
References: <20261216-mtk-mfg-thermal-v3-0-46e033a34aa2@baylibre.com>
In-Reply-To: <20261216-mtk-mfg-thermal-v3-0-46e033a34aa2@baylibre.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Nicolas Frattaroli <nicolas.frattaroli@collabora.com>, 
 Ulf Hansson <ulfh@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 linux-pm@vger.kernel.org, Alexandre Mergnat <amergnat@baylibre.com>
X-Mailer: b4 0.16.0

Add a driver for the auxiliary device that the mtk-mfg power domain
driver creates on MT8196. It registers the GPU temperature that the
GPUEB reports as a thermal sensor, so that a thermal zone can monitor
the GPU.

The auxiliary device shares the device tree node of the gpufreq device,
so a thermal zone selects this sensor by referring to that node.

Signed-off-by: Alexandre Mergnat <amergnat@baylibre.com>
---
 drivers/thermal/mediatek/Kconfig         |  9 ++++++
 drivers/thermal/mediatek/Makefile        |  1 +
 drivers/thermal/mediatek/gpueb_thermal.c | 51 ++++++++++++++++++++++++++++++++
 3 files changed, 61 insertions(+)

diff --git a/drivers/thermal/mediatek/Kconfig b/drivers/thermal/mediatek/Kconfig
index d82c86d9be56..a721b75d0790 100644
--- a/drivers/thermal/mediatek/Kconfig
+++ b/drivers/thermal/mediatek/Kconfig
@@ -34,4 +34,13 @@ config MTK_LVTS_THERMAL_DEBUGFS
        help
          Enable this option to debug the internals of the device driver.
 
+config MTK_GPUEB_THERMAL
+	tristate "GPUEB GPU temperature driver for MediaTek SoCs"
+	depends on MTK_MFG_PM_DOMAIN
+	help
+	  Enable this option if you want to get GPU temperature
+	  information for MediaTek SoCs such as the MT8196.
+	  The temperature is reported by the GPUEB, the microcontroller
+	  that manages the GPU power and frequency.
+
 endif
diff --git a/drivers/thermal/mediatek/Makefile b/drivers/thermal/mediatek/Makefile
index 1c6daa1e644b..3ec5295e8514 100644
--- a/drivers/thermal/mediatek/Makefile
+++ b/drivers/thermal/mediatek/Makefile
@@ -1,2 +1,3 @@
 obj-$(CONFIG_MTK_SOC_THERMAL)	+= auxadc_thermal.o
 obj-$(CONFIG_MTK_LVTS_THERMAL)	+= lvts_thermal.o
+obj-$(CONFIG_MTK_GPUEB_THERMAL)	+= gpueb_thermal.o
diff --git a/drivers/thermal/mediatek/gpueb_thermal.c b/drivers/thermal/mediatek/gpueb_thermal.c
new file mode 100644
index 000000000000..076520968d05
--- /dev/null
+++ b/drivers/thermal/mediatek/gpueb_thermal.c
@@ -0,0 +1,51 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (C) 2026 BayLibre, SAS
+ */
+
+#include <linux/auxiliary_bus.h>
+#include <linux/err.h>
+#include <linux/module.h>
+#include <linux/soc/mediatek/mtk-mfg.h>
+#include <linux/thermal.h>
+
+static int gpueb_thermal_get_temp(struct thermal_zone_device *tz, int *temp)
+{
+	/* GPU off: -ENODATA would get the zone disabled by the thermal core */
+	if (mtk_mfg_get_temp(thermal_zone_device_priv(tz), temp))
+		*temp = THERMAL_TEMP_INVALID;
+
+	return 0;
+}
+
+static const struct thermal_zone_device_ops gpueb_thermal_ops = {
+	.get_temp = gpueb_thermal_get_temp,
+};
+
+static int gpueb_thermal_probe(struct auxiliary_device *adev,
+			       const struct auxiliary_device_id *id)
+{
+	struct thermal_zone_device *tz;
+
+	tz = devm_thermal_of_zone_register(&adev->dev, 0, adev,
+					   &gpueb_thermal_ops);
+
+	return PTR_ERR_OR_ZERO(tz);
+}
+
+static const struct auxiliary_device_id gpueb_thermal_id_table[] = {
+	{ .name = "mtk_mfg_pmdomain.thermal" },
+	{ }
+};
+MODULE_DEVICE_TABLE(auxiliary, gpueb_thermal_id_table);
+
+static struct auxiliary_driver gpueb_thermal_driver = {
+	.id_table = gpueb_thermal_id_table,
+	.probe = gpueb_thermal_probe,
+};
+module_auxiliary_driver(gpueb_thermal_driver);
+
+MODULE_AUTHOR("Alexandre Mergnat <amergnat@baylibre.com>");
+MODULE_DESCRIPTION("MediaTek GPUEB thermal sensor driver");
+MODULE_LICENSE("GPL");
+MODULE_IMPORT_NS("MTK_MFG_PM_DOMAIN");

-- 
2.43.0

