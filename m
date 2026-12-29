Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798561181;
	b=g2a6p5wqdnT2UG9vdC9ECptmSGaX7f7Mwb7GDs85DVBQ7Uq6QnKYlu4cYqhKQZL8cF4e
	 xfssex0cRt8wpYjUM1wllcIaRAMmDfafLZPdMintxDjFV1qyxtAIlCdu8B3dXimV9GXtq
	 ry58NoA0kysAB5TmKrx89FFXUTJmb2DWCXdylCEmq99tXbGHs/7u30B4w6xObfwhr7qAx
	 S9w1rch13Q3Z3rBpP75rz3hrZuL45WHEKQ/XvheWEMVUPfoC836trL9yRY9rb3FM6MqxW
	 VT6QhkHjZFCzAOm00I925p11kEB0vNpZXVWecr3/18KGGfJqznPBT0enROWRKDEjTTA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798561181;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=d1yAnLxIjoxeqdqCDyn5e3DNC+ZJIlz16SzGc4gn1EU=;
	b=W1lLdLaJ9Yrt+7FS/hELIfN5DOLq2QVFzMZpkSKcR2TxPzZyW91pVwmBEudvCJwHhr4+
	 eCDk7F9KBA4qTE3QFcx7myeyW3BZwZ+d5c92J4tbNld9MMKs1+bO1ze+Ms9EXH4Ie6UHV
	 NnLZVmiYqINC/1BNlzPIKuSCKCTRJJc3muOq4jGgb2kDLwOsYNsiMG/16GgxkdZv7+LSo
	 KvE4rdyUe1Dypdi/3phopfABkGsOdrb9BlB1ogIOWRlvLWeOuT19l2/SqGjVITDuX+j+L
	 WBPJfuxAC2Q+IMAp+LcZjCi8E2rUcqRYTazMymGineOwS6IXj1P+w48Fde2QN5eu14w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DXSLUsmg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 768AE606EEED;
	Tue, 29 Dec 2026 16:19:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DXSLUsmg
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798561181;
	b=QGVHxvrzeZfM4QnRm1rBIedZYsNDLCGdOY7RNdo3k2qym+g8gfqOnAHvwyPmhvzrfGaq
	 RrmII1/i2GLM1JPj1nsknGqhJ9p8uHk6gjD5OARkBVCAEyn7CmYEUGAYFgXXv2e+XIb/G
	 O+7trPrRxD/W8mVQBp3bqjifuhSrJWaS1l2AgM8vf5MRWTT7XtmKY1Y970VPwV2H/Yb6e
	 EjjdqLuVU66ppEu7XN6E+DBCHHe0QK+NZAY25o40IHqhu2uy4Y3/22eSnddJmZ24zUQbt
	 dDJhIqIm4m0QsrGYzAl7Vy31Hkxopa9j1/35icdBzqbMBOCh/SejEPvMjzudecp9shw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798561181;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=d1yAnLxIjoxeqdqCDyn5e3DNC+ZJIlz16SzGc4gn1EU=;
	b=AwkXMD2qbn/Nx3PLZEgiiJ9IM+k70HkzC9BR5k9zh4O1Ra7d4zpWgr7rYeINDUBrJ3ON
	 X0eYmC2L8uM7cugQjsWgXHUEnlnsWp7QjOJTwWDAQnoZixbyMf9zyuIX5NzS8nXkmFqmB
	 qGCPSKZCK5b33HkMFDd5xKOpToXvBBCjyLNlZ1yfs8xhw9UqSGEpgcIHelS8i4ILfGfgU
	 r7n53XO2IFYeFCjSBvB/ZCNjK5w1HlqrV+zDbn9qhr53sbrzUblilEvs/GWwiyu/duehl
	 PlfDjoZ2Cblx5wzLhJgufekZpcb9bGlUnd/mOEodZ6bN2cz+W2saAotMSshD0WMr6mw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 659F01F01551;
	Tue, 29 Dec 2026 16:19:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798561181;
	bh=d1yAnLxIjoxeqdqCDyn5e3DNC+ZJIlz16SzGc4gn1EU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=DXSLUsmg7/4D+Aklm2aT9qabNiO2skoqgTC9O2e0ldhIGnHZWdzl1Mb0cdl2w/hDn
	 t8mVZDRL04ujAMzn2e/2H8hDDQX51yjCM19NbWr82x5BqUSz5xqySrCpPsBUT1MN/1
	 cP2xw/xAolNpAmE+oGP9lzqq19/TJbk5cpgx6pWBDFBAixP7kqCnYke040MtZ54oU+
	 yNOqeFFvkRbPzF1LbZd+ju+0MPsRxdtfdUfv5fRpumgw8MApfvfsK2Dxd4pkZFXuQ4
	 4E7+RvTMPvaSOP1FtlEIOqoTA3w9gq1EYVgY+IAiWYgeLza97PMLXWuN9FPyFBnFrD
	 RyJXFmZlqrMnw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6D19F587C1;
	Tue, 29 Dec 2026 16:19:20 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Tue, 29 Dec 2026 18:17:25 +0200
Subject: [PATCH RFC v2 29/55] Input: pm8941-pwrkey - support devices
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
Message-Id: <20261229-b4-spmi-pmic-flat-v2-29-93df25316059@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3579;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=BMQg94Rj/5zqi/SOii9U7qqRhOYZg07+NuPMW5cTlaA=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrM91I5PcAZy/DR687+5wKYd8ku37Giyo503hz8
 e+6fDBfOiKJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazPdSAAKCRCLPIo+Aiko
 1VGHCACiG0Rl+gVOA/qU5+80ikzyhnbWH/G0hvXt4eux7mN7RG+wJbqpaAgCSBhrHXapivz6wkV
 Uj2jhotjO107cIVoO/pfI61UJrA72uJb7B+yGME6hvrh9DFynm3sWMZs2ns30yn8Ve0OVLRiyFk
 fLqYqJi8nZKovT1Yia07COenTmEy30FFQ4cvjpI0b5bptR/1XAh4FnCefcCdTMVPyOuaIAA7ySS
 J5j1j8BCg1ZCHXILfs1Cwzs2P5xXxJ4Xyh8gBEWAxdtwfmq3OmBRrqyoGWlwuIKJg7RwH6Ezdqx
 cqx+KhCnyYfgchfbarWOHRCanq+ZTopdpHUO0af/K4/1tL9f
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

Get the base addresses from the platform device resources if there are
any, use the helper which gets the match data in both cases and add a
platform device ID table, so that the driver can be matched and loaded
for such devices.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/input/misc/pm8941-pwrkey.c | 47 ++++++++++++++++++++++++++++----------
 1 file changed, 35 insertions(+), 12 deletions(-)

diff --git a/drivers/input/misc/pm8941-pwrkey.c b/drivers/input/misc/pm8941-pwrkey.c
index 034db0ccc9b3..cb9ed63b19d0 100644
--- a/drivers/input/misc/pm8941-pwrkey.c
+++ b/drivers/input/misc/pm8941-pwrkey.c
@@ -252,6 +252,7 @@ static int pm8941_pwrkey_probe(struct platform_device *pdev)
 	bool pull_up, wakeup;
 	struct device *parent;
 	struct device_node *regmap_node;
+	struct resource *res;
 	const __be32 *addr;
 	u32 req_delay, mask, delay_shift;
 	int error;
@@ -271,7 +272,7 @@ static int pm8941_pwrkey_probe(struct platform_device *pdev)
 		return -ENOMEM;
 
 	pwrkey->dev = &pdev->dev;
-	pwrkey->data = of_device_get_match_data(&pdev->dev);
+	pwrkey->data = platform_get_match_data(pdev);
 
 	parent = pdev->dev.parent;
 	regmap_node = pdev->dev.of_node;
@@ -290,18 +291,30 @@ static int pm8941_pwrkey_probe(struct platform_device *pdev)
 		}
 	}
 
-	addr = of_get_address(regmap_node, 0, NULL, NULL);
-	if (!addr) {
-		dev_err(&pdev->dev, "reg property missing\n");
-		return -EINVAL;
-	}
-	pwrkey->baseaddr = be32_to_cpup(addr);
+	res = platform_get_resource(pdev, IORESOURCE_REG, 0);
+	if (res) {
+		pwrkey->baseaddr = res->start;
+
+		if (pwrkey->data->has_pon_pbs) {
+			/* PON_PBS base address is optional */
+			res = platform_get_resource(pdev, IORESOURCE_REG, 1);
+			if (res)
+				pwrkey->pon_pbs_baseaddr = res->start;
+		}
+	} else {
+		addr = of_get_address(regmap_node, 0, NULL, NULL);
+		if (!addr) {
+			dev_err(&pdev->dev, "reg property missing\n");
+			return -EINVAL;
+		}
+		pwrkey->baseaddr = be32_to_cpup(addr);
 
-	if (pwrkey->data->has_pon_pbs) {
-		/* PON_PBS base address is optional */
-		addr = of_get_address(regmap_node, 1, NULL, NULL);
-		if (addr)
-			pwrkey->pon_pbs_baseaddr = be32_to_cpup(addr);
+		if (pwrkey->data->has_pon_pbs) {
+			/* PON_PBS base address is optional */
+			addr = of_get_address(regmap_node, 1, NULL, NULL);
+			if (addr)
+				pwrkey->pon_pbs_baseaddr = be32_to_cpup(addr);
+		}
 	}
 
 	pwrkey->irq = platform_get_irq(pdev, 0);
@@ -474,7 +487,17 @@ static const struct of_device_id pm8941_pwr_key_id_table[] = {
 };
 MODULE_DEVICE_TABLE(of, pm8941_pwr_key_id_table);
 
+static const struct platform_device_id pm8941_pwrkey_platform_id_table[] = {
+	{ .name = "pm8941-pwrkey", .driver_data = (kernel_ulong_t)&pwrkey_data },
+	{ .name = "pm8941-resin", .driver_data = (kernel_ulong_t)&resin_data },
+	{ .name = "pmk8350-pwrkey", .driver_data = (kernel_ulong_t)&pon_gen3_pwrkey_data },
+	{ .name = "pmk8350-resin", .driver_data = (kernel_ulong_t)&pon_gen3_resin_data },
+	{ }
+};
+MODULE_DEVICE_TABLE(platform, pm8941_pwrkey_platform_id_table);
+
 static struct platform_driver pm8941_pwrkey_driver = {
+	.id_table = pm8941_pwrkey_platform_id_table,
 	.probe = pm8941_pwrkey_probe,
 	.remove = pm8941_pwrkey_remove,
 	.driver = {

-- 
2.47.3


