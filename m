Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798343775;
	b=kGYRjjckxoNRHawE++tR4NndkthGTjOpQEpviKQzseSWjEqB8Fbfd925iZXGVMATdBSx
	 uxWARBuqfbTzXGrZd5hPvAQpiUCac5IHQ0/smjtBB2oWqP4iV6T9gmaKbHffsWJ8LOaWH
	 S/EqdtpMkvTk5RuC9As93sJABl6BQeuzoA/EnMbKiHO43781PoppRbxR7QZyrIwy/Zyhm
	 TmrUtSEds3T/vXvcipAF0K/eLaM79Rs2eOI9neAPYaln9b9pLOENkJSmhIbWu8uzU8PUT
	 xD9+06XGnZUOHD6ljq1rPWWCRqJq034V/WEcnLDfza0w+2wxkJKg3nxIEHc+z+ul+xQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798343775;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=WQ9D4wqpG9GlhksbTz8cxuU/qHintad8ftigJ5+aq/Q=;
	b=1i6wNR18mDq3iGQmJZnLKYaujvnwt4T8l65M3L+Iw2V8D84YpjBvr/dxjSJlTKjYSzHg
	 W+C7zJFaFgYkvAG45QOssRI9sxrH06RgqqFKdsD8bkQZkvXqgWI96NU8AIKgKNZ4A1niD
	 FBhztC/42pbczSt2UubaJWzpyzpyoTL773vk3XOPDgO5Yj85ad5LLyIsJW+oCJf7zIuma
	 EeWVe0c+PKVZEf32o/KSLMWdVp8+SFwVyozEi9EImVW/sfAnQp2J6aCojNQOqwjJiKw1U
	 ZuVg2iyIhqmKabHEdqRUMpATWwPM7CZBMfCIZlFB7IX+BO6SNg//1l2FIHco1E/0KSA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hfh0XBd0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B1B160A5BCD;
	Sun, 27 Dec 2026 03:56:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hfh0XBd0
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798343775;
	b=b5r8c6ORnZsDrpX3OemPMrCeSQF86DoZVhIu/NaUd9YFu3VQL6EOy7gZkql+opnFyvrX
	 eq/Z4ehNJx8v4XfF94fMVIcVXtNIAoeBowxIXUCrVI5J4tgx/t1bwDJDmFm1b5Kf/oiCe
	 LK00WlTpb2pFiKLuu1hV9fc9lEfzs7plCvP6kX/qmJLtSYRBcoccRhrK5T4V5zeo2eLs8
	 rfCq3RbByjFnpe9DPS5IIfUZZySThEv4gJ/GddORb3lh8gSifdyCc9cuPsDQfHcHuSktm
	 QjoVrfCl3dHpXuKUYBV3Hg7vZimBY9XiB+2D+FbjJuIKfnLy59vE5jbfWcXiYZM3ntA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798343775;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=WQ9D4wqpG9GlhksbTz8cxuU/qHintad8ftigJ5+aq/Q=;
	b=ENWdO9mjp8FqEv7L4+u/BVTod8LftDpPIdvXLW1f4x1wTEWXsddYLt6OGl7XRiFgIVoN
	 mjQ7/THENqOhBvgqVOSVfThjGMusTaUv0i0fzrCe9lKwGPmBhlNwU4LVUWx3mHS8oyP60
	 sidd5QrjWCSM4QwDYufUOpRxKaWcTU+6Zz6/dfeLPJZnZK2ybzta2j/go9wqvbCihLDJ3
	 boUiThyRy1dmNX4/2pmp1zPgRL6aQlWhXm2pLGEhAlRvgjRQIDm/NPJfjeJfqYGoCIz5q
	 3+OrZ1FIv5N0Plg5WIMin9arFRVSpOOxcSRCBJH6jiuZ1cypBTWKNaSJMpedzuFszgw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 443381F00AE8;
	Sun, 27 Dec 2026 03:56:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798343775;
	bh=WQ9D4wqpG9GlhksbTz8cxuU/qHintad8ftigJ5+aq/Q=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=hfh0XBd0G91KHIihRdrry13RWiYqAP3ZTJAJ3e4SPBrx+mLW3oGRJJ7ngs/vhIIMf
	 TaWJNCgyCfu+6QcFAhCjkL+M72f0zIETu0i1qd6dxlgPGpDGmia2WrPh8oU1XjsaRf
	 xMOFERjKbMPVTnCILlhoJDXFzPVnD3v3x6fS/nkBRi+P8cZezyfp8NQWkq0pKWpbi2
	 xO24bkTvpaXlWx5AUw128Fcjxz9H3RIqXNWVitb19eqC0JATt8dDQAkakZ7JW0/MZZ
	 x6AXKlIQQUc4gEIMZvdmBL3tlmXx1WQ/KygeuewEELTkDjvLzQi8x7MivpGXGXhBYV
	 +njC8jMrnDjHg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2419C57F31;
	Sun, 27 Dec 2026 03:56:02 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Sun, 27 Dec 2026 05:55:17 +0200
Subject: [PATCH RFC 13/48] soc: qcom: pbs: Find the PBS of the same PMIC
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
Message-Id: <20261227-b4-spmi-pmic-flat-v1-13-b3488aad9392@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2683;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=wptt51dNNBi1+MBGVkNEZBOO6xVC6IIE29Z/3YCY9rA=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrMIwolGl29bgoEPsfGJS6p5w1HowEK8Yk7FZ2F
 fXIbJCrl16JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazCMKAAKCRCLPIo+Aiko
 1Z02B/0VZf4T+vD6EOFPR1p0cTBa0xKdOSW+gE3+oXjV+XATRu5XD1+nHnyeeqTNfQSs1qNP0Sn
 JWYFoZdVRVX6dmrJXpMICh/8I5EkUv5ld155n4/SdUBi/Jrju3oiD2lxjjxkuZIccvQeuU5A6XM
 KjBIcKy1VnrPWklKK3DDkVCm0eQ09CNpLj1BfaCbdPkY+1YBqJ+14qcyugkPY8bWvzHTnyLcRA4
 9PY8E2rwZ6FwtnIqtnGZIzxAHLjrtWrT7H+vZaTIDh+Y0JwXBp5efXYo38Fir8hLlLbtkIwD3nB
 K1/iLqsndiHjNuWWo8OZqsOqw53P/0JVmPC8W6ovBVFIG7Vz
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


