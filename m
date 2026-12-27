Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798343781;
	b=b1naZNOAUHpyEwaJ/1NKB7KwgEU9Xkx4U/Yseh+tPjBHoI/6uA59cLMimYcxzpu8H41Q
	 e4I1Zv6lmac5/b1QY0gO9FTyVA6qTtLUgPwdS5FkW+M+e+Wyc/fPt/5v+TWthNm+TkJDe
	 WZttg3Jx/o4hJpmr2KMNIIQUE57AcAQuEF06l9wn4f8k3Idzc/Rkq9N98/yQNxCA8Prgf
	 aE6ID8jfg2+MGb+vvdLTQePczIvHoJ5br0xpAt16Zvi9Cp9QM55yi/pvydCvjYDT905uG
	 I9XjK6OtYq5lAITqqXOBm/YiwOT59D9naypI/xZbZm6HzCbDZqnwf8O/FfOtyfvGHLg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798343781;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=fW+LDE07sTP0zBYh5QPpgGOFHA5B5HqXq+Vsk6J02Vo=;
	b=z+af2n3MUVFdiPV519YL+T3IkoPompSiW2kBHesmx9ZNK018pk/FVGTFl6qT8DdYZdSB
	 DDrrSyv1FGGheuUrtRcKwXqoVNfMMA9wNC5Pzxl+G4cYBxNhP9kZcXSOQpuGcXAC+ib7p
	 jF9TzgV6UzqeAsykR0rfBORqY0+R41qhUjOdxhuAbaswueswB5XPADtMpgURORYO6NpRu
	 4Tf7/3tnwve9Rxb+QqyPBJZuC4xCLhU7FIN/0ySquAq1PxFX41jlKW3+NpSxwhZEJNS3q
	 tcGrm6lgPGKgmK74XWsilSQ9KaOeyJYCMZh34U4IUpTqgJMvm0ZKTERlib6uuItCN+g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NJ2B7zqm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FD29606C1BA;
	Sun, 27 Dec 2026 03:56:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NJ2B7zqm
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798343780;
	b=acyeHjMQbxEQfilvVG1EdRIz6+h/bnjBrTKR+F+QzCF53sx/x9lzAnIptBIYfxWeComb
	 w6oGEYAE91uZWKI0k3gdC4OSeQKBn/WydMztFABsogZ7NPvlxm/pneeAyMk16O3xqjnfl
	 iBx5Ks12Z2le5qWKvCHOqyHAMUd9TrN8OUmT9Lgrfntee5iCYplb9jXFSC2JhYWSKZnBY
	 YLqPbF4XlyJKvYPFn1uNb4H0uvJWL7RYcmmlWd5oowu2eGki8MW3kzvlIZzzmLrBcdZji
	 +IVRonE1vJw8o/q/WUhZsz41BJENypbl4w4J6/9cbtN+aX12ezKT5e7Y5sO7an6UX7w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798343780;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=fW+LDE07sTP0zBYh5QPpgGOFHA5B5HqXq+Vsk6J02Vo=;
	b=TR3aCT06u9paZji/EE/MKGZZDqMK4PYqSccWZGfXtSMuLB8IB+ovnTYPxTCLE73DpVIE
	 7sEgmkik19eFIBEyK6ETsP1wURvtwDAP/8LIgVIKNl+vrw1r8PuKVCcxPUfobuxtaus07
	 ZWHMeSBvO309dU8RnAu3VgzmFeWJxKEw2LCln5I5V09hkrIyMHoyd09+fLugjJ213s8ah
	 3kEyHIWkVXxUtGDSX4752NwX6FzzMue7pmZH01N8e/mk6cY+zyxK8e+tsatXWO0IQGdV7
	 gjnb1sZyUZaqUVrUh2HYuaq5HlKPEcMMXE+yhL2JD/eqkb+y1n26vJmoLLd26+W0FXg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DB8D01F000DC;
	Sun, 27 Dec 2026 03:56:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798343780;
	bh=fW+LDE07sTP0zBYh5QPpgGOFHA5B5HqXq+Vsk6J02Vo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=NJ2B7zqmzo3FYfT0r5GImEas8kkQVE97uJb8G56JXzut9JAtj3IJTY4UVinyYOUmq
	 dejAaAnuOskzTt/pInHzCd1kcdap70+QDHtzQsnBEF2nRAztPPUPgvLpe2Be7O7R21
	 Gnlj8c3++LFz1IBLW7ehgedPS4e5w+ufSKAWrt7n9x1zxuwkUpFvKd8I26eMobA9KR
	 3WQtmInpscqOiOnr50Rg1b1ByHgeCoNBbA0jBrTbNVv6gbuKZHIwUF+z6HrRi+cHS5
	 IgdtmkEV9pMM78GZBQfhjiH+yy0hrGewBE5BdpaFH5s5WuiVkaN1dfVnyTPVqonJ6k
	 Xc0Q8HvjNUVFw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D6F5657F56;
	Sun, 27 Dec 2026 03:56:04 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Sun, 27 Dec 2026 05:55:27 +0200
Subject: [PATCH RFC 23/48] watchdog: pm8916_wdt: Support devices created by
 the PMIC driver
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
Message-Id: <20261227-b4-spmi-pmic-flat-v1-23-b3488aad9392@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2556;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=zCBp2za0/z5c1JO5QC87RHMrRQdQyOTtpTrx+j2hAyk=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7ZBj9GzMMlXJT0sbAJi/qW9jb9YJ+pZdKWmpTEJ6t08/
 lOdhbGT0ZiFgZGLQVZMkcWnoGVqzKbksA87ptbDDGJlApnCwMUpABNJ+8n+m8WJTf9r/vXb6TzJ
 ogcb8zTXvJ0lH7fr5ERz1dqrSTuFDOQCYh+Z/P6wwej3i+XztZlVU+NFLj1oZWestzD2FAwJTn0
 zq6eWO4xNPf/RkcCTarGeX0Ttk9QSH/1Ptyspnch6q19ocsmeiqT7awxDNjVe2n3kt71dxIQli4
 out95kW3h+fcEamald4jb/BBf/tDld/1E33XFe8R+f7VLuLl7hPoEM/2sPtgqp314b0BIraqw9K
 yRv3qridXuUhYQ1XJ08/f/PYt/76jnLtau/WVewN2ZsNxYyqnaY+XL5odREd9UPl/nD5E4IuJ65
 4GrjoJSaLeYfv3SV/utZx1V1/pmIJ4mXrXnu/C+f+TUA
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reply-To: dmitry.baryshkov@oss.qualcomm.com
Content-Transfer-Encoding: 7bit

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

The driver expects its device to be a child of the PON one and gets the
register base from the device node of the latter. This prevents it from
being used if the watchdog is instantiated by the PMIC driver, as it is
then a direct child of the PMIC and there is no PON device node.

Use the resources of the device if there are any and add a platform
device ID table, so that the driver can be matched and loaded for such
devices.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/watchdog/pm8916_wdt.c | 21 +++++++++++++++++++--
 1 file changed, 19 insertions(+), 2 deletions(-)

diff --git a/drivers/watchdog/pm8916_wdt.c b/drivers/watchdog/pm8916_wdt.c
index 16778c67d429..cf13440df0ca 100644
--- a/drivers/watchdog/pm8916_wdt.c
+++ b/drivers/watchdog/pm8916_wdt.c
@@ -9,6 +9,8 @@
 #include <linux/regmap.h>
 #include <linux/watchdog.h>
 
+#include <soc/qcom/qcom-spmi-pmic.h>
+
 #define PON_POFF_REASON1		0x0c
 #define PON_POFF_REASON1_PMIC_WD	BIT(2)
 #define PON_POFF_REASON2		0x0d
@@ -157,14 +159,22 @@ static int pm8916_wdt_probe(struct platform_device *pdev)
 	 * of the pm8916 mfd device. We want access to the pm8916 registers.
 	 * Retrieve regmap from pm8916 (parent->parent) and base address
 	 * from pm8916-pon (pon).
+	 * If the device is created by the pm8916 mfd driver, it is a direct
+	 * child of the latter and has the base address in its resources.
 	 */
-	wdt->regmap = dev_get_regmap(parent->parent, NULL);
+	if (platform_get_resource(pdev, IORESOURCE_REG, 0)) {
+		wdt->regmap = dev_get_regmap(parent, NULL);
+		err = qcom_pmic_get_base(pdev, 0, &wdt->baseaddr);
+	} else {
+		wdt->regmap = dev_get_regmap(parent->parent, NULL);
+		err = device_property_read_u32(parent, "reg", &wdt->baseaddr);
+	}
+
 	if (!wdt->regmap) {
 		dev_err(dev, "failed to locate regmap\n");
 		return -ENODEV;
 	}
 
-	err = device_property_read_u32(parent, "reg", &wdt->baseaddr);
 	if (err) {
 		dev_err(dev, "failed to get pm8916-pon address\n");
 		return err;
@@ -262,7 +272,14 @@ static const struct of_device_id pm8916_wdt_id_table[] = {
 };
 MODULE_DEVICE_TABLE(of, pm8916_wdt_id_table);
 
+static const struct platform_device_id pm8916_wdt_platform_id_table[] = {
+	{ .name = "pm8916-wdt" },
+	{ }
+};
+MODULE_DEVICE_TABLE(platform, pm8916_wdt_platform_id_table);
+
 static struct platform_driver pm8916_wdt_driver = {
+	.id_table = pm8916_wdt_platform_id_table,
 	.probe = pm8916_wdt_probe,
 	.driver = {
 		.name = "pm8916-wdt",

-- 
2.47.3


