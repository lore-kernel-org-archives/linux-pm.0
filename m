Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798561181;
	b=T/TTWoNErO7USAtg+jfDVOBlCKP1PtEu40LalLttw5g63USSusdXMxQt8yjp3JvREPgg
	 +BWJazjTxmc45U10nWNmapFY+UFBQ3IS3RBI2Y+pgJiyAEC4zyz9LROAREH26teJ5ihvv
	 a2vRzqgY31jknC9D9pL4IsAmddWFVu8dcwdwj82QjNdAzFTNml4+KEMFh1fmHvNe2Mzad
	 3WNBcSyZZUo5bjALBCeL+pgT+BxU5dHS6V+Ud1UuIPk8kE26QYwH2Ve6lyb8ERuy11wCe
	 kk6s/kmC6ZkounFVLRn7e06koamRetEEvX1lK1MqPUvoAgn8bDaMuJ55zlqhouRJSFw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798561181;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=VBsMpWo96Im9K0z6v4Ei+1fQ2l/fNEQuKlUtPnPTYJs=;
	b=WwRkcDCCcliTmAlwRVSreMquu3ZMu9n9jHqwj6o3IffO192vtlhoQ8U95+EXZpnCziRI
	 E6DgO62SWa7ft0WEP7pq0HcCuxuNx1q7TTLK2wjcBRDeRYBzENZDWqOSr0YP2dD9gcdfS
	 KUzmc157XRPig5hBU60SeftsWUitLu8KVsGN+KL2hgcF7RJv2WyX2gQMKF+y4wbnja8If
	 7XjCmuMALF2Qoi8FN8Rzsols1vLweQ0b/7kq9kKArOKPJHcs10PXvbPa0y3WcJJ6bggTY
	 7u8FYt2cyrtjp5OFNfE1Y1d79tr+XFNzP7foZUx5UyJSxH0O8F++LUr2vfrNpauUHrw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BGgzrC9e;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 626C6606EEEB;
	Tue, 29 Dec 2026 16:19:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BGgzrC9e
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798561181;
	b=XyP09lqQfEBlaXbkitlSslgJKF/H5V/hlWuDKNEmoXcAZOQuhiEAJVYCgZppfQk7loN2
	 Ui12GSHAKLhFum/tnI+5sh83dDKAaqqq362QcNmCkV1T4M7MnHS/dTm3syaD3le15y+O0
	 JXO+87h+N5jY8JhEwl/278wVqiSCAfT4qy/nx+sjei/m7WynaYAjqX9TlguCz3X+0wund
	 rC8isUhiJU9+EfNBgAgqjtwcChGh8RTZB1K8zzycxPwQXfeWRjzkKvihS9pH/QNtSHZmd
	 P4mig8g7e4/YvLbVFw/ATYrZ7D0ORTB8lw3Knwo+IzNNTQR7Rz+tXmCSalR0OceXrxg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798561181;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=VBsMpWo96Im9K0z6v4Ei+1fQ2l/fNEQuKlUtPnPTYJs=;
	b=u45XgGGqbMoylFoyxK+S9dOR6wuZxXoc/MB1MIRCSbIoaDO5mUHPKHk0xFmrOJrBgaZf
	 0qjSuMvD9yYFpYOZ+Lle8vXkyXDDCJO2zB7ufaL0AgrdmpGJIgWeGQIX7/SYLy8OI/CFc
	 H6dDeKbFDa6E8xji2uQEfUq1Fsgbp987kgpc05fK+50tppX2JzY4s+9oBWHWAYQOMXrX5
	 8DKbzEcbaHDdeHTmvyJAjQVzp6Bay9DYqum1N8wFrYXXy6dtpmeugzOY+OhMdhrJlDVFD
	 x4yz5FefurzUKOObvKZ0g45lnMCsriGKAfi3efY5ApT54VZonC9/DK9NScmg2TfBSCA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D4E8A1F000DA;
	Tue, 29 Dec 2026 16:19:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798561181;
	bh=VBsMpWo96Im9K0z6v4Ei+1fQ2l/fNEQuKlUtPnPTYJs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=BGgzrC9eqJjwBoWHmUkHFVz0Lslh2tneajQcZ1mqO3dFCafTXVyNLSj14Sf9Ny3qd
	 4vFC7l45darf5ojosEUq6JugGMzbHC7A5REFwcQ59jYuwV+8rlx1dJKOy4eFBVwDVe
	 T3P39aClHEmkxnIcYKc+nOHDRGJNdcYpYy0uFE+VtIAXukmAjzbDjbwL/VJbRf7EyI
	 pb145XOVeBo0y8jgcjes5qe1GexXFIvVmqoKosiiFWCAoM5Zc2Vb1uZCuvdkZwL7aR
	 J+lMZku6NxwkcIshtgUPVzEjKxaQbp1c5s/XwfwZksBDlBHcalo9hZO1Bi7PL02pCQ
	 Cn0mB2KnJHx5g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DB9E9587B9;
	Tue, 29 Dec 2026 16:19:19 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Tue, 29 Dec 2026 18:17:23 +0200
Subject: [PATCH RFC v2 27/55] rtc: pm8xxx: Support devices created by the
 PMIC driver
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
Message-Id: <20261229-b4-spmi-pmic-flat-v2-27-93df25316059@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2178;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=78uzlh4LgtATs2gkWueZOZmknx/V6ELoSRxvF8WDiCs=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrM91FKufSwrfztN3HwGaU3gSDsiZqMjstkiTC4
 RUtj4ZD25qJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazPdRQAKCRCLPIo+Aiko
 1awMB/9MV1W8wv/RA/k5v1h2fXJzhcE2Kxu5i6Q4qwWuojcC/EeLLwkMn9V378QIVNfJKHwVFu1
 Xr72vO6AILxbVROTO9NwRh4h3x6EujAxWKj2v4eOQRSX+CSZeAk2Rld5GCwUZjg7fw3cjrPSRbt
 TuJc8m3BSF+wL19mtJYcHmnzdIFya8+XdppO+XiI3zVAXoETejPAD78p1gvVG2IoVB3a7mcz8cN
 Z3hX4F8DGtcYHyeFJk8dF4Mth204KIR2avFyyxEeYAGZsTp56k3sW3pzNG6BqJDed2n413idsI1
 vCvhJqa2EEjQ2I3kg9iA/dAyH3EfkUQrQOMTNqThDz3R52Hr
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


