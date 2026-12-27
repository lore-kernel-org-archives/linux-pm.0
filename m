Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798343778;
	b=Ysy4lC9XrQGgB49sCR48GAtCCuTG9eCidwuXDJT1Dgis03kub0Qg0aRbiOT6OhEYya4B
	 H/1VbkYLC2vmLqMVnynKvSHOrB9cEgSmQfLQLMDoL1Lkjm4JBlUy5zwE7xks5LMtC+wrS
	 wO9kAd8bRgqQFEDVmKN7L4BUF4+gDYHWNBUymyVoM/qE+8hQpVKoqTHA6MD4GOfug8FeZ
	 i6/DOQ5bX2itHdMFFnZjDvroCOFqnP2OLBEP+b5N9hJE/ujeCBYjdsSrQFkSnNZilL+Ts
	 ZlVMM7dKwRO2VzN+CfCw4kfKNhrjdzuq0TPDUGz6vEuEf5ETQWeIyQL7yx4dQKJn6Pg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798343778;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=zLxxqhlUYF8uoz5ohS3FO+JCPpWuy1DhcXvvTTf0vsY=;
	b=P3JzQ5JPxS4Z+N/xE1uf1ifwUid5Mu4fPE5BaFwhN/cUybjD8/fXv/GsPExYLz8dFYD3
	 eEtxt9iKj1BSoUm+9/y6KqBHpI/Gc9avI4M9RoTWvMRGVwRO2j74ibp+80YFrAXKquEdO
	 nTo5vGcST5nY0wyjkXn8THj/w1A532K8Ucn1r0oL1NGfj/TO4+xyhNNtIWMh72OrzVZrl
	 dsvT+fr52H6JP9k0GnPN6oEDizxG5Pcu2UvxDrFy7qzU1NLLrDaXNoFp5ogU8ig9dvogi
	 YNwSFJYjM6WVgWuJT+SUo119jMdQQtaxrhRCtPobVU5AZQtI/QIqRfa242nkHy86hyQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iT9lur6Z;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A677B606B685;
	Sun, 27 Dec 2026 03:56:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iT9lur6Z
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798343778;
	b=b3PdY+QLbupe1KDX1fR0cGTHqYf5wfeVZMIV/ghArVwN6AcyH6zNUsaSijqM9vusktOb
	 oYbXYOu85whlmS4iphmo0tyUlCErU9qIFw/w0kfNnLX3k2x3MH2BctvsrawDH7U4iTK2E
	 aOW9UbEMZFJHsW1cYXtuFYiSbeVuEsQjzvtajqvqe/gw1xRfmSzd1jn0lHqxllPaRh7M4
	 Go28yUWO9CS7iv+WewIHfStxXy1eQ/Al85hwy5YlV8tg7uWsc3n/5G8N+VpP4j5qJNCHt
	 XGYB1N8On5Rfvce+Aiql0yZBS8EgrpnQ08TnSxgQZDxExD4zfmZMGk5eApu/cnUcKsQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798343778;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=zLxxqhlUYF8uoz5ohS3FO+JCPpWuy1DhcXvvTTf0vsY=;
	b=oen4lNnQDTJ48nrXULC+BSvLqoI0UjABsIhCTh4bSvx/u6CcEzxSYljJ2Giiv3jcITNL
	 0fSVa0XoSDXwO9uMaLOZScCcOUUxQjLQL8ofCnHMFhz5grmMXypRqgTNMYbmQEdca6kW6
	 K9cUwJfJ89r2MzQWVmFg9vkJjTuzzYODXjUOXq4F3RiJgp/b30+6NeGuvfcpgQ8t63ZKw
	 82jmE7rk2wlGwGOcSsWWvE04dnqp+gEoFfTxMoU6VJ73iHsHEkAorTu05CS2MjpFexp6e
	 Sm2lrs5eVLuQcXK1LBlDmoFuMRVnJ7ZqkmA9fAFo/85QqUFlSiU+sPnUQEW/YoosWEA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3A7401F0154D;
	Sun, 27 Dec 2026 03:56:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798343778;
	bh=zLxxqhlUYF8uoz5ohS3FO+JCPpWuy1DhcXvvTTf0vsY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=iT9lur6ZA4Inl9ROLn6CV2V1+uMxdAxkUxBDDG4HrULgD2o6atrOLlKkyrfW6fb8+
	 sIY2yH0Y34V3G2RI/IIfwqD2bwcoGLb/mfYY4xtD6+YirzniRSPDBD8gfAG8QJmG4N
	 MdHn6buPucwfWiae/YF8qIGYH9K/HlU/qJPElPr+7dU2jqPkvwEMAotEOylqVKV7RU
	 ZGzJCkX0799DKQB2jRiZpzQ3Jl+kqLiZR3mxNxt7UOlcd0F2W2Coc9yj4tKXB+34Pm
	 0bpSWEzaQGZpWndYl0hlZFQPIBOKtEUZ5glFhLAkrsFE2KexqYSlpjgFd8Es7wH8D5
	 GRnq4uSxwGl4w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5228D57F4E;
	Sun, 27 Dec 2026 03:56:04 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Sun, 27 Dec 2026 05:55:25 +0200
Subject: [PATCH RFC 21/48] power: reset: qcom-pon: Support devices created
 by the PMIC driver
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
Message-Id: <20261227-b4-spmi-pmic-flat-v1-21-b3488aad9392@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2568;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=s2Pr5WvPswMisHE9ER9WTB9DwhmFfCQD7/AyNCypCwE=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7ZBj4FQgcCvy7zCYhZs2efchV+qvnH57sZSdP+2jqTqS
 asZR+d0MhqzMDByMciKKbL4FLRMjdmUHPZhx9R6mEGsTCBTGLg4BWAil/zZ/0qtiSsqnbp/y64A
 vY6wla8EmcM1qypSXglYdXhyeObJ/wxfsaRj6c/TH/gOMd/Lt+UXyz0/qbUnxWBxwm6bB60Wm5R
 +ljdkrzuq5VZndC5x5f0ffZavVs46tEjoCv+OTz+kAkxtu3t++LB55j3Zq/Y8g312mOvHvwczdv
 mHuIofmDf3+f9umehLdcX3tb5UH7CZ5pvHOiuyUtdqibnPsceGgt95vz/KiVvAWvEhlfNRbtZvk
 3l8HmqlTQlcr0XaGxIsqjfq3GFrtOFrVkh4yeXD9HfTu2gbl4rAA1VHbod0uJ73ruvVWunmmd18
 eO/f/MSF8U7f2HyMfinm1rX3n7xv3TCxYauUc9au7D0A
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reply-To: dmitry.baryshkov@oss.qualcomm.com
Content-Transfer-Encoding: 7bit

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

The driver depends on the device node of the function for the register
base and the match data. This prevents it from being used if the
function is instantiated by the PMIC driver, as such a function has no
reg or compatible properties.

Use the helpers which support both cases and add a platform device ID
table, so that the driver can be matched and loaded for such devices.

The device node might be shared with the PMIC, so don't try to populate
its children in this case. The PMIC driver creates power key devices.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/power/reset/qcom-pon.c | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/drivers/power/reset/qcom-pon.c b/drivers/power/reset/qcom-pon.c
index 112d1bcefedf..600d08a9f6b5 100644
--- a/drivers/power/reset/qcom-pon.c
+++ b/drivers/power/reset/qcom-pon.c
@@ -12,6 +12,7 @@
 #include <linux/reboot-mode.h>
 #include <linux/regmap.h>
 #include <linux/spmi.h>
+#include <soc/qcom/qcom-spmi-pmic.h>
 
 #define PON_SOFT_RB_SPARE		0x8f
 
@@ -73,7 +74,7 @@ static int qcom_pon_probe(struct platform_device *pdev)
 	if (IS_ERR(sub_sdev))
 		return PTR_ERR(sub_sdev);
 
-	error = device_property_read_u32(dev, "reg", &qcom_pon_regmap_config.reg_base);
+	error = qcom_pmic_get_base(pdev, 0, &qcom_pon_regmap_config.reg_base);
 	if (error)
 		return error;
 
@@ -81,7 +82,7 @@ static int qcom_pon_probe(struct platform_device *pdev)
 	if (IS_ERR(pon->regmap))
 		return PTR_ERR(pon->regmap);
 
-	reason_shift = (long)of_device_get_match_data(&pdev->dev);
+	reason_shift = (long)platform_get_match_data(pdev);
 
 	if (reason_shift != NO_REASON_SHIFT) {
 		pon->reboot_mode.dev = &pdev->dev;
@@ -96,6 +97,9 @@ static int qcom_pon_probe(struct platform_device *pdev)
 
 	platform_set_drvdata(pdev, pon);
 
+	if (dev_of_node_reused(dev))
+		return 0;
+
 	return devm_of_platform_populate(&pdev->dev);
 }
 
@@ -109,7 +113,15 @@ static const struct of_device_id qcom_pon_id_table[] = {
 };
 MODULE_DEVICE_TABLE(of, qcom_pon_id_table);
 
+static const struct platform_device_id qcom_pon_platform_id_table[] = {
+	{ .name = "pm8916-pon", .driver_data = GEN1_REASON_SHIFT },
+	{ .name = "pm8998-pon", .driver_data = GEN2_REASON_SHIFT },
+	{ }
+};
+MODULE_DEVICE_TABLE(platform, qcom_pon_platform_id_table);
+
 static struct platform_driver qcom_pon_driver = {
+	.id_table = qcom_pon_platform_id_table,
 	.probe = qcom_pon_probe,
 	.driver = {
 		.name = "qcom-pon",

-- 
2.47.3


