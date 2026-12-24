Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798082934;
	b=ONKSuH/c9xghnx+zwtFjlc19PIcUV+FFmTQTy4NZn+i0BAp6ajllf53wm01PfYgNlxhs
	 Xh5OjDrgTj0i94kULdvrKNLsuHFCFAcrtWwIHiz9ywsfVG3RykKCm+CYKevCa9GfgcJW2
	 Cm3NlscKcxj2ookwNaKlkIBBICZaHDm7hSIjw2vddVHxzb/YgTNsEhwNSivFgjAj1sjmn
	 GLHKTHqNXRSEqm0FaPY9uSzAIslnRqhfvgRBFfKzxi0esfwYsylYD9ByUcyQHTPQdwaYn
	 bJ8dKgxz38+mNpt2NKY4v3T8N36pIHYZ8bRvWPktnxFGimE92WHDVPzZ8oSjthYfEpg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798082934;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=vz39FozB75QeHCb5PUnSaFMLu0HJR1+L9cagxOqjICo=;
	b=SfLX2k6v85vNm7TGWUh0Y4UfZ+Np1JuDdMsKRgaVLc1BB9gd+2/K/C7btNZZ4c8vSgDz
	 WUTegAghxBL5kVC+s1jaBCc1VbtiL3bIdyw5y9Qahftp4aJKuUgvKqE88ir/KVSphpugV
	 U/+CMVcgubQL+3Pa4bG5XhXzPaDslnrymKkAV0YQg/ISIqfrOqerS8MeFv1HJPMpwRpay
	 ArSaQuQAcDRuzKInXbzrwBsRT0XpSxIQJ5V3XR/rEv52CDaW9Jo/AKIdPWHdUVrnuvymA
	 d5C9Np8nl2CB6i+yEyS3DjO0J4Egjlmiv0t7FkScEbIl3Ghgq06m+g6NHJU36chQELA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X0cVmLoP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56D85606A6A8;
	Thu, 24 Dec 2026 03:28:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X0cVmLoP
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798082933;
	b=WSMni/8HEuLeBEiCKuzHI8aHCs9Zk12jj4FIRe0R7jCv7LbYfQJBZzlMMiKAedmtKgMA
	 kvxJs3qHayO0aQ19K5lKDzoRI73Bve4si6zOrVaxmqpOOm4+OQ1a7M89tGctzn2ZT0HSD
	 wMG4FMbuRcfBTiet5qezJLMzNf/NBgSzzt86nWut0qC4KtPI/58aMLdTK6pcOnaguz76Q
	 ICZ/tsCb5nLSZxO4u+5m6n4MM17d7F7+MiUoeyVX14fXjsrMrCkF72exDu62Jy7juxMrC
	 USbjmX+VVkd5PMJrNqqkAJlZIjjFRBivUIMVy9Ye9ZVYZn9bnMAsGBLPBvvEtm2z3Xw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798082933;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=vz39FozB75QeHCb5PUnSaFMLu0HJR1+L9cagxOqjICo=;
	b=3iE1lSoQ0OSEVA58DNbADnaFl/BSYZDR23k9TYRvYBAT0+PTTHX25fAo1eA+i6gSndOF
	 +8cC+vVLH39hmEsPLSl7NjlP9gIvg/pcznS+HKw3qN0rMh+vtpqovRaX/WMHntBI1Jcc3
	 5FueVS1fIGKHAGIFQ/AKFtODNFQKypTiKsTbcElla8mHT2KfnqC/l2OFGqPIyv9ceyg0m
	 /Xq/LYV6NXewFxpve2OZJk94++FcPKgNYPM79BjGBaXsvRa9Aqy4TgO6T3A6iFQ3KzyDb
	 4HA6MJ6xY2j8lIkYSg0J9uAHZ6bjnV5MPE25iNZOSN5QsdSOf0Yxv1fnrw9E8m3joIg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2910F1F000DA;
	Thu, 24 Dec 2026 03:28:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798082933;
	bh=vz39FozB75QeHCb5PUnSaFMLu0HJR1+L9cagxOqjICo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=X0cVmLoPIKkvUjLWQbStan2g6/zGrvZa9BckYOE9U7IXPWWe+G7vdyAWyzMWZCFCK
	 uFEeRoRel8Hdl7hKCrzppKkR89ryNLqS/o0j0Qm1ElIPCkiwhO92DbpN8qKn/wggb+
	 y23jiKUamDTvRWlSL5L2HnHCn4O1YM6YdujUe8Wve7QW6ULU6iNpN3HUZ19oQ5zsxN
	 s9Iv0ARKz1vpERFOFFH4D8JAwnfK+KmEXAO7GI7RWo/SQhSQKoW5Dm4hjF8wl6PXTF
	 LnoBUvS/Kj7PRdSwcfMd2CqQWdB4KuJBbt+UrUea0jRbI0lmiadCpYEE/m1jOVh0Cb
	 p1eRfi2lMGgYw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 83F945730F;
	Thu, 24 Dec 2026 03:28:52 +0000 (UTC)
From: Erik Peterson via B4 Relay <devnull+emcp.enser.io@kernel.org>
Date: Thu, 24 Dec 2026 03:28:53 +0000
Subject: [PATCH v2 5/6] power: supply: max17042_battery: Read the
 temperature from an io-channel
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
Message-Id: <20261224-b4-max17042-v2-5-56e1d576995b@enser.io>
References: <20261224-b4-max17042-v2-0-56e1d576995b@enser.io>
In-Reply-To: <20261224-b4-max17042-v2-0-56e1d576995b@enser.io>
To: Sebastian Reichel <sre@kernel.org>
Cc: Hans de Goede <hansg@kernel.org>, Krzysztof Kozlowski <krzk@kernel.org>, 
 Marek Szyprowski <m.szyprowski@samsung.com>, 
 Sebastian Krzyszkowiak <sebastian.krzyszkowiak@puri.sm>, 
 Purism Kernel Team <kernel@puri.sm>, Rob Herring <robh@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Erik Peterson <emcp@enser.io>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798082930; l=3911;
 i=emcp@enser.io; s=ultron; h=from:subject:message-id;
 bh=I0L9iR/n2A/r6Ckr4YeSVRv1mBE+DiEwSiJT1BCnftg=;
 b=EQrplrICalBmQUdJW0nmoogfHZlqDz/74lSIkYk0HLLgFXbiUUwSvUm8gGJ6yeKAj67omjPmf
 2edAL0Es5GYAYEexLkBworvdNA2ylyFtMMD7DBXWYesdWDyvXwURxMX
X-Developer-Key: i=emcp@enser.io; a=ed25519;
 pk=5sG48Lul+Vn7OzXu3VZrCWk5uvEFPYMXYnAV0TZR/tY=
X-Endpoint-Received: by B4 Relay for emcp@enser.io/ultron with auth_id=1598
X-Original-From: Erik Peterson <emcp@enser.io>
Reply-To: emcp@enser.io
Content-Transfer-Encoding: 7bit

From: Erik Peterson <emcp@enser.io>

When the gauge's CONFIG.TEX bit is set, the gauge does not measure
temperature, and its Temp register holds whatever the host last wrote.
The driver still reports that value as the battery temperature and uses
it for the maxim,cold-temp and maxim,over-heat-temp health checks.

On a Samsung Galaxy Tab S7+ (MAX77705 gauge, CONFIG 0x0314 with TEX set,
thermistor on AMUX_THM1 of the PM8150L), the driver reported a constant
18.2 C through six minutes of CPU load that took the PMIC temperature
sensors from 25 to 49 C, and through the three minutes of cooling after.

With TEX set, the gauge also compares its Temp register against the
TALRT_Th alert thresholds, which temp_alert_min and temp_alert_max
program, and uses it for ModelGauge's temperature compensation. This
patch changes only what the driver reports; the next one writes the
reading back to the gauge.

When the device tree names a "temp" io-channel, report the battery
temperature from it. Without one, devm_iio_channel_get() returns -ENODEV
and nothing changes. The IIO consumer API has no stubs, so the
io-channel code is built only with CONFIG_IIO.

Signed-off-by: Erik Peterson <emcp@enser.io>
---
 drivers/power/supply/Kconfig            |  1 +
 drivers/power/supply/max17042_battery.c | 25 +++++++++++++++++++++++++
 2 files changed, 26 insertions(+)

diff --git a/drivers/power/supply/Kconfig b/drivers/power/supply/Kconfig
index 4e2e862f8a49..c26fe33598a4 100644
--- a/drivers/power/supply/Kconfig
+++ b/drivers/power/supply/Kconfig
@@ -481,6 +481,7 @@ config BATTERY_MAX17040
 config BATTERY_MAX17042
 	tristate "Maxim MAX17042/17047/17050/8997/8966 family Fuel Gauge"
 	depends on I2C
+	depends on IIO || !IIO
 	select REGMAP_I2C
 	help
 	  MAX17042 is fuel-gauge systems for lithium-ion (Li+) batteries
diff --git a/drivers/power/supply/max17042_battery.c b/drivers/power/supply/max17042_battery.c
index 6c7f53dc31fc..339f2b32f3cf 100644
--- a/drivers/power/supply/max17042_battery.c
+++ b/drivers/power/supply/max17042_battery.c
@@ -14,6 +14,7 @@
 #include <linux/module.h>
 #include <linux/slab.h>
 #include <linux/i2c.h>
+#include <linux/iio/consumer.h>
 #include <linux/delay.h>
 #include <linux/interrupt.h>
 #include <linux/math.h>
@@ -95,6 +96,7 @@ struct max17042_chip {
 	int    vmax;	/* in millivolts */
 	int    temp_min;	/* in tenths of degree Celsius */
 	int    temp_max;	/* in tenths of degree Celsius */
+	struct iio_channel *temp_chan;	/* battery thermistor on an external ADC */
 };
 
 static enum power_supply_property max17042_battery_props[] = {
@@ -135,6 +137,16 @@ static int max17042_get_temperature(struct max17042_chip *chip, int *temp)
 	u32 data;
 	struct regmap *map = chip->regmap;
 
+	if (IS_ENABLED(CONFIG_IIO) && chip->temp_chan) {
+		ret = iio_read_channel_processed(chip->temp_chan, temp);
+		if (ret < 0)
+			return ret;
+
+		/* millidegree Celsius to tenths of a degree */
+		*temp /= 100;
+		return 0;
+	}
+
 	ret = regmap_read(map, MAX17042_TEMP, &data);
 	if (ret < 0)
 		return ret;
@@ -1497,6 +1509,18 @@ static int max17042_probe(struct i2c_client *client, struct device *dev, int irq
 		use_default_config = true;
 	}
 
+	/* The IIO consumer API has no stubs */
+	if (IS_ENABLED(CONFIG_IIO)) {
+		chip->temp_chan = devm_iio_channel_get(dev, "temp");
+		if (IS_ERR(chip->temp_chan)) {
+			ret = PTR_ERR(chip->temp_chan);
+			if (ret != -ENODEV)
+				return dev_err_probe(dev, ret,
+						     "failed to get the temp io-channel\n");
+			chip->temp_chan = NULL;
+		}
+	}
+
 	dev_set_drvdata(dev, chip);
 	psy_cfg.drv_data = chip;
 	psy_cfg.fwnode = dev_fwnode(dev);
@@ -1770,3 +1794,4 @@ module_exit(max17042_exit);
 MODULE_AUTHOR("MyungJoo Ham <myungjoo.ham@samsung.com>");
 MODULE_DESCRIPTION("MAX17042 Fuel Gauge");
 MODULE_LICENSE("GPL");
+MODULE_IMPORT_NS("IIO_CONSUMER");

-- 
2.56.1


