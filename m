Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798561177;
	b=AiZ+fjlxYMTi5HVOwhwg8lNb/owm+iGyByIYUXbHEj4fdgOx/nKbNvqQJsD4zfO6kThd
	 N0xioY7cNMm3ow+7kd6c+RqDXrgTRqb5qB2AhPYAlL4HX/37/S3ylCDeh61qb+vAOcCqN
	 fYT4LX6oYKEXhhdrGLEzbV9sEh2F8uFJOnqFPHciQ1xEnAAugQ3EjiflY0UFW4Xh5RX6t
	 owg9tFt2M4Wl/0xWdqqvwJQv5llmDJ7i/f3AIfOmbaY71iWGPtQ9982fYqt0ydigBB0NY
	 BeLJTXD8qFbgDDIiEiqcpARy20L8wEOgxqnDpedLq7oQd6i66z1Lf1uVRTSEdLQ6Tjg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798561177;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=iaudbl/U1nxWG7axlEoB4DY3S6fNJhi0mJpJ2BmzALU=;
	b=5o+5bTtlhrDRxDGXfSXVxpqKSHjIOiDX3jvZXOUv+37o9w48cwyfYaSfWPecUYgceBdO
	 +/5cZ7yObRhl6CVe0ZGS3fkXJQn0LImFyypkqQIHL1sG0kmUxmzvqO1JjgGbMUZ7KEXcO
	 g2hgkjN35KqemkmkgW3Hsmq8JmQYkl9PaE2AwpL8cYRdoVbKOYzju6rrzToQ4iOA/T25x
	 04yiqye8HEbYEfknFskQImaSCYS1+cyOcIpKPCF9W9S9HhTkF7swK95YHU6hvlXJEtTyP
	 PmROAFAmUXldpfcSfznbutqfa+mL5nM73fSjITA1iujwgbGG96iNTsa5PH3U8PJT3RA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W1ge5Y8i;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE781606C96E;
	Tue, 29 Dec 2026 16:19:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W1ge5Y8i
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798561176;
	b=aVhlttREpcI69TDhdVPEMa4HzcnPu/9AoaQCStEckJ07XM6BLGXxP5JYDzJ43/pz56Y3
	 B9PpVt/puWSd9B9S5FBr1AthKZ00S07ChOp9kij/sCWbVTXBeVbcYniUs8YhcQLZFCuOd
	 /To+u7l0Q64U9XE4b3jUh5C568P0Pzz49Vw/i55A0ZeJRRZjOE34aOKwfQYjJbitwBemc
	 l//gipePE+Hs5XL/SgzwT4yoFzEsEB2SV852I2utHUd+hWENngctcPH1reCerHpCYWNoF
	 6OPuSmF6gqRHXsRHq1o8E3OXlYVHNUF6fq18/4tNU6BGiObOGRX+9WMCYh2G4rsPgGg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798561176;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=iaudbl/U1nxWG7axlEoB4DY3S6fNJhi0mJpJ2BmzALU=;
	b=QVmxBySZTyUukX65u0TlGC8rumaWJ7qJ0MAEVTo4MkpLT425Pqkub/js6Kk8bdgjLBAY
	 BUJKsLowPw+CmZLmVGjLi+0aZVDuD/5p2UuydybDECT8nuFBRcjdz04fhPWSczsvB4sWP
	 a2j+e3+qAMQ997+oqsvgsN/nhfJJiFboq+0dzoVQ3QbOm+BDoVJhkbVh8xUE6QI+YfyZj
	 w1uNqTFRwdb1s40qWQImhIM+T3CiTK3u2AHmnYyxTUesuTDrlgxIVhFnMFCuMz2mD9RDI
	 sRdnIQu5G8TWyu95jywQfPC3NOb6MCDBzOx7KqJWyLk/cbfqvkomjkviKN8AqJ5VBUg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id F3F111F00AEC;
	Tue, 29 Dec 2026 16:19:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798561176;
	bh=iaudbl/U1nxWG7axlEoB4DY3S6fNJhi0mJpJ2BmzALU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=W1ge5Y8izFl7U5oOckyBjs+1WouwQM5OGHDFzUbp5AKWtJ+pdlXX6eWNJo20veWlZ
	 h2LOTh4FoDeyHyaT+PDwKDah/2qIqm+vQ0h2NUr09Qi2aJtrmbixOHaitBvkWas8kr
	 Folf8hM+ckY1WL8kFKCnznZLBvOM8wuiAbcSgtzaCGwMx+JVDIDHdLVF38OfqDGpwj
	 fGZpT61Qt/o+RqKGIcYcudTueX50uiuYa4DvWTuzmk90qBqKgugTfNFI8vbhnpoxEd
	 sYs0AyY2lXcGf/wgSlPU1WtJXH1FtQk41cQT89uw87dST1N5vOR0j4fg9F8rFUpXtG
	 kz0257QQjuPAQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2D4ED58794;
	Tue, 29 Dec 2026 16:19:17 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Tue, 29 Dec 2026 18:17:13 +0200
Subject: [PATCH RFC v2 17/55] soc: qcom: pbs: Support devices created by
 the PMIC driver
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
Message-Id: <20261229-b4-spmi-pmic-flat-v2-17-93df25316059@oss.qualcomm.com>
References: <20261229-b4-spmi-pmic-flat-v2-0-93df25316059@oss.qualcomm.com>
In-Reply-To: <20261229-b4-spmi-pmic-flat-v2-0-93df25316059@oss.qualcomm.com>
To: Stephen Boyd <sboyd@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>, 
 Pavel Machek <pavel@kernel.org>, Griffin Kroah-Hartman <griffin@kroah.com>, 
 Bjorn Andersson <andersson@kernel.org>, Dmitry Baryshkov <lumag@kernel.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, Danilo Krummrich <dakr@kernel.org>, 
 Johan Hovold <johan@kernel.org>, Saravana Kannan <saravanak@kernel.org>, 
 Marek Szyprowski <m.szyprowski@samsung.com>, 
 Konrad Dybcio <konradybcio@kernel.org>, 
 Srinivas Kandagatla <srini@kernel.org>, Amit Kucheria <amitk@kernel.org>, 
 Thara Gopinath <thara.gopinath@gmail.com>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Bartosz Golaszewski <brgl@kernel.org>, 
 Linus Walleij <linusw@kernel.org>, Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, 
 Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Sebastian Reichel <sre@kernel.org>, 
 Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
 Wim Van Sebroeck <wim@linux-watchdog.org>, 
 Guenter Roeck <linux@roeck-us.net>, Nam Tran <trannamatk@gmail.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Bryan O'Donoghue <bryan.odonoghue@linaro.org>, 
 Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-leds@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 mfd@lists.linux.dev, driver-core@lists.linux.dev, linux-pm@vger.kernel.org, 
 linux-gpio@vger.kernel.org, linux-iio@vger.kernel.org, 
 linux-rtc@vger.kernel.org, linux-input@vger.kernel.org, 
 linux-watchdog@vger.kernel.org, linux-usb@vger.kernel.org, 
 linux-sound@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1775;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=oUHDbpA1TaOyOeAfY81HRt8Wys5pcNhS26K4okBMpr8=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7bxXbMN27/vnu2k7ntQ7Z5unsiGP43lvYlNxuJTX/7lm
 ZbbXGDSyWjMwsDIxSArpsjiU9AyNWZTctiHHVPrYQaxMoFMYeDiFICJLOVm/8PhoSjDvMGxzvLh
 l4c8rApPOhWYWhhZLjTVnZ7Letkl4r1qxeeXSwxvy06czSzvM/n8V82CJulrXLwGKRVWKQYy/H9
 XyOX1Ht2gKSedt2hJfyhHqUSD995dzu01pp+MAtOn/f56cqfK7aL7T42Sc999WHST6fS/7hIWm7
 Yc29CNR97+DuNZ6lOdFZCZwnKK8e/WdvHzQoHtAVdWhHjlra3S/ZGwLn/hvMK/PO9408zKVftmX
 JK8pnjnnqDaCobVnuczJkbM+6vZWtUq2X9S72XVweWLo6+2JEot/sZ44/+0P1L+SU1/cjsO5W7x
 v3uJ0zvROftcwXRHybVfQvkmuhsbXeKq++MT31Xf/8QGAA==
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reply-To: dmitry.baryshkov@oss.qualcomm.com
Content-Transfer-Encoding: 7bit

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

The driver depends on the device node of the function for the register base
and matches only by the compatible. This prevents it from being used if the
function is instantiated by the PMIC driver, as such a function has no reg
or compatible properties.

Use the helper which supports both cases and add a platform device ID
table, so that the driver can be matched and loaded for such devices.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/soc/qcom/qcom-pbs.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/soc/qcom/qcom-pbs.c b/drivers/soc/qcom/qcom-pbs.c
index e71c91b551f4..878f1704b148 100644
--- a/drivers/soc/qcom/qcom-pbs.c
+++ b/drivers/soc/qcom/qcom-pbs.c
@@ -13,6 +13,7 @@
 #include <linux/regmap.h>
 #include <linux/spmi.h>
 #include <linux/soc/qcom/qcom-pbs.h>
+#include <soc/qcom/qcom-spmi-pmic.h>
 
 #define PBS_CLIENT_TRIG_CTL		0x42
 #define PBS_CLIENT_SW_TRIG_BIT		BIT(7)
@@ -201,7 +202,7 @@ static int qcom_pbs_probe(struct platform_device *pdev)
 		return -EINVAL;
 	}
 
-	ret = device_property_read_u32(pbs->dev, "reg", &val);
+	ret = qcom_pmic_get_base(pdev, 0, &val);
 	if (ret < 0) {
 		dev_err(pbs->dev, "Couldn't find reg, ret = %d\n", ret);
 		return ret;
@@ -220,7 +221,14 @@ static const struct of_device_id qcom_pbs_match_table[] = {
 };
 MODULE_DEVICE_TABLE(of, qcom_pbs_match_table);
 
+static const struct platform_device_id qcom_pbs_id_table[] = {
+	{ .name = "pmi632-pbs" },
+	{ }
+};
+MODULE_DEVICE_TABLE(platform, qcom_pbs_id_table);
+
 static struct platform_driver qcom_pbs_driver = {
+	.id_table = qcom_pbs_id_table,
 	.driver = {
 		.name		= "qcom-pbs",
 		.of_match_table	= qcom_pbs_match_table,

-- 
2.47.3


