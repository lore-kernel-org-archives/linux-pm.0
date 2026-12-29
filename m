Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1798561176;
	b=xtZjlFc3MgXlaZz+c8u8KrOtswiY6DB1z6n/gtqkuV64axj1L3HdjswLX352uTOf1VJE
	 PcRWk+hIdkaOuF0Bz/Wg/0d7d4Mc02XcTQB2lTFyOUpG/njtr/vfF/jZun7fLACq/TcCJ
	 yUhbf6pjC//Yf25VjAEcgoU8zD5vyycYPGyA0fNydODsaGHbWv4nfsLuVMKaDaD3ik6C7
	 qJkq4ymrEnOWP3UR2dAIAOY46aOMuUslOTmSNLkR4o/4mOBTC5b/Vvu9z6kahRRBe/PoH
	 b8kcTGqTCPerF0AdA4kQ3AQMsrKuxThpPHeLaNzxWggTXO3AsXcfXcIVGI4L8JSTi6Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798561176;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=z5Xfe3RXFYE//vjeTjigGqtgInZeoSP2t/bI5LLIePw=;
	b=01lkmciBF4PfddNzzzAd5uMjd8SOufx7tpsAYeIsE/bJiIl6e2sA+NvSD2oNJ0K6CiCx
	 RPbokX2sVtJ1mxDNadokp42WR+tIsrZIX0vVgPbDSeougX/W2KYq3l3gWY0Fj6kCXu67T
	 wZqGytriCz8r5/yUKyTmUxSrvtE39Keby0huAaEh/Xr+LYjtdk8kxSVDppxPeMXYkwI73
	 CbTGFoS7+W3WNZeqWnqifH7I96lys4BAzWQqsj//lnITPW9TvTHKMa9Iag40CumuVIdQ5
	 zGg+waiEdYkhpEd3l8PdoyEeh6+CdvF7ZNisIPliSMeWO38wyau+dGgQc3MqMEnWdjQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M3vPFdgs;
	arc=fail smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B272606C940;
	Tue, 29 Dec 2026 16:19:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M3vPFdgs
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798561176;
	b=xjTOvC5hHVTuewmcCSkuQhIcnAw4P5U2hE3i7KfuvLha+p1wahnP/iM0bU17JwOtYANM
	 DdlYyCQ0P0dW7MxA/Sa8gdSaNUQSfftEHnQ4Dd3apLzYhB+OfZlKsRQgzMoVXD1LbuLPp
	 eIhUXhfk2Gg6hBihnk6kvKGiyp85OGy1QAzzHEWQk22hZ3ODPtea+s4IN7t1T+L/paArl
	 i6u4v1Wy8jY2pxe+XllgMmNeJ+vRGRP15fZ0VdjBwK3iBw6wdhi+r+7D1I4KirrjtOTcJ
	 zkmq9de6QuNuDwqHdgYzJZ97rkOvZi8gWAcleuxilLlbnRdiZyhlShdkDNQvPdainTQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798561176;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=z5Xfe3RXFYE//vjeTjigGqtgInZeoSP2t/bI5LLIePw=;
	b=pEjsolimqosXuCNrtsvxRCG3uw/GEHIqROTNBLcHRmYO/g3GY+cmITbXc9ScBiMPJuAJ
	 CJEtEjmO0LJh1TVnuZtjS+WrV+8AJVF17tF5RKEL49Sr6wgPCqoWSq32Geij6bUKrKLgL
	 7POJqXz4bSczV8jX1Oi8lBB39VbCp4E20Sz+YYd4PN5tQM/xcxUOixyoGYVMLsUD2UCMA
	 idA3IKtBwEvx/v6uuBrUX3rOSzRdU71SGMS+8CImDP+B5bM4K6vyaCHeu4txNR0nTG2Ni
	 fVtPLEZ4BLCoOGkmzRinROOYewKPtjaUoQg5IJO2S2hX5uWcAAccB3ecDUV04cF2qTg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 316651F00AF3;
	Tue, 29 Dec 2026 16:19:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798561176;
	bh=z5Xfe3RXFYE//vjeTjigGqtgInZeoSP2t/bI5LLIePw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=M3vPFdgsVDdx5uRTQby8pymBVHlUxINoboPGOMZ/vOr5fq2186ts625xbYuaklgNY
	 Erq4r1tVRNf0Rs4m6cACkrAUO4K9Fq2LWnUanzFvUqMVI6TI7SbqRBcjTBN70IjDAB
	 kuXdkr9gXk2/gUHS4JBljL11UU1X/tAYTuNOb/sx+VtOjyInjDazBp/SSJXnCbml9R
	 99hLk66VydFmCSQYy/rZRmHzH7mouZEfgc+Wwir37CCmuAZlN4UmFJEs7yfCzzUtQm
	 XVQ3+6P1BJBIjk+xnyqFZ1TRlvOyLsG5sXZdydaiSKTlGgShKYzddXbGzC7mgQYCRo
	 J3Evfj2Lh6Yrw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5426A587B3;
	Tue, 29 Dec 2026 16:19:19 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Tue, 29 Dec 2026 18:17:21 +0200
Subject: [PATCH RFC v2 25/55] iio: adc: qcom-spmi-adc5: Support devices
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
Message-Id: <20261229-b4-spmi-pmic-flat-v2-25-93df25316059@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2587;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=5UdIuxNoPtlwedcg7W3Ua15NcTxYA5JORIhATpHVwxg=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrM91BccnvYpJfGML2xxYSEpg61SiGHjHHuc1rH
 Os8KBfLoWeJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazPdQQAKCRCLPIo+Aiko
 1eBjCACZ+KzS7vA0I/7D/qQlbuF7omxttUPcS8gj7WiLoY4fvoZwzehD/M63bkQsJ1GWGT9lsgC
 PsVN/jN1MYtWWQMRHqomzKFIRApnuBv+BlILwu7tBqF3Tffj+wf86YwXwN80ncOHL5RF1KSacWN
 QFadz8EGm3J+Ft91TDF1qo1YfWupzN4ar7dpMrs4Qdrc2qZxSoAnnwbhrlw6T1KedEZoPG+wdDh
 54KArlTqpgAgXvuDkjahfBGs1CXyEhxHvPqBNkmMPEPH/2iB0A9UhyCR9RvC0y66XPa3vpdWdQz
 gJbovL9x/Fzv+ysBTC1TCAMlsfHwm5NhfdlhmwY3dsj+OMaZ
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
 drivers/iio/adc/qcom-spmi-adc5.c | 21 ++++++++++++++++++---
 1 file changed, 18 insertions(+), 3 deletions(-)

diff --git a/drivers/iio/adc/qcom-spmi-adc5.c b/drivers/iio/adc/qcom-spmi-adc5.c
index 24ac84580570..6f6c0d9f76bf 100644
--- a/drivers/iio/adc/qcom-spmi-adc5.c
+++ b/drivers/iio/adc/qcom-spmi-adc5.c
@@ -19,6 +19,8 @@
 #include <linux/regmap.h>
 #include <linux/slab.h>
 
+#include <soc/qcom/qcom-spmi-pmic.h>
+
 #include <dt-bindings/iio/qcom,spmi-vadc.h>
 
 #define ADC5_USR_REVISION1			0x0
@@ -825,6 +827,19 @@ static const struct of_device_id adc5_match_table[] = {
 };
 MODULE_DEVICE_TABLE(of, adc5_match_table);
 
+static const struct platform_device_id adc5_id_table[] = {
+	{
+		.name = "qcom-spmi-adc5",
+		.driver_data = (kernel_ulong_t)&adc5_data_pmic,
+	},
+	{
+		.name = "qcom-spmi-adc7",
+		.driver_data = (kernel_ulong_t)&adc7_data_pmic,
+	},
+	{ }
+};
+MODULE_DEVICE_TABLE(platform, adc5_id_table);
+
 static int adc5_get_fw_data(struct adc5_chip *adc)
 {
 	const struct adc5_channels *adc_chan;
@@ -849,7 +864,7 @@ static int adc5_get_fw_data(struct adc5_chip *adc)
 
 	chan_props = adc->chan_props;
 	iio_chan = adc->iio_chans;
-	adc->data = device_get_match_data(adc->dev);
+	adc->data = platform_get_match_data(to_platform_device(adc->dev));
 	if (!adc->data)
 		adc->data = &adc5_data_pmic;
 
@@ -890,7 +905,7 @@ static int adc5_probe(struct platform_device *pdev)
 	if (!regmap)
 		return -ENODEV;
 
-	ret = device_property_read_u32(dev, "reg", &reg);
+	ret = qcom_pmic_get_base(pdev, 0, &reg);
 	if (ret < 0)
 		return ret;
 
@@ -932,6 +947,7 @@ static int adc5_probe(struct platform_device *pdev)
 }
 
 static struct platform_driver adc5_driver = {
+	.id_table = adc5_id_table,
 	.driver = {
 		.name = "qcom-spmi-adc5",
 		.of_match_table = adc5_match_table,
@@ -940,6 +956,5 @@ static struct platform_driver adc5_driver = {
 };
 module_platform_driver(adc5_driver);
 
-MODULE_ALIAS("platform:qcom-spmi-adc5");
 MODULE_DESCRIPTION("Qualcomm Technologies Inc. PMIC5 ADC driver");
 MODULE_LICENSE("GPL v2");

-- 
2.47.3


