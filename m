Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798343779;
	b=BjcEE/dnQ8RmYiHLl2CxX0xo0H9+ZdGmRsmFaAQXd1UvwhZADKe9q/76WBLbGKpVMMiO
	 VkE2X22W7WqaOY8Dr3CqbL/fYi7yE3AxOLe1KgfJyUDC1sMyYFPgUHVYi4AXm4Z+qU+oz
	 rSA7fmdXfwn1DKGsii5id+RpuIi4dgKSX4odIEfIn5X1m9g1fR0zt8n6EYCd5FPZ80wSX
	 Zto4b14AWNM/6JQbCbkxSX6MjXO8Qi6gSuIR3N89/qtx1IbQawUyIcrrxj9Uny/r0Nheu
	 SfEyLPvrhMH1X0zZEsLjZX/Hf7xL/F/0LG7OprTqESLVuEO08r2IvunTH0ZozZaAIog==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798343779;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=fK5dEYeVTHxEz4C5sgOFC+/+7gnR06gXc4MKJKceAHI=;
	b=1XDOGIVnGfiwOmpuOcoeGYS0InRpTq6/7niDGv2ohHMRHe9Kq1d27DU2982UKGFIKewO
	 nlR//booxWF97iKaVoBvZ8UARI28g6gp1u/wmI2sZCmU4JdedLe1JYMADv6AQYH0r7RDU
	 18CnFa87fw9G0pVIXmfktlCPBVpDxZeaFz5NkKdrZ+QGuhHEJX9E2yE5j3yWL4ZokdNm1
	 ORH1bbprjZfDGz/IY048MbdxirEcu0dOqqYHDFPfXnTTfs3NVGOqbdjR7EzipS6wMbepu
	 MiA2by/agGl91uV8iow1h8vCDc/K5uMuXR75iComXd3pslOS1+7jbqcsFNFlk5R8r7w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=abLCssxO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5DB5606B6B3;
	Sun, 27 Dec 2026 03:56:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=abLCssxO
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798343779;
	b=kEJk/jsHzND13611O7WB2dDk6a5CK+CGQUD/P2y/nWuFyNCUP+EsQmMXo0P9wyDZZGZ9
	 YSBCjljEumJKkxKp/PGNBwgsELZdHYmvMDL+aFhy+/ERXb8HDGtQrJN5kjy1QCBtbDuem
	 HhJDyeAvTjo+0k+L4x6NaOGRaUIKriDN5XI7lHEe2z25k86NWo53zZOEp3z04+v6qySu6
	 Wet2Hc7YsoAsJMA/C9iCSpxuqTj7hCbYuGghZd1rJI0mHsM1DRIuGmUrBmcf2YqP8DkSS
	 5L/a0myGmxpO9S4+P0A+jQErRu5QtVs35nEYh+BFlk64sih4fV/uMKTYBfY1yOmhGxg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798343779;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=fK5dEYeVTHxEz4C5sgOFC+/+7gnR06gXc4MKJKceAHI=;
	b=eFyS+5rBvT20imEG/B6HaKClwEi3ylct5PI9BJRi5wtJd+3A/gNSR+cgge0O6faZnR3i
	 0onBQENB/rKNsWQfbHe1mHB+8kIKi8rVhMYeLpHrKkqMR1Jn1KRBzXrGTkBo7ztXu2AOU
	 N4NnP8w0UT9riQEqIRQlYzPYmVlHnyPR46NBummJOsTNIl8bbh/SbpOuatfE/5MY9BA26
	 WGeVy1rywi5x6N7BI11bMW+tKdPr8EpFmvjmkH3ZhaDN4/3DdrzNSGU/V70394Na6J9m8
	 h34yOel5ykTyVKhWwHyzD0yJYxWrth7mTOlImqQsNR2WnJnLrYu3tbmsjz5SSS1LeuQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8E81A1F02837;
	Sun, 27 Dec 2026 03:56:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798343779;
	bh=fK5dEYeVTHxEz4C5sgOFC+/+7gnR06gXc4MKJKceAHI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=abLCssxO8QPufYCHQMRu1lDWqYIHAhB/q/jUl6gcdnxoxqkivJVv46LWb3Ci697wF
	 33Gn9qeaug4UK+fyMPvr4+dORKI6l6zQiyVpkpJVM7AMAX4VAs/taEi48Ke17pcJ1w
	 kxqMfk86zL5EMcZS7AWVZ+Mupommr6WPq9zsh26rr07swXKVG5LOQs2Th46YV7fLkd
	 HNKR27rnJu5uBy57yWPLEWsB4im1nwjUwGPAliOjEwaL0GMUt8S6ftpqEpbxko9dW8
	 hVEGwxs2RrMi67iiKfUszKL5sVYPGUgZ0+Oa/ewFoklAr1NXGzVhV5wHa5nKIBxD8P
	 6oN/L8wqJL2sw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A4C7457F38;
	Sun, 27 Dec 2026 03:56:02 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Sun, 27 Dec 2026 05:55:19 +0200
Subject: [PATCH RFC 15/48] thermal: qcom: adc-tm5: Support devices created
 by the PMIC driver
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
Message-Id: <20261227-b4-spmi-pmic-flat-v1-15-b3488aad9392@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2171;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=oVntUr5fZpy2s4WrOJF903FmOqIET/C+lDAqxkVTpXQ=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrMIwqPwY/GdHbmc4D5D24QqrkUyvme8mqxB0oV
 tAP6vGgFxqJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazCMKgAKCRCLPIo+Aiko
 1bWPB/sEWLyWr3qgLR0bs08xbluc7mzQBSzED70aMVJrCW89geyv1AOLdVFTceMXoFmb89tGtfn
 5dPUiBKymdxWRx+mtKdbv2sgnE2YlPNMEQyfprfo5EUXypFhN4mXiTBBUqQVVu1BtH2WvUHSCmx
 tATdEMPqrBtE1tdLoYjzRfZaTew/PONqCxhQCzKE6s5DgMwzgTTMCImcuFfvBTCDsemr+iJSPfS
 RQ0qQC5j5ITxcI6NtUDU3MlYdp+K422LlNvLa9yAooS3CYwfyhMENzoDuuy0aqkz6jiLDyX3xuM
 Uhze24WofVFLRDr/J9u7fz72gbmgSw9NO5PLqjZeDRA5pbt0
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

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/thermal/qcom/qcom-spmi-adc-tm5.c | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/drivers/thermal/qcom/qcom-spmi-adc-tm5.c b/drivers/thermal/qcom/qcom-spmi-adc-tm5.c
index 12d30affcc5d..939c4fbc2546 100644
--- a/drivers/thermal/qcom/qcom-spmi-adc-tm5.c
+++ b/drivers/thermal/qcom/qcom-spmi-adc-tm5.c
@@ -20,6 +20,8 @@
 
 #include <linux/unaligned.h>
 
+#include <soc/qcom/qcom-spmi-pmic.h>
+
 #include "../thermal_hwmon.h"
 
 /*
@@ -950,7 +952,7 @@ static int adc_tm5_get_dt_data(struct adc_tm5_chip *adc_tm, struct device_node *
 
 	channels = adc_tm->channels;
 
-	adc_tm->data = of_device_get_match_data(dev);
+	adc_tm->data = platform_get_match_data(to_platform_device(dev));
 	if (!adc_tm->data)
 		adc_tm->data = &adc_tm5_data_pmic;
 
@@ -1002,7 +1004,7 @@ static int adc_tm5_probe(struct platform_device *pdev)
 	if (!regmap)
 		return -ENODEV;
 
-	ret = of_property_read_u32(node, "reg", &reg);
+	ret = qcom_pmic_get_base(pdev, 0, &reg);
 	if (ret)
 		return ret;
 
@@ -1055,7 +1057,18 @@ static const struct of_device_id adc_tm5_match_table[] = {
 };
 MODULE_DEVICE_TABLE(of, adc_tm5_match_table);
 
+static const struct platform_device_id adc_tm5_id_table[] = {
+	{ .name = "qcom-spmi-adc-tm5", .driver_data = (kernel_ulong_t)&adc_tm5_data_pmic },
+	{
+		.name = "qcom-spmi-adc-tm5-gen2",
+		.driver_data = (kernel_ulong_t)&adc_tm5_gen2_data_pmic,
+	},
+	{ }
+};
+MODULE_DEVICE_TABLE(platform, adc_tm5_id_table);
+
 static struct platform_driver adc_tm5_driver = {
+	.id_table = adc_tm5_id_table,
 	.driver = {
 		.name = "qcom-spmi-adc-tm5",
 		.of_match_table = adc_tm5_match_table,

-- 
2.47.3


