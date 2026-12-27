Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798343785;
	b=iHI1KVph7BT+PtD8O2WTnUeUK++Lq+PXTklHUWo56jMgYZvv4IDoyyKl8fRcOM3M/nM9
	 9JkL3qkLHhuc0DNx3goOh6HaEVj2za2d6Yf1baOJN2jHl0hlQ2HtHjeVbUnxSrzxaKvrc
	 q2POTUkysuHnjn8gJgE64dGgwTsITJ/vVzkPsb2haVjbaDc/iyjqQ1qpU5YYbAFg6fczt
	 54zLxXC7JNN9j8l/lqSae+Gev/OaMmirTNcXtYv67wlVS5D1GqPxI6sQ64fEd4RXh4KDm
	 gl7AFzWYuK6adFwATbF5XYsUtm3dBEVckwfQ6+iw5iV18iPA0Z21YOI6eJ/yQ5g13sQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798343785;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=y2UTfucJ+6aaycX9BaeAoD0zv+JivyVy2k9P23yp5Dw=;
	b=reoTtGQ+Ix7s1BWmQ+nutqH2VLwMHIvlkzEYDF0eJZXwoE+GD71NF1ImaOERtNBJp5z4
	 ikuGY8GeRPOVXLYOAGCHsSoVGaqzoVXMb/rWYJqEYnYJf6z+HOeKMfe1d0m2ALUINGSK6
	 J3Dld/Py3IcVgmyUHu3vuwDTiNDDtk4W85xE0eCumNWelyLA0s8cvUvJxh2DYkJN4yk1E
	 DSdep8CrkDe2ICmzsj54drZqicISwaChar7Otbbvfw5cba0yiAqJV/qBrfByyzJIZYuZP
	 +TcwudjNB6n0Q74PHzNi9BE9CVbZ8JwfH5jRXwEP9AW6YvM0EgqjFPbEpuDnECKH20Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XaG4qij6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81CD5606EC1C;
	Sun, 27 Dec 2026 03:56:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XaG4qij6
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798343785;
	b=MfxA29dzrpjCU0o8Qqe47lUiLdI5D3sDpV2J051yptgOawtA5/hIFsrW69ka0piyw6fW
	 7hAAgyclvn1Y2+KkxEPufKV29FzxnH5x5pZCQWPa50JgsZ1pnHnfKR/BTtPUV3/ppM+vr
	 E42eQo7jkgupEOhWtiUB4e/VqWYIMM6XjgGFtzb0FclTZbjrkfY2zQEB9jvMGSNGECjo7
	 BXky6DXag8ep+QXXHCAUUakEtrRCEAnzpaJ/n4FRV1Z9+SHU4BbTZ3vXnY/Wn7ePcX95/
	 5fELUtKPTTbWQh3W7EquQVueoLyM8UaA72CJ4XWNNwC7ACQrVbUkCQ53GTsQMvRdd+Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798343785;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=y2UTfucJ+6aaycX9BaeAoD0zv+JivyVy2k9P23yp5Dw=;
	b=sx7j9seNgEYjFiLCXhadEsspVcYA9VIiZAObkgYmiiUQ9VVQUpJm4AMBNc966fqaZ9kB
	 XLgvq6SFklA6Ql8UUo4VkhHuw726odLUEe6w3TNRXhATqGfkdpwmEg1W3N/9xCZKcOSPL
	 QykGypbA7KgpFVvCPcR7MpDJtuvEONF05nmxRJr9eD1AYx6oNR6jxxSNg62Fg1liN3N/3
	 Q0FeXaciCxWZbJKcHFgmmvw0hytIvPbIClXyv1z9OaAShFfkQ+SbfHj5Y6lmnjamLa00O
	 P5LQI7K2vtjbL8k2wo3EKmoN7Zw3q8vMzNg9ocPqeQWuCfx8hvlpCpoWZ6MP40uuZ6g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A4D5A1F000E8;
	Sun, 27 Dec 2026 03:56:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798343785;
	bh=y2UTfucJ+6aaycX9BaeAoD0zv+JivyVy2k9P23yp5Dw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=XaG4qij6C/Po001GLY3mBxALOOfppaRElAIt6jMJ+IDecorfAAdA9tj40xN8hgTAj
	 W4qoYWZ5FdgBPZpvhtwXul7nsiYLLIBmjU4TsAIsioJelCuzQiPA35V8ePfkU9YkDe
	 zTHRm4v24sO8jCfhjrP2sRbFC+DIR+UZzSn6ltw7sGBi65MJW7jdmpz+DItHj2Z8an
	 MDWlWUtVgRMMIDl7PLvy2vOU8k68+5Y8Fhq1rfRUYb6k6EGi7Sk2/jMbuLss5bZ24O
	 5QRjUJdEkJ/TIQEorosGuDqjqunvsxHJburlPdqWx4K4uyYMx8kv7hDvDCcMVXjFWM
	 gp12/FolEzb/A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B9FD857F47;
	Sun, 27 Dec 2026 03:56:03 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Sun, 27 Dec 2026 05:55:23 +0200
Subject: [PATCH RFC 19/48] iio: adc: qcom-spmi-vadc: Support devices
 created by the PMIC driver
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
Message-Id: <20261227-b4-spmi-pmic-flat-v1-19-b3488aad9392@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1982;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=iUu73kE7sHuvypCTD2VPxLS6kr692vtCDkrR9oy+gq4=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrMIwu9Fjp4RMOej7VevjcA1OyKD0jIDZxv8dor
 dPf9342EIiJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazCMLgAKCRCLPIo+Aiko
 1XvWB/sHDNqrMltMXXKFcnVo0XL5RFMj7DXvJH68WdPdcFdxVVF8uSseLtOfVLZYXYnbOgt8RVp
 P+39Ht4eOAZTFr4lhbhn0BlVWqwgWLGWoXNj84AJa21awbqHuv4yjnpPBn5Ya5kxAvH3/wQQlcg
 TUmgNf2fbw2vS5LvBwC3M0nGGg0YNCfZ/dsQbdLV+jfrnNUDNJNmdA0o1nsBd1DqH41WYLgx0bB
 cYDuqkRq4z36uB2VCfhu0Ec4Pboxwbl6S9wiVflFueyyx67ko1CPzDYMl6OUJWKCzC6d1irWHad
 8SSxWShYehDfKaGpCVh8mgPuyJMP/S6dUKqGzvc3N2Zz9/IR
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reply-To: dmitry.baryshkov@oss.qualcomm.com
Content-Transfer-Encoding: 7bit

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

The driver depends on the device node of the function for the register
base. This prevents it from being used if the function is instantiated by
the PMIC driver, as such a function has no reg or compatible properties.

Use the helper which supports both cases and add a platform device ID
table, so that the driver can be matched and loaded for such devices.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/iio/adc/qcom-spmi-vadc.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/drivers/iio/adc/qcom-spmi-vadc.c b/drivers/iio/adc/qcom-spmi-vadc.c
index ea7571c5cedf..37378c99df67 100644
--- a/drivers/iio/adc/qcom-spmi-vadc.c
+++ b/drivers/iio/adc/qcom-spmi-vadc.c
@@ -19,6 +19,8 @@
 #include <linux/slab.h>
 #include <linux/log2.h>
 
+#include <soc/qcom/qcom-spmi-pmic.h>
+
 #include <dt-bindings/iio/qcom,spmi-vadc.h>
 
 /* VADC register and bit definitions */
@@ -873,7 +875,7 @@ static int vadc_probe(struct platform_device *pdev)
 	if (!regmap)
 		return -ENODEV;
 
-	ret = device_property_read_u32(dev, "reg", &reg);
+	ret = qcom_pmic_get_base(pdev, 0, &reg);
 	if (ret < 0)
 		return ret;
 
@@ -934,7 +936,14 @@ static const struct of_device_id vadc_match_table[] = {
 };
 MODULE_DEVICE_TABLE(of, vadc_match_table);
 
+static const struct platform_device_id vadc_id_table[] = {
+	{ .name = "qcom-spmi-vadc" },
+	{ }
+};
+MODULE_DEVICE_TABLE(platform, vadc_id_table);
+
 static struct platform_driver vadc_driver = {
+	.id_table = vadc_id_table,
 	.driver = {
 		   .name = "qcom-spmi-vadc",
 		   .of_match_table = vadc_match_table,
@@ -943,7 +952,6 @@ static struct platform_driver vadc_driver = {
 };
 module_platform_driver(vadc_driver);
 
-MODULE_ALIAS("platform:qcom-spmi-vadc");
 MODULE_DESCRIPTION("Qualcomm SPMI PMIC voltage ADC driver");
 MODULE_LICENSE("GPL v2");
 MODULE_AUTHOR("Stanimir Varbanov <svarbanov@mm-sol.com>");

-- 
2.47.3


