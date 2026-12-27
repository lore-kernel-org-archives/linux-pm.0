Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798343785;
	b=LMqFkEMj2Ot5KfxTlOyIcHESQfrGyzhczt0xBKsE/79ihPnVa7fTZh6aS6ZVxLY8/bZF
	 NDc+2jeHM4V4Ah88oTPTKSiXgIudhcKOb4Vx3qBkymA3D/8cRJIhuhsFEmVeGccFX7TX9
	 pDLzK+kEKCjqkyEasORZXJgBUc4eHeV36b7goHsbQYZAZWuWdsd8qxgkLiwD63rXHHXGo
	 Ep7MTTZbe6Sd7aoorejqGNe46Ov/kfx9F4T9g+UEBgBDp7xnIvQCGvIcCFzZQloICrkzO
	 EQ44bibbm1SgOrjWOQtxNvAj3iM/abt64bCh73vmOM+yDyfdY1eRwaG1lCb7CDgMdVA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798343785;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=U/ntu4En6CO3PQaKWUPuAw6WuOjmM+lxY1P1MFptlz0=;
	b=xy26HDNcz+QFqhw7Nj4NkS4ZILlGzxkrBkIHEtBPoXwEZtjsDmR4BAjLdxK7hL4YaMbW
	 f/WJyxWl+OVsXEqvQRTG/5y2dLzf6PzDAVrpvOPH1xJexW7u++b2/7XnDyAquJiqVsKBn
	 PNthNrjQEOcQ/lrbFiKSCZ7eFSwKhEorkCbah0d7tiARgX9szvan28KiCo33GI2bylQHE
	 b/uPpzkzu1NJgOEkVyaTA/uSbMf94yJZ6nRHUXxtu8F/B29bLwW/9CifYNmQeyPAZXXt9
	 CaZ2+nfDGvpvYHgThwK8sHvSw8FNQ+J+OnfuNQXZZajFunPHCAR1s39u+Ht0ZlDSQgg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fHtlbTws;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5151C606EC0B;
	Sun, 27 Dec 2026 03:56:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fHtlbTws
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798343785;
	b=GwdMZMoq/QIepEmhYpeBP+gV9HcRNF7sm4dIZuUkLSj8jGxzrZ4mMFsjk6e1NcFtULzv
	 g6RTxQcN5+KYJyAbuRg6IvFIl3XOPJ6B4EHv753pUEGaVAp1xvdToA3piJVB+lc17no+s
	 9rmrxpNU9os+ApeoyA0gYh0iGO2w1ZU7thKh9n9UIJBlCYogxebx/yrIyygSJc2Cq2095
	 apUdiiAYlZ+8JoVchUJP3HceLPlaXP5cv9ec1LJHn0CTe+XIE5OAfbAi4RfoqcTZ+GDbZ
	 hJZqalC5QQphO/+0bpbq4JVKhIcXcT8tx33pwyWRDRh5LRvQUQewMq/WKzmQ7+utGAw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798343785;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=U/ntu4En6CO3PQaKWUPuAw6WuOjmM+lxY1P1MFptlz0=;
	b=Pr8UqwhoSAShwIBswrFkcHlCJFWkARonJZdzX3NKpAOMYPedlfTf/gv8GffbvaAoLCtJ
	 6zD8YG3BCtu407TkMRmBt8dn1Kph2C2BaYG4K5oeB45iyJ7eS1wAkZsyMPDXijls8Qfc8
	 bm3PT3cTa+QZbHMX0GZ9WU2ZPmRq4YoSKLMvqOlMA+VaDxPTWNSmsTyUgUSKJXMITRKDO
	 n51b7clUb81aIj6ImJ+1+OW90ZuLwu2ZZkzORa3/WijltRE+0EqCqrjG85KfCrjUVRrEL
	 ZG4fdxSTynjhLXuokucFbKk+SE5ZsmV/h5vn4rpDKCi4EoVj6rFoTM33BQG/ldGE/Sg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AAA5B1F01833;
	Sun, 27 Dec 2026 03:56:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798343785;
	bh=U/ntu4En6CO3PQaKWUPuAw6WuOjmM+lxY1P1MFptlz0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=fHtlbTwsZtIKKc1dCa3PfM0+gAiL0Ig7j7sooQ6v1o0y+cxC3xtfC1zdqaqOaSKgu
	 nVxA9Y/4HLuT/14BQB+f6xh2CVNY8iO0S1jJj2/1FRR+QRFPzzd6TL3sSHnMXVvvZs
	 N4eGfL3oYEoMc6BTvfVqjbbaMIuuhelKbVInlDMH0h06o2pS98Rr0qoaSIc7xcGZtk
	 DU57Q6KXpRZJtyzDS9wqflRVi5etnLfoCnzcW3kRT70j82jHOYpTyk//eIuex9IC1k
	 3yP+mDKP8DZLKvlCGC6wjW19NKr90axsCHQt0tk6vymKi+TIh3fseIA8A+DrfRiLQe
	 6lSp340IhklkA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A5F2257F62;
	Sun, 27 Dec 2026 03:56:05 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Sun, 27 Dec 2026 05:55:30 +0200
Subject: [PATCH RFC 26/48] leds: rgb: leds-qcom-lpg: Support SDAM described
 by the NVMEM cells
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
Message-Id: <20261227-b4-spmi-pmic-flat-v1-26-b3488aad9392@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=5660;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=EuUIB5cMXhHYbWrmYbmhrVKYbmPiSBXmCVZWmNb35xE=;
 b=owEBbAGT/pANAwAKAYs8ij4CKSjVAcsmYgBrMIw1pguZn2fzPBVjOSDuDg0aAe+8HHPwxuXI+
 wXi1zKStFaJATIEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazCMNQAKCRCLPIo+Aiko
 1eLpB/d1WazpxhA1bGptZTqiseTnbWd/kEffovRyqXRD91wh2M2qdQv/3mSL7QBzg6jlkdnvn4H
 Xq3+GrmDBdtmN3qxcKDe6nNYvPspImf28EkVOJRdPgCW6nzh87LMm2B1d29wTrVxZ9ZEQz51cl2
 fSLLKFB6+y86RhngSjqzlzq/BV/dpEZXTECB8MG+oE+pKaFSjLZv8jAuXH+kW5ggqGCAYBt1hFi
 9OvM2GtlzOhUPAkNd90o5w22oI13YHjoBmEqHBnhf451w10UIGbKwnmFcu0xKTnBiAt5ZmjC/4S
 8BlzDE40POqOAuJ+hiW7ntTzYq3FufA0aaAtnLmaRTA47g4=
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reply-To: dmitry.baryshkov@oss.qualcomm.com
Content-Transfer-Encoding: 7bit

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

The driver expects each SDAM module to be a separate NVMEM device. The
PMICs described by a single node have one NVMEM device for all SDAM
modules, so the driver can't tell which part of it should be used. The PBS
trigger registers are not accessible through that device either.

Get the modules from the NVMEM cells, if they are present, and use the
function provided by the SDAM driver to control the trigger. Use the cells
only to find the location of the module and write individual bytes: the
module also contains the counters updated by the PMIC, so it can't be
written as a whole.

Existing DTs, which use the nvmem property, are handled as before.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/leds/rgb/Kconfig         |  1 +
 drivers/leds/rgb/leds-qcom-lpg.c | 57 +++++++++++++++++++++++++++++++---------
 2 files changed, 46 insertions(+), 12 deletions(-)

diff --git a/drivers/leds/rgb/Kconfig b/drivers/leds/rgb/Kconfig
index 309282ea7401..423fe6643ea3 100644
--- a/drivers/leds/rgb/Kconfig
+++ b/drivers/leds/rgb/Kconfig
@@ -117,6 +117,7 @@ config LEDS_QCOM_LPG
 	tristate "LED support for Qualcomm LPG"
 	depends on OF
 	depends on PWM
+	depends on NVMEM_SPMI_SDAM || !NVMEM_SPMI_SDAM
 	depends on QCOM_PBS || !QCOM_PBS
 	depends on SPMI
 	help
diff --git a/drivers/leds/rgb/leds-qcom-lpg.c b/drivers/leds/rgb/leds-qcom-lpg.c
index 2d85a8d33a4c..6186fdd5f44f 100644
--- a/drivers/leds/rgb/leds-qcom-lpg.c
+++ b/drivers/leds/rgb/leds-qcom-lpg.c
@@ -16,6 +16,7 @@
 #include <linux/regmap.h>
 #include <linux/slab.h>
 #include <linux/soc/qcom/qcom-pbs.h>
+#include <linux/soc/qcom/qcom-spmi-sdam.h>
 
 #define LPG_SUBTYPE_REG		0x05
 #define  LPG_SUBTYPE_LPG	0x2
@@ -170,9 +171,13 @@ struct lpg_led {
 /**
  * struct lpg_sdam - SDAM module used by the LPG
  * @nvmem:	NVMEM device providing the module
+ * @cell:	NVMEM cell covering the module, NULL if @nvmem is a single module
+ * @offset:	offset of @cell in @nvmem
  */
 struct lpg_sdam {
 	struct nvmem_device *nvmem;
+	struct nvmem_cell *cell;
+	unsigned int offset;
 };
 
 /**
@@ -260,12 +265,23 @@ struct lpg_data {
 
 static int lpg_sdam_write(struct lpg_sdam *sdam, unsigned int reg, u8 val)
 {
+	if (sdam->cell)
+		reg += sdam->offset - SDAM_START_BASE;
+
 	return nvmem_device_write(sdam->nvmem, reg, 1, &val);
 }
 
+static int lpg_sdam_set_pbs_trigger(struct lpg_sdam *sdam, bool enable)
+{
+	if (sdam->cell)
+		return qcom_sdam_set_pbs_trigger(sdam->cell, enable);
+
+	return lpg_sdam_write(sdam, enable ? SDAM_PBS_TRIG_SET : SDAM_PBS_TRIG_CLR,
+			      PBS_SW_TRIG_BIT);
+}
+
 static int lpg_clear_pbs_trigger(struct lpg *lpg, unsigned int lut_mask)
 {
-	u8 val = 0;
 	int rc;
 
 	if (!lpg->chan_sdam.nvmem)
@@ -273,13 +289,12 @@ static int lpg_clear_pbs_trigger(struct lpg *lpg, unsigned int lut_mask)
 
 	lpg->pbs_en_bitmap &= (~lut_mask);
 	if (!lpg->pbs_en_bitmap) {
-		rc = lpg_sdam_write(&lpg->chan_sdam, SDAM_REG_PBS_SEQ_EN, val);
+		rc = lpg_sdam_write(&lpg->chan_sdam, SDAM_REG_PBS_SEQ_EN, 0);
 		if (rc < 0)
 			return rc;
 
 		if (lpg->lut_sdam.nvmem) {
-			val = PBS_SW_TRIG_BIT;
-			rc = lpg_sdam_write(&lpg->chan_sdam, SDAM_PBS_TRIG_CLR, val);
+			rc = lpg_sdam_set_pbs_trigger(&lpg->chan_sdam, false);
 			if (rc < 0)
 				return rc;
 		}
@@ -302,7 +317,7 @@ static int lpg_set_pbs_trigger(struct lpg *lpg, unsigned int lut_mask)
 			return rc;
 
 		if (lpg->lut_sdam.nvmem) {
-			rc = lpg_sdam_write(&lpg->chan_sdam, SDAM_PBS_TRIG_SET, val);
+			rc = lpg_sdam_set_pbs_trigger(&lpg->chan_sdam, true);
 			if (rc < 0)
 				return rc;
 		} else {
@@ -1560,21 +1575,39 @@ static int lpg_init_lut(struct lpg *lpg)
 	return 0;
 }
 
+static int lpg_get_sdam(struct lpg *lpg, struct lpg_sdam *sdam, const char *id)
+{
+	if (!of_property_present(lpg->dev->of_node, "nvmem-cells")) {
+		sdam->nvmem = devm_nvmem_device_get(lpg->dev, id);
+		return PTR_ERR_OR_ZERO(sdam->nvmem);
+	}
+
+	sdam->cell = devm_nvmem_cell_get(lpg->dev, id);
+	if (IS_ERR(sdam->cell))
+		return PTR_ERR(sdam->cell);
+
+	sdam->nvmem = nvmem_cell_device(sdam->cell, &sdam->offset);
+
+	return PTR_ERR_OR_ZERO(sdam->nvmem);
+}
+
 static int lpg_init_sdam(struct lpg *lpg)
 {
 	int i, sdam_count, rc;
 	u8 val = 0;
 
-	sdam_count = of_property_count_strings(lpg->dev->of_node, "nvmem-names");
+	sdam_count = of_property_count_strings(lpg->dev->of_node, "nvmem-cell-names");
+	if (sdam_count <= 0)
+		sdam_count = of_property_count_strings(lpg->dev->of_node, "nvmem-names");
 	if (sdam_count <= 0)
 		return 0;
 	if (sdam_count > SDAM_MAX_DEVICES)
 		return -EINVAL;
 
 	/* Get the 1st SDAM device for LPG/LUT config */
-	lpg->chan_sdam.nvmem = devm_nvmem_device_get(lpg->dev, "lpg_chan_sdam");
-	if (IS_ERR(lpg->chan_sdam.nvmem))
-		return dev_err_probe(lpg->dev, PTR_ERR(lpg->chan_sdam.nvmem),
+	rc = lpg_get_sdam(lpg, &lpg->chan_sdam, "lpg_chan_sdam");
+	if (rc)
+		return dev_err_probe(lpg->dev, rc,
 				"Failed to get LPG chan SDAM device\n");
 
 	if (sdam_count == 1) {
@@ -1585,9 +1618,9 @@ static int lpg_init_sdam(struct lpg *lpg)
 					"Failed to get PBS client device\n");
 	} else if (sdam_count == 2) {
 		/* Get the 2nd SDAM device for LUT pattern */
-		lpg->lut_sdam.nvmem = devm_nvmem_device_get(lpg->dev, "lut_sdam");
-		if (IS_ERR(lpg->lut_sdam.nvmem))
-			return dev_err_probe(lpg->dev, PTR_ERR(lpg->lut_sdam.nvmem),
+		rc = lpg_get_sdam(lpg, &lpg->lut_sdam, "lut_sdam");
+		if (rc)
+			return dev_err_probe(lpg->dev, rc,
 					"Failed to get LPG LUT SDAM device\n");
 	}
 

-- 
2.47.3


