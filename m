Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798561168;
	b=Ybgvjqbb2LEHnyrmUeZHNWttQZ/STm/TJtIMSbitKQ4WvZwIsZVtOjTfJOloWXy3jJ0v
	 NSAuWDPMIWAmkZHMenyPaMK7GJLHk4Yc/dzOaYv3taf5UeEeMNq/V0OkzvIQ3HMvQMM8e
	 8SKQ+7WYcav4gmIIB4R0Xs/33b450+PG2um3ClTFyGzaZHHXbREigE6qFNUtKskL854L+
	 k8Ei5hBBxs0EJuVvFrAHZCVbUbsxeQedNHUhBcOZ6yQO0mTAN+oiGJ7JB1TCLmGBTZzgN
	 lND5mmGO76+6msIJH5K9Z7aAIkN7MZB471I4Vc2gIXr1FIkpkL48W1YVEMSklyB+e0w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798561168;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=UxJNc8ZwfLfAMEGsj+YZnGCiFt2390sBwBsKgKeRXBI=;
	b=YlpV5nkABvuziZoiIqp4uKtEFKo8tCMokmj986zgqIv+xQZP3sD0NXc5pd0RpPukbCCv
	 M/APVftHG1LyUuroRVdB+vDQR1OuIf3P+CkLhN/I/j0LuZrq81M3+Dhx3z62pId0A0Xcd
	 E2hX50ZVQsUiSHzhOfRcjNmG2KP2of09OE7+N6j9kXt+pZsLCz7RLTTPrgkXAF0M2YwgR
	 hRYrI3umGl75vMCEN6xNXkxSsrb8I4xqfKsoSUCUpWClZ2qE87vHj1m1YKx7K2yYKzx4X
	 9pu39qNFJVa1wVp5kVLU3Ny7XlVYbDYtQOyOVYxkdPOFfbEUnzcydZ4zz/QyI+r5E4A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CMQ+xpMQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B2C660A381C;
	Tue, 29 Dec 2026 16:19:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CMQ+xpMQ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798561168;
	b=vKs9RRERx75Z6EDu2uNyoSy9qWZJ4BB8VGJuN02AcGxDKbJE30+7lfTRlMPO3ZA7ru6r
	 0GJcwEzqIjT3rdB0FaL6ZmQAWb+lU8fbBSbJYkrghGHNc5gWJ2H+aCMzLD8HV3ALnb+eK
	 TJkn6N/FQjYDe7CSXR9wDrsBEwD7I8m7NgCmcPiF5mCpEfHv5SHL+mMBky34fEdIVfQ1k
	 SQzMN5HM0haiXk30Xv+jtsHs5sVg53mBlU65bfn+s3hRkFLrrtf9+ZeNu6rA/921E55YK
	 l+hrx7Eg9eVVKSBbQLv1U5EmFDVxNEqK7VKpY9zs4MMyBNrx0bFr4PWTwSODARfO2Sg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798561168;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=UxJNc8ZwfLfAMEGsj+YZnGCiFt2390sBwBsKgKeRXBI=;
	b=XQQouR5YPJQ76d+GR9Bwr2MsN0dROMhH87YNfIJ3kVm4WBDxTmqp7PFPmJhZZKXF88wL
	 F9FCJejr20jYUb+3Z4WuSBh55xFaCLRLRZ2I7MsXDVW6z7ep1nA+W7y2rT9SOOoM8lluQ
	 FLS/PI+6y3XgZCbnSocsbrO1G9B9A8ppKzlhntZKVgSnRXSj+wmGPpLYWwnHPml50Sext
	 S34x4YpwNE+OAH2oHMd8KD81QVxqFjBxnh2osqVM+3EHT4NlcmYzRsfESf4cSjujzVYTY
	 xgXf8sGhiZqJcr8Ywy1JhFuTF8/PLQzyspRSAOz7Dlit9HVZsjQR7h3sF/SjNfnfQ2w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D04BD1F01551;
	Tue, 29 Dec 2026 16:19:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798561168;
	bh=UxJNc8ZwfLfAMEGsj+YZnGCiFt2390sBwBsKgKeRXBI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=CMQ+xpMQRU18W9L7ThLJ+1uKmjTfjjmpoxkKm2EBDKw/7db06NyMplFo8cZB6UwMI
	 CFJWuti1AmsWYwXTMBl1tqtJd3RZpa/I/oc78AKABwdDqm9VT/Ho33LGEgkqx3Nzht
	 TdtqOIYMSwIBfy8MtXJVvAHkrB6SfOLlo4UVDrYWT0kKUUZ818E5VBHC12Cfw/DqYP
	 kiny9sYWTgkSLgewyLwKqyWZJMXmRf3CWMEoxzqRnfLhyp0Bd7BLFMRHnhlZ+vwMb8
	 FKHBtZbjZLMHAv5hX3ggM3NtLvgi9G4xea/yqZpQr64hHTIwCN3VAyqDDVmGfdjboM
	 fy0dgDSxGlJEQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id F1D8A58785;
	Tue, 29 Dec 2026 16:19:15 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Tue, 29 Dec 2026 18:17:09 +0200
Subject: [PATCH RFC v2 13/55] soc: qcom: spmi-pmic: Add a helper to get the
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
Message-Id: <20261229-b4-spmi-pmic-flat-v2-13-93df25316059@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2127;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=jVSguLv0JrzjMLtxhVS+se0xgincqLTwpuAYmY8SQls=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrM90weWTliUELuiZ1R31zRglLPIzd1Tm/0+/HL
 PpeSPRTSviJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazPdMAAKCRCLPIo+Aiko
 1bqXB/9QV0nD358//ipakpXJVuvQylyGFMTxhCNXf5Skq/+lgWKoVJN3MlspQ3TOMiTtNFJqGRy
 PY42RUAmkAox/cufyY8t5CMFprFSjAg1Guhp2z/kac8dPX8fgIn2/89vb4+9juvTpt7h+9Tdfc/
 ZTjjyLdlmdo8B47/KUFCRvF/gZHquLPv+UHLgmKHmdgqzpw/g5y+F3le2xLs+wmptxJzs3cnYCt
 v0fkSSZdiNdOEKp8wNZEpxGT0q/sD0uGQtJGl6YPW5Nj1HsmjaxQRAUoWOdDgxsmukTGe8NZWhg
 sh2EuqWx0iyP4yazhSRCcmA5H43DtUmPW6Mqn2w4zDpG9cIZ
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


