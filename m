Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798343771;
	b=GL0G2dTNoW/zuT9fAl4U9azDC4Ei7ZxhXytxEmo6EnIHmA7LZJsLXu28iUAHH+GYfLjW
	 STlL28BtHU20XyheZMMBByC9xxiCkEsjG2WD7AMQ+DOIJzCilc8XQ2PZHTtbSbb2hYkA6
	 eClVIhMshwQWFOLRP9373chDtGjt32HXQ0lEJsaCWC4M9S5sSwKfMM0xTQyIdO9It298C
	 okbCnczVKBq0ig3oRd+A1QkR8GxBM6qYxMZhhnxGvCHcHVFMmlYSx2khzoPvmfG++b5i/
	 rz5qIAQ24gc4ldNaPv4Ls5Eapk8xWXZzTK23EknYiUAUSIkQuuVMNcCLGLJrrEzQKMg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798343771;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=UxJNc8ZwfLfAMEGsj+YZnGCiFt2390sBwBsKgKeRXBI=;
	b=OFSeLnkYKBDi5zHT/QVbo/iiqlLqWs5N9T7lrU2zdeQyWo0f4UOJYjFOMiQb+qyMGRGd
	 cw1UZqFowMaks955EwbINNbWspclcKM26z+ciSgS/0cSkRlTY3rpuXlVp3wc3BY3aLsZF
	 jNLiaoYvra9v1XBMfHEa0CpEz7wlUzjoZqMO55YWOOxRlBxgd6yvPmJ4LUDmE3ELbuXKb
	 Skix2my9W7h3H0jPFPP4JbLTJ5qHlIzFhiuEZHd3+ixqYmliuf3n7xSLa1oS5saopwCEt
	 BOhsJqhiK/4+nzujHmkGXsIFQNOKhLLrBdxYiBd5PTTmo/Mv+nVm0qkdQTbnN3W374g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CH3Q1e7U;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EBEB60A5BDC;
	Sun, 27 Dec 2026 03:56:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CH3Q1e7U
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798343771;
	b=wWDzce5SUfxyGwb9ocHIwAW+/f6iU99qUyscAC64+r0rSbfrY+lcG6SIIaSUELaRzs8w
	 zoH/slRFaN94i1lGFQJc38A+qOFw6vLs0SkTn/4Uytd1nt3D840hSFD6bYY6yXvj+2HTx
	 qqPsItwZheHh8H4jS+LL1hQl9+uRmuyKt6bnhIXfeNFXClBou+F9d5/rItF2EN2b1QPBI
	 5BLBU9A2IG1gdlmU58RQbzTTDV1UB8eYBf/O0snoprcAD0jqpdtxVS7tezgAAInSCrDPh
	 fiGU0pS9HGyw/zUi/1RVnbpL/Yxd2nVmTXHzWPij4P4RYAefDMB/5uu5hdwyCXmZngA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798343771;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=UxJNc8ZwfLfAMEGsj+YZnGCiFt2390sBwBsKgKeRXBI=;
	b=p2Bm6Kjx7X+T8Uw9+TAE26+c7DNSbWgbXLp6WxJumtBhXTHu9EXm6Kw4nQIRUL7eKDTA
	 T1Hq2BJWNuBZUsFen/kwn8jgN9oqpPEsqpznEIJt20VNeStr/b2mL4UyLILAZgyJtSmo2
	 y8COpgHI6osm0k17arspYqiwcTOwnSEg1jr/d+4hppDT6Z9ogOKAbDaZLBXy4gdLh88YP
	 +3mZ9EswmPZSsU5EWasleALGcZWXbSAS3rhrOw7IbPr/1lVioNLs/f1Y4Z5/e2cjkf0jT
	 5vWkGBbdJ6X9GzvMG3ShpR6X2QxYlUTlKZ+k7rO8elUau2uGLY/jj3q/m86/gjgSXow==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 42E131F00AF0;
	Sun, 27 Dec 2026 03:56:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798343771;
	bh=UxJNc8ZwfLfAMEGsj+YZnGCiFt2390sBwBsKgKeRXBI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=CH3Q1e7Ug7MsAi2a3IiLQGiXzeU9dSvwJ/mY5URWzzl+d8/0a2AKgJ7hs1Q/OLuue
	 E1pyJf0CcaHmugv/7bhnHWUJdkrpKXjPH4Jv9L5qjH3aE1xTVJegMueCYUjIUZnqUI
	 thb9/eJQKbPqvtGXtpRg4FPJ06tp7cW0OLTtpFlaCETd4hOMUjcpQAlkIxwgRMkM/6
	 lriuQI5xq4UgCxP7DzdHGDOAxt+JfUoNmtEqkgHV+ZL1TYrWRZZV4aykLirB6hG8Nt
	 9WT1vJfrwQxerzaQxwBcMz+7ixnje0GJAxmSKAdx94EULgI7Z/236WREltedI+W1hU
	 ik2qgTjhl5ltQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id CCFAC57F1E;
	Sun, 27 Dec 2026 03:56:00 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Sun, 27 Dec 2026 05:55:12 +0200
Subject: [PATCH RFC 08/48] soc: qcom: spmi-pmic: Add a helper to get the
 base of a function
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
Message-Id: <20261227-b4-spmi-pmic-flat-v1-8-b3488aad9392@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2127;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=jVSguLv0JrzjMLtxhVS+se0xgincqLTwpuAYmY8SQls=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7ZBj7Jq9f+OXHGF0xrvQ0pTIrujNk/3iNtx3uq7rpTqA
 9bsj586GY1ZGBi5GGTFFFl8ClqmxmxKDvuwY2o9zCBWJpApDFycAjCRqBwOhn55+4nMPJ+dty1m
 mmV/Q8ugaY/9YR5W6wMmVauWTNH41bBn6fVoy9Mtt6reFxkFzyhq37rk0Z6lntFPtnc+XxdtEr9
 yDd/ydS2iL9l/XChsUIi8qnontf9aavFj/9xpu70f7Jvxpcf5rvmKus03C8wu3L6jWCf/dsGsL3
 a5laob16VP6Ey0q8pjCGvXq9mX5b607+c0vq+1M75zrWfSZN2x0LrXzr9tSeOKRZ8F5s409nT7f
 Vjf+7nRaaHCpY+OPfVKySrZtbTgt2vtbFZVPtvM6ZM1p5/yigr4cCBQk+XpinUOJV3FlfFJ/sfb
 IhO8CjpumoQ//+dxw79dNG8K4xPNjhpD442iHUb1hVJsAA==
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reply-To: dmitry.baryshkov@oss.qualcomm.com
Content-Transfer-Encoding: 7bit

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

Drivers for the functions of the SPMI PMICs get the register base from
the device node of the function. If the PMIC driver instantiates the
function on its own, the device either has a node with just the board
configuration or shares the node with the PMIC. In the latter case the
reg property is the bus address of the PMIC rather than the address of
the function.

Add a helper which gets the base from the resources of the platform
device, if there are any, and falls back to the device node otherwise.
It depends neither on the bus used by the PMIC nor on the driver which
created the device.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 include/soc/qcom/qcom-spmi-pmic.h | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/include/soc/qcom/qcom-spmi-pmic.h b/include/soc/qcom/qcom-spmi-pmic.h
index 997fa18d70fe..29dc46ccb5de 100644
--- a/include/soc/qcom/qcom-spmi-pmic.h
+++ b/include/soc/qcom/qcom-spmi-pmic.h
@@ -7,6 +7,9 @@
 #define __QCOM_SPMI_PMIC_H__
 
 #include <linux/device.h>
+#include <linux/ioport.h>
+#include <linux/of.h>
+#include <linux/platform_device.h>
 
 #define COMMON_SUBTYPE		0x00
 #define PM8941_SUBTYPE		0x01
@@ -85,4 +88,30 @@ struct qcom_spmi_pmic {
 
 const struct qcom_spmi_pmic *qcom_pmic_get(struct device *dev);
 
+/**
+ * qcom_pmic_get_base() - Get base address of the PMIC function
+ * @pdev: the PMIC function device
+ * @index: index of the register block
+ * @base: returned base address
+ *
+ * Return: 0 on success or a negative error code.
+ */
+static inline int qcom_pmic_get_base(struct platform_device *pdev, unsigned int index,
+				     u32 *base)
+{
+	struct resource *res;
+
+	res = platform_get_resource(pdev, IORESOURCE_REG, index);
+	if (res) {
+		*base = res->start;
+		return 0;
+	}
+
+	/* The reg property is the bus address of the PMIC in such a case */
+	if (dev_of_node_reused(&pdev->dev))
+		return -ENXIO;
+
+	return of_property_read_u32_index(pdev->dev.of_node, "reg", index, base);
+}
+
 #endif /* __QCOM_SPMI_PMIC_H__ */

-- 
2.47.3


