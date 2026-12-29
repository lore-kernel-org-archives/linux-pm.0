Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1798561188;
	b=vskF72VVZuMKCyAe5gHt3dKXfA7PnjcqXfzH67jbI72dK9RtWHQdBJ2oQXfWtahIQeAa
	 73qIs0mp1Nu7wxC2I9XlrcAsy6HossSACCW0aE3bJ7wv2MmSSDPMPMlKzh1IZaJPHoH21
	 xTvZiz+1Ob7eyx2iaIKH8dAVoTUIBohUV/y3SFklnHmrinY7KboBkSwhxHMffVPwTdlS+
	 Z9gNkGOx6U8IGzbvPq2AB/65klIWkh4hM39+PTST0ofynYgs5HBbqyZCjvpnHobwfHm+k
	 ERueCpIpiMJyqKhZ4MqFaadq98doChnOcPtAodpf2gaxoR5uwP0KD5gzWL1ZY82XfXg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798561188;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=hiAnvbYcKCjxt+/LrsxUAM4Lrh8JP82tuWVmUaqjMKk=;
	b=epjqq3ynf983DyfCW5Mdg5Z7h6k57dLOcox2kJ7Rj22lT02/IcrHwtFkdOY+o3+yGqJc
	 V061dhMUW+jonUWa00dnvVYvg4uQWnzt+qrbWx8+23ySQ+49ydrnHAqg3DPOJq09ze88d
	 3AtX5qzVbBp5RvLDuqNSfjFBwi5WAaer3EAbUdnUgQvh+fsQFsyRjKGvd4lPl+d7XRvQ/
	 OeYgmUPRdXt+hqYEnDghQBNhREzZpdspMh7S86pVFCQk2ltGW0U/FBwnrOGggu0+nK+DI
	 cbKPBLMIhyV6Gl616jULMmUuVUPsdWGPx+lCv9fBjnwNsAgy9eg1SbSbSTLKfpzrUWA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QjebpiEZ;
	arc=fail smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07A7E606A507;
	Tue, 29 Dec 2026 16:19:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QjebpiEZ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798561187;
	b=WjxM8bjxhZYjm5cbkS+XlAS2QBalXu2beEhqKvMt/etfBwhlSDrEsc1YjFS27hlR/QWx
	 NiaaLnEdcMPaQDCM60lZ+PUAnv62nA3H1YE1diUpYnjzk4HMCDm0uEhtaQk67P7mVyjmt
	 TfzDh/BPCPRo/PNP2gISSdwCbSLkWlmrNeWQuoXDkRAffRDgXQr9o6RIUpqBGLftteZmQ
	 PJl91dHgpJn1crD8b4JpN4Df+CC9A2aVK0CL41X2fkgpMgWrxpbVYU1rFNA9F3sVZEv08
	 Bq24SBUNOOxXElKvkF60s5qS4GevB9KvP2YhOVC43WSHaUag5fWDKFk2Iz016CHcP7Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798561187;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=hiAnvbYcKCjxt+/LrsxUAM4Lrh8JP82tuWVmUaqjMKk=;
	b=2tKSSB3ncsncX+GAqNH3rKHSuq8YJrUlaOvkBYyEx2MJSeIPnZSzov+O2CYY1spTNzSa
	 sk+27eEejbeOFZiEt+GG0G1kYlaCchSiJLc4nPlD0UV1ABo+7/p4koCqq6XrNx6vQfOUH
	 jM3nlX6vx3PdtHntWROB4KZRUN4eFfykjciXTyNOpySUo3Wnv2KgjpxI44OyTZQbqAvOR
	 3TsdIPaWOhMHgBOJXzKKVej6j5dR2DP2k58EAY5zYn6XnWrUz/APq38XUNRAut5gYjuzi
	 L7XLiOHBPnSYHfn1Sean8OH9yQ41Va4EYu7dNVO2dbOAPdVIg1M7BC0hg0lClX1+Akw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9BD9E1F00AEB;
	Tue, 29 Dec 2026 16:19:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798561187;
	bh=hiAnvbYcKCjxt+/LrsxUAM4Lrh8JP82tuWVmUaqjMKk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=QjebpiEZzawa/LhvFpFW2mqR5M+PgZvF36Aq6O1SI7cpslvBlZHlcCECvkI2bV2W0
	 mIPEbByxQb7PRKNKlWuv1mtAAvgdBBrfKn3ufWFvyLUupH1BFZhxQP+o1wNDG2eknO
	 LLYKbQKg/Y7RcQeKMQwbYfFUTWViohYau9Fjuob7B2g8tDzxqh+D9b6zO3G1R8wqfP
	 n6L3CTVz2IO5yYVlFbITY46o+GUs0ukrS7Az8d+XZaxYYN/zfGLeIKSuifuV1bLQ0E
	 jW6mRQTFkqfGEe4Npi415iw4LdsRDAnxNruVGN2G9p6HWs4WgXZpV43WH0uUejUEtv
	 1PHiZwXhnzrJA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0AE49587D7;
	Tue, 29 Dec 2026 16:19:22 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Tue, 29 Dec 2026 18:17:31 +0200
Subject: [PATCH RFC v2 35/55] usb: typec: qcom-pmic-typec: Support devices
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
Message-Id: <20261229-b4-spmi-pmic-flat-v2-35-93df25316059@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2720;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=RMXOedHKDOtwnMNlcRcxlEN3JVh4e53ae5oeYoU2w3Y=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrM91SmVzOBH6F2zh8fg7kf+eZI7+x7cEsLOaDM
 cib62Gr+yuJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazPdUgAKCRCLPIo+Aiko
 1cG+B/4xCWTzirEQ/s5ctEtE4FeiPHAH2LCPhP3qlfyldt10CC1BYuthi5X0U5TuXIW9xSf7ZDD
 rtyYS95dJyM6OIJG2L0vREnKs3gGN7pMPDsyn7E4MU3NBXJPk1oJuYxuSq3REcTGkO36+1rRN7a
 kuccRePfDWVPPBDGdyFz+vukfoMUxWRMBW+ESuo+oHVemZn0tY3NXBMhFHpibYCgzM+5qop442o
 EwACrdAZL78yar7ZYE5+IsCc6Y3u1P5Q88ufRzY25kQPk7uyf3lVQ1oh+gf+opT02c6b1MfRexE
 xdXgdetkgb5mzx2OMBqkQdMl5++7QX8r+ZDR2gHwLfeQGP0z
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

Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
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


