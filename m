Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798343783;
	b=lAKqAlCbp0P439ZjnGqg7PPZvNkTKflI1Ej+72GFo3P9a8kHFwKaG1cNebNzjVQTFewP
	 fCy0IEwWcZGHnJLCSWwBPjjXh/Qs0u7iqcPeaLZ+aDL8VZPpA6wDE5l6Ns7MfmnBKKSNy
	 KfXIl5natPgHQBkhSXJ5x7YqbTO9cpC2NIW3NfTFyotsBCS/umbvqgULEHrWLeJoFkcCT
	 G5AQasbQ23z3XLvBQZWC1KXD1NevheporpxV1BWBnm/1wPPMowcgtCB3KoxpdFA9x2TJc
	 V4WhXI5c3AspFEg1ix/4eZzqtYpXZt55RVBIGzD9EziAkzwZSDCe1+uF5yRvOHriBgw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798343783;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=VBsMpWo96Im9K0z6v4Ei+1fQ2l/fNEQuKlUtPnPTYJs=;
	b=CYViLnvjgmle2Ec40Ea0c8YGCouV/XfKJ8Z6t4kaFaf/nq0F8orKyFEZGrlvMvzrA+X+
	 ijGmK63zpRWOIt1IR39CAXAwuO9Y3MVbIX2a4MYUAIGoS4Y7RBviIP4TTdoFfh8ExSUzn
	 qMLDVi02GNITQbb8LlRI9kEphnHXxqjtQj1MXBC4qzgjQXl0ivw4vHmnj0cGoExo2i2EX
	 VRZ0K/Y1WcxNXcDV3rrNkasGTAOFu6gDgrDlau/OwhKshZBgNVP78qL+YzukGnZ9y3r9C
	 a/KtYH55WdrJGFIf4X7b1sly1MvRX3VSPUnd9ckDm4b6qFUAvJESRkYd21s03dr68gg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VnWmbceM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9393606A33E;
	Sun, 27 Dec 2026 03:56:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VnWmbceM
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798343783;
	b=QWN/pH0vTo0Nwq/DIP2FVF14eUQL0GASRY6TF8lIrymWHTzfTJim8/56aGwhmGjmMHAn
	 vMa3jY4mQh7bQ+RvrCeqQlPFD214F3g6fXn0DnVzrB/Kz9O0IuMVJnZQR9bIGUOZ4f7ed
	 BRwXGHjmyQHI6PH/hjVUO6olNTM4iu7Jv1AVrgr9sI4VCBMl8QrDiUKNaNmoGmRZ+KMd/
	 4PiWUK9rifISRUEPVhxvFV7nAHoFx3IHawitf6pTULuE15pVDGC4Bgfvzbs7WsErJDaM/
	 F1BoH6SfgdBo7td0yPRAgOoCccoAt/guVpw4BiBXGAp5mU4UjGcJGkwByMqiQg7C8SA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798343783;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=VBsMpWo96Im9K0z6v4Ei+1fQ2l/fNEQuKlUtPnPTYJs=;
	b=3OoWpMQP9EiD/+Ao8voPtfSG1KvVIarbuVA43DODZhWAQVYV15gPYXJhHSOCw8nkTber
	 L5AmdpXR8Asjc6msKwbC7fvxLJCJA6GDvXp/T1LQPLjJpQoFovhAiBcMVpFidOZYjLZ8L
	 ArwLJJxM1ZH/eo22gxp1kvhBMT2UxY2nQEV/5C6BVU5Ja7ERfIOds6KyUjL45/eFbtuEM
	 Lt8Va2vBmXO75iShi4QM2HZssEGVGeJofejWfSiz6BmJcJ2kzGnTo7pYwzVc0jaQw6XbB
	 UDOp8VB+KqGspo+08kr3PMwsF1H4/IWn7c7znKkhw4GMuuiXoBHLETkG+aYLevCOkww==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A68991F008B4;
	Sun, 27 Dec 2026 03:56:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798343783;
	bh=VBsMpWo96Im9K0z6v4Ei+1fQ2l/fNEQuKlUtPnPTYJs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=VnWmbceMwDw9bZ/Lwaqsx6O7gQwVkC4fWqx4bXpSIW+ku7/7fYOO60HrhGzYT/mti
	 hcPeufDekiLkaP/+bId0M6vqKI44qZnGeDoacw/B1sqR661vF7yagGCuNtKq4SEN5e
	 00I8s4z3gl4lJD/zXO210sc8tGna3kJp8k37/30BV1jbYdo21e6frsT69b34/M0GA8
	 fGR9yjyQpTkeEj8oKK1+eF7mevMw8QplEMrvsErBAwekIOkQFazrsHOS0h+N5vidun
	 kL8paFfKJkhk4f01yu7++/iC5gfsYVmMyO3yyjuUK+TPe+r4H6xOnVaHCgUjFKTqpr
	 JbumY9xqEQH4Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0A95157F4B;
	Sun, 27 Dec 2026 03:56:04 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Sun, 27 Dec 2026 05:55:24 +0200
Subject: [PATCH RFC 20/48] rtc: pm8xxx: Support devices created by the PMIC
 driver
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
Message-Id: <20261227-b4-spmi-pmic-flat-v1-20-b3488aad9392@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2178;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=78uzlh4LgtATs2gkWueZOZmknx/V6ELoSRxvF8WDiCs=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrMIwviV96dqED+IrtzRjZlHTf2a+po9fRllIC6
 pvesXIqRGiJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazCMLwAKCRCLPIo+Aiko
 1dTRB/9rVJEC9FxiaNHK24fIoIccc+8J8TCvg9e6ox79IBGIjVr+rBSul6pnXymQ7oE0g5d6gGt
 wyWG+7T2IHIelrdArcgiut5Al5wzr+TUKge+LjUR1jSvLoexSOR6t5VOOmfOqLi4DBpx7A7Wad7
 +9TdIPTWEIMKNaVzPTgtLa3Hbj9UbYVxVA/vOK5bnDkFO4EY9ixUiyEKmdT1tzJ3CnKjqRT9PPT
 hN4qTMyMrtBXZ4RXtLqkj07mcBmJd3Y59+qacr86AiJFC5fCgOTqZZLgzLxf9CDK0FAPqVMg9H8
 7XDqqeWFKjHAxXgWbxUOeUPYcYeD7YBaREjtGkmAwSmdFzOB
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reply-To: dmitry.baryshkov@oss.qualcomm.com
Content-Transfer-Encoding: 7bit

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

The driver depends on the device node of the function for the match
data. This prevents it from being used if the function is instantiated
by the PMIC driver, as such a function has no reg or compatible
properties.

Use platform_get_match_data(), which supports both cases, and add a
platform device ID table, so that the driver can be matched and loaded
for such devices.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/rtc/rtc-pm8xxx.c | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/drivers/rtc/rtc-pm8xxx.c b/drivers/rtc/rtc-pm8xxx.c
index 40b6b62116dc..38b0e19993d8 100644
--- a/drivers/rtc/rtc-pm8xxx.c
+++ b/drivers/rtc/rtc-pm8xxx.c
@@ -561,6 +561,13 @@ static const struct of_device_id pm8xxx_id_table[] = {
 };
 MODULE_DEVICE_TABLE(of, pm8xxx_id_table);
 
+static const struct platform_device_id pm8xxx_platform_id_table[] = {
+	{ .name = "pm8941-rtc", .driver_data = (kernel_ulong_t)&pm8941_regs },
+	{ .name = "pmk8350-rtc", .driver_data = (kernel_ulong_t)&pmk8350_regs },
+	{ }
+};
+MODULE_DEVICE_TABLE(platform, pm8xxx_platform_id_table);
+
 static int pm8xxx_rtc_probe_offset(struct pm8xxx_rtc *rtc_dd)
 {
 	int rc;
@@ -594,19 +601,19 @@ static int pm8xxx_rtc_probe_offset(struct pm8xxx_rtc *rtc_dd)
 
 static int pm8xxx_rtc_probe(struct platform_device *pdev)
 {
-	const struct of_device_id *match;
+	const struct pm8xxx_rtc_regs *regs;
 	struct pm8xxx_rtc *rtc_dd;
 	int rc;
 
-	match = of_match_node(pm8xxx_id_table, pdev->dev.of_node);
-	if (!match)
+	regs = platform_get_match_data(pdev);
+	if (!regs)
 		return -ENXIO;
 
 	rtc_dd = devm_kzalloc_obj(&pdev->dev, *rtc_dd);
 	if (rtc_dd == NULL)
 		return -ENOMEM;
 
-	rtc_dd->regs = match->data;
+	rtc_dd->regs = regs;
 	rtc_dd->dev = &pdev->dev;
 
 	rtc_dd->regmap = dev_get_regmap(pdev->dev.parent, NULL);
@@ -673,6 +680,7 @@ static void pm8xxx_shutdown(struct platform_device *pdev)
 }
 
 static struct platform_driver pm8xxx_rtc_driver = {
+	.id_table = pm8xxx_platform_id_table,
 	.probe		= pm8xxx_rtc_probe,
 	.shutdown	= pm8xxx_shutdown,
 	.driver	= {

-- 
2.47.3


