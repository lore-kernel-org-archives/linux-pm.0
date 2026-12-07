Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796658395;
	b=wn4fjJVh7C1wEyZRXkdrrGmJRrc5uytI4C0rEtmS/KFYKAHLwBETqG7B59xEVOHVOJnu
	 8/Tt/H9jdseX2fCtfCDgA2hMcveKRjkmejaMYOgfUMGfQ7wXqW+UvK9IPvOX12Rm0syup
	 ka6QplYiGlFrlbpZijPcF4JUIJTuK7U+K/oZqYBKFDDRM8P65WwkKTyMjQpwQ30HDL0iv
	 nJ2LCkYN/I8pYXXsSmjBvnEUYsz4sssea/CbvACRnzJavjq7a5z7liMrfvXV+WoAryy2K
	 DTgOkoN7US1N/yv8mSDrLfwq8UHYVOJ1JFmRc3NldFDD6FSVMnQ+nZb8i+YNWzrOZww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796658395;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=mJJfYm8ISbZppAo1r/iyKGD8Rv7EAAdUZhPOxnctC+I=;
	b=N3SUlDF4mNzr7tSvgg2bPzwiCNgrdHf20zXqXrm4u6bbOi/J42QVVGQC3LvbqLs3A3z8
	 9PvYY8AHVHIrpD/C1vEh8rcyX4946Wz+RqIVwzsYrap3NyXy3lBHpB3x2b5cTvXuy2cnv
	 u6MKdy18ImQifLki3StZzFNfwCLrnbWadZOQrn+T8owbxGBdF7ZmH35NkRnuksRAP6lIo
	 cWq8m2Lq0vlyd+2USFRh4ziMl/fe4S1lpr3wMtKGiD+sMGlobWVZVTt9Pmd55S/0kjAry
	 NbH70kJQ36Gvra+eHdt+QyG+3yp6SaxJK3WePdxJRyKxEf0ZAyXbSONkTW7/qJADmqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=dWswdACx;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA3CE606A69B
	for <linux-pm@vger.kernel.org>; Mon,  7 Dec 2026 15:46:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA3CE606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=dWswdACx
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb69f5b161so22130235e9.0
        for <linux-pm@vger.kernel.org>; Mon, 07 Dec 2026 07:46:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796658393; x=1797263193; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mJJfYm8ISbZppAo1r/iyKGD8Rv7EAAdUZhPOxnctC+I=;
        b=dWswdACxmp+oM93QdMgzBRZDn5xGggXglZlWDiPTZFdjauYYFLcqEpACsjZ7Mo08sx
         a/oOGwOj7BW0FfOwp+b5X4kVxPIw/ZCfruwlR0m1eHIpxPOl8xeTzsaC22DuulSt4PjU
         5/1Ayid3hMRy2cu0/Jw7Q42KG7O9ZhYaMHlNO7OLApVu14YWWO4PgU0nOs2tQF0WHXiY
         Xz4jN6wQ4JHHxwmDcrr/Rwa1/Ve3F/Q/vAWJGJ4sa617bY8xWqqj0eT3/MIuHyfavDfW
         BYIVzfFK3p7LP23bKM9AWtoMv7E8awiRJhy1oT8e2lehpE8SwwmyzglikjdHdCoY8G5z
         sjKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796658393; x=1797263193;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mJJfYm8ISbZppAo1r/iyKGD8Rv7EAAdUZhPOxnctC+I=;
        b=weLMo7J9uOssN1vXdG56tbq4QrSlL2DvMfhisEzajazGFZ2spGf3vbO0EiptqC6Vyq
         w9BiSVSdcqLngSTt/fUhBa6khjvfzt2CKGv8D8rJj1IAuILIgsb0dPKZTo8qLKwCNXRm
         CalPBvgF1LNmJ3+x027ZEBZ5jY3J0CDhY1ShaxlxJYMIzipKZfxN7QSiye4MguDHDsHc
         D45KVmVmbwNefMmsQ5FB0ekQRXqhMe00IxRjQoDIfZgy/zFT12xSvvYkGE9JWuJBzQom
         DKpgnSpxlO4NcjEvGqsk6J7TPU+7mlIYvtuEMm9auRMlRzp2cz9e2lkzDKkmeo9AKP1I
         9AFg==
X-Forwarded-Encrypted: i=1; AL+hErEXu7LqCyt3a2ndzthf4mxzStPp9C59pRCddt8AMqMUKbU65U0zwZs+/c6PkI/2rkcVGUDrsPuj0w==@vger.kernel.org
X-Gm-Message-State: APuU4Z+qO4jY8MxxvcqDywmxz2HnZj3RA8CK0JKAT1tgjVGnDoBianop
	AWlHOZjOhkdSdVO7nkACqYwJOuQify9kKAxp3vrMJtBbartr440tiw059kVO6GCLyDU=
X-Gm-Gg: AZFdTZerrb6L9O2cZZEHXp1cZtxDOHGShCZNTIoqsqQ9AogJe6PJbOln42KTW1xvZKg
	NaJK752EdzbmHNJc1+FCLk0l6F4Sa5zHokbo9KSWsL4h0KtEcs5m8PdN2wmbJ8Cw4sPA1UJJD+e
	I/wzPrtqHL/6Hd48CCKkCDf4wxRGUbMpa2g/hocbmjK9tgnSyE8y2TxZWiy4iMvfngLqbd+6Sxd
	u1PgLkAnV9b2r/nt0Y4YUfnFr5lHM9eND6W4f7n0IoWaBibFEwDH/jXsRZYQmscsWfxYyAu0dtu
	s7+1sA+LeWeAq5BH7sFBS4yZWbgxGh9iFXc4TLp40F2CZGCqzu2wXXOkFFYu138W16P0uGMGOga
	JNHmMuBO9BHZP9FEuZQk37K0ouA7biRZ6UbbFO7FcfI0ZmCU0vpsU9hPT8xfK6nc1e+88JvIs4O
	44367+7fE+WRBoSHQYQ0S7M1n1uKpWSBmwxBhP9fLBROQEBG6furByz1JJ62p9ybJ8n344OVlVn
	3mYWnwUOjajnRW+H9+/RLVvWlB7sfoV/3YIfspdAo7xzvkXOpngw3at4XZykE03B/38rhb5L7qW
	ctEqYGfM+5NOotXRR7Tbj851q3rlitkTTsBp5AOYp0YGYakIUGe/uVpv
X-Received: by 2002:a05:600c:a49:b0:4bb:e8b5:7c8e with SMTP id 5b1f17b1804b1-4bbeb8cf93cmr205208635e9.35.1796658393277;
        Mon, 07 Dec 2026 07:46:33 -0800 (PST)
Received: from [127.0.1.1] (82-230-44-19.subs.proxad.net. [82.230.44.19])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bbea2a0484sm306915845e9.11.2026.12.07.07.46.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 07:46:32 -0800 (PST)
From: Alexandre Mergnat <amergnat@baylibre.com>
Date: Mon, 07 Dec 2026 15:46:22 +0000
Subject: [PATCH v2 3/3] thermal/drivers/mediatek: Add GPUEB thermal driver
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
Message-Id: <20261207-mtk-mfg-thermal-v2-3-794816882aa8@baylibre.com>
References: <20261207-mtk-mfg-thermal-v2-0-794816882aa8@baylibre.com>
In-Reply-To: <20261207-mtk-mfg-thermal-v2-0-794816882aa8@baylibre.com>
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

