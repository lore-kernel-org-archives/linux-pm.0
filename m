Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798561183;
	b=ZGHKlvLgC1TnSy2rZ3ZT+Gt5X21pmKiGRtBNNbh3TDO9RlcE6py6Y9jCeOnEWP3OgN35
	 0DvHiSSDzot3y3rrJUq7TSojhCCqsa1CMiBrqy/3CKdL8ZV+/OG2sOTvvdmwj0pYxZ0TI
	 G2sQ1vvKIJXuVqAr3CO3DWzvw5Ju/ByOzEC5xTiysQqdiR1LIdfPw/8fAdTqKYDscdElt
	 Nf8kmkmWNHWvdFjT+luVzxfoVPEfkkPRldNkASPgFyD4wg5oRADkTVAbpAKbkNyc9B3ql
	 5iOuimRUWlLfRBtuGQCIsvrOVCf7SxIuilbXMUfUzfhpwdNoPhntKBozVpHdt951LTw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798561183;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=/x5MwrlD6cr6McCfvqJDMU0y7DAuuVB5w8gWtuE0amk=;
	b=L0kt4wfZhFYOrCZdUnPoeyDg7m8vXisdvWdyQU7PN0wcEfkjBmmwBaURw+AS4uZ42CdA
	 7Dlutn095ziHjOR/UDX1d5kWX14cSylXuXoPvUhhYP9hF0WK29gjtZZrL67yPDuRriswf
	 3IrAn1W+K9dxjx+QpUyd0Vj9wsdnrawE1hEZ1ofEcaTzEtX/KkmpQVYVxgOfIseFw0+XT
	 gO3UkGc10qFYgvyY+HCUzji64FwCVEqYD8WuD7BbRp4QQmSjKDCni11IpqI2BAfX+GpZu
	 5/zFCzOjPcJJSP3m41l+GREh9acx/FOWVQo0HxXfNUytb1khi2hMnnJnJjyCBcGiltw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lNKdhNsa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D43D960A6F4A;
	Tue, 29 Dec 2026 16:19:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lNKdhNsa
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798561183;
	b=CvAeig5VyGgRzEBUlB2zR/r58P6B92lehdT+kr45eztK6nbCg0Z1rYIAEtXwDNEErsXI
	 GZ1nlnjMF5owv4C4P6TsxB3h/fm8mEXhokX0NlEiz10FkDC6Kn9IcxygimAUkXgW1wzYt
	 BlFlNNDTOMAoVTd+aZF7dGuFRW3IGDPvI6vcRTcv7rCXUGzDB4IuLvqpxD7NA2WugIbf6
	 ioSsOzsex5Afo+1sd2k4szaMM9JE69bf8z2rn3qQ0Gd+6eEI8EOFWY5SxQ6d3aQO38UYF
	 dliB1TYV6Y8N3MzsxpFqMt0OEW7gjUTKEXvlT7xGBtitqI7SpgSxI99FxjNeYJCOrZw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798561183;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=/x5MwrlD6cr6McCfvqJDMU0y7DAuuVB5w8gWtuE0amk=;
	b=syevkG450BMqdr2qPcHaSFPsrziI3RoAEGHhHPwr0Bv+UljMJ/LiN6D+22spFMYY0OjC
	 dVt6j/rQ00RdgVgO5jcjycrkKDtDM+huKK/7HaQcJUvrj1uGbugG1tql4haZwTQzy9tSV
	 Odz56m41UgN0KDPdmC/SjAv2tx8vKaLn40IpZxmHbY1IK3AbbXOFhzWbUGci1XD8d7fYf
	 7SxPMCcLEsUN6YAuzL/Mx+Io3yHr5Wbj2zu7RiXg2FKNYyu75wShQuRQsXl3BneZHIVAs
	 PErK5slRM/uKX3qhzxT8C0y5gJHwN4TrzcLP7KBiraFK28ftGZmgkCy8GrRHZt9INng==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id ACBBF1F000DD;
	Tue, 29 Dec 2026 16:19:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798561183;
	bh=/x5MwrlD6cr6McCfvqJDMU0y7DAuuVB5w8gWtuE0amk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=lNKdhNsaTB21a5+hiPKJ8O/W+2GPgwWRXwsjmXg8v/0aTDwcrI1YXI0sFD0diqzd2
	 X3GOhvT2vVnESVAiY7Ii/CcKAbE1Oj3FLJxuWrkILDPYjzJVVA/LjBh1TbTUbojO9B
	 3OAYddctFS9JKmJKr0oKKbSzk66gONwlKlZNyTzkf4Ot5ecf/FKQjGl6Fkg70lX/Lp
	 EnSyPmu+QEZTTa+HpbqCrPnRufbPIlzid2EEhuLuCcDvjLQAPvt84sOA6f1UE92Xau
	 DFBSrRd5yUYLFwafHIkVufuJhw3bXft0fqZuf2aoi2Z+yaxCP1HPHdq80VUoM2I0rG
	 x4bLCMzaL3nSg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 95F1F587B6;
	Tue, 29 Dec 2026 16:19:19 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Tue, 29 Dec 2026 18:17:22 +0200
Subject: [PATCH RFC v2 26/55] iio: adc: qcom-spmi-vadc: Support devices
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
Message-Id: <20261229-b4-spmi-pmic-flat-v2-26-93df25316059@oss.qualcomm.com>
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
 linux-sound@vger.kernel.org, 
 Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2046;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=txpyjPfRM5PwXX00fmPfAEiqmoUB6IKjb9DXXvxrcAM=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrM91D1uD5BMgiLQlrp5G7cu/TcleuZUFeDWsRt
 PxrsEXeo3qJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazPdQwAKCRCLPIo+Aiko
 1bLBB/9CqZJPfjvzO2rWySl8/eK7NerqThr64tc7oxNYXPj1e4Lp9YeRR3AyN3Y3shG8OuoHDS5
 JTLfNNVlECXqiSUVreFNfvfRWOmcB2xB2+09eB1mxGLg8a5IFHvvnulzGGjQ1SlXVB1deo8qRax
 1XG00gcXBxPHpz20niPa+1oqeS8hA1u74TLxqOY6lpIBy8wfNK+RsRXXmR3aHtXrJvqCDHEhfj8
 0jRoLop6lXlDQv6WpiQsHHtI3mqwBnEps6EwE6kvXnxcbizSeBdfi8xuwhypESGJ5Q3/rlFLIp1
 d1m2OUKGbBpkUV93QMYuvazrGnSKOMpATKMmqizh3bPEXc7h
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reply-To: dmitry.baryshkov@oss.qualcomm.com
Content-Transfer-Encoding: 7bit

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

The driver depends on the device node of the function for the register
base. This prevents it from being used if the function is instantiated by
the PMIC driver, as such a function has no reg or compatible properties.

Use the helper which supports both cases and add a platform device ID
table, so that the driver can be matched and loaded for such devices.

Acked-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/iio/adc/qcom-spmi-vadc.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/drivers/iio/adc/qcom-spmi-vadc.c b/drivers/iio/adc/qcom-spmi-vadc.c
index ea7571c5cedf..37378c99df67 100644
--- a/drivers/iio/adc/qcom-spmi-vadc.c
+++ b/drivers/iio/adc/qcom-spmi-vadc.c
@@ -19,6 +19,8 @@
 #include <linux/slab.h>
 #include <linux/log2.h>
 
+#include <soc/qcom/qcom-spmi-pmic.h>
+
 #include <dt-bindings/iio/qcom,spmi-vadc.h>
 
 /* VADC register and bit definitions */
@@ -873,7 +875,7 @@ static int vadc_probe(struct platform_device *pdev)
 	if (!regmap)
 		return -ENODEV;
 
-	ret = device_property_read_u32(dev, "reg", &reg);
+	ret = qcom_pmic_get_base(pdev, 0, &reg);
 	if (ret < 0)
 		return ret;
 
@@ -934,7 +936,14 @@ static const struct of_device_id vadc_match_table[] = {
 };
 MODULE_DEVICE_TABLE(of, vadc_match_table);
 
+static const struct platform_device_id vadc_id_table[] = {
+	{ .name = "qcom-spmi-vadc" },
+	{ }
+};
+MODULE_DEVICE_TABLE(platform, vadc_id_table);
+
 static struct platform_driver vadc_driver = {
+	.id_table = vadc_id_table,
 	.driver = {
 		   .name = "qcom-spmi-vadc",
 		   .of_match_table = vadc_match_table,
@@ -943,7 +952,6 @@ static struct platform_driver vadc_driver = {
 };
 module_platform_driver(vadc_driver);
 
-MODULE_ALIAS("platform:qcom-spmi-vadc");
 MODULE_DESCRIPTION("Qualcomm SPMI PMIC voltage ADC driver");
 MODULE_LICENSE("GPL v2");
 MODULE_AUTHOR("Stanimir Varbanov <svarbanov@mm-sol.com>");

-- 
2.47.3


