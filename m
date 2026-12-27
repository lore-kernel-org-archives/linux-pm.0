Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798343782;
	b=I8nua7uG/WdEXlMeqgdY/ev5BaNA1L7/XAidZjGkYYonC/mXWvY1rC2ZwZkyT0b+GxfR
	 LWxHyP6Ltc6DEKIsHUFeEM01AsjY6IQN4YfvdHx1eBhwHG/be1nUtKvDdmTUeD94KHkCL
	 6MEKgEml5Gwc6TA81m6dKq18PevX/VGZcbTtoH+EuI7+5awd6KMxlsQWAPBti95Jc5+nw
	 /6vseB5AxV1UgTJEmHYb+6JhcaXqILl5JxoEiCTeyt8u9E2lGFjZCP8yt+YgMcrncTEyn
	 QqNC4nwqL/4WyJMGmeMvwTlEViVYbhowm2K4CzFDjiaR7xmcZKZMlymzBe0nNylrkDw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798343782;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=XomYmNRRpRmdJsLVE1BbCjt+foxQ4pRBkRqIX2BY0iM=;
	b=PRwir50Lkvxw68o9XM8y2UJbWkwfPRYDMlEKmYb/MspPmZUfh2xg/hk7ak3uF2KpSJnq
	 HTf2qjcZ6dxIJ27YeMO5gZBvJvNQ2KaNLe6pCvoMn9x3/THXSh1SkDu+rdBQbVVHmKejf
	 ffpABC4oXRhURvKQP45uwMn2yNDMn8geTUIXdLH1Vymus5b4ME4E1676jW8vlmVcNc7lI
	 VNcRtNgVGOe8Nq6ksuzokpWrJbdAhh0DStaBYf6hTiREjInOtS/UpwZ4AnsJV5RsTWr0+
	 3JyWzsREOFa7oScTBmsyCxAzFHI2/6XunwGh9j47mllmIKj7A27/nCqygbvGDd399dA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q12Yrlc+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 816FA60A3823;
	Sun, 27 Dec 2026 03:56:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q12Yrlc+
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798343782;
	b=ilLfsQ5z3LRHrN0ivrkeQHegCZvj5TpAt2l+GUwUZzTbHhf+7tuf6LL8eFoQxLAWJNzz
	 rsmaQooX3IghdLgaTLUIoYab3DreGLnLtk5ttzPlySK14U+rJljWw5y49/F+kFRG5sUul
	 WjSy6Lj3Xad3OAWZk4xQX1Ie6y9Lcxn4TxdwWT4U5Y55mdHXpBuxdOaBFTqWx/qZceNiz
	 2Ed6vh68Nc8+2lql/1lFBElaJL94kDB7giT/PA2b0eyh6qG4dgQXvCpidGx3kEVK6TJc9
	 3Yt5OXd6cp1gQXi0pC5q8jQ9Yz3K+pbQZLTkmCY5RAo0sx5Gn9FMjOrMiMeuQdcBwNw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798343782;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=XomYmNRRpRmdJsLVE1BbCjt+foxQ4pRBkRqIX2BY0iM=;
	b=dCml9RZ9eBLLQbjJ/d200fR/iwsTtVONFtEpTp//5ICzPFSu4yRLMhJHOeuN85j3pGzo
	 cYisiFc5o0urXs3KlIJK7zW3UPiiMPcUMorBvoT/HZI0vAV1FrbgzaH2wZSFVhujDxK6U
	 HTKIAKa+a5vL6rk/w5POqek0KPqiCaHKCCSmvedZqfgzF+RDG40iHu0aJhd8qA6N3iKoC
	 KA/jXLBM+VTTt5uralLlunPCnoP5f3oebIFAKH6aB3KByQjTqwkcykNz/UJ+Xx0ckDAfe
	 3CXZe4al+5CytwJlpsfXwtIG+SszONVwJ9tkZ6GyRcmewS1kXtpnp5yOkRp9ltdCB8g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7B6781F0283A;
	Sun, 27 Dec 2026 03:56:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798343782;
	bh=XomYmNRRpRmdJsLVE1BbCjt+foxQ4pRBkRqIX2BY0iM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Q12Yrlc+g2llR4lWOnhM4J33s/s+f71GOr41dyF+ic0kyiT+qgNHfZNYXn8Pr+J/S
	 z2dwUp8oaLxwEBPalI187uLJqKPQtcKr5+WMo6U0rNLWT5JoAaEBmm8wM0IJ5abtll
	 IifdH2K1bulAebV/QNmZVruNxDVofdJp4Szg9T2GkjeKT/u0ZOrAfYCxswqIV1E6cw
	 gXN6o9bA9/H8azjfgsKpxN2CX4xfV4V2fzpH2w2AEU7+ZXbSE3LJEfuEa9a6XC5cgY
	 pWX0bFCBTgVb3jH6R5UrDGtQxNISzx9aw7q/ZNhAGTtY+d4e51DjvShNpohDE+wJUI
	 DcqUfOBU/+1wQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E3AD357F3B;
	Sun, 27 Dec 2026 03:56:02 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Sun, 27 Dec 2026 05:55:20 +0200
Subject: [PATCH RFC 16/48] pinctrl: qcom: spmi-gpio: Support devices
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
Message-Id: <20261227-b4-spmi-pmic-flat-v1-16-b3488aad9392@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2742;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=U428SVXOXRRGLmvglWyGOK96N+prI/QurzY3xosliGE=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrMIwrzxOp86QLgCmKcrleizfeV3/uQ3V84aGpI
 pdnWQfI2ZOJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazCMKwAKCRCLPIo+Aiko
 1fKWB/9e+5tbPYyIDKGyy5YHAEsB0bsR4ACoFoIkZB87rSGlH9W6uHjSro5VoDtiEC83mWGUxk+
 weuYXADTy6rJO2QArKRmDTmieXqynJpDKOmeaB9GhDoX3aQstT7X/1fwyAPwEdhFdFXwVv15IIh
 DkBSg6VeLqSiTs5hTD5Z1CLxNBt9HFuPVWEJRSHkR72jg2P6Cekp0h4O+O22vIf7jpRIpBVjoaJ
 3XhQKQwcCaMnHVOi1oWF59Nm/vBA9SWbPZLxpRyQAnjM9djGUYISjSASTEfKpzlj8peasY5mvut
 Lylw1jKObe7mxsddjCyNSJaThMPV2xKjF+A2+Yef+vszv//m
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
 drivers/pinctrl/qcom/pinctrl-spmi-gpio.c | 24 +++++++++++++++++++++---
 1 file changed, 21 insertions(+), 3 deletions(-)

diff --git a/drivers/pinctrl/qcom/pinctrl-spmi-gpio.c b/drivers/pinctrl/qcom/pinctrl-spmi-gpio.c
index 7c4266efaa27..0d845255ae67 100644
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
+	npins = (uintptr_t) platform_get_match_data(pdev);
 
 	state = devm_kzalloc_obj(dev, *state);
 	if (!state)
@@ -1321,7 +1323,24 @@ static const struct of_device_id pmic_gpio_of_match[] = {
 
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
+	{ .name = "pm8916-gpio", .driver_data = 4 },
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
@@ -1334,5 +1353,4 @@ module_platform_driver(pmic_gpio_driver);
 
 MODULE_AUTHOR("Ivan T. Ivanov <iivanov@mm-sol.com>");
 MODULE_DESCRIPTION("Qualcomm SPMI PMIC GPIO pin control driver");
-MODULE_ALIAS("platform:qcom-spmi-gpio");
 MODULE_LICENSE("GPL v2");

-- 
2.47.3


