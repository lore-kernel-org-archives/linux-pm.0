Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798343778;
	b=bA2uZc42dSkFp3gKnLgj/YYeATRfofr+6mGXgpAOu9rup9SZbwsJ/RTc05kefsXciIJP
	 f9D7KwzMiq3JbTZSNfwm/GR/8EtaavLr4/yLCAraMnDgo9Q5Sid8cBs90Xn8Iri2qNbni
	 y0+8/wWUpIgICwNbr+zXMh0HjoAS66pocftLZ0rx/iUOrmXAwz12Qetctzv3XuRBVmys/
	 QSGD+ys726QT9XnnQJCUjxOV0wMyNKGJiGTeGa1FkpBeHPn1TmCdpdfXm1GVyzPj9I50y
	 cDsQkJSf17DrnzfxAi/ki43DWqXl2fgqGkeIv0eTwpyYEt6O3ofszdxIdgeVPm4pnhw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798343778;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=w5ZlRuqdo0PRkUsQbo0krgXThVb3YUEP3D1kvATupao=;
	b=BM2RpiAtsoXP7izPVT8SIiXiSKl8vNFBWyG4AdMC5xnILt45x5LvN6HE05t37I29uaxb
	 bO476piXbidKgLy7KUGdnAotmIau3EhZqj/tOhmzj1wW7pCdUo67Sm+Xy0ohTrDX6Qzvj
	 valjCeB901i6zD+XgNtaTv9tfv49Rgeu5Vi7Oxy+QVOj2iQJeSN4Xl09hyL2iqtu/FGF/
	 l5ZaOrpmGlFoG8Si1jvxLTGAhRR85pTkzqRsYng7/MLGfjZJzIhPllEkOlYsaltu0kHO2
	 dpCJxNNBwTD4n+VzWWsaCkjgtQA698Udg/4pgFtCXkm3Po5cSlX6DVEl3lMTo/xoInA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="EeE50m/g";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B09860A2621;
	Sun, 27 Dec 2026 03:56:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EeE50m/g
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798343778;
	b=FkIvXp0Pr/Tq4+t9EgEbyPBCHZtJ6uHS0WNqaOl/abxFeJ40NmKXn1WvEgy/jKufonZN
	 ajjBQVE4EgpeSK83YTNMjhEBjybwP6rTHCFBIkvSmgiJiWGT6CVKet2nlRzXazbxHHm0u
	 CsE7d0EEuSgGaYF97fcp6C5NAmezQT76xTbTy47OMsp2f5jhBGWaW/G+unuYXg6QkOF4D
	 IFTPHZf7ydNlJ0V6++a+mdH9cfL+LbcHBnGyJrsZ5VATryZ1IGE/9rXZnGwLN7YkGniQC
	 YQXvXBvvFfSUF/V0oSx1H/LE6o7tNMnjqqXyIiRbCG5nz3SmUW+a/hKUAUGfxqnj6/Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798343778;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=w5ZlRuqdo0PRkUsQbo0krgXThVb3YUEP3D1kvATupao=;
	b=U5bDcT+EY9TvjFeI+WK2ra6SX3MhUKqBKb8I+37j09UxwzwxYnU6rMX1ConrzAbsAemb
	 WbJGyYzQ+6+Q6Bp4CoxWzqJQk0gswlRIotRSt+ymFffZN4rEQj/pBzGRLh2Hy/TxzWy/U
	 yI88F5RjWLEcMH45lGDk39lDWcnzHt5ynd5d/iq8SbCjJPi1Samqc2D+3eq8aVJ8CB9oh
	 nDXUAUBtGnJ1D9O0DRdMUVs+8+BJkkd1ddnjbvKBesPGNZUz4IEbJ83Byz2Hcnd4Y//dW
	 RGcNFYxaD0lNVKjLuz5jleiQx/kQHrLAxQtD+zvGNK6f9dQ3DomKS7brYWPI3IlfP8A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7A6891F0182B;
	Sun, 27 Dec 2026 03:56:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798343777;
	bh=w5ZlRuqdo0PRkUsQbo0krgXThVb3YUEP3D1kvATupao=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=EeE50m/g6NIU/JoWBeHeIanDd2pO8ifoUhsE9pPmf4BarbJ3Nb7DTuQ5+Yz8M8774
	 Rf6DT5VVv4HKLrj3mpjpGocL5+1miZ0fvUAzIeTHNOFlzr3u1mh82CMzTS1g7x8Gt7
	 yLWcN/dO9y4XBnrz9D8IzobChlnnuMpwpnDr2R1QHO6XHtLDGruB8V9JSbBocro0Up
	 4u31Xt9++AwM6StIyZPt2kvAnPRjdQCCxJPN0vR/LQJC20Z/j/gB2KTA/UFbM3LWmc
	 C6FYH+GpMqVkd3tLLO+GuJKSgDGsCfe3O6wNT55uiOTo+EEFyTQODOFMDXqoKEq2b8
	 AXFxpAv02qMRQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 661F157F34;
	Sun, 27 Dec 2026 03:56:02 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Sun, 27 Dec 2026 05:55:18 +0200
Subject: [PATCH RFC 14/48] thermal: qcom: temp-alarm: Support devices
 created by the PMIC driver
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
Message-Id: <20261227-b4-spmi-pmic-flat-v1-14-b3488aad9392@oss.qualcomm.com>
References: <20261227-b4-spmi-pmic-flat-v1-0-b3488aad9392@oss.qualcomm.com>
In-Reply-To: <20261227-b4-spmi-pmic-flat-v1-0-b3488aad9392@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4047;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=Aprblhi8jrR1b4u+9zA6LV/R2C1rGaSfrB/RSbVKMq4=;
 b=kA0DAAoBizyKPgIpKNUByyZiAGswjCnI31vyQBaLlnFGlyESHWn67i+o8TnrNYiPMmyMoXeND
 okBMwQAAQoAHRYhBExwhJVcsmNW8LiVf4s8ij4CKSjVBQJrMIwpAAoJEIs8ij4CKSjV+eIH/jC5
 BOAH69DZvdHUYUHM8tnw8kgmAJ0T+PDIQVP0qImwsMTu/9cqpyMcY3z3ZHe9OKeNy7M/TYmsWpY
 FFB2txhijf1/g23HqM9IaIkEceTHDhga1fLeLlnj8vrf99ZkjcLrwjC+qcUsBw2q8yf4oKYQZO1
 C0Pt3LwViewzE4HpjcLsT6zF96P4ZXr/yS+4hPYXMv+H3pjJol7BlyQEQAusN9zKbcc/zptiDqM
 nOEBv37hns5NbhmsqA4InMqPzDHa8ApmwtjAFux/bXmEkEeKsAvf+VGxjT6VTLDSJt78bQcClts
 gcAovdG7qRqEiaQ8Pi5qRUrvt2z/PgXS0tOVFHc=
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reply-To: dmitry.baryshkov@oss.qualcomm.com
Content-Transfer-Encoding: 7bit

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

The driver depends on the device node of the function for the register
base and the interrupt. This prevents it from being used by the PMICs
which describe all their functions with a single device node, like
PM8008. The temperature alarm is created by the PMIC driver there and
has neither reg nor compatible properties.

Get the base from the platform device resource if there is one and
replace the module alias with a platform device ID table.

There is also nothing to specify the trigger type of the interrupt for
such devices, in which case it is enabled without selecting any of the
edges and never fires. Use both edges by default, as most of the device
trees do. The type specified in the device tree still has a priority.

The interrupt is named after the device node, which now can be the PMIC
itself. Use a fixed name, matching the node name required by the
bindings.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/thermal/qcom/qcom-spmi-temp-alarm.c | 35 ++++++++++++++++++++---------
 1 file changed, 24 insertions(+), 11 deletions(-)

diff --git a/drivers/thermal/qcom/qcom-spmi-temp-alarm.c b/drivers/thermal/qcom/qcom-spmi-temp-alarm.c
index 9fb63fa36fa7..4b047587fe30 100644
--- a/drivers/thermal/qcom/qcom-spmi-temp-alarm.c
+++ b/drivers/thermal/qcom/qcom-spmi-temp-alarm.c
@@ -10,6 +10,7 @@
 #include <linux/err.h>
 #include <linux/iio/consumer.h>
 #include <linux/interrupt.h>
+#include <linux/irq.h>
 #include <linux/module.h>
 #include <linux/of.h>
 #include <linux/platform_device.h>
@@ -758,13 +759,12 @@ static int qpnp_tm_init(struct qpnp_tm_chip *chip)
 static int qpnp_tm_probe(struct platform_device *pdev)
 {
 	struct qpnp_tm_chip *chip;
-	struct device_node *node;
+	struct resource *res;
 	u8 type, subtype, dig_major, dig_minor;
-	u32 res, dig_revision;
+	unsigned long irq_flags = IRQF_ONESHOT;
+	u32 dig_revision;
 	int ret, irq;
 
-	node = pdev->dev.of_node;
-
 	chip = devm_kzalloc_obj(&pdev->dev, *chip);
 	if (!chip)
 		return -ENOMEM;
@@ -777,9 +777,14 @@ static int qpnp_tm_probe(struct platform_device *pdev)
 	if (!chip->map)
 		return -ENXIO;
 
-	ret = of_property_read_u32(node, "reg", &res);
-	if (ret < 0)
-		return ret;
+	res = platform_get_resource(pdev, IORESOURCE_REG, 0);
+	if (res) {
+		chip->base = res->start;
+	} else {
+		ret = of_property_read_u32(pdev->dev.of_node, "reg", &chip->base);
+		if (ret < 0)
+			return ret;
+	}
 
 	irq = platform_get_irq(pdev, 0);
 	if (irq < 0)
@@ -794,8 +799,6 @@ static int qpnp_tm_probe(struct platform_device *pdev)
 			return ret;
 	}
 
-	chip->base = res;
-
 	ret = qpnp_tm_read(chip, QPNP_TM_REG_TYPE, &type);
 	if (ret < 0)
 		return dev_err_probe(&pdev->dev, ret,
@@ -876,8 +879,12 @@ static int qpnp_tm_probe(struct platform_device *pdev)
 
 	devm_thermal_add_hwmon_sysfs(&pdev->dev, chip->tz_dev);
 
+	/* MFD cells do not specify the trigger type */
+	if (irq_get_trigger_type(irq) == IRQ_TYPE_NONE)
+		irq_flags |= IRQF_TRIGGER_RISING | IRQF_TRIGGER_FALLING;
+
 	ret = devm_request_threaded_irq(&pdev->dev, irq, NULL, qpnp_tm_isr,
-					IRQF_ONESHOT, node->name, chip);
+					irq_flags, "temp-alarm", chip);
 	if (ret < 0)
 		return ret;
 
@@ -892,7 +899,14 @@ static const struct of_device_id qpnp_tm_match_table[] = {
 };
 MODULE_DEVICE_TABLE(of, qpnp_tm_match_table);
 
+static const struct platform_device_id qpnp_tm_id_table[] = {
+	{ .name = "spmi-temp-alarm" },
+	{ }
+};
+MODULE_DEVICE_TABLE(platform, qpnp_tm_id_table);
+
 static struct platform_driver qpnp_tm_driver = {
+	.id_table = qpnp_tm_id_table,
 	.driver = {
 		.name = "spmi-temp-alarm",
 		.of_match_table = qpnp_tm_match_table,
@@ -901,7 +915,6 @@ static struct platform_driver qpnp_tm_driver = {
 };
 module_platform_driver(qpnp_tm_driver);
 
-MODULE_ALIAS("platform:spmi-temp-alarm");
 MODULE_DESCRIPTION("QPNP PMIC Temperature Alarm driver");
 MODULE_LICENSE("GPL v2");
 MODULE_IMPORT_NS("IIO_CONSUMER");

-- 
2.47.3


