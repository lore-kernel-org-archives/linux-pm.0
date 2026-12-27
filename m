Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798343790;
	b=QDVRfpyZ70iJv6x9ACWLDMRnSDGYykFekSjqgfVqwpUXuF3FMXtdWtxyaVAySoRgS9L3
	 P3sqlLSOWbQN9nvPwo7tBTAxTSioGnoVLTsHZ1sxmAUItqrpAo76aZgY4hzaZ6tqsmdWl
	 IDySVg+I8XyUE14IDrvcS97ApzWnVCketyBJEHlub6zsx14kilul7BefvddLNAC1yOuZI
	 OZgtjOLKk+/dmxmxh0jhPDvEQB0SFlSskq02arOxAgUa7RziR0LTv2ocJFVaRBlRWvhfE
	 Pw4szkNOpLc9WJMz0OB59RRQdIyIFxLftu9uibM2omna2DmKfexUwBMrjnXRswI037w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798343790;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=auVh6YfAM6X5FL8mbTnHrOwOaZlz7nb8BGoLkKESMTk=;
	b=4z8yE4Q2mEAcjQrcHTOdhNDopiYcQwnS22rLWdo55XoAIcr1cCCzixElySAJAghKJ6Tj
	 o2xYyA7wmqZzpfgxaVc56NRyDpwijryw5OyeLM+F7/QMM+OtrcUI0EpjPspRTXxQkw948
	 5m9K1EfpDHFpab9PTG1QQWxRWFzkzj61XEcYlNd1+WdR1lP4IvfyL+n1t/WOFQhwBT5RV
	 YPFsBeLryRj/W3eP8bh+DtSGB6RKPCva+CyJGNOghNYnhqlkr/XcW2etT6bKANjOj7Apx
	 zN11JVU3siUtapA7s0Chi0pyzjlXq3yt8fv3eRsGiLIX/v2qD7Ul+bhL9Yua9kyA/eA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dnbuNXSG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B62CC6072B37;
	Sun, 27 Dec 2026 03:56:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dnbuNXSG
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798343790;
	b=MoeJ5OBuitVXdmnAYCk8sVfOp66f7xZTuv8vaaY6F3MQ3GRfstvjyVvss0ErpGm30lQ4
	 Ao8i87tAsAhaTCKfALfbzMqoS1nGU/VK+Z2AdQNciBmCwrApQyjBkhLCoKJYh0GbMJeM4
	 8hjaJvMHpPPWkhV7/bX4bBVJB93XTP97gExmCvtGNfwT/H8LKVJ5YGbwWDB1cGrjEFVl3
	 R2n6YPBQE+d2giEnfAvDIPNS1QZb0Rbv4MStB1c1tM8KPvjnyKKY8MLkA4+bpRIB5RmS0
	 726ifihObm5O4c1lrngOw7SszyCyzitYpIQYepZLrTFz+m8BzNtJtdkK319Gu3Cywqw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798343790;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=auVh6YfAM6X5FL8mbTnHrOwOaZlz7nb8BGoLkKESMTk=;
	b=V2JG6G3Z4yWxI46Sh9pBO/Ij0NOgRVj1J48AMngXKsOkwG/zl1MeqECV0LrO7Bs8x7+s
	 zQX4ifFDPgD5gEDnlDa3mWYfqHvM7u9GTmWMhKvpLrXn6v28yqkmMrQLMDGFjRoijRXCT
	 BJBqBy5AFkamemZ9ZtiIN1tszK7+YG3gVCHmAmuOTWtOkQAsPa03qiKy6PkStanOkySJ3
	 VAaMonLHZTQYF+VQfEDOT6tCzV11XFLK22fSFlQICapzgjUZzUB+rmSuFhCH7KXHXDdmf
	 8B7Z6bYUmt8XauyqQXwy7N/ghhZG2seoqgXN5354UjTWCLxGGjC375p6pUSTr0tp7jg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 32C2E1F01562;
	Sun, 27 Dec 2026 03:56:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798343790;
	bh=auVh6YfAM6X5FL8mbTnHrOwOaZlz7nb8BGoLkKESMTk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=dnbuNXSGNcJKChtZ+IbRGYyeqQGMIhnPodWv8w6i/VYqtgAkDNlaz/SOwAILjGi0c
	 KF1BjWiDIlSZv4lN5KJNuL1ynGh8JvTOhIy2iGEXqeZS+MnKavBskzcrhv2h7OlBq8
	 Ur3YJiexMnrPMoJ83kbQsalAF1A5eI5gPK8/FAf2h6fI8CXQPZ3OZ+z5uy/9mpcVJ5
	 146ThtVp1P2qWzRZozHhBEPLbM9V3vRcVOhHSXMnuNZjIfe4W6sf4fWdvRspqxhPFX
	 HqesjoS2iP0/cRzVnd2WH0q3WZB/gb7wVOfM3HVfkFzQTOvV5/B307mHTiQ7eUZBBN
	 N6xRjNsW582/A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4C9B657F78;
	Sun, 27 Dec 2026 03:56:07 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Sun, 27 Dec 2026 05:55:36 +0200
Subject: [PATCH RFC 32/48] mfd: qcom-spmi-pmic: Describe PM8150B functions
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
Message-Id: <20261227-b4-spmi-pmic-flat-v1-32-b3488aad9392@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3925;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=+GLCkEiXcbHdumtmLRnYBXAuAL+mzFMzJ/EmJSrdMME=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrMIw6xjzU/0HaJewLRWK7irzDTnrN86Z//j3y5
 CIR+/TTZmqJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazCMOgAKCRCLPIo+Aiko
 1chsB/4xp/bWIY2ToUMcZZjT0bqGEjbltEJCIfWDVVAnZ74n5pWAJo76/snZFFMuL//tLfVdpOY
 OHzMxF/q3b9x7+lUJm5pChiHLbK/lKDm+2Uyq1au70ELQbWBHEv+YQFAjsjCUjho6RDAwrRXAyG
 li/2rzYgaHffbN80ZD22XgXQ+zkUwU6uEzxmkcqbtLAfFqZW28bv8BMewAs8S2hUvDA4PhH8JSh
 yQd4IyZ2jIcVIdD+9EVKFoGXiGvzoUFv6Xx2j/4oStQbBfPLdqoA0jA0VtsFwzZzeE51rdTDMqK
 84QuKSQ8o0Ve7jApiU9O46e/9jakw5be1nNj8AdulkeHhezN
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reply-To: dmitry.baryshkov@oss.qualcomm.com
Content-Transfer-Encoding: 7bit

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

The driver can only handle PM8150B if all its functions are described in
the device tree. List them in the driver to support the bindings which
use a single device node for the PMIC.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/mfd/qcom-spmi-pmic.c | 58 +++++++++++++++++++++++++++++++++++++++++++-
 1 file changed, 57 insertions(+), 1 deletion(-)

diff --git a/drivers/mfd/qcom-spmi-pmic.c b/drivers/mfd/qcom-spmi-pmic.c
index 05c2d11645a2..1e3438bc30d2 100644
--- a/drivers/mfd/qcom-spmi-pmic.c
+++ b/drivers/mfd/qcom-spmi-pmic.c
@@ -97,6 +97,9 @@ static DEFINE_MUTEX(pmic_spmi_revid_lock);
 #define PMIC_IRQ(_periph, _irq, _type)					\
 	{ .periph = (_periph), .irq = (_irq), .type = (_type) }
 
+#define PMIC_IRQ_NAMED(_name, _periph, _irq, _type)			\
+	{ .name = (_name), .periph = (_periph), .irq = (_irq), .type = (_type) }
+
 #define PMIC_CELL_GPIO(_name)						\
 	{								\
 		.name = (_name),					\
@@ -160,6 +163,48 @@ static DEFINE_MUTEX(pmic_spmi_revid_lock);
 		PMIC_IRQS(PMIC_IRQ(0x61, 1, (_type))),			\
 	}
 
+#define PMIC_CELL_LPG(_name)						\
+	{								\
+		.name = (_name),					\
+		.node = "pwm",						\
+		.usid = 1,						\
+	}
+
+#define PMIC_CELL_VBUS_PM8150B						\
+	{								\
+		.name = "pm8150b-vbus-reg",				\
+		.node = "regulator-usb-vbus",				\
+		.reg = { 0x1100 },					\
+	}
+
+#define PMIC_IRQS_TYPEC_PORT						\
+	PMIC_IRQ_NAMED("or-rid-detect-change", 0x15, 0, IRQ_TYPE_EDGE_RISING), \
+	PMIC_IRQ_NAMED("vpd-detect", 0x15, 1, IRQ_TYPE_EDGE_BOTH), \
+	PMIC_IRQ_NAMED("cc-state-change", 0x15, 2, IRQ_TYPE_EDGE_RISING), \
+	PMIC_IRQ_NAMED("vconn-oc", 0x15, 3, IRQ_TYPE_EDGE_BOTH), \
+	PMIC_IRQ_NAMED("vbus-change", 0x15, 4, IRQ_TYPE_EDGE_RISING), \
+	PMIC_IRQ_NAMED("attach-detach", 0x15, 5, IRQ_TYPE_EDGE_RISING), \
+	PMIC_IRQ_NAMED("legacy-cable-detect", 0x15, 6, IRQ_TYPE_EDGE_BOTH), \
+	PMIC_IRQ_NAMED("try-snk-src-detect", 0x15, 7, IRQ_TYPE_EDGE_RISING)
+
+#define PMIC_CELL_TYPEC_PM8150B						\
+	{								\
+		.name = "pm8150b-typec",				\
+		.node = "typec",					\
+		.reg = { 0x1500, 0x1700 },				\
+		PMIC_IRQS(						\
+			PMIC_IRQS_TYPEC_PORT,				\
+			PMIC_IRQ_NAMED("sig-tx", 0x17, 0, IRQ_TYPE_EDGE_RISING), \
+			PMIC_IRQ_NAMED("sig-rx", 0x17, 1, IRQ_TYPE_EDGE_RISING), \
+			PMIC_IRQ_NAMED("msg-tx", 0x17, 2, IRQ_TYPE_EDGE_RISING), \
+			PMIC_IRQ_NAMED("msg-rx", 0x17, 3, IRQ_TYPE_EDGE_RISING), \
+			PMIC_IRQ_NAMED("msg-tx-failed", 0x17, 4, IRQ_TYPE_EDGE_RISING), \
+			PMIC_IRQ_NAMED("msg-tx-discarded", 0x17, 5, IRQ_TYPE_EDGE_RISING), \
+			PMIC_IRQ_NAMED("msg-rx-discarded", 0x17, 6, IRQ_TYPE_EDGE_RISING), \
+			PMIC_IRQ_NAMED("fr-swap", 0x17, 7, IRQ_TYPE_EDGE_RISING), \
+		),							\
+	}
+
 #define PMIC_CELL_SDAM(_name, _base)					\
 	{								\
 		.name = (_name),					\
@@ -179,6 +224,17 @@ static const struct pmic_spmi_cell pm8150_cells[] = {
 	PMIC_CELL_RTC(IRQ_TYPE_NONE),
 };
 
+static const struct pmic_spmi_cell pm8150b_cells[] = {
+	PMIC_CELL_GPIO("pm8150b-gpio"),
+	PMIC_CELL_ADC5,
+	PMIC_CELL_TEMP_ALARM,
+	PMIC_CELL_ADC_TM5,
+	PMIC_CELL_SDAM("pm8150b-sdam", 0xb000),
+	PMIC_CELL_VBUS_PM8150B,
+	PMIC_CELL_TYPEC_PM8150B,
+	PMIC_CELL_LPG("pm8150b-lpg"),
+};
+
 #define N_USIDS(n)							\
 	(&(const struct pmic_spmi_data) { .num_usids = (n) })
 
@@ -198,7 +254,7 @@ static const struct of_device_id pmic_spmi_id_table[] = {
 	{ .compatible = "qcom,pm8028", .data = N_USIDS(2) },
 	{ .compatible = "qcom,pm8110", .data = N_USIDS(2) },
 	{ .compatible = "qcom,pm8150", .data = PMIC_CELLS(2, pm8150_cells) },
-	{ .compatible = "qcom,pm8150b", .data = N_USIDS(2) },
+	{ .compatible = "qcom,pm8150b", .data = PMIC_CELLS(2, pm8150b_cells) },
 	{ .compatible = "qcom,pm8150c", .data = N_USIDS(2) },
 	{ .compatible = "qcom,pm8150l", .data = N_USIDS(2) },
 	{ .compatible = "qcom,pm8226", .data = N_USIDS(2) },

-- 
2.47.3


