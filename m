Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798343781;
	b=ueL5ZzzEfeIidNTzbhCB+zHwlfdecNzY44R90Y+Q1U2Fq4Yq63rY5BTvF7w9aJFWXPrH
	 dJ76Sf0103EEejLhAcYWq1OkWzCDXof1w+Mc/l0vW6wuIYbA+t88g6ZndH6eu0olzrvfw
	 Kc8M4TYO1l/VLk2L4tEqs9SQaM3bt8DPucE8vCei50EdKeX8LbsCBITfzXtb+P4ORTwzI
	 dlJqmX5wrDLmoagiOk1exRatULCtmSfblFHzBscAJdp0iyvUrPQU5LGVM1JUdssjl26Pd
	 yCW7M/K6wuU+uyQrPXI6DNXm/pu1MUzx8Jn28EJhAKzeOj4SfpW5M/RM79InO2V5L1A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798343781;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=HU6g3rRE6YhXbnWKil9yyW6dHz0UL1yqZKELb6orfZ4=;
	b=068LJhTPjtnjOQNuekwKOzOrl6GOnl0ZfHXX3Q5csufTCcKGLfu0J+/bmgwcQPrB0xHq
	 HEDF9RJdYZTn28/EbJprxmvDlo0h/9k8Bs6dHELdybkS/llu9tG7YgMDCdY6ichtNCD5j
	 UJKz+d4fjRKf5aDXw/qeDXeUiOIcaq4ptjmhHKQ2HIKoTumpnz6YRcleyn5R3thA3gcsY
	 dx1O2R6cy20Mp2Ieg3hRszFOGwq/okjy1gE+ObRkou0SVNTCwVrKpACQChrm0lv+PRQLE
	 hvyxS73eOPDYBkJfJWIVn2kF32c1EMevw9RYrNIAmFNSO8ufInykGYN7gH9zgjqIhHA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=caqGfyU7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06576606A6A9;
	Sun, 27 Dec 2026 03:56:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=caqGfyU7
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798343780;
	b=S7v97SIN2getCHQb3eke0voQXu9klfTY3piKOkEQCed5DJJBTh+qHqB9MRDMnXraiGgm
	 elKMyQNvOjbnbd8eIttWXNYbdcqPsG3EgOD6p6JUR5tqZbf5Z3SuqlGnf7WzGl910g3t6
	 Xc+xvZGPC/e1sNX272YbbsKRBDPtBYxot5TsJIjMB0OlU+gyFU6j0peAGEHqtfwzGo1NW
	 cAts/F88pRHmZSNirehm/mNmgkfuhHbnC50SScwcFF5CQPk4kwGyJrxjj0pGS/Wepzk8C
	 yxVi3EYbLqTp573LsDRnERNxVfV1Tj9gpe/TunOVL2i8Ye5dHKwz2HyY50f6Spe/05Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798343780;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=HU6g3rRE6YhXbnWKil9yyW6dHz0UL1yqZKELb6orfZ4=;
	b=hMC4tAyiPCQy5e22cm7YrVRVS/YveF2+HYbVQGQeWPb6IAW1JoWBNdekahwE9LSUx+/v
	 XKgtIR+3ACqgw3nlvUy4oF3WyCLrio6tVbhryxir6feo9t9jxfQCc+UXcxQ+0YXaCkQww
	 JNr/C4I92HYDqa1fw4dMRYGpNXlXvXZ7HX1v/js0PAMiNAbeifoPWBzoV6rm1fDjRYBMa
	 lWJY2Wco7hzkYHeOhyftFg7iXQtWCdA9aQpZBavatJ59i67PZsoL21JWKVYcKjjm97CrG
	 9KfTda1zdr/0WWnU9ihLK50PmQf8/x07NM1MqUty6+ZwdiBKKB4g2TZPu5O65raD1vg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D0E7E1F000DE;
	Sun, 27 Dec 2026 03:56:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798343780;
	bh=HU6g3rRE6YhXbnWKil9yyW6dHz0UL1yqZKELb6orfZ4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=caqGfyU7WuwLSnpmjscMIz5RBiAXb5/TOYzNAor8yNSPNms7dLuXsvApvpJGkBcpU
	 GNU8nDnjJBOO+Dnvi+Z3raMnSn9GqC2T/QTLNgeEMM1IL7jUKL8NrjOl3+UVFtkzBi
	 Pm4/Mddv1XItaXUoZFAYPN7vHdqiNafrmX1gVzIgoze5w5LLdLB7sNzyeI7WQam4MX
	 RAE8D/hyBsnJBjGJ32NTL7dK6vrzvM5GPiO5Tn35Cp2qH0LZQ5vPvAdQ3mKcnCFRz1
	 ELQ2hZzk3o95uXj6ZoF8sB10mb5spfDH2k4rEH0DGdh2M9BDSg/nCQmVx5gnGeN7wl
	 UMCayFn7x5s+Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6E8AF57F43;
	Sun, 27 Dec 2026 03:56:03 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Sun, 27 Dec 2026 05:55:22 +0200
Subject: [PATCH RFC 18/48] iio: adc: qcom-spmi-adc5: Support devices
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
Message-Id: <20261227-b4-spmi-pmic-flat-v1-18-b3488aad9392@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2557;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=3ro9PWZcBzfM+otraaMAxkgWFgHsInY+SKVU0J07fsI=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrMIwtU1xxrs27X/XAE2P4qSnFauoZmoB0eSaCX
 4tE/225+1KJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazCMLQAKCRCLPIo+Aiko
 1eEpCACYzqtncdFIC8vvzknAggW6wS+R6uSMTgS4IyRDkQR4HqafFBgdvo4G2P20F/1DYxSDMhk
 0RhJJ4xtZZ8OxBt1ODdXBXZvY0Z6FS8eWrpnfUPueAhL9p1Ybh3hE7xbcit+E3Ssv5/5PTq7g2h
 IDSStTamP2a+DECnr4jIGkcqGKZi39fmbutRcZlDyxoFgSzTYbMnc+JOvn0YIPCour//xvYTqVk
 OngRhYPIobKwg5mtIcBV+io1LEAjwVgwkIrwj3nCdUWlu2UMB4hg/weUYnvd6hkPs9+zNNYyuE0
 TOSzUrWDxA7kpD/istoFgFIgR/PV5oEg8QVbZKP76yRspyGp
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
 drivers/iio/adc/qcom-spmi-adc5.c | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/drivers/iio/adc/qcom-spmi-adc5.c b/drivers/iio/adc/qcom-spmi-adc5.c
index 24ac84580570..a25b2ad1abd3 100644
--- a/drivers/iio/adc/qcom-spmi-adc5.c
+++ b/drivers/iio/adc/qcom-spmi-adc5.c
@@ -19,6 +19,8 @@
 #include <linux/regmap.h>
 #include <linux/slab.h>
 
+#include <soc/qcom/qcom-spmi-pmic.h>
+
 #include <dt-bindings/iio/qcom,spmi-vadc.h>
 
 #define ADC5_USR_REVISION1			0x0
@@ -825,6 +827,13 @@ static const struct of_device_id adc5_match_table[] = {
 };
 MODULE_DEVICE_TABLE(of, adc5_match_table);
 
+static const struct platform_device_id adc5_id_table[] = {
+	{ .name = "qcom-spmi-adc5", .driver_data = (kernel_ulong_t)&adc5_data_pmic },
+	{ .name = "qcom-spmi-adc7", .driver_data = (kernel_ulong_t)&adc7_data_pmic },
+	{ }
+};
+MODULE_DEVICE_TABLE(platform, adc5_id_table);
+
 static int adc5_get_fw_data(struct adc5_chip *adc)
 {
 	const struct adc5_channels *adc_chan;
@@ -849,7 +858,7 @@ static int adc5_get_fw_data(struct adc5_chip *adc)
 
 	chan_props = adc->chan_props;
 	iio_chan = adc->iio_chans;
-	adc->data = device_get_match_data(adc->dev);
+	adc->data = platform_get_match_data(to_platform_device(adc->dev));
 	if (!adc->data)
 		adc->data = &adc5_data_pmic;
 
@@ -890,7 +899,7 @@ static int adc5_probe(struct platform_device *pdev)
 	if (!regmap)
 		return -ENODEV;
 
-	ret = device_property_read_u32(dev, "reg", &reg);
+	ret = qcom_pmic_get_base(pdev, 0, &reg);
 	if (ret < 0)
 		return ret;
 
@@ -932,6 +941,7 @@ static int adc5_probe(struct platform_device *pdev)
 }
 
 static struct platform_driver adc5_driver = {
+	.id_table = adc5_id_table,
 	.driver = {
 		.name = "qcom-spmi-adc5",
 		.of_match_table = adc5_match_table,
@@ -940,6 +950,5 @@ static struct platform_driver adc5_driver = {
 };
 module_platform_driver(adc5_driver);
 
-MODULE_ALIAS("platform:qcom-spmi-adc5");
 MODULE_DESCRIPTION("Qualcomm Technologies Inc. PMIC5 ADC driver");
 MODULE_LICENSE("GPL v2");

-- 
2.47.3


