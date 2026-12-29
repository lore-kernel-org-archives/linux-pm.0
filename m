Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798561192;
	b=kOTWJ2Cq3ZyhbTy7cs4BL0PlE69LaPwibrgHNCVJbFy/vMFghJTU2pqrF1q4Bbv2kVTd
	 DUpB4eWZxTOnvm8FKXovRdWPwFpT3fJ5TXdZeQkJMsVZSkJkdfOex+AcJac8J2iYveCTr
	 LYqJsRQvmnLcLc1qE6+YVmnLH4NZXwmsvMHoCpAK/CSLi9KESdToTS4Leh5Tz+vHDT1Dq
	 5tjDGG6qQMIuBGTzkRehaQ6hR2pxsgsXLu3yVPujFNx9K3jrfqM0hBsjxhvHVYl0CHcXN
	 ypPYtQVGYQqRdgzvYihnxoC3knhGCMocSk4tH70LPVbROORB7vbPSq9Uhw3GLj7KulA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798561192;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=QDvPLA+XjHNWXOnlbOPU7+NiwLICeolCFjnaX/YRENI=;
	b=HwOiuEZrH5fcQ4Bjz/QqTExWpEmj5R8IVpQxZjlob9Pb74hXcYHTzqfC5tcpm3TE8Kae
	 zmXffeN5/WEyuNZsB/WV/l8KKoAuc+yfktsQfQnMgFdeDRCxHnBnTJBx5G5OnHp1dIFOy
	 ky+0/qPh+dz5PZ+qQIcdUTB3bs84NLDcZoKw7p5m/uNg4/g0lr7HrTDUn8IeEZWc3F0D2
	 UghZnwdvsosU5Jy3nnM5KaNQCahyauwbqowWD82SsWivlIaoanfpux928zsn/dVaimRoU
	 g9KJy6QUcsSBPrXnv3hhZ2gtRw1D39oczESCTvOKgqnB89P2576iEpYNbNl9Y5kRG2A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="LyCp1L/y";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D3DA60707E6;
	Tue, 29 Dec 2026 16:19:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LyCp1L/y
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798561192;
	b=fNzMLJBNyxrq3PcqP+Ps3tidJv5ENSTWEyphJhctoyEL/ddd08ICcvyGpZZmgV9ZZ1ql
	 F5/Z0VbOCrV6jWV8TA4Tr5LF76qAbGIxQDGBInxJWccl1R8zWHIKJcZY/wkvIj+tRuox1
	 bxqShcHvNMMZf5bfY9FTu0pRgh3zSZm1jTFTb5gTT8hlfrij5o/YiK/dGe2IQsKH3uhI2
	 DL+sUxzILJCjDPEt6Su8j+kNTb7lRhOurh/qMJ21uqaC+lG2FuYllPgbjWz03z9cyT2Bu
	 DGChNo3CJhApPXpjFywIGgYpnpuGTeBeJsuT7GxYSAcpgFaxrISXp3owduy64PwyC8g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798561192;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=QDvPLA+XjHNWXOnlbOPU7+NiwLICeolCFjnaX/YRENI=;
	b=LBucsgjnzMPnVAy73NjWtbHPtecEoTIX//L7N4kv3I6Mo8fa0Fnycc4KtB4hrb8ACx+A
	 HxiSS/GEWSnrldLzHDJrQlW2DkXRWOorY9b1Dkffswdg+rj3SSE2XqL3XzGl/1Z0O1Fq3
	 js+jHpsbX1hfVSNWo0VcsqGEg1fiQ7TM7ohOmNJ68K0LGtVtBVKFCUaGm5JutzljGX+gx
	 7tgyNVOhIbMY6p1rsD6S2bBxRDXR9uvQSylxkRr4kJCsGhH7gX9a3tLMgumPRFFFGmZCK
	 zPndcivm0Bvr7rFxGVfj0EEudrAxbB7PcWyvlViZTbqgN+t4Kuxo+hM2YXv5avv/aNA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7EFFD1F0181D;
	Tue, 29 Dec 2026 16:19:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798561192;
	bh=QDvPLA+XjHNWXOnlbOPU7+NiwLICeolCFjnaX/YRENI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=LyCp1L/yrp2tDlKeQWXlqmKUgJHfUux/VpHHYpAVNhXuCDl2s+8IClrgOBXaKE/E2
	 2RGWHaHXKRm752lfFYbedxJxNnSrKn4/8p8WWOeG+DuZ45Vn3CzxiiPdxTgE6/cMbC
	 ZN/o9NPO4qZwvpjPHMv9PkUlXSEZjqqNVKN0XVF63b6XpxMC12aynP+S2iL1PeEFma
	 vqiPuca9SFsuLr9SK2waYlUG3Evjd4h+gYBPZFELX91uq1lX96qXjSOuhBDdFK6/ZB
	 S9DPHxFaVaDcfnxI8+lrRVGLXJ2HLScqJ9HSUlameUHJFSIspSgosYYhyfm7y32gT9
	 R5DjitB8Z+iHw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id BA035587D3;
	Tue, 29 Dec 2026 16:19:21 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Tue, 29 Dec 2026 18:17:30 +0200
Subject: [PATCH RFC v2 34/55] regulator: qcom_usb_vbus: Support devices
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
Message-Id: <20261229-b4-spmi-pmic-flat-v2-34-93df25316059@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2219;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=9MqVl2c3vXbuNwbsLh9arGQtKJy/mG8zHvmrpG759bg=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrM91QuwnOMCBnIp3pfUGB1EmZx9o7SCnHG4f26
 idzdzUjarKJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazPdUAAKCRCLPIo+Aiko
 1UBHCACJAcEynFvn5V2qZLeFuuhPHJHGeZTLAJOIDvnRPSyst/zc1eY7D+9elfPvBCNa3Pyotmw
 MjGaVh+AsybJhmu0lHE1vARXJircMqbBMGGbbaDgAQVl/HNgIB17KlImBZltUwpm5zze6MtPgrO
 pTQXyUN7cEccFd68gdJ4mFLZwEDwC42OASoMHBw0h1cuSb6era8P0M1GeuwWX6/OsUGnbR8ZvgB
 D7JDPRD5p632KnR15WNnHF4pisjR9IOL5WS2ejdAlmk6pP65i0ubh6EkDnZTYcMUm6tvDIer+ai
 17ozNyw4DOIPRv3wi2asz3Hd9ZNPPBzOiXR8Y0CIuGTLbgD9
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

Acked-by: Mark Brown <broonie@kernel.org>
Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/regulator/qcom_usb_vbus-regulator.c | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/drivers/regulator/qcom_usb_vbus-regulator.c b/drivers/regulator/qcom_usb_vbus-regulator.c
index 6ead9820d7cc..056d2002ec1b 100644
--- a/drivers/regulator/qcom_usb_vbus-regulator.c
+++ b/drivers/regulator/qcom_usb_vbus-regulator.c
@@ -13,6 +13,8 @@
 #include <linux/regulator/of_regulator.h>
 #include <linux/regmap.h>
 
+#include <soc/qcom/qcom-spmi-pmic.h>
+
 #define CMD_OTG				0x40
 #define OTG_EN				BIT(0)
 #define OTG_CURRENT_LIMIT_CFG		0x52
@@ -136,13 +138,13 @@ static int qcom_usb_vbus_regulator_probe(struct platform_device *pdev)
 	int ret;
 	u32 base;
 
-	ret = of_property_read_u32(dev->of_node, "reg", &base);
+	ret = qcom_pmic_get_base(pdev, 0, &base);
 	if (ret < 0) {
 		dev_err(dev, "no base address found\n");
 		return ret;
 	}
 
-	data = of_device_get_match_data(dev);
+	data = platform_get_match_data(pdev);
 	if (!data)
 		return -EINVAL;
 
@@ -207,7 +209,14 @@ static const struct of_device_id qcom_usb_vbus_regulator_match[] = {
 };
 MODULE_DEVICE_TABLE(of, qcom_usb_vbus_regulator_match);
 
+static const struct platform_device_id qcom_usb_vbus_regulator_id_table[] = {
+	{ .name = "pm8150b-vbus-reg", .driver_data = (kernel_ulong_t)&pm8150b_data },
+	{ }
+};
+MODULE_DEVICE_TABLE(platform, qcom_usb_vbus_regulator_id_table);
+
 static struct platform_driver qcom_usb_vbus_regulator_driver = {
+	.id_table = qcom_usb_vbus_regulator_id_table,
 	.driver		= {
 		.name	= "qcom-usb-vbus-regulator",
 		.probe_type = PROBE_PREFER_ASYNCHRONOUS,

-- 
2.47.3


