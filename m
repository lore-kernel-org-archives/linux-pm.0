Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798561160;
	b=1KDZnG1C/E6wUQd1CcY6ozhngBT+V1Hlb+ZB9CcgaOmeiGZ8LTdXpJLN3GKjjPIvQVxR
	 Bocjdr0hE28+NdIGXhQ7R6el5YrQmnwQBYb12lnujVWu7sGPDjaTuF+JnyaRJKkQ47Zjm
	 QPest8rispBCoscORARm9kgDXs5i2eH6gDTiwfO++j4YakDEUbr8ggGWCHpexxELfoyzt
	 OiEd2v0d7qU+iQRUiuwf/dZc6v1geEH2JE2puLRLcckybB0R1zuHVxKMl7v+Yv8/pE5w7
	 nNMr9zvzbfKngjEuNXaw0n7SsAZ6VFQcUs30DiyqgfIkZIp+NGxHXZwcjPWoIGL2qag==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798561160;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=pZ6k+84YwjcZHLITSG2lSRhvysCo/en5BzsWwVxT0PY=;
	b=YBUNrNQAwaNCzFGuwtjPTM2hrOPz1O1IjhS5SoABGwbO70K4/d06x6idAgDrMvt2IIEv
	 omso4x3kYEHRhCmAyj91fJDKcIgruSniGUSF7AglTXq8k/p0/8sW2+zWntKQsnmP6cRJu
	 nDuDgA7ZfEjTBp7t+rLHcU4+qxlSoKs/P6LWY0l/ntG4SgSdEwUFO4MY9onFOynPRy+Fl
	 2OAG5s0gcpbxt1rAVYcKPGI9eiDiX73LJMp3VPb930U1rY3hFFaIpPvjkG6dGkHWbG97T
	 YuqCGDETg8zJxXzPzUVmHSJbYhp33gHUcl8EI9w7zcdfbDr0V68NsuM8UZ+CZnzQmLQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IkS2wCAE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2274606A693;
	Tue, 29 Dec 2026 16:19:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IkS2wCAE
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798561160;
	b=jqv26hEW/Lunx8+dYRabwpo+Wu26CM64XT+4niNqXGmaYFMktgKx1EPAQ86J8jEtY5SV
	 LpmKMuvS9xORTucXsvaJLgDkEl/3SgrCEe3Y5vspE9Jmugw29zEL2wpuQ376leXcZwqWR
	 JUu0+DL452PcGiaXQRvSBypUlKXE1wrjoqRYdCIX9oeeZVZo34G1d5cZ0YHn4t+fMj+BI
	 tnZ9W6h8jbYj9qel6DJ00YMnh/NikbEnGm2MJOxtknoR2U/0CgzWJ53iKENPyCOERO00Y
	 EcB+K5FS/73g5YpjBlAkliVnPyvQMM3fJkAyJPOYvSD4TaDByUG57mHLQzhW7D1+hdw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798561160;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=pZ6k+84YwjcZHLITSG2lSRhvysCo/en5BzsWwVxT0PY=;
	b=of1CCu0p/uv41QPOUB8MsaDOnZ5xGoNOTDvV+SNMq0StN5OHzHn/lcg/QNOUtBEeUZed
	 +xnGopDBbE/5vvqUrfY3zIKlHzo81CUCoZNu9P+WJ4OZbwLiWTe58mqqfsL6/9Z0Puoki
	 LTiJKC67Ob04VpeFIivJLOiW+Mko4df8SBhqWhpHvG7/aRi8WV2+TfHiBvZIyQyXAIwDz
	 6C1tn9ZDdFhMF6KRQc39g1uUUWX0GiW+l3ryUbVL2OTmxTQnl9jNETTYB2uOiZ0qwtIBF
	 Xp/fy67yOqILzMfCiMwKAB0P2yMxOYwCpLTFrezkxULBGpLG3fXnFgwaC5qsRC7bRMA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 97C951F00AEC;
	Tue, 29 Dec 2026 16:19:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798561160;
	bh=pZ6k+84YwjcZHLITSG2lSRhvysCo/en5BzsWwVxT0PY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=IkS2wCAEOFHRvfA6pDsGrCGTvMZNC9dNA/ic81Fycxc0IajTQBmxCzkEm8LPWfa8X
	 wRVERAG9QfCrfF34mklrvdOY620B9ggcpGPQiY2ytcUTdpCb05MG5LJwWNaoheuSJ2
	 ce8slIGFIeUKiO7ksAQS2Z0tyP1wU7Dud+8CZNEu1+lwtC2I0fgn6hGUS88Ejw0Z10
	 ONX3DE91zk/E8nI5e3dEE/UUt5wIiPQ9qZotGA+e9/ZXtH5NbDfc648jfsSDE3cTz9
	 f6y2wDFjSUl/AAoJqMj0lB5Hrwnexlm6quHYMZmgdsAT+gVFRT3ljhrY7owJ0mcukX
	 Rg+g83F/fsgoA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id EBEB95876C;
	Tue, 29 Dec 2026 16:19:13 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Tue, 29 Dec 2026 18:17:02 +0200
Subject: [PATCH RFC v2 06/55] pinctrl: qcom: spmi-mpp: Report the direction
 of MPPs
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
Message-Id: <20261229-b4-spmi-pmic-flat-v2-6-93df25316059@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2055;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=L7V3cXlmaM1Fr9CL8HOoU5n2c69wT+iku3XH+Lg/JzQ=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrM90mQuGM5T10hl9kvS8HMYy82+Dv8tnFrsIEk
 Ijh5O/m+lqJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazPdJgAKCRCLPIo+Aiko
 1a+mB/wPwyu6nJkcIkB6QWNlO52O7XGMcxUOjC/E9psPfDrF9ocDVTde9kFf4zboJMP1xJRW+Z0
 DVLY/WNC/A9AaT6Q0aEuDxYW4ZFugAXuWLhis+3i7o6aGf2Y6hG1N8uA6FrTXi0D4+1jHhowCRM
 hr6BlEioNfJJglPddivOAyoAm31YGGxNkuj/QM3GjbM/L3ag3zPcPHWVVRmI1JKeACs10rnOrbq
 mRBB058zlHC2Yv2WEciLYs4Y+Fs7HJT8Z8X9vCP0fc0c3vDktsMAPg8F2WTxx7wr7+/15KHRwxS
 T3IkPxlrf6PUbXn4NWD7JjrvPie2bT49WCF53FSBRAa8R44S
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reply-To: dmitry.baryshkov@oss.qualcomm.com
Content-Transfer-Encoding: 7bit

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

The MPP driver doesn't implement the get_direction callback, so gpiolib
and its users, like libgpiod, can't tell whether an MPP line is an input
or an output, while the lines of the GPIO blocks of the same PMICs
report their direction.

Implement get_direction. An MPP in one of the digital modes is an output
if its output is enabled and an input otherwise: since the direction
changes became exclusive, a GPIO direction change leaves the MPP either
in the digital input or in the digital output mode. A disabled MPP, or
one in an analog or in the current sink mode, has no GPIO direction.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/pinctrl/qcom/pinctrl-spmi-mpp.c | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/drivers/pinctrl/qcom/pinctrl-spmi-mpp.c b/drivers/pinctrl/qcom/pinctrl-spmi-mpp.c
index eec1183596c0..c30d1d960b77 100644
--- a/drivers/pinctrl/qcom/pinctrl-spmi-mpp.c
+++ b/drivers/pinctrl/qcom/pinctrl-spmi-mpp.c
@@ -593,6 +593,20 @@ static int pmic_mpp_direction_output(struct gpio_chip *chip,
 				   ARRAY_SIZE(configs));
 }
 
+static int pmic_mpp_get_direction(struct gpio_chip *chip, unsigned int pin)
+{
+	struct pmic_mpp_state *state = gpiochip_get_data(chip);
+	struct pmic_mpp_pad *pad;
+
+	pad = state->ctrl->desc->pins[pin].drv_data;
+
+	if (!pad->is_enabled || pad->function != PMIC_MPP_DIGITAL ||
+	    (!pad->input_enabled && !pad->output_enabled))
+		return -EINVAL;
+
+	return pad->output_enabled ? GPIO_LINE_DIRECTION_OUT : GPIO_LINE_DIRECTION_IN;
+}
+
 static int pmic_mpp_get(struct gpio_chip *chip, unsigned pin)
 {
 	struct pmic_mpp_state *state = gpiochip_get_data(chip);
@@ -650,6 +664,7 @@ static void pmic_mpp_dbg_show(struct seq_file *s, struct gpio_chip *chip)
 }
 
 static const struct gpio_chip pmic_mpp_gpio_template = {
+	.get_direction		= pmic_mpp_get_direction,
 	.direction_input	= pmic_mpp_direction_input,
 	.direction_output	= pmic_mpp_direction_output,
 	.get			= pmic_mpp_get,

-- 
2.47.3


