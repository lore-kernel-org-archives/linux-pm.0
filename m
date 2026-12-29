Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798561200;
	b=0u1Wp5DHwcMnl9ydrAeabk+t5S9izoF7siLB56caYUZXkohREaCltPKgRT1YP2rGGTzh
	 Em6jzsJrdkwT+X7ZEDW5pKv39H+B+eKJujyPkZ3eXz6c1/rssgFKzyQX6wDzIIVoIc3Uu
	 4fsvqXST98OcEmyHIbWiglXY4oRtJFLL1k6NqiQ5WsSwVlF5gR4IZobDHrgry0E1vZ6b2
	 gCd9gi/rraiEDn1yYV1VVG6UJZrc+7MHL4V0UCYpkeKHJhG0VxtpJYBZ/hma1zwTR+Fk/
	 fnpS0u0Id4hM0jQEXWTzUkQlUCbhblC3wV5QtstdmrCTzAd8aA/CU6+cPronAGj3AIQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798561200;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=JAsKJJlAYjCyjBMYfy6JebIwLem+MI6LpRl62zQm0y8=;
	b=upFBCVOO2I3pWTaD7JvXCrWQkQdVfElm3zZ78BEZ/40IXp6ahUean+iJ2hAkHABjFzzQ
	 ptFDPu0FocTSULq5KlIT0cWDYxbZZZCtTUVTmPhVnafg6SNIMcvRRTN0SQ58oDo6YJL+z
	 1D2MakgWDABe7NXedgfst7ohRS+dcx7iHmTvZVRvZmQa3ZwFcIeX0lel6X7IcwXzj7YJM
	 yUaFkzbyLZq71AUacjRoQVSVoHenGYC3N1HlE3hnB6LDtQt6HmlAziN4V+Laqy0t81Jrj
	 h4yDwFd0bKbTW1cA1yeaTh9dy4UCq0lzZJThSX3OktZJ7J1Gm9W0XRMdTnYcd+L88ew==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C8++ukrs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BAE2607ABFF;
	Tue, 29 Dec 2026 16:20:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C8++ukrs
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798561200;
	b=l1zgJPzWR47c/Ds4TgDkXtXFSh76WYFOlsZeXId4QCaTxFE8pSCTwh2zsisM4QiePs2Y
	 LSISljYqXXP6lYCd6VtWUtSWE4wK3EBGI3/c5HCaaf1QYeApvMVqE6fjGabHwPrwHqYeg
	 WYB6YCuOBcjP5CejHXbpiPoR3MpiATPhow+A+SjEoKQomMTpaUGLz8j2n0g5ls4vqQcG4
	 rZUxGKYbxyE2awn+ppVwXNngaBCU6a69C6BcaZX5PEibo8KLN9vyE0OvTH0AreU7fILQl
	 +690hkoP4/pntUYSsz3vB8Dbn+B2h/Vh7CTK2Urv1wSvQVl3ufpg1IPyz8g87IMMzxA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798561200;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=JAsKJJlAYjCyjBMYfy6JebIwLem+MI6LpRl62zQm0y8=;
	b=OXzTGh8YYheAMnjhIHNhpAJn16fUbMvqmiHOuEOlVunJRCWO/8aHNanmJsV0HSzd/0xy
	 MBEunrgWhYuzfchbZFbL7e6yI7yM0u5MZbhsaUPEqIR/E72LV82z/s4NPjzA53wxq1Sfn
	 MQOWELTNYIf1uZE88QfmdWVFSLKDRZRb8vwXDglEh0wSYQXH8CxLaqPp5qd2nzJyExccj
	 SU4jd1PxJV+SYnRe+bpQfWBi+v9f9Jlhnqn90VOyAhJzO+46stbCSK7y2i/NhP7tLE/Vf
	 4wR00D8yEByZWTtMECA0/4viwdGXdJknqwD/yCoFvy6zIUHRDuMZOl30HrdSyb13vzg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5344A1F02834;
	Tue, 29 Dec 2026 16:19:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798561200;
	bh=JAsKJJlAYjCyjBMYfy6JebIwLem+MI6LpRl62zQm0y8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=C8++ukrsQlHRbGrxN/Zt5M1x61SqQwYgI2KTiXHpOhZiYbp+U8PMvCJiZ/ko8zZB9
	 YGwxiVuhNcJupL0+OHXimM6WlMMc2JM1hdjLIhZRAOSO+uXT4jOmMbiv1NE/CI0zrp
	 oOKrUnBZn4LyilrY8qA7OgNIdBJrIbqeVoHF2qmLb84SJVmjksfW0R4fvRKJ3kFYww
	 5bd6dIaRcZHOMRaC7y5y0mhqeYIjdGsQ3YEP4UPjWrRUTXO6DmssIJVJtRvWrjLGni
	 d2PoZ4aVb9fPMuyL97A6jjY3YtaRjnQ6sG04yNl3V/l8lJLqXPmYYgOL6bAOGn6/JJ
	 Uf7AyHojY6DHw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9ED765880B;
	Tue, 29 Dec 2026 16:19:25 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Tue, 29 Dec 2026 18:17:44 +0200
Subject: [PATCH RFC v2 48/55] mfd: qcom-spmi-pmic: Describe PMI632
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
Message-Id: <20261229-b4-spmi-pmic-flat-v2-48-93df25316059@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1972;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=NRelooYvASU2KIMVagtrTrqsVm2xPSlIOiWDlJ9FGxQ=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrM91ty1M2DNupWEu1pwC5Wj27hawBhThd2iNdw
 ynOLoVex8qJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazPdbQAKCRCLPIo+Aiko
 1QNJB/9kGz/uOyD+6+pAT4tlEFPS8SO5OJ9A1xXRlXpO2GCf86S+thv3N76lROYxeT+aEFor1q5
 4i9zmW0W8Fya/zNC95dMEW7hszvpK5nvTWgRW6WrUQI/6LVm2r+EZCwY883nKh32srekq/FB/wS
 fo9nd3umU2LM23BBVczYgAQrbc43plMul1/6Bap44QHEMK9aFHlKTbR4PG0ZxSXVyqsrgcaX00I
 quvzbphcIghs5N8VqJBqmrHajHsntK+R/V8+NyHJB+RbUU/1V3TRrS7ym/kxhTUlExQCUQPtmNX
 DW9sy0z45sCgvdAlVxrjYwHzTbHok/D2uShwmEIkOQ6/E6Vi
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reply-To: dmitry.baryshkov@oss.qualcomm.com
Content-Transfer-Encoding: 7bit

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

RB2 can't use the new bindings for PMI632, since the driver has no
description of its functions.

Add one. The PMIC is similar to PM8150B, but its Type-C port controller has
no PD PHY and the LPG keeps its data in one of the SDAM modules, using PBS
to run the patterns. The charger and the vibrator are not covered yet. The
PMIC uses two user IDs, so set their number too, instead of falling back to
the generic entry.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/mfd/qcom-spmi-pmic.c | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/drivers/mfd/qcom-spmi-pmic.c b/drivers/mfd/qcom-spmi-pmic.c
index 3f76994b4567..64168754a54f 100644
--- a/drivers/mfd/qcom-spmi-pmic.c
+++ b/drivers/mfd/qcom-spmi-pmic.c
@@ -340,6 +340,25 @@ static const struct pmic_spmi_cell pm8916_cells[] = {
 	},
 };
 
+static const struct pmic_spmi_cell pmi632_cells[] = {
+	PMIC_CELL_GPIO("pmi632-gpio"),
+	PMIC_CELL_ADC5,
+	PMIC_CELL_TEMP_ALARM,
+	PMIC_CELL_ADC_TM5,
+	PMIC_CELL_SDAM("pmi632-sdam", 0xb000),
+	PMIC_CELL_VBUS_PM8150B,
+	{
+		.name = "pmi632-typec",
+		.node = "typec",
+		.reg = { 0x1500 },
+		PMIC_IRQS(PMIC_IRQS_TYPEC_PORT),
+	}, {
+		.name = "pmi632-pbs",
+		.reg = { 0x7400 },
+	},
+	PMIC_CELL_LPG("pmi632-lpg"),
+};
+
 static const struct pmic_spmi_cell pmk8350_cells[] = {
 	PMIC_CELL_GPIO_BASE("pmk8350-gpio", 0xb000),
 	PMIC_CELL_SDAM("pmk8350-sdam", 0x7000),
@@ -412,6 +431,7 @@ static const struct of_device_id pmic_spmi_id_table[] = {
 	{ .compatible = "qcom,pm8998", .data = N_USIDS(2) },
 	{ .compatible = "qcom,pma8084", .data = N_USIDS(2) },
 	{ .compatible = "qcom,pmd9635", .data = N_USIDS(2) },
+	{ .compatible = "qcom,pmi632", .data = PMIC_CELLS(2, pmi632_cells) },
 	{ .compatible = "qcom,pmi8950", .data = N_USIDS(2) },
 	{ .compatible = "qcom,pmi8962", .data = N_USIDS(2) },
 	{ .compatible = "qcom,pmi8994", .data = N_USIDS(2) },

-- 
2.47.3


