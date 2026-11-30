Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796048386;
	b=y6jYbdJFYjBtqOKTEaWoEgqhdVJNFE52xqL/e53NxKtIB7kRYSjdSlOuXLBgsDWjwfLm
	 33s/b7eBChAzQ337nl9aQ/cme6gTxhzIjyHY78Po/iVqcgs0XE3ipX3GQ3RBhdqjkjiCV
	 wkx2xR2LnhGK2yCXc88oZhzfLSBef5OUQIjtWUuTYlS4xDUBsx94M7r6e5kpjV44UMf8/
	 f3mtcQu2oRUcRGLwB4TuVtcOPiM2c8UOrK/Wn5zYZC+F7fnIcOrAaPN+8oMl0NOvRh/KY
	 m4J+wS2vr52jYAeMh1VjJ01MN7znxM0x9GdOsNGSCGeOdQvjI6SK9G5vo4+IIMbbLEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796048386;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=VFZS8NaaLgYryUwmL7kHDe5z8C7d8BX2ObN93iatOTU=;
	b=p0OyDZUJVh+hpocwJa26j6EvMqJSMg4MUGCgCXds83f1v3AcGG2NYD/IyXuwbGXTIVXD
	 teiwVl+7VjMyolJhJAPJ2/GzldtRGhFR9VjHDMFBHgxCS7v41ZSL4Un9oNwx6C2PbpThD
	 +HqikNcoxWtjrNy0Me2qOkzvQPxg4/6WjEpSWqJClqGpkeuAitaR3f0XwqrW/gk+xIO5E
	 m8Qaft+FWcz1FxpbbXeLhDaGsa8K85yeu8K56/wFOR3TUNT8AmMCGse0Aw4eh4E3eynX6
	 r4xvOoB3UKMZyQKvqdcAGaGNZ+LTeaJflZrnjIiZn7riwQD4Xgl/oNGzfEVP7Uxe0mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b="Gu/lEqBL";
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67D9860A2601
	for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 14:19:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67D9860A2601
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Gu/lEqBL
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-49d05d51553so72491165e9.2
        for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 06:19:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796048385; x=1796653185; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VFZS8NaaLgYryUwmL7kHDe5z8C7d8BX2ObN93iatOTU=;
        b=Gu/lEqBLv5IaH/x0lTFOGJaVTiRFObjSOa1ABvr40jVlCBK2J0lsrmhQXsoRCivpJi
         IcKHjPwS9s35BhVwz9EvuY87G3qxiX5Rs8fcabozSoH9WIbS2oglNQK/OXPOc/e+uO9e
         FCJq3JJ/X+g1hOBdcAzluWibAjychnGbAVlAtdVa32gJOXU4LGJaqRMp6UJXGq7oN/dW
         gXIFglciyqjQl5spDOy+r7P8dvu6mjJvteCQe09K/wPp2E4fn3OnmEaRNt9JAgXGdWq3
         leJVEIlbFcEZS6GrzCkKcQ1ZFpCAVjN4BrLSQSR79mTFrBYdgkvzDWlIyivqvnmfjICf
         HAJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796048385; x=1796653185;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VFZS8NaaLgYryUwmL7kHDe5z8C7d8BX2ObN93iatOTU=;
        b=UB1w8NKIg9v0Wh198TyXtVGZ6zYXBStjHBmQynI9FBPDH7vMoxKdtrIkxqTX2l99Nf
         WNoc+KBn5DCw9J7M/m+puuDL4VbwPpOZF45phrX0R8SZP8/BaLKUALZnukcIA9Qjn/I7
         H9vMR9KV5GxIP39Aqkd9JkS0a3vD4ct2x0lW8BxddCIMWLFpGSabc3jsdMc/oTEjWZvU
         6+AqVy14KU9aS4xj4U5SIjCCq2bt6oEpvEYxswjdNPrrtKhz/XTpu/nKUyQJYiUPsf1p
         zSRP4JJozyTyEdwEMzTjwF5EhodbeDKaus+N0yy9D+r5WQRz/8wogINAlRhgCPQ5RdLR
         vjfw==
X-Forwarded-Encrypted: i=1; AL+hErF5vL5W2oH+TlzYSqk8aXgzQwj3VaPGb+O4QTHk1WOwGscQ/dBsohony6fxum38rvvQgjQOafIujg==@vger.kernel.org
X-Gm-Message-State: APuU4Z8HZwCneRm7W5xsPZXSfy29JWDUvksOxdd8qHKdT3oIZeBiJYXw
	zJCM6uql0xW3YX9Cz9+2tIxXA8kXg6j+hqHbX5ocvLrAbUlRZbhqqvmwxUEwDUNsdpU=
X-Gm-Gg: AZFdTZc1MsE9E5gSotURkUJ2TyKy9AmpBAjh4Ck4uTOSQ1jCY2bg2Yl8tjew7XfuZLj
	UjbwooY8wsI8Qd4ilMt/TOyhMbbeRsTZ6a3RqIs6mlSy7uWzDKiI8wkJFj6jr0HFxpIP5MvzEsI
	ch9bSZg1kGlKsfd5Ca3YQvSwTobivMb+j45Od73dJJNh/0gEErFaPJ0JMkdPxBWexeNAaFo259R
	MMlI+7fq+8woWaJspNIvArRqAKwqc9xtrdkXGYbsPFDspJdFQhg7MNDEPFLl5357BXUieWehp49
	AfZuw7FWfLK7TLcUu/oYL7I6cUhkb1ZvmHvQHSyRTdXXbihlyLu18RCTBf05vaPf3z4zOeyPBxq
	ZzbGZEIWG4I+59OtpT9ER77UclmRA/DIYSfTNQAyV0R75y4eM9uQP42duSoHXybbpx7+6FZxUoz
	OE6l1lnyRtHwo9VlEcOxzQJDoDKureNoPqu/Zf9MPo/zEvS83nsQUuqrjT3ygcBpI8HsFNc0/zG
	V1Vej9jTeMYzHYhfVO+1UUuMYtYETijDbfvGMfGYnkUtsbC0NA6ViSd1ea6+Dig/9/kWD5b05SY
	/06VBgL0QNWDVqEZ7X30J+pYFYOJoh6fyD3wQGA5zbgvqrBCBrrIQ7Wk
X-Received: by 2002:a05:600c:46d3:b0:4bb:6687:5394 with SMTP id 5b1f17b1804b1-4bb888097b0mr704268235e9.9.1796048384843;
        Mon, 30 Nov 2026 06:19:44 -0800 (PST)
Received: from [127.0.1.1] (82-230-44-19.subs.proxad.net. [82.230.44.19])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bb906635c7sm624295435e9.2.2026.11.30.06.19.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 06:19:44 -0800 (PST)
From: Alexandre Mergnat <amergnat@baylibre.com>
Date: Mon, 30 Nov 2026 14:19:33 +0000
Subject: [PATCH 3/3] thermal/drivers/mediatek: Add GPUEB thermal driver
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
Message-Id: <20261130-mtk-mfg-thermal-v1-3-e0617e26f902@baylibre.com>
References: <20261130-mtk-mfg-thermal-v1-0-e0617e26f902@baylibre.com>
In-Reply-To: <20261130-mtk-mfg-thermal-v1-0-e0617e26f902@baylibre.com>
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
 drivers/thermal/mediatek/gpueb_thermal.c | 52 ++++++++++++++++++++++++++++++++
 3 files changed, 62 insertions(+)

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
index 000000000000..f63b5751a0c0
--- /dev/null
+++ b/drivers/thermal/mediatek/gpueb_thermal.c
@@ -0,0 +1,52 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (C) 2026 BayLibre, SAS
+ */
+
+#include <linux/auxiliary_bus.h>
+#include <linux/err.h>
+#include <linux/mod_devicetable.h>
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

