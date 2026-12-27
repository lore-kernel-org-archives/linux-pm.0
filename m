Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798343791;
	b=uerdmGMEbK/6Pc8B3yJK4Mv/Fze30s93mrAV7eBH9zaIConomHzKceUfcdNWB7toIyRD
	 Ws32W+rtbxvoXsZWtZ8QAXc/lcklMQLiXtxx2GmrJHwZvAFhGBzRi5WDb12Z1IS9CwfNx
	 hNnlQi21IRLR6gAm2keIkaWjcAzp9lQEqDBQHDOZLZIqGpzsumPjIcxlhdgjnvOLEkueU
	 5AyuS+pec31Ae3xFNTakxUpGUgeIQmbcMLOu8RxBUL/EYYosD9pSl2+Y0RvJ0kN7acpFU
	 BtbBWDrKox6BlYAk4xEecFHmBzRJyxSydhfk8SaUpFFRaKLIQNDwB1kBC6kj+ocIZ9A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798343791;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=/EG3OtGcg720J9rdJVnXsQBiQW/5E79D62+kd2WQZDU=;
	b=38W9icYJD7tvqGVH3YsbT0cgirR5afLNRPtzXUsH0OqWqzQR+hGpylHjSbhVx8nbHcF2
	 lpAsxibBh6CRKibK4XX/jYD/4TgIKXQF9wf2HcZY4zahamRPAqUlZLls0g/yQ3gD8ZAAa
	 6Ct2jhBPhmetTyxHU4R4f1Th9ghCUn++i5cwtEdOvNBrPDw2EOPRxHYuC5Rk0zNprzoIp
	 s+3QutWsX+drw5bbbcUENXNPgkbkUoS3T76GVtsSC8Y+zOQBmYyb3RejPAYm3ZOqOlB2y
	 wtgzqmNMCFgqgl5t3TQd05wehW2I5JV9UIf94HA4Wy18SDBDKiS5yMMStLLqShG5i2w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZFN+u0+1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAD5B606D6CF;
	Sun, 27 Dec 2026 03:56:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZFN+u0+1
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798343790;
	b=dMRVa4pujJwzXwgQ4G/tqioRw6y9dOx+KAZpA/DcUb1yCgRHHoGX+kTyzjeaeuUt+wVt
	 XWYNZqYxAIxp0+ekJAd8r0B3EnZ/SoxdEdK2EFtVjsm65W1GngYIghPay8JwevHo2Oaqw
	 r1ESioV/0yuPRpC8tNzBhiXQqFoHuVPG7pnn1dsGVWpYs2WxS2d+T/izjWHssCFZcUpar
	 J7FVDS70V7/VSDBr9jNdXFZG27cGV7UzcTpjsKo+eOQfZ2ddujq0tyNu/sh9du0EpEZKK
	 mHeNETdyxcmxGJ31NgABRVQEfpoU4WfyDNqz/6/a6wbNvm8B5j1tRrOlxoTSeR9YqTQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798343790;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=/EG3OtGcg720J9rdJVnXsQBiQW/5E79D62+kd2WQZDU=;
	b=1koReO3mzKCW5SuRyS8QrjUCO63BgAL6/WKBLXaPvC4zqXJTcM5gcwHrtpSvEPJ6kthl
	 bV3kj40UcfOmkdD1FkJM06P2JJvq3asgHOhqbgUiyeFcchyYbtxrBdPorg+pQIbo2dP6H
	 JvpQ8TJd6dUxteau8daRo6Uk5jrhzTE57L2k2JGA9o94a1VGbrkvkElRFZpeUI1dmV2jq
	 Md0HtsuomgS/YN26JFQjUkejVP4nDBhhjceBKNTME66nJ2CzSDMyjnlYz39aQg5e8xveg
	 V3ayksvay8Se/1Fh9nbRIIYYdFM+xrfEvtlNPVmsaEK89DHXb3Y2VsDUQGDx+HS0HeA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 397F21F008B5;
	Sun, 27 Dec 2026 03:56:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798343790;
	bh=/EG3OtGcg720J9rdJVnXsQBiQW/5E79D62+kd2WQZDU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ZFN+u0+1sdfApkBB80lXJv0pXQDIoEo/rryTB/nY6FH4Mx7S4gSjfr/CgEulOcyIU
	 JLCLKIChbIdiYW2mEferJKQMRJX7EZSdIO8PoFCfl5ZZ6Y5F/st/r1SKbYhAj5XgSl
	 IfCi1DWUnhc/wChqGE7bFimCNALIs5KxzizxsUvY4rCSYG9ywnz0+3hU6Lk5wu73jF
	 AOBnSLFGufeagWxt66zJfp4KTxji0c2jXV6003sLJchwZGpA1dBPW/ZWxHtg67kDwu
	 VWLjfIZUSEK1LMj90YiVQOKETNmnt29QjDjk4eRboONywGA94zc9K5kgk3qceLQoe3
	 t/jByrPCC4kXw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id EB04A57F90;
	Sun, 27 Dec 2026 03:56:08 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Sun, 27 Dec 2026 05:55:42 +0200
Subject: [PATCH RFC 38/48] mfd: qcom-spmi-pmic: Describe PM8350C functions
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
Message-Id: <20261227-b4-spmi-pmic-flat-v1-38-b3488aad9392@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1541;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=V4LFxMdSTm9G2jnYleKnbaO+a+GkZeVb3iyA4/5avss=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrMIxAbbD3r52uPo11ztuJBLPn8RHKnHUu3Vm/n
 4JNjOD/N2GJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazCMQAAKCRCLPIo+Aiko
 1aCfB/9ps6aO8VeFtaY5u7ejgOHb6KZaqksYGCu4gywqoAMHYKunL0c3pGypi9FZ2OgIjePBToA
 pn6fjPySMFdKl5JKsBVrKi/d1qjs7LUQx6C9FWRTDoAfw6IEHTxU3s+ZR2Bc+MF5dMe2wDReYyF
 UhqVhBts+7S61EGUnZdcEZ1KjFW6KSbBKR7ZTZ4cA2sT8CwjJXQM5JwdKPR/KPLYMU8ZAQ/q12q
 NyaNkS7yCqHvfdXwcySFAtvWbOCTyQh0jq9dmdRY7QBVOAx+ER/Di2JXqNnhLihBa+bug42OlK8
 LOSz6rgDpO7Z8rMFarydjHVHhGQ6RG6dzRU4jZNtImlqJrb3
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reply-To: dmitry.baryshkov@oss.qualcomm.com
Content-Transfer-Encoding: 7bit

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

RB3 Gen 2 can't use the new bindings for PM8350C, since the driver has no
description of its functions.

Add one, covering the GPIOs, the temperature alarm and the LPG. The flash
LED controller is not covered yet.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/mfd/qcom-spmi-pmic.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/mfd/qcom-spmi-pmic.c b/drivers/mfd/qcom-spmi-pmic.c
index db28d3815a23..f75af16bd746 100644
--- a/drivers/mfd/qcom-spmi-pmic.c
+++ b/drivers/mfd/qcom-spmi-pmic.c
@@ -275,6 +275,15 @@ static const struct pmic_spmi_cell pm8150l_cells[] = {
 	PMIC_CELL_LPG("pm8150l-lpg"),
 };
 
+static const struct pmic_spmi_cell pm8350c_cells[] = {
+	PMIC_CELL_GPIO_BASE("pm8350c-gpio", 0x8800),
+	PMIC_CELL_TEMP_ALARM_A00,
+	{
+		.name = "pm8350c-pwm",
+		.node = "pwm",
+	},
+};
+
 static const struct pmic_spmi_cell pm8916_cells[] = {
 	PMIC_CELL_GPIO("pm8916-gpio"),
 	PMIC_CELL_TEMP_ALARM,
@@ -337,6 +346,7 @@ static const struct of_device_id pmic_spmi_id_table[] = {
 	{ .compatible = "qcom,pm8150c", .data = PMIC_CELLS(2, pm8150c_cells) },
 	{ .compatible = "qcom,pm8150l", .data = PMIC_CELLS(2, pm8150l_cells) },
 	{ .compatible = "qcom,pm8226", .data = N_USIDS(2) },
+	{ .compatible = "qcom,pm8350c", .data = PMIC_CELLS(1, pm8350c_cells) },
 	{ .compatible = "qcom,pm8841", .data = N_USIDS(2) },
 	{ .compatible = "qcom,pm8901", .data = N_USIDS(2) },
 	{ .compatible = "qcom,pm8909", .data = N_USIDS(2) },

-- 
2.47.3


