Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797839317;
	b=IEnyl/PZPjdGv5ml3xg4jHrwALTKWlB1oKUVKVCGGq1oKgf6xF2VFy3jFi/NcKq7xgAJ
	 RFYGjV7Lel7O2xrxB5A9APMUJDv9eHl34ufUe0yHtiskz6+etOKAk3ynpGv0vtkppxle1
	 AUOYV9Mgt8lwle+dBAke5s6LB+6g8JCHC6xUx40VVybQ11xW2Uj6wqQhjuCVx+DXZwJ8s
	 qZ724W6oKPhHCWvURfZa6knK/aed8fzryqZvfVJr0NArAzXWVJ5iQt7ZdRo0pgSMWiojO
	 c+CMt6mx497+pxU1dKp85S5QgNJaD+cbEF1x1RPKsfV4WA8nuaWHoC/A+rwME98hQQA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839317;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=OWC1JNkmqpdPEopz/n1il7AbrKoqCupfcrlO6z4f/hU=;
	b=b9I1VpB0AWdXc+5DNdbqCGpKMCJZvppxBUcvCG0lt8IASiuqQuRkol/wQwaYP2qVa3s+
	 gq9YwBvLpjQDZmC5zj9/J7kW84U/ZMghrix+ANSAbcADnOyU5GVRdqi+GppXcrVcezyDG
	 vYB7NGlzhnHvToSlC7z3qVuml1tggFdnizf7XPCkQhpmlphd031HAMcCzYPx7mcz4n9vI
	 OpB80UWy9gC1VsLWyOYs8du6SxqMznEmyL9BA+uGRzGsSGlLFw2vizFhofIkjkpudKkJH
	 Q9fnLgT7+UiBOjJzDtWPl7zxQAfNGmTtlF+q9cwMwcMW3koMHFypydWqCAPioO+PccQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K9S3rEv8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C0A7606A699;
	Mon, 21 Dec 2026 07:48:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K9S3rEv8
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797839317;
	b=Y+RSGxYZGrcLr82v/l0AhkKsX1xa7ns/v9duvYQk1x20Xl6JrRWjJKRLUQ+qtYfoQsxV
	 F4zti0/cHCwBXS3OP5G7j7b327DznKtg2rrXmG91ic7/yPiAXPmuPr3wxuZ2Juks7F2BR
	 CkwyYXZlVtaZB08ujiXFNsKwBe4O9T1HF1T8eZ7QUO7GtVq+qv4arI5EplTPt/4AHFgEX
	 872aardpEYHl7dIc2EXKfRJUHgmfD9K2ouAnjjn6hn7heaW+kf+EnjFvWvQk7KwF61Zve
	 Jl3erLYY7wk+Ew14MBc/XBvtJNt4c9OFeX5rCWQq0bdUyR/Dy9J9i5Jb0bZcu1W7zBg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797839317;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=OWC1JNkmqpdPEopz/n1il7AbrKoqCupfcrlO6z4f/hU=;
	b=U/S6K/VnM+7Kmpaqnpm/dzJpRoXy8Hz+ZpgmYOqctiDOj/n8Y+kIW3tcFGg0kj0l1V85
	 3uqB+4LlsuA05b1oszc6Lu0GpYSSdQgYMGh0tiXGjQpvByXz5QzHvixIT3S8qcT6v5qGy
	 8i9E1VhxjzkGfeqIakqWZ/cdh4UKAGDCjQ64kEP5oe7oNDzgtADvPaIFo7jbhQqQgtg/M
	 LSiMIUUg86Ogu1mNpIbR1wshscvR/0MerbdQZSoyrwv+XkRpZzIDs5ymC0P87VyCva9C5
	 fze7IL++I7BBjl2E6+uG7iP0BiFpiB0E8m1QuQjSsymEKVbAzKVY7p63hd7A+ATF5gA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C9C2D1F000DD;
	Mon, 21 Dec 2026 07:48:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797839317;
	bh=OWC1JNkmqpdPEopz/n1il7AbrKoqCupfcrlO6z4f/hU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=K9S3rEv8QcDmzvJZzmBD8HgbtM6Uq6BPgF+9zKLuBOCxVMtGxRCpiOwmwAVTvMd4n
	 3OgD8TzEaT7k+wn8FZUmf8diXzVz6tyxDMOlawiQrLQ2X4ry253pUIkkaOhB6G/e0a
	 I0LjMgKRZmVOJURZJF8t0V3TqRx166Xan/j5p+0Oxl371hTQD4Nsn4QBcnsDdaxE7c
	 pYeKO7mxAiJBrytaOuguMVts83e2fVIyZAczxM0j0F4B3aHGDvuyEzkktdVlUNJv0r
	 LAtrYelXCCyH9JaZfH1TVeQJU5ubvqCT+DzqwP+d7y+IJP+t+MELNYeLDBDc8ib5v4
	 jz3LaHJnNIK8w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5CFFA56046;
	Mon, 21 Dec 2026 07:48:36 +0000 (UTC)
From: Erik Peterson via B4 Relay <devnull+emcp.enser.io@kernel.org>
Date: Mon, 21 Dec 2026 07:48:29 +0000
Subject: [PATCH 5/5] power: supply: max17042_battery: Read the temperature
 from an io-channel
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
Message-Id: <20261221-b4-max17042-v1-5-90ae61a26cc5@enser.io>
References: <20261221-b4-max17042-v1-0-90ae61a26cc5@enser.io>
In-Reply-To: <20261221-b4-max17042-v1-0-90ae61a26cc5@enser.io>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797839314; l=3539;
 i=emcp@enser.io; s=ultron; h=from:subject:message-id;
 bh=y3/bkmwxhsr6/EefilRJOrh9+tEr9ITu2Ui5/AbO3dM=;
 b=SJNUlLTCIYER90OUEoeLuIyuqRpl8qwIWcZjsE9EWnNaFPd5op7xLNV/g5BVAIr5dleVqiiij
 Z74Iz+taxcNAfIoPIGMRulrOqs+VOlTHosz24bQYXQ6bX0IDYfkGedU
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

When the device tree names a "temp" io-channel, report the battery
temperature from it. Without one, devm_iio_channel_get() returns -ENODEV
and nothing changes.

The code and this changelog were prepared with the help of an AI coding
assistant. The submitter has reviewed both and takes responsibility for
them.

Signed-off-by: Erik Peterson <emcp@enser.io>
---
 drivers/power/supply/Kconfig            |  1 +
 drivers/power/supply/max17042_battery.c | 21 +++++++++++++++++++++
 2 files changed, 22 insertions(+)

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
index fd67fcd2b6e2..0252cd802454 100644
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
 
+	if (chip->temp_chan) {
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
@@ -1497,6 +1509,14 @@ static int max17042_probe(struct i2c_client *client, struct device *dev, int irq
 		use_default_config = true;
 	}
 
+	chip->temp_chan = devm_iio_channel_get(dev, "temp");
+	if (IS_ERR(chip->temp_chan)) {
+		ret = PTR_ERR(chip->temp_chan);
+		if (ret != -ENODEV)
+			return dev_err_probe(dev, ret, "failed to get the temp io-channel\n");
+		chip->temp_chan = NULL;
+	}
+
 	dev_set_drvdata(dev, chip);
 	psy_cfg.drv_data = chip;
 	psy_cfg.fwnode = dev_fwnode(dev);
@@ -1770,3 +1790,4 @@ module_exit(max17042_exit);
 MODULE_AUTHOR("MyungJoo Ham <myungjoo.ham@samsung.com>");
 MODULE_DESCRIPTION("MAX17042 Fuel Gauge");
 MODULE_LICENSE("GPL");
+MODULE_IMPORT_NS("IIO_CONSUMER");

-- 
2.56.1


