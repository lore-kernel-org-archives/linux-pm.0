Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798343782;
	b=pTDv9b0oWgT2ieevJ3zKMI6lxi/eKt23oqsmfIICHI9j3xKE4GYFKIlsmYYN0dSMVJqI
	 rslWsnGbWHICyTP7YUL5bFoZ8cLan+ffTCNA6ZEW1IOfkB0j21jzd9B0+CUJT30n5fTCK
	 JaxYJihI1OkM4QiSrOarpUCfosY4zQlVUcJ53VrrvIRV0vqfxTTPKo31XmBzJEtObWtsm
	 HoyBJQlU3S0up5M/J9+wak3UkzSDKWhQTuFPNVoMQCfw0hhV5K9dQ7svv3DozIFmE7JeN
	 SmB3TFLQkxzuf9V19Gq7DgWEgbar3/zd5LPLUX8tal1qwIQPM+MStmkq85+ZjBqnRag==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798343782;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=bQOD23Vg9BCd9W2xqZ4NBSInGWx+Ops9OdyEzZiffFY=;
	b=gZGQAjyNNW/jDnLdMuxEddukJLKv5gEV3WnDkWyp+a1b6/oqYc3hd42GZOMEh0+D3w8N
	 09vyt7mUUuohb/KvLlmrksswQcKSD69LiJlEF0etsKKUGEC0LE51s30IFgDMYoWY5TnF6
	 LCRDZx+AFlf4rwDjOBhtPe9PEFP4gv3c5A4ptAJcNd6vjVuiAE2HksR60sU9cvbdw8A46
	 iL2rLL/BpdqxMogtnwkGed+/Tgu05qBTv2Ek7SjRoJXj3IslZrsQgTHeXxDUkS7UOS6/1
	 LkUUQAs07CkCSj/w9maNMcsiqAgI69snaH9R8gG8ZeD7b1Esh7vyWkp1wl8cT/etzag==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j6w0ETdD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9B15606D6C2;
	Sun, 27 Dec 2026 03:56:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j6w0ETdD
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798343782;
	b=nxS+Ful5BMsee/+KUrJFXUk5cbtgzyA3VNH7bZ935jHdIb5KVIDkKMpPeIyC2LJQQp3E
	 zx/RRGI3eNN9kQb123WOfwur4YrE8Tc4d3Epu5ksZlA71EnyxA1E6AXqHjO78i4FG1VIK
	 QbYI8m3AdLu0DqdPWTXZ3qnTPK3fmJkheZkRTQPudBjhJXfJAbKLuVw4yHnnen1SLD1td
	 qbEEJWdgzlNt1HAgOfq17JyV0jYKsXAGcsvmDhH5D2xw9sO9Z1RZjPHLb6FasBc+h5SB1
	 zXPvgPgj0kwzAGNLdHvVdtwM1zPE5Epc3/aX9OJg74cBYl2R4kJaHJZ3CFeMXmybVZg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798343782;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=bQOD23Vg9BCd9W2xqZ4NBSInGWx+Ops9OdyEzZiffFY=;
	b=ICURQkjzL2wHs3oMz76N03x4VWIZZXMjeKBHEsyzFNRGyDHJ3z8RZC2SI+m19pIa/uDk
	 ciRXwCvNQc5R9736X5IeE7oDfdIl0PYmCZky22eoAotdsVwjE/7UFWTzJtxzolBQhJBuu
	 O04BY3HCNM+DWEdEEpyj8cm5mTTRF3GM1Cu7ESux8slMV5NxddPk/8lUoPC0+/MkbKAcv
	 M+ZQD6RB/6HEOylaegpl+3o7h8T5WC1VdYqjOFysJf636EVMwNpbftA/ECI+TvlxEHAE4
	 FH3aGAPghyov6enJNtp2uHXBnBC13Yg9fB8ewA72y4W2N7kPae6hOT8ZdzUArDeps4w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 72ED71F01562;
	Sun, 27 Dec 2026 03:56:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798343782;
	bh=bQOD23Vg9BCd9W2xqZ4NBSInGWx+Ops9OdyEzZiffFY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=j6w0ETdDqude0FrEcWFQf3xI047cnuWfr6/poeT7oqzyDwuLOmpxc47OgDTYXqMCV
	 /lPaj9/0CC0EWF9BUL3uqY+smiTyKNTIslQoHpaDhWimJ4zRDVqOd3DqOuh279XNrd
	 HAT/NrPIH6U6ofD/tNIHhIFKpcUIko9h4czVxySLy7KPgRQsptHX27+LsXIDGz4cTP
	 0SvNuDX3kwi9jBLLa9q9CIzGocKP4kzDdzQ6Fxl+XaXc61K4xA+NKGhdHbyQQvzrqs
	 tQNeEUEQp8z9HtdW6KcBWa9fvrqmTTXPc8ciuuAYJ7/NSA7gsb5tT4S2tSqMC5lsb8
	 VcxaC7X0BxNOg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 23E0057F5A;
	Sun, 27 Dec 2026 03:56:05 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Sun, 27 Dec 2026 05:55:28 +0200
Subject: [PATCH RFC 24/48] leds: rgb: leds-qcom-lpg: Support devices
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
Message-Id: <20261227-b4-spmi-pmic-flat-v1-24-b3488aad9392@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1873;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=IrD70q61yN2AbJhoaWeIrQQ2a0HAwfHwaFO5cfwMC+g=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrMIwzpbETW/mnW3apYHdAhz9p5wgnEwRVpPwmR
 D/QtzwiyOCJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazCMMwAKCRCLPIo+Aiko
 1fzDB/46KVvktxn+XznbF2VkMzd7wpG9m6kWwghcPo2y0veviXWy9xlCCfkZzG5kXlx8kpT6SrA
 ZMSR9a7e2Rl7okDYSXtlrIkNjBQ9eGxq0StVGR8Nmh7C7+L9q9Kb0Slh9ye3iXyRhwmlUqdkLbX
 ZcEeYGuj6TMMybcSWsDgly0xzNo8Bl3KX3iQ1MwCczUY70YDlA3kqKPfHD71C+bQsXg7KzbnLny
 IQaV5DTe1eQvFfc9TDCF2xPWJhLSeHqJ7lTydImNtjozMp8pzYPQQzy8n43IfHUfy7xlQXFyJjR
 XTyCdKqNo5y16YnsSrryS90B8e5AFufHnJC6Ec3aQnUbXwjj
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reply-To: dmitry.baryshkov@oss.qualcomm.com
Content-Transfer-Encoding: 7bit

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

The driver depends on the device node of the function for the match
data. This prevents it from being used if the function is instantiated
by the PMIC driver, as such a function has no reg or compatible
properties.

Use platform_get_match_data(), which supports both cases, and add a
platform device ID table, so that the driver can be matched and loaded
for such devices.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/leds/rgb/leds-qcom-lpg.c | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/drivers/leds/rgb/leds-qcom-lpg.c b/drivers/leds/rgb/leds-qcom-lpg.c
index 98e39e03b9a1..ee49418f97c3 100644
--- a/drivers/leds/rgb/leds-qcom-lpg.c
+++ b/drivers/leds/rgb/leds-qcom-lpg.c
@@ -1605,7 +1605,7 @@ static int lpg_probe(struct platform_device *pdev)
 	int ret;
 	int i;
 
-	data = of_device_get_match_data(&pdev->dev);
+	data = platform_get_match_data(pdev);
 	if (!data)
 		return -EINVAL;
 
@@ -1841,7 +1841,19 @@ static const struct of_device_id lpg_of_table[] = {
 };
 MODULE_DEVICE_TABLE(of, lpg_of_table);
 
+static const struct platform_device_id lpg_id_table[] = {
+	{ .name = "pm8150b-lpg", .driver_data = (kernel_ulong_t)&pm8150b_lpg_data },
+	{ .name = "pm8150c-lpg", .driver_data = (kernel_ulong_t)&pm8150l_lpg_data },
+	{ .name = "pm8150l-lpg", .driver_data = (kernel_ulong_t)&pm8150l_lpg_data },
+	{ .name = "pm8350c-pwm", .driver_data = (kernel_ulong_t)&pm8350c_pwm_data },
+	{ .name = "pm8916-pwm", .driver_data = (kernel_ulong_t)&pm8916_pwm_data },
+	{ .name = "pmi632-lpg", .driver_data = (kernel_ulong_t)&pmi632_lpg_data },
+	{ }
+};
+MODULE_DEVICE_TABLE(platform, lpg_id_table);
+
 static struct platform_driver lpg_driver = {
+	.id_table = lpg_id_table,
 	.probe = lpg_probe,
 	.driver = {
 		.name = "qcom-spmi-lpg",

-- 
2.47.3


