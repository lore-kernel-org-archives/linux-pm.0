Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798561197;
	b=ltMJpAxiPUMXwcM3op7v2VW3BAATzP7W7t3nzV9duIPaQHPr7yYWh+l/o+l7RkW85afR
	 rRx3e1ar84UgLDi8PJiI5Cr1iFscQXdttUynCOcSnp/AmvlyVAIYuSKREbvWT53q3G0fs
	 YC5/73RUaoouTJB/eF2X5xWyZTsCzgc+h7PbtWnbFZ7190k32QRvB2VhJcy61vMl2i1rs
	 xPn7V/g6ccZ+K1C3eR9KW2SndIpvb02Sn1aArXZzEdiHTyiA7RUKfATM19FCE2Qhbs/ps
	 WdYN8yZN30lZmSgxWzE9GYXi3TS32T2041X8pvsVkub3vBP63pjkNmMjGUDFgSCl9Gg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798561197;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=GbJ+Ke0CO7aZh4TdKPJdF6rknuBmRGQiEFTjX+hlc/U=;
	b=IRcx6ZXZ3dWN8Iir/ZPW2xp1T010v3lrcQdbkFJC7w3oF80nD3LsCpJnQn3i8EdTA93U
	 y7sx7T4n4E1kaIxSJI3cxU+RFezV/ZNDw1GIr9Z+yKhQJh+B2JpAx+qdTc6pK4gorkQE7
	 HTD0/BpSsWGxxJeaOiH6QMLULvrmhP3YYMD91AbA22Kt2d9Vjalp7/AqTpRAegCCFXPmT
	 hntn2jxJ/kBFhtaq1mNKxMXYd1MFkuO9K0BuuJe1Ck9AXBjUZj0VFtVP+MWAruiHDB8iJ
	 1xl9sMvxwpIp+6NgUFBD2XKIuE9Qeut8Br8FgbRizD3ZGQUWggMudPhkcymd58jdwCQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EXVlQOwz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80B33606B208;
	Tue, 29 Dec 2026 16:19:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EXVlQOwz
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798561197;
	b=gzz16Hnl1p68wRREg23xh4HiPkR2hxJnvpUqOSDtvp3SkhIVAMq0PCnLAW37M85H373U
	 SJMqfayIqXVn78YVDZ/CAcapxkyfhvZG+aiTZPYiMjP2YXr1eRk7H4xNzEBrbjaig6E48
	 nQl7FZBaAJYBiZ7TECSRvLAAqtn2QkcFHl6Vjdg3zq0KUr2tvyp31mk7L/MASHdpKwzLe
	 +hdvk1p0XpdvjzbDn0gmIGcvbafjf16xmWgy60nGFjUud87y09JRj4ZQMS+lxOTWxTDqi
	 /UuNhCLmXvuxcLML0ENJUB8poNq92zp2FEHY6jyE644RfwmSFLY16k3ifHd5f8pbW1g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798561197;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=GbJ+Ke0CO7aZh4TdKPJdF6rknuBmRGQiEFTjX+hlc/U=;
	b=gthQg1Z2HDDbuN9mGrHx5lPyWtKxH0BvdgEkSW3EmvKuFNjdtNLXpkOgbw0Y+nfq76AW
	 iQNTzvOThIKz7w0TjVnnEC2ezD/XPn62a9LOepCHlZ/Wti46hgA0/gBJ3xhD4W1mTBdc+
	 bnhtxglbQ3QSXNBP2khaZVGOJWagO9RvkNu++QE9OEUQUvyOhLqRzN1kb4K/8Q7eAUFP1
	 5Mz1L7GGAuQ4m9O2nI+QftnGppS82zJ7WIy07sLZ0IW2r+r6d1teEgcycYs0M0804ErCr
	 QAg7LrzVMxmEgqB8knuxhgxCf6hVfL7FZums2PnRY0zLMU1qdkT6PSX4lt8DEEn/bGg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 615B71F000DC;
	Tue, 29 Dec 2026 16:19:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798561197;
	bh=GbJ+Ke0CO7aZh4TdKPJdF6rknuBmRGQiEFTjX+hlc/U=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=EXVlQOwzAIe01mOYggQEYH1MlQ4zPzW45UGk9b5krkRcLA8gD6coyZGYA+URXTLhw
	 82X3m5IbaX+sIbJgC3jeV5E534wJAiwOTqUsCSyllk09x+K7dCwzhd0PXRxFuaOsyk
	 gk0cGQXOsimcau1oQ4Kp/ri/g/gb43e8wCAV9+vJhFzdR3M4bhK799u+MYHVWbeZGa
	 LeFWUAjbyH+UjGxUm1UPhJujfNpBMddews2D5WjJmjdOhmUJQmsXyHqRIWtUYVtuH+
	 eKsyAQOAi9PdynT8Ah/5gJeln20Luxb9GIwi7r+UFOUF+7Z/O7qvDK3ckt6HbvtJ0H
	 uHf/8ZIaVON4g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1822B58803;
	Tue, 29 Dec 2026 16:19:25 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Tue, 29 Dec 2026 18:17:42 +0200
Subject: [PATCH RFC v2 46/55] mfd: qcom-spmi-pmic: Describe PMK8350
 functions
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
Message-Id: <20261229-b4-spmi-pmic-flat-v2-46-93df25316059@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2275;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=k/YJFt3/jEXNSgLW1qYq64E8oqSZq//NOVXpNomFjjA=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrM91pNaPAToaK4LaH9Ys0tqTIyJuTebJHNYn6f
 TAfspGn2RWJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazPdaQAKCRCLPIo+Aiko
 1U/FB/9jHC9UHpDPUNXMoGPdSLuPFF47pT7stpf5/lf7lOTv5KNGmLv8Du3imz6PmLAPjVgqgsA
 83BAiilGjHOXqJFK14BeQBoD/n1unQEhjvwqaYRkhEP0NGcVV7AAd0SvxqzcY0nYVlPGvT14Vb/
 OYu9vGZbHgMim+V1kAE5+zgb72Ay/cDmxTrw4HM1c0msvGRmMxM5GRVGrd29ExYEI1fuuGEX2wj
 flCqSEjwcyuHsUVN0+oGOm/hoQ16SRLv+gYTNPOUIgiHOlMofvpY6RbrktOKNTTPX6Z+tHlqZta
 BUpcBEQq2I49DowuUvU4TAY4QhvzDZKGG05DWZKb5Ze/IPp4
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reply-To: dmitry.baryshkov@oss.qualcomm.com
Content-Transfer-Encoding: 7bit

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

RB3 Gen 2 can't use the new bindings for PMK8350, since the driver has no
description of its functions.

Add one, covering the GPIOs, SDAM, ADC, thermal monitoring, the keys and
the RTC. The reboot mode is stored in SDAM, so it doesn't need a function
of its own.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/mfd/qcom-spmi-pmic.c | 35 +++++++++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)

diff --git a/drivers/mfd/qcom-spmi-pmic.c b/drivers/mfd/qcom-spmi-pmic.c
index d1bc061b73a7..9fb10053731f 100644
--- a/drivers/mfd/qcom-spmi-pmic.c
+++ b/drivers/mfd/qcom-spmi-pmic.c
@@ -328,6 +328,40 @@ static const struct pmic_spmi_cell pm8916_cells[] = {
 	},
 };
 
+static const struct pmic_spmi_cell pmk8350_cells[] = {
+	PMIC_CELL_GPIO_BASE("pmk8350-gpio", 0xb000),
+	PMIC_CELL_SDAM("pmk8350-sdam", 0x7000),
+	{
+		.name = "qcom-spmi-adc7",
+		.node = "adc",
+		.reg = { 0x3100 },
+		PMIC_IRQS(PMIC_IRQ(0x31, 0, IRQ_TYPE_EDGE_RISING)),
+	}, {
+		.name = "qcom-spmi-adc-tm5-gen2",
+		.node = "adc",
+		.child_prop = "qcom,adc-tm",
+		.shared = true,
+		.reg = { 0x3400 },
+		PMIC_IRQS(PMIC_IRQ(0x34, 0, IRQ_TYPE_EDGE_RISING)),
+	}, {
+		.name = "pmk8350-pwrkey",
+		.node = "pwrkey",
+		.reg = { 0x1300, 0x800 },
+		PMIC_IRQS(PMIC_IRQ(0x13, 7, IRQ_TYPE_EDGE_BOTH)),
+	}, {
+		.name = "pmk8350-resin",
+		.node = "resin",
+		.reg = { 0x1300, 0x800 },
+		PMIC_IRQS(PMIC_IRQ(0x13, 6, IRQ_TYPE_EDGE_BOTH)),
+	}, {
+		.name = "pmk8350-rtc",
+		.node = "rtc",
+		.optional = true,
+		.reg = { 0x6100, 0x6200 },
+		PMIC_IRQS(PMIC_IRQ(0x62, 1, IRQ_TYPE_EDGE_RISING)),
+	},
+};
+
 #define N_USIDS(n)							\
 	(&(const struct pmic_spmi_data) { .num_usids = (n) })
 
@@ -370,6 +404,7 @@ static const struct of_device_id pmic_spmi_id_table[] = {
 	{ .compatible = "qcom,pmi8994", .data = N_USIDS(2) },
 	{ .compatible = "qcom,pmi8998", .data = N_USIDS(2) },
 	{ .compatible = "qcom,pmk8002", .data = N_USIDS(2) },
+	{ .compatible = "qcom,pmk8350", .data = PMIC_CELLS(1, pmk8350_cells) },
 	{ .compatible = "qcom,pmp8074", .data = N_USIDS(2) },
 	{ .compatible = "qcom,smb2351", .data = N_USIDS(2) },
 	{ .compatible = "qcom,spmi-pmic", .data = N_USIDS(1) },

-- 
2.47.3


