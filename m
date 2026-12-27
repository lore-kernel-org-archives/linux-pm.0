Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798343784;
	b=ohJ85cvbJb8SpRh92akTW3HIcu+rRy/MNyYE9z+9fFyhdXFs5lj2M3kDEYiC1VnvRelJ
	 2XU3ADlqlcs7kjjDNBejV2ZDz8A1agvMJX70D/XBJAEdZxX//X1IuZt5gqomjzKeIr4dI
	 Id6KhNQo8yrae5UTLhxG31f1m5s5FsbiNZsmJRagpCEbORM46lc285T1D1uzDIqwfr1YV
	 QRzq4NrjU3u/P5Kq7HMWLSQagayCsG74AccXiV6DUnBugfgfvODujxKa+9A9cBFTIlw/T
	 68rctbDa9mpfUJitav+TSemKQZw5kBHzFly+S38QvY9Qgaubaz2ugRUG4WuOUbd5jFg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798343784;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=XB1vvW97ve/mG26gUXbDW5zgEPHNjdMxrzreaRZs8RM=;
	b=GgYYrpWykIcN/uDiRzXpjP+wld5FL/HGC5N92EFOzGhXrBPSvdc8ojEOaN69J5G+xbCz
	 /MkFjmAhHuxamhFKOtl3PFBItALEAGCDZEnX8hocAY+FIGrkvkTQtbY7wuPatMNa5AO/4
	 avD8fu4TGv3KQaLYL6yjAHHiBLdS3pC/ioRcWmnC0d+osbBZn04ePMTR/Ejjy9hb3Etec
	 D4klV6cfpvhS2/bUtJQroiJeQuijjybctWyFRLknUzVJHiNdX+a/ARJqSSzI8ziYf8hfA
	 1XM9EysTZplARwTrakNJflfvjdBFk8Xl3RqOBjra+z5Z8iiCIAjiTY4MBVKLku+W0oA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=irvD++ZY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E121606DEFB;
	Sun, 27 Dec 2026 03:56:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=irvD++ZY
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798343784;
	b=d6J4G13LfBGVgygB00FWRV5PJZ2D3qCM8QO5ORW4dz0NniIL198uaqOzwkmZXQHtx5UQ
	 l/3h7rJEHn3TCtfEqSgdlQSQQ5tNx5sz2dHyFWEW9aGhyK1PYsAe8vXlQB6Pw5n5inc2k
	 TpSUD/hCwmgl5wmloodO4Clrvs4JoEEVxgRaIkf3/j59XQ+a16oF87lGMGpWBzVxTLP2o
	 jutpA4I2XodMvDjmJwF1/gZ7hiQsyun6/EYJHi/p9AeVHxBrqUB5oL6IqKybKDC0IA4d8
	 ea5XzcNtZAYtBxRPeZgDQpfwOOnHBB0Sw+7wnQG3z6rp06tHczNPJZFh3bmlIKSGDhQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798343784;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=XB1vvW97ve/mG26gUXbDW5zgEPHNjdMxrzreaRZs8RM=;
	b=zb7gVpQz/5qfu79nw907mhD6A94+OiPHqB05QS91kcyTk0Q1gH3ZDKE9H05wj9n3yfWt
	 rqR9EXTvHMX5Qb4jwEo27yiBvgNJlZutimwHRQa7B52PWu1f1YDsebBvsflTdyEoiX2RG
	 X1XTkut5jh0gMeYwwR6RMCVrtGKLC5bxCBp4Y++DhBcSFoxs9SL03HNjjJ5t0SAr38gsE
	 86DmXrltrifjKIMO8+Ld2bM/Vsxh7vyQWyuF7wHnJHBYD3TWsWVHmyQ8v6p+Gf9cpl3EQ
	 nbrlJGx1OsPLc0RfSAzqs65SEfxVopfDua7825UikfoWWvA6mmrdZ7/429pWhIwSO2w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1A4411F01557;
	Sun, 27 Dec 2026 03:56:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798343784;
	bh=XB1vvW97ve/mG26gUXbDW5zgEPHNjdMxrzreaRZs8RM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=irvD++ZYFllO9TH+HkGKlIuz0gH+8a21YOGpBwHR4kdQ1H+C+bTX/N0hvKYUZ7jnX
	 746BEeWcyn7QqueWOKys3zmU0Ipkkb8YRnpocAgMy2Pzceali/VOZlBGuiR9bhC/s0
	 dc+KBbIxS+9yoJ3fHBK65HavtLZLiSHbGeEq1Hzy5KXYhU6gEWrip3jftwUiGsl2L4
	 QuWOSkyphAF/a34yTSS+Rw4mlAdrHLLe9rrhuwG/82uJaqlRq5VKY7w9Mftj36FxHV
	 e20Y/NEHNhuK47oeDothBM0TBbmCM3PSHfHuZb0yFe2imFJuEbaXGuqA3FJKgS39Ps
	 FgPng4VqK2jxg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E9A6D57F65;
	Sun, 27 Dec 2026 03:56:05 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Sun, 27 Dec 2026 05:55:31 +0200
Subject: [PATCH RFC 27/48] regulator: qcom_usb_vbus: Support devices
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
Message-Id: <20261227-b4-spmi-pmic-flat-v1-27-b3488aad9392@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2116;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=yBJY2WgKisH3KMVTqn906yiuUCAQOSnFCrFhKgPEjKY=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7ZBj9mapxtYzDlu//6TONnzqhKP5bMFbwTmLGHNu9wfI
 3sjw/VlJ6MxCwMjF4OsmCKLT0HL1JhNyWEfdkythxnEygQyhYGLUwAmEqnK/r9miuRSV7U2/2n/
 nbbsOb6RWzspeuOJhpiPPbXm/vyaKf9TtIzvvtJ9/OhPovpO5d27VzB0lZSxhm775JMS9PtnyYQ
 iGSY5rZdpctnSC34/smiz9fIsztm85/UFm2juu8qdiv9jpGcy+DAqTJn1ISN8TvoTwa+SJ2KWZr
 dduM/2/2frZaNg32cz1Q98fya2V8i6KYpFO4PVvOIlc7vXYtOi3WvXzL0ZkslTtK7gsFvy3RrF+
 wEW3y/Hp77t7PZ7tF9Znt+97+tclcLTHqIn1x78alhewSeUybz+svQ6mQcFB9pfqj103rSaYc2F
 s5GXlMvstxh0PpZO7DjIe4n91tyOWD63AgHWyU4lsnwfAQ==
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


