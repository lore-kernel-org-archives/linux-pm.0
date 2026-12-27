Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798343792;
	b=lzNbUuoHABRiKVBiXBTiiEsDWa3ITWb0dzEXl5KTY1xXyTX4Npc5ahaCq3gjsSpsFWoY
	 Ppzo3Q/4dE5GH3Iw/r95mXSTdnK7eSB6ouID+ZjL4wfy1Nq72POC+L1QWKlGPpsHLoujK
	 dkXi8GscCLUE9ubkl7pBaBpv4rF3DOCJva16KEp5atGEQQMRM3TelL6cb0Pd9uyibIW1F
	 DG0sAKtSIeRTqCMv8jw25erbw69hpTx4NmZoTGVubbSa3k6iVYoJAFAuc8gKJliS1ozCC
	 I9uVWp9VMZn9tCLqAMviaq/1rC6ZzeiOyjaFcXFgRIQ8a/qolNhN5dTL+xrIY7bFbJg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798343792;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=/1PmSU8LemoEcnRc+abURsHAAeDK+reRwfV1qUWzjYo=;
	b=KFveQFYNxAHj20XisusqioWHsGQXIntx1TM/2gwdGOTdNZd6Mg0vZuQXOgQhh1WPenrg
	 wT/+xIsAGdY0/vfNIK3jKNPacvRpRMWMnIwhMVg5n7EtpoWLrlIoWydxICyHAKlBRV9g4
	 fiS+jQLc4+ci/MfIqiF4qd3Am/6tk1NBffC/Rl2qWLuduVu5itKLgpirIrvEdtvggieia
	 LtY60vnniH9O6ATNjz2JXdYDs8zVf9fIL4nK4j7QTlpKCSJIgSFcni0W0N/ilpMsnc0g4
	 tJlVZ9jJqayZEifO+gx5KvdUJzf68E7/fg8MVpwOrqYP0/BZLViOf8heeULorp1wZHw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hy1mHaQG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8205360A261E;
	Sun, 27 Dec 2026 03:56:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hy1mHaQG
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798343792;
	b=IF29jeko9g7ty03evELE+ue/TpmfOdsUp1DqT/TdCVzzI2SHE6Fk3PZ2l325eRY7lCAQ
	 4qjakY/FdGmNmaW+YLLlPsX2iRk97DBrE5NbN3b2LpG95eXr1hZK9NV9rsgaYkjLnG/ac
	 KLG6kryjnHvMlRs3rbrVslVs63auQEEjiDz8oxmAwAUsWdHeV7aHwo5q9A4BYYxG0K+PS
	 PC1C16X29CKBTzDB9xv3/haqUrl3xAZV+GC3gMVBRDsgnWtPzNGBTF8a4ZpwgsC4WyXJ7
	 0AKnOOMJRC9YmwpM4wRStrSZxW6L8CP9juioY/bwypa+s0oHHdIqeERn9vn+F/XvNkw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798343792;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=/1PmSU8LemoEcnRc+abURsHAAeDK+reRwfV1qUWzjYo=;
	b=XhoyPZq+dKzRA8XfTZ7Xfir2oB0w37xkwCEY6OZFa7k9ZiDECtrh3PKx326eYUqbHjof
	 yag55TATAt/QCGdNipYYmtFj6yZsEQ2u9TxBgcgSl21GXlmnt2+gw5J95K/HIXc/87q2H
	 l04WdTPJ5b+D3lGYGzbbFXm2ar4+kX/i+M96a5ERvJ71ajT/cR61rzWZYWLmScDeCHZPQ
	 aMjI3vqQQgSjWptnfUmulNOLanZrKMp2CP039i6We/3dr52Hjv6z+eAwFPU6sYT9to9yQ
	 37lp/H3zTwbWP1/7DbQra+4TGmsqvIE3txj+XTIwQF0k+RaunVcZ0aLPjZ55TNHt34A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C53CF1F000DB;
	Sun, 27 Dec 2026 03:56:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798343792;
	bh=/1PmSU8LemoEcnRc+abURsHAAeDK+reRwfV1qUWzjYo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=hy1mHaQGzPIIIb3RTvuUByK6rJqycQlWDHDd7w1mjO6WaftZAg8Gxo8UGMjoHyv5f
	 R3ydkDP/hiHqt650T7Te64h0jqSDEzt3x3E49LbQnov377oONbXso3hN5Ia9Sf+7L4
	 0hjot/7sCJFWZW2lkTjRMVcY69ttVMpO7ka1AAnPupD3vUlSf34F6W/Jha4qkVn4Hc
	 j0lUOcrRS+kgx5Gcgw80cXUc/nigEjJ59xri8Zom4aWUh+x7DmCGIXigJteYBtXaoA
	 9cUXiIR6V8l6t/2ZWC74uByWKm52/edtAyOTJU6WfgyYI66qMdX4uu6M9G8J36Zf+u
	 xmLf/QpYK5Q3Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7898857F97;
	Sun, 27 Dec 2026 03:56:09 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Sun, 27 Dec 2026 05:55:44 +0200
Subject: [PATCH RFC 40/48] mfd: qcom-spmi-pmic: Describe PM6125 functions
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
Message-Id: <20261227-b4-spmi-pmic-flat-v1-40-b3488aad9392@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1619;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=DC78acbNeEmoAElhdPPYLyDkzxStrlWouY4et7LKQjY=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrMIxCwlgZx7M1Mx7w7olk8wmZT0OGin0ZIo+UD
 lpKhVyeDNKJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazCMQgAKCRCLPIo+Aiko
 1ZWsB/9BY0KrslvtQUxXLG8C8Vw3xyhsDKhTXZEV84NXHhbwPWlIIh3y7TwFE1khgrRc4O9Rgqm
 uLZizjAKbUwDLXY8BO3yxQzaBBOefV92ttPciAmA22XBzl3GWUMpe1JkZyeXIJOVow/oKBsLV7J
 e+xSOCSyylKxHRt3ils11elgyF7SN3zUTqu3kl3dBeguN2ehk2ED9Y/qMZ2J8LrNxnFdbv+6gsh
 xYr4cb43DkG4Fo/tXLoNy3pYpL2N9PYsrNANzxXvs9zQNP4bGvorazHOBwRviflIGbaxQP5Hwbn
 BGYqVKsK3hmTBRb5GOdrlBNjo+dRE1JTkiIbpMhIYTZViL0h
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reply-To: dmitry.baryshkov@oss.qualcomm.com
Content-Transfer-Encoding: 7bit

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

RB2 can't use the new bindings for PM6125, since the driver has no
description of its functions.

Add one, covering the GPIOs, SDAM, ADC, thermal monitoring, temperature
alarm, the keys, reboot mode and the RTC. The PMIC uses two user IDs, so
set their number too, instead of falling back to the generic entry.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/mfd/qcom-spmi-pmic.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/drivers/mfd/qcom-spmi-pmic.c b/drivers/mfd/qcom-spmi-pmic.c
index 50295a64b1f0..14820fa7ed9e 100644
--- a/drivers/mfd/qcom-spmi-pmic.c
+++ b/drivers/mfd/qcom-spmi-pmic.c
@@ -222,6 +222,18 @@ static DEFINE_MUTEX(pmic_spmi_revid_lock);
 		.reg = { (_base) },					\
 	}
 
+static const struct pmic_spmi_cell pm6125_cells[] = {
+	PMIC_CELL_GPIO("pm6125-gpio"),
+	PMIC_CELL_ADC5,
+	PMIC_CELL_TEMP_ALARM,
+	PMIC_CELL_ADC_TM5,
+	PMIC_CELL_SDAM("pm6125-sdam", 0xb000),
+	PMIC_CELL_PON("pm8998-pon"),
+	PMIC_CELL_PWRKEY,
+	PMIC_CELL_RESIN,
+	PMIC_CELL_RTC(IRQ_TYPE_EDGE_RISING),
+};
+
 static const struct pmic_spmi_cell pm7250b_cells[] = {
 	PMIC_CELL_GPIO("pm7250b-gpio"),
 	PMIC_CELL_ADC5,
@@ -364,6 +376,7 @@ static const struct pmic_spmi_cell pmk8350_cells[] = {
 	})
 
 static const struct of_device_id pmic_spmi_id_table[] = {
+	{ .compatible = "qcom,pm6125", .data = PMIC_CELLS(2, pm6125_cells) },
 	{ .compatible = "qcom,pm660", .data = N_USIDS(2) },
 	{ .compatible = "qcom,pm660l", .data = N_USIDS(2) },
 	{ .compatible = "qcom,pm7250b", .data = PMIC_CELLS(2, pm7250b_cells) },

-- 
2.47.3


