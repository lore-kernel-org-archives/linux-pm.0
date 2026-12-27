Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798343789;
	b=H3t6hq1fzLqjWdhbQL1szSRaZ+Br/syiLla1gwVFwfhZSQKBdYpYLBqNFb7gB9cTmFN0
	 0fG2V7mfU/ib8ttQQsNZ+P8HOaG4VMsQSNFPph+n/Dj1oLOurlwlR3Q9TM2Pda/vUeoQY
	 n4wF3RYn+O3q53fegV3TTSL48f5Otvrtr7aSviUjoyosJ2IwxdRrX3J3oh4CipAHv0wK7
	 0EtbuJWci1axrFz3OejxaYbMthCVfUW3j+JvE3sgS7teFVDqFuO6DHRw+Z4FBbxfc5mAN
	 HfUzw6kL40uM4/Bn5CrXWmY4hUl2d8rWgqmXnnUXaXOy4Bh/09J5tqrpQxrI28gGI2Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798343789;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=k6eV2ZPSi4+k5LhjQhhPo4ir4A8D5qXbMUFa5JTWppM=;
	b=hx+tJQ+DRzkPzVe9HH/gMsYOUN1wIkwm/2lhR0wZgoXPy8W0o2HKBKv/+ITFlWL+PZV1
	 HCVJOgYkG/R9q5dI5zUFb6iWztWpgY/MFZ6xPNeEkeCYrOtNms2Iqw3L3PHrV8crCXYOE
	 Q5t5S0CA7qcY4ReuWNpetSpTVe6upWHdpvYzNJ/Z6eC93LtsIplvGn2iHG+sR8jPcCAqJ
	 cgB8ldkDtu3yXkPlHoDMYoFLrxBzCEdRSW1eYuYOzBDAu0fT4g/eO5d7erIiLcoA4X3QC
	 o50OpacgQPeLT0Jrk8qmg0nR95NyufepkH5QFr7ROInYG43ka8BSskFAY16KtHIeg2w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bFXQYSSK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB86E60A260F;
	Sun, 27 Dec 2026 03:56:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bFXQYSSK
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798343789;
	b=YbJ6vO2CW3HmsQqI2Yc/br2zpicFLp2s3LSpHKXilABKIg/rsBg1bjTvoN88Cbh1lBMS
	 fgwynUAAp+YRIq7HV+GirjF136jLFG+9DRPNw4AiBe47uExYinRld/F3cChpz0Zg9iq1c
	 9mDFXZPmpGxmBYyidhgcuuzIRJnGf2AM/kwfP58cSAkLVCSGgXHgTczHbV8Nfp+eFG1+9
	 6+YXe2ze7gYwjhKtoCg45d0FI5f8ICKf2TdJwVzSZCHuRzJf3H5GhrI0+def1Yh8EZynG
	 MTKoY29LQyLXarEBZOj3X2iWr6gLsxF0L4LeLtlsvkPESrrdLjxgtaVqrhabf463mLQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798343789;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=k6eV2ZPSi4+k5LhjQhhPo4ir4A8D5qXbMUFa5JTWppM=;
	b=0TPFMkXz4HK/cpbZ5lc0hMxI5SmBD+3Q+3EAV3zRWUkdniOmbS2HN2Bxbp1y3OBr+PMX
	 NG7683ZyH30sHC6j1y/1YPDRES0aXgTSajWfYpO6ADa80xOn21D1C/6TMdcy8CA5Xn1pC
	 Q4JE9OU9Jer9rtjX9eD+wNhCVLn+l8nGHe0aDSvz/dqrwhwBY2qzNNvFKghrg2BHcGufs
	 TGKYpV4anMU3bRamuao9HYZhXa/wbUk3IEiMO/iS62FUm6wu7jn/h5g4hHSSCOozAfnq/
	 SmsQV2LjzBlbWKGNy635H3uWznJDjOlOltTSsVdMVUtRY1IcvUpQ+ZGTV89r0FjcEiQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2304B1F00AFB;
	Sun, 27 Dec 2026 03:56:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798343789;
	bh=k6eV2ZPSi4+k5LhjQhhPo4ir4A8D5qXbMUFa5JTWppM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=bFXQYSSKZ1zzrQxGFJhpoOHWkVxg/AlHbOr0yOp1+4WOJNjegdk1jIOHcjZ/Mfeav
	 c4XKyMsNHsXYTdSlXFnJzHXm9rcL3pQhyh8Is6jn9806QFJfK8UtQeEY17iRAUVv8l
	 a7HvXLbLcUUL6WaJfkv/8NIY9TunaNOg8HLkwHwho3h4RZT0zHVergex/ZdLCDAjqY
	 vlYn6QF3gFu+WyVSOU68VxtwjGTjCFLm12v0fBlQcL84mTVQ+cRKfZH/mFOyQQnZdv
	 kgMR6r5osk0Qla9UrWdj3IWToQDoHdirCFVUOYidDzqSFTY8qke9wuskJ2EF7OH3Us
	 RNZeDjFvPTMRw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3E9CF57F69;
	Sun, 27 Dec 2026 03:56:06 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Sun, 27 Dec 2026 05:55:32 +0200
Subject: [PATCH RFC 28/48] usb: typec: qcom-pmic-typec: Support devices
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
Message-Id: <20261227-b4-spmi-pmic-flat-v1-28-b3488aad9392@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2660;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=3e9oGBv1dcGS+UHdAKWxHH2Oc2gRKYkTt4aqrGs7y0o=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrMIw3lUKPWu1S+cfetpxrL4P72GjCVlAqSd95H
 R4er/meTY6JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazCMNwAKCRCLPIo+Aiko
 1WhHB/4iNNnDg6RFXRwXCO9gxpENiuKXzvXzb8U8kYCdfhGN1RopwDCeuTqen2Wfvw2IQdzstFb
 JSoq7OdNUujVgMEeL9ReoMKBm9MjTGOlUBLkPke2yknPVSfOCqYw+/IUJ4vp+9L7XnTxCOmXHqL
 aOpTFTTU5+Wf/ybrtoTrHsGIve5yMnMHWOFP1X0TKIOWgGtNuyV9YE5UpCN2i/yHkDpC/6VwpbG
 hmfijVj70fVNjhe65HWnHRHT/RwWDnogOwfL6CmT9kAnMycWwfifwZ0+D1rDAt3NrgJEFbmGYQH
 znmvy4hCLgU4yx6lvTcvKTJOeXzfr0f8GyiremxkzMhwGlDF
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
 drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.c | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.c b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.c
index 58d1e6aae637..7ca2d5fecaf2 100644
--- a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.c
+++ b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.c
@@ -14,6 +14,8 @@
 
 #include <drm/bridge/aux-bridge.h>
 
+#include <soc/qcom/qcom-spmi-pmic.h>
+
 #include "qcom_pmic_typec.h"
 #include "qcom_pmic_typec_pdphy.h"
 #include "qcom_pmic_typec_port.h"
@@ -32,14 +34,13 @@ static int qcom_pmic_typec_probe(struct platform_device *pdev)
 {
 	struct pmic_typec *tcpm;
 	struct device *dev = &pdev->dev;
-	struct device_node *np = dev->of_node;
 	const struct pmic_typec_resources *res;
 	struct regmap *regmap;
 	struct auxiliary_device *bridge_dev;
 	u32 base;
 	int ret;
 
-	res = of_device_get_match_data(dev);
+	res = platform_get_match_data(pdev);
 	if (!res)
 		return -ENODEV;
 
@@ -56,7 +57,7 @@ static int qcom_pmic_typec_probe(struct platform_device *pdev)
 		return -ENODEV;
 	}
 
-	ret = of_property_read_u32_index(np, "reg", 0, &base);
+	ret = qcom_pmic_get_base(pdev, 0, &base);
 	if (ret)
 		return ret;
 
@@ -66,7 +67,7 @@ static int qcom_pmic_typec_probe(struct platform_device *pdev)
 		return ret;
 
 	if (res->pdphy_res) {
-		ret = of_property_read_u32_index(np, "reg", 1, &base);
+		ret = qcom_pmic_get_base(pdev, 1, &base);
 		if (ret)
 			return ret;
 
@@ -151,7 +152,15 @@ static const struct of_device_id qcom_pmic_typec_table[] = {
 };
 MODULE_DEVICE_TABLE(of, qcom_pmic_typec_table);
 
+static const struct platform_device_id qcom_pmic_typec_id_table[] = {
+	{ .name = "pm8150b-typec", .driver_data = (kernel_ulong_t)&pm8150b_typec_res },
+	{ .name = "pmi632-typec", .driver_data = (kernel_ulong_t)&pmi632_typec_res },
+	{ }
+};
+MODULE_DEVICE_TABLE(platform, qcom_pmic_typec_id_table);
+
 static struct platform_driver qcom_pmic_typec_driver = {
+	.id_table = qcom_pmic_typec_id_table,
 	.driver = {
 		.name = "qcom,pmic-typec",
 		.of_match_table = qcom_pmic_typec_table,

-- 
2.47.3


