Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798561170;
	b=mTYsF4CxLfOlqw6T1Ddt4PLzo0AoOe4IHfCEQaU3XQ/4QtqUM4S5zN3WkAZXnK9DEcsi
	 AFlVksiX9JKQNl9TwuE+W+405DmcpqRhhHpboFXKy5cOjElzrjraEBOYGxifNTwXNpU6c
	 OWZYw7AQTusYLaOKG0Jur4owPj/oR7OSA12cgsm4GPm55xaW2AGgwrnJ0UKVQvVZB/NrV
	 CnfXo2iPpN5F1SP5UejBifX4ERfQCCSo4AsrzHyD49/wTX9hkcjHBp2axGY/5/Y3rFVid
	 0MtOuXz5emyjpQQKUvyc3tyvL264kRK2ceimnkCyqmVYC6597ENRBMoS4GLjYbOJYgA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798561170;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=WQ9D4wqpG9GlhksbTz8cxuU/qHintad8ftigJ5+aq/Q=;
	b=lZvQhiRF6HvUxJH7r4po45BA6Mt4wzMw25idiSJzEeekPMUpLhhlKLOVWq/aFeji4+7s
	 UH19L52DMGCuNIC9zqghEVD70yOSmX9a49Z5A6i+UXW2dN36hgTtq/p5kGo7NSHx172h1
	 0YIXjfDsRAa4X/IQrBpl40bFz108kAPpiQ5rFtetTp89YScrGVe71+jXXwOxhvcHUkfTH
	 1eSTeyCB5MlY5Mt+jsncMf122AjTt3d5RENsGsd1kXxaYXLpIF0PboaUPqKOcL559L9Ak
	 EpZ1h7B8NMeQsUpfAkIELf6Z4uOSYOWLY6FJeFzY9NSNzImxphVIyjTR/KYYE+wi9SA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UNvE9qkI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B06EF606A689;
	Tue, 29 Dec 2026 16:19:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UNvE9qkI
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798561170;
	b=DtpL3N2k/q3AOcmM2PdeXj67wg3vV4HBjR1AFoxJtTcIWEKqpU8LH45yS79jzGXECm6D
	 LZs8VLbQajd+n9l5Ls1dMc5QyIwwDMXlocd4BU4UfyqBiILc45OYpP/NRrh2viYWi530h
	 8Wu8OKKm0061nKUe37wbnvUC3jKO/Sht2h7NxhXz542rfOdMHq6UYY5Vn1wgYAL6EIAAt
	 TdZS0L7MtHfGgJCoB2BDac1In7Y9wxMT7H8kir3Kr+y7IgMorokSDRw9GAkgnEIvIQCBD
	 M6dCN4EgQDEd3UTIIqANb2LG0pcL5AjtsBgcROpoep0BEKHIfvxU1daa6Vtgp04oQBw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798561170;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=WQ9D4wqpG9GlhksbTz8cxuU/qHintad8ftigJ5+aq/Q=;
	b=kkDiEUjnkp8F1wyjHm6rbPYDI9g3nyWRrqKj5m/UmRgPJfqeKa3ZP0N4QvcEtNUZTcBT
	 AalO6tos9/Ps/ICpWA8yaQZF5D/zl0Bu3WaoPTiMyi7kJLTZzNDzCT1iY5gPjzN/6JA4X
	 vv6hIQ8BmZgaoST0+q/9XrGld8sMvEUCWv6HzYwTdowcFSPH401Sw5bglGiEEFLK+hOMd
	 zDYCz4BhCCM071aRE+eLkfRp+eRwR1lJdjb+DLLATNRLaZ+rfGwyAVb0s5ClrGYZpAkEH
	 lhhK0p9fRpjGPO1YTs+qxVpu2E12NSBT6dY7cgHgom229si6mAw8IRozllsTJT8vmqg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DBD181F000E7;
	Tue, 29 Dec 2026 16:19:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798561170;
	bh=WQ9D4wqpG9GlhksbTz8cxuU/qHintad8ftigJ5+aq/Q=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=UNvE9qkIoe12tvGJjXV6TuEpmLxSVZa7b4s4YEMEb5dVSxxgC4DdXy4z44Vwd5lAY
	 SIoyCZ/ASWxN3U68cR7z4oFScZjhUXt9+PdLFPLXjHPWdqxKxfzl9z8OIpt4Tkszur
	 JyYX4Eb8PUNdYdiRmj4vi9VS5aUNZ50djfa300W85GeVfm5gSpfhKtRdXhEXeh1xzm
	 88PgiDU534W7yX1yXss4rWwWTwJSzkEN3UcZBrRvxefev6CxE4vBPpcuPsePk4Nagr
	 FbTpiLI5K2NaLTiJY1oat9gG/2aFIfYPj/e2KADYmPWnSivTxvHRwvELUDN2hqBjAF
	 v2dm9Gy4hiKJw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 707E858797;
	Tue, 29 Dec 2026 16:19:17 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Tue, 29 Dec 2026 18:17:14 +0200
Subject: [PATCH RFC v2 18/55] soc: qcom: pbs: Find the PBS of the same PMIC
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
Message-Id: <20261229-b4-spmi-pmic-flat-v2-18-93df25316059@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2683;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=wptt51dNNBi1+MBGVkNEZBOO6xVC6IIE29Z/3YCY9rA=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrM903pmWwrBMrY/WqOxAgzJISzXGoeZqpICmaP
 eFe+TfVRySJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazPdNwAKCRCLPIo+Aiko
 1bYuB/wM6CQyfDAgqRtzbqWcwTzV2TruOFVBUNcIDBj8yOuqs4cZwO1OYUJ4NNs72xeDFbXqdXZ
 Lm1NczNMj6NOAl8EC2S50EP/Q2qLEQlvimRR96k20C6e6zwGiSStjqwGBdoncRXHSH9e58r3LgU
 yKqSa2AsL8YM5CQAnrbvXM29DNCavSL9waLk2LMMrk71JdZlRtm0EsW8xxwworEPLf6Kcb5/tWN
 RNKWozbqavEywutbW3cRfDtvt2pfeWDqPkqXA0C5SODKdzGHodXXCikNhSogoMHV3d7/FZ/c+Yv
 fJcXhdR8IZwx1vIPxdDHTAUiedYbZkZ2vVblDqNBNtesn1pe
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reply-To: dmitry.baryshkov@oss.qualcomm.com
Content-Transfer-Encoding: 7bit

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

The clients find the PBS using the qcom,pbs phandle. PMICs described by a
single device node have no node for the PBS, since there is nothing in it
which depends on the board, so there is nothing to point the phandle to.

The PBS is always a part of the same PMIC as its client. If the client was
created by the PMIC driver, find the PBS device sharing the node of the
PMIC.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/soc/qcom/qcom-pbs.c | 38 +++++++++++++++++++++++++++++---------
 1 file changed, 29 insertions(+), 9 deletions(-)

diff --git a/drivers/soc/qcom/qcom-pbs.c b/drivers/soc/qcom/qcom-pbs.c
index 878f1704b148..5e9abf454398 100644
--- a/drivers/soc/qcom/qcom-pbs.c
+++ b/drivers/soc/qcom/qcom-pbs.c
@@ -138,12 +138,37 @@ int qcom_pbs_trigger_event(struct pbs_dev *pbs, u8 bitmap)
 }
 EXPORT_SYMBOL_GPL(qcom_pbs_trigger_event);
 
+static struct platform_driver qcom_pbs_driver;
+
+static struct platform_device *qcom_pbs_find_device(struct device *dev)
+{
+	struct device_node *pbs_dev_node __free(device_node) = of_parse_phandle(dev->of_node,
+										"qcom,pbs", 0);
+	if (pbs_dev_node)
+		return of_find_device_by_node(pbs_dev_node);
+
+	/* Clients created by the PMIC driver use the PBS of the same PMIC */
+	if (!of_property_present(dev->of_node, "compatible")) {
+		struct device_node *pmic_node __free(device_node) = of_get_parent(dev->of_node);
+		struct device *pbs_dev;
+
+		pbs_dev = driver_find_device_by_of_node(&qcom_pbs_driver.driver, pmic_node);
+
+		return pbs_dev ? to_platform_device(pbs_dev) : NULL;
+	}
+
+	dev_err(dev, "Missing qcom,pbs property\n");
+
+	return ERR_PTR(-ENODEV);
+}
+
 /**
  * get_pbs_client_device() - Get the PBS device used by client
  * @dev: Client device
  *
  * This function is used to get the PBS device that is being
- * used by the client.
+ * used by the client. It is either specified by the qcom,pbs property or
+ * is a part of the same PMIC.
  *
  * Return: pbs_dev on success, ERR_PTR on failure
  */
@@ -152,14 +177,9 @@ struct pbs_dev *get_pbs_client_device(struct device *dev)
 	struct platform_device *pdev;
 	struct pbs_dev *pbs;
 
-	struct device_node *pbs_dev_node __free(device_node) = of_parse_phandle(dev->of_node,
-										"qcom,pbs", 0);
-	if (!pbs_dev_node) {
-		dev_err(dev, "Missing qcom,pbs property\n");
-		return ERR_PTR(-ENODEV);
-	}
-
-	pdev = of_find_device_by_node(pbs_dev_node);
+	pdev = qcom_pbs_find_device(dev);
+	if (IS_ERR(pdev))
+		return ERR_CAST(pdev);
 	if (!pdev) {
 		dev_err(dev, "Unable to find PBS dev_node\n");
 		return ERR_PTR(-EPROBE_DEFER);

-- 
2.47.3


