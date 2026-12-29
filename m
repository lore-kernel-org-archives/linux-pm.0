Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798561191;
	b=r1AFRD9lJnF6qWS+/3uKaHas5edUTacKRyzp6gdno46NbEDFc9hnwiT2RcN09OzxfOQM
	 3NvvvIboKp/pekzTghpU9cdZCN4DeXxSlxrnPJP3C3pqEX7irNWT0MloLjUBXTnKG5mew
	 VtX1nNMigxRB4Lh6Mw8GiLtpVcPI9Of5IRQHj72IWxQlXK+Y6/PxSI0yjrJZJF+o5tLNE
	 gIBVdzBN1VyvCT2o/UQSoErsV5ojqdId7rVk/Yv6hce+WTNvOFuKdcQE/UIPNoUqX2ds6
	 mjog2KxxwyY4YAWiuEDLyV0lIIZbVulOoQYhZydgAcQnTKE/LBd5YijX9MgObUuSfQw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798561191;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=9AJvPPN20510ygChtvk1jkIgt3oe6hbSFsTVA4a0gBE=;
	b=eUgrvnLqEJRdumT96sA5G3QbO3paK3ZpRl99W84nQA8rvs1m07Y536vQqWzcRVcuCfpu
	 faYZXydLpZp12KGWRZZiD1DWeEOvgmA3ucQDsDrsPzAwixMP+snkyIZHxfsFJ+Emj/Cxq
	 fqQso4i+UyWrYyeUWdqLY02iuDrf+7QwRGPovQj5vxsYDxhE9Ma8uryGpLqXnc6mvt2/M
	 LYEhy4O6JzHetEwqKmi6sP6ju62uV+t4c5sjMs2tyHFbxNGbRnHfw0fOkMspX83Qy+Tyy
	 Gf2HHDeCuB1z6yV3kRYFHDSLEddBFVbmuOt4Vb0IIhC0QVoK9MOnXc6xdSTqJ0EReBw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WfCthKwA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C60960707DB;
	Tue, 29 Dec 2026 16:19:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WfCthKwA
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798561191;
	b=ISPqK7F1EZr9+pPkH2cV995rANbNCyDVi7Fw5YnO/ekBqIUgHIEkrldZFmzOdVoMt/z5
	 Of8fF48wpInzU066M3Mtz0geTuZLi46qX8awI6j5AOfiGufRUdA0VkW3We5rQnff0mx1I
	 3h9PMvITH+kykdp0LY1hLlsprMFLzeCp/Vk0Sp006nW6/s2hhEX3tpalJYS0a3gcUIevW
	 /6eIb03Mczu9cKlzbImNSR9quk9ARYVEonxFhZKHBymnj1FY5vYZoSO2Dy3UB06g6gjvK
	 JgKMJr1F+RowYz9kKajJN/wczxszhJp8XrB9IbEi0jLiY1HUhI4zaDc1995IN1+nttQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798561191;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=9AJvPPN20510ygChtvk1jkIgt3oe6hbSFsTVA4a0gBE=;
	b=HoCv8rBbGcow/n2kVxspdneuIkGFvsu4ya2xyWVk/ZE+6p0CbsVvGTHuL1jcQgSYwarh
	 leWeZBsm09sE7uqEsPtiNsoi0qGOAT3vt6iGPBPUxI9aWlEkodtmn4ENJZLe7DvSREOni
	 y3Uhpu72YhD2jtjkZorCq1J5+ALrHin0EV0WeHuBj0N3x0JyKwtNTsjLHKklfLbALNpUv
	 bnSsbHJ4IavltxetekA+rZpkwI090oxs7wFfuBFRT7ada9zIQaAy7/EwGRZWFQcueYBFv
	 wGQ2BIGPL9m4OX0BxpecVnEKn8DMSir6GUVCSOfxKUbFXnTWkAHgWRrb6q92alAYpHQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 55AC51F0181C;
	Tue, 29 Dec 2026 16:19:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798561191;
	bh=9AJvPPN20510ygChtvk1jkIgt3oe6hbSFsTVA4a0gBE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=WfCthKwADWBo9PwePPVJCvfYUDLQvH6Y83Zv+BzIWt7+9d5KOEh1RfNfteqQ62XKO
	 k/p+/B5ViBNHutU6Gn7nYaEfcaQrKe7MZYJmVpv7HRY+c75oTBhTwQCFNk42fK0Nvp
	 THT4vKtlcEbZubPRoaEc0BYXXQGaEa8a38hqLvEfRcvMLh3ElRMYM3M0mfIUkzHltx
	 OKIZcx4ILvBCezXOUJeWIuxck5R+ykPwewMA+rttGlYT3zaeZywkFxLCN1nOlIT1da
	 7bnm9+3dN8P7W3HVnqcMrfWcMY1UOkejbEsqWAlLBqFgw9NxrTj6Lq0AlOzR0/Jhbo
	 CiGTtN01yR+/A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 407CE587F7;
	Tue, 29 Dec 2026 16:19:24 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Tue, 29 Dec 2026 18:17:39 +0200
Subject: [PATCH RFC v2 43/55] mfd: qcom-spmi-pmic: Describe PM7250B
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
Message-Id: <20261229-b4-spmi-pmic-flat-v2-43-93df25316059@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1606;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=GOif+AWqiUmJr39j9NFyDYHYDPm7yrbVwZyzYQ+iyYA=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrM91i5yaBdH3cqgpV2Kdmw/1neoju9jk4eMWjQ
 TdawBIgiaCJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazPdYgAKCRCLPIo+Aiko
 1YtuB/9qGV9JVqpG5OQaY+aR2cWYnCFIMbYGD3YojUKfHbkGajcMsbIKseLHia6OH2ZZVDHP3v4
 byI5PxGbiSpqCBYiu+KLbcEoW8k3viru3STaDhMTqPB728+ggpBGNv4ZMDYscRHBNwgeoxI9a5s
 39MRzo6R1Byr1Mayj7rGe5XFh01qtJL2PQuY+xPLTJOubTlbZGQFpiIZxb4ihwnyGFSEZ1aLfiC
 mXP/9SjWF1DOVfI4mYNotYTHKvNMmy2Ffuq4BlOUFXV2mobhhv+8/3YrdYSfoAl9d828NeWlDrY
 p4kleEvNJ3hD/2x2FZP52uSWyrtyhNfb5u/0eQyj6APTChH5
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reply-To: dmitry.baryshkov@oss.qualcomm.com
Content-Transfer-Encoding: 7bit

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

RB3 Gen 2 can't use the new bindings for PM7250B, since the driver has no
description of its functions.

Add one. The PMIC has the same Type-C port controller, VBUS regulator and
ADC as PM8150B, but it doesn't have an LPG. It uses two user IDs, so set
their number too, instead of falling back to the generic entry.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/mfd/qcom-spmi-pmic.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/mfd/qcom-spmi-pmic.c b/drivers/mfd/qcom-spmi-pmic.c
index 92f5121634c4..977bfc0140da 100644
--- a/drivers/mfd/qcom-spmi-pmic.c
+++ b/drivers/mfd/qcom-spmi-pmic.c
@@ -219,6 +219,15 @@ static DEFINE_MUTEX(pmic_spmi_revid_lock);
 		.reg = { (_base) },					\
 	}
 
+static const struct pmic_spmi_cell pm7250b_cells[] = {
+	PMIC_CELL_GPIO("pm7250b-gpio"),
+	PMIC_CELL_ADC5,
+	PMIC_CELL_TEMP_ALARM,
+	PMIC_CELL_ADC_TM5,
+	PMIC_CELL_VBUS_PM8150B,
+	PMIC_CELL_TYPEC_PM8150B,
+};
+
 static const struct pmic_spmi_cell pm8150_cells[] = {
 	PMIC_CELL_GPIO("pm8150-gpio"),
 	PMIC_CELL_ADC5,
@@ -308,6 +317,7 @@ static const struct pmic_spmi_cell pm8916_cells[] = {
 static const struct of_device_id pmic_spmi_id_table[] = {
 	{ .compatible = "qcom,pm660", .data = N_USIDS(2) },
 	{ .compatible = "qcom,pm660l", .data = N_USIDS(2) },
+	{ .compatible = "qcom,pm7250b", .data = PMIC_CELLS(2, pm7250b_cells) },
 	{ .compatible = "qcom,pm8004", .data = N_USIDS(2) },
 	{ .compatible = "qcom,pm8005", .data = N_USIDS(2) },
 	{ .compatible = "qcom,pm8019", .data = N_USIDS(2) },

-- 
2.47.3


