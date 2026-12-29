Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798561178;
	b=al9mBNRfoPsXWgbVOWWFvMgBixtKqsvzlPzyCH0jkQhIgft35rakLm0PBimBA0fM+wzZ
	 HHXguwf8mrMrSMMDJEA7sIPGajEnGoNcRJJ4PhqGrEXoF14+8HYSy0zzBQVtq1Qxxgm+O
	 Qc67+mUEuvg1dsouK0owT3r13CK4iczxZXcZOQbH+SeLWv3Us5IL7bKg2puJEBmVCZ0XV
	 5Vo6H620A+ziwf5oUFVJw2Bmxsxp8Zc6bJr8YxkM8SmFCD9ekDP4Lx+qJH/4M3eH/Bwa3
	 JZ0TMHlZfqJxBjL1wusXQydHY4VnOmy7vnNbvbL70bdZCqsuv2QUn7dTz+JMEJjTvDQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798561178;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=pxflntye/91XlYfuYvJZZv5Yv6r73ampkZ/wHUlj7Zc=;
	b=a4pD2PHXR28A/iLTm2dcvBNdjs/6LSc5JK9GN0lTF3Y+S6yj/p4RmF/uG6DMDLOOhmfv
	 RdL1d68FTeGHyfqiJubNAwelFdr2DdgPUskhZ5rRYCRzFNYNPqgqUp/0crQxNfq8kXTQs
	 /IFktCw+TYopPNuOrhXLoQbOITicfozMPXPlL51lg8mZO8dGm/lA4QU6mWq7eBkN2Q6Gd
	 bFVf1DylYP+DlhyPjGHVJlfEbZP+ihDtgxfjQNe/5Nkv/na4Zo+xMTekK5mzZAILvsAFS
	 izt38sVNC8QXai8vD1cqJZa6y7iHe1niJBEX9vcxKZeLH4M1Tvu7L6S0l45NZmKG4dg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gszSH3oB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC25B606A6A3;
	Tue, 29 Dec 2026 16:19:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gszSH3oB
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798561178;
	b=pZJgofR73bgVjv30KfqEjT/9mUgKqUXQ27nGY2uIw7BSRUL0FheBiXqbmOaC2Yyr3Q38
	 cFn03Hun3GjAi9NUSJ757YutDVk0PaS4rqLGTvDmSvdOFWNC+ZTuEbpyPbMce20ECc23T
	 yDf/JV6tQrTw/zYs7RkF5EsrwlA1fZdkNybkXjArRaI5h83Cc0PZGbXTsNGkWRCkDKpUJ
	 N70tHBnePPpvpWXuJt9HZ3yLzNTeHycwocoWRH7ASZ0CqrotkyIpIHxBh5fNuTqtvpuo7
	 4RaQdL1PYMeGETqwzYA6fqUrUvELKd+w0WXrr76z5ARdjolrh+StCIx5oozAaHYmmrQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798561178;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=pxflntye/91XlYfuYvJZZv5Yv6r73ampkZ/wHUlj7Zc=;
	b=YPcUD8A0tWZyqPwmWO7+abtmNMYE7kbGQ+eE55rEFj1+tvtU/xHbqRngDQ9fxxaeFRtZ
	 zmog1zo5B0HhqFvsZACiGZHoaIRF7WLxt2ywyAuWzuBX83q1hNrO2H9GLE7mIJLbwnSoe
	 wU7ISBwKqxu/aY2Pdl5cGd4o/1GO+K8H/5hnDIn8Xx2smndup65gjpT5cVnT+MIvZuRwW
	 9ntV6cx82xQERrYCLMG7Hsg3rkAuQeLgqUK0z53LjcBQ4LmRVYs4ZzTVaydPqfEW9nerQ
	 +T3uQngt3GyvIvXj1oORmcA9KAYoQt7FhDT/6rjLSqU1OH/YPjIi8P2oAaKCh6xxs5Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1C4CC1F01541;
	Tue, 29 Dec 2026 16:19:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798561178;
	bh=pxflntye/91XlYfuYvJZZv5Yv6r73ampkZ/wHUlj7Zc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=gszSH3oByA2FFv49HOaW6i25zQOTSo4sfbRkSkDhw3TxtywDQquRsR8Zb+Nn3beY2
	 XnsE8EaBK84pzs2yus1x1cQf5EhmwNm3zJjXvc1TR1T0ODWzRDRv9oeDhrUFdS5zE7
	 UN/FhOxgRDtDh3JdCby/JsmNCMONw9IeOn5d3mG+JCE3DLjnkSAaBdBVN3ed+EbIQm
	 WJ6FVO9DgFC4r55Kwc0+9hJzYkvOnzj0OueMPc+PsRCg13wxsRYhPNp5DzhxNq8Rmo
	 Bjs4e3mkinVhkEqRFkRcp2l+MBwVQixejGE/NbQqXokCfSG7K8ovWw/rsF73MTvFMS
	 2ZEEZbYxOTatw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 80EAB587A7;
	Tue, 29 Dec 2026 16:19:18 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Tue, 29 Dec 2026 18:17:18 +0200
Subject: [PATCH RFC v2 22/55] pinctrl: qcom: spmi-gpio: Support devices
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
Message-Id: <20261229-b4-spmi-pmic-flat-v2-22-93df25316059@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2821;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=MSc86oOm2wYUXvUvHTIx4pAF+1mMlTnb6817/O0tkYQ=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrM909FkFzRbiIwlHYFYhKfUxtv0/1ZXAi0am7f
 bvwwymUnMuJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazPdPQAKCRCLPIo+Aiko
 1X0oCACh5BJUcjxtURaM8jsz2leVx9pECqc2I7xHePpJwLcfyn4zuLIP315cHnqA/fMRETDa9mj
 /cZ6tv8vidG05Wa+qQ2rmNwZbQbOFlNqKcteQED4/tviS7rSCLpELJglzGZc9lZ9Hj4j2LqWiPK
 DhVIse4sjD3a61jYc4fr1SqNn33mAux3vs6O1cbqeYf+hg+XkK5caHJo3d6ct1Hc1Q5gH3Uyf45
 ZYwijuA+KyRh/+0imLe5x36XNLgeBn+N8CtweQQ3+OKejaHX3JDyDd9xa1nD/RdJWGT6r29rzax
 wDIs9M9aGfEtPp8axSb1ya0gvi8THT456HZfKr0JZlTL5nFh
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reply-To: dmitry.baryshkov@oss.qualcomm.com
Content-Transfer-Encoding: 7bit

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

The driver depends on the device node of the function for the register
base and the match data. This prevents it from being used if the
function is instantiated by the PMIC driver, as such a function has no
reg or compatible properties.

Use the helpers which support both cases and add a platform device ID
table, so that the driver can be matched and loaded for such devices.
With an ID table the platform bus no longer matches the devices by the
driver name, so drop the platform:qcom-spmi-gpio alias.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/pinctrl/qcom/pinctrl-spmi-gpio.c | 23 ++++++++++++++++++++---
 1 file changed, 20 insertions(+), 3 deletions(-)

diff --git a/drivers/pinctrl/qcom/pinctrl-spmi-gpio.c b/drivers/pinctrl/qcom/pinctrl-spmi-gpio.c
index 7c4266efaa27..b4ed6fe2232d 100644
--- a/drivers/pinctrl/qcom/pinctrl-spmi-gpio.c
+++ b/drivers/pinctrl/qcom/pinctrl-spmi-gpio.c
@@ -23,6 +23,8 @@
 
 #include <dt-bindings/pinctrl/qcom,pmic-gpio.h>
 
+#include <soc/qcom/qcom-spmi-pmic.h>
+
 #include "../core.h"
 #include "../pinctrl-utils.h"
 
@@ -1110,13 +1112,13 @@ static int pmic_gpio_probe(struct platform_device *pdev)
 	int ret, npins, i;
 	u32 reg;
 
-	ret = of_property_read_u32(dev->of_node, "reg", &reg);
+	ret = qcom_pmic_get_base(pdev, 0, &reg);
 	if (ret < 0) {
 		dev_err(dev, "missing base address");
 		return ret;
 	}
 
-	npins = (uintptr_t) device_get_match_data(&pdev->dev);
+	npins = (uintptr_t)platform_get_match_data(pdev);
 
 	state = devm_kzalloc_obj(dev, *state);
 	if (!state)
@@ -1321,7 +1323,23 @@ static const struct of_device_id pmic_gpio_of_match[] = {
 
 MODULE_DEVICE_TABLE(of, pmic_gpio_of_match);
 
+static const struct platform_device_id pmic_gpio_id_table[] = {
+	{ .name = "pm6125-gpio", .driver_data = 9 },
+	{ .name = "pm7250b-gpio", .driver_data = 12 },
+	{ .name = "pm7325-gpio", .driver_data = 10 },
+	{ .name = "pm8150-gpio", .driver_data = 10 },
+	{ .name = "pm8150b-gpio", .driver_data = 12 },
+	{ .name = "pm8150c-gpio", .driver_data = 12 },
+	{ .name = "pm8150l-gpio", .driver_data = 12 },
+	{ .name = "pm8350c-gpio", .driver_data = 9 },
+	{ .name = "pmi632-gpio", .driver_data = 8 },
+	{ .name = "pmk8350-gpio", .driver_data = 4 },
+	{ }
+};
+MODULE_DEVICE_TABLE(platform, pmic_gpio_id_table);
+
 static struct platform_driver pmic_gpio_driver = {
+	.id_table = pmic_gpio_id_table,
 	.driver = {
 		   .name = "qcom-spmi-gpio",
 		   .of_match_table = pmic_gpio_of_match,
@@ -1334,5 +1352,4 @@ module_platform_driver(pmic_gpio_driver);
 
 MODULE_AUTHOR("Ivan T. Ivanov <iivanov@mm-sol.com>");
 MODULE_DESCRIPTION("Qualcomm SPMI PMIC GPIO pin control driver");
-MODULE_ALIAS("platform:qcom-spmi-gpio");
 MODULE_LICENSE("GPL v2");

-- 
2.47.3


