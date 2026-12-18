Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797635558;
	b=sPDhmbPNhQ1tdC0VzY4E/txKksu2WyON9Nuzi9nzwMgrjsheyGUOpiZPmPddJ45pkUol
	 Zgwpmbod9p673c39OTG7tRGh1GNVPowfJkwy6qxKrh7nzHZn4hpSjez19C9wzxlta2wUZ
	 3wyoNmEvPCogkAuJyXhUbzRFG3h7JhFXAhmJt/3rJ5JfbwvlGSU8Cx/tZ3Qd/U8gSQyKv
	 UtVbZrX+fygC3Fx7ioMihfvzUkF3KAI2KEDAljCzoepgBL2+HOovFdttNGC5X/U0+htkm
	 zGeriuTy0CIbMgE+wqyrQQCkkuZsI8zeANNNVo0NUCnzMZuhgr/WQ7412zVusO7Mc8A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797635558;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=gdCHEV5ya8YYRpJfKJnX/qxM0slO7RKardJuTiQmyng=;
	b=I4jzMidqsaY+R902KMs+b5/oxTEvadhIVZAF5G6UAoR/gw5ZTdORNWZeD9PNXPMATAIA
	 dKow4W4MRAWRo5IdwLnt7mKx7dsWRzTg5NiyeWfP6OGFIMQUbHv/20JQefay9sv05agXF
	 IcJhGqwlfTORwzuktUBLe/gLq/B9sCetsh1qPmGKYY41GZs5GEolziwsMO95CSNf7K0Hs
	 xWk11yjgOPyltb+bu6lj95p821UH/h/UKI24kPnW+Rl/xcCq/SNfbmftXNktIpx64mRNW
	 +swAzPQYDSgH2+FcuxsJUjEyegPDh6CJUoG4Q+dRfRQGGTpLWWKi+OtSQ8TEXNXMtAA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oiwXw5GK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F4179606A336;
	Fri, 18 Dec 2026 23:12:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oiwXw5GK
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797635557;
	b=nW6v9efxgqqnOBroJtIxHTs1a5XvRpay/oBncpHT16ORkjeQBTfvZaXucGMME5tRKZb6
	 4Xy8DsacIb6x03hfmPeDeKg+GJNNqdh1xtQ15PVND6JBdKBvXaAjsNF9PBTQljiI49umz
	 e70rafO8VNxyXqF85JbU44VF59RH27SI39vQmRLz5YL0bMtudsFWa7TcladN3Il0tvtVZ
	 5Z9sbZtg95NIixmMWhqeCISUIFMK/zSyMZ0nJ0SuOXI+0lW2wEeUr7FKQd8Mqf1BJOPQ3
	 WWcz3W5buO55M/GRIVv1jTFn9O4S9JoVc//+iWYYRhEesU5Ys9EsLNOMA59Cpo3slOQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797635557;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=gdCHEV5ya8YYRpJfKJnX/qxM0slO7RKardJuTiQmyng=;
	b=X5towE37LPK2cfXynYEdpSB58ZjOaAXu5HUpKcBkcBHluEaMd58HGD0m4yzN5Y/0W8c0
	 OPza+Z0vvX65eQkxJPStyXYJKifD50wNeCK1dXy/Hsg7hRJPW/zr2Bx8qOTO/r4dgeCVv
	 NW8aKliWv2skQdRruyhxbP29KVnkDX4cokeCf2f3Zb4P8GhWxMEfhlLigQzniMxrlcHK5
	 mdvTxb5j5zAH/iRplfvcR+MEmyFkV0OAdkBl4GFodbyH+oIbS0Mj5TnNK2NWjc7Etbe23
	 5/48Dm+132szhCGUBGC/up3oVqQOpcNUlEzD9ZbQNYLa/jOZTlDTQrL19aqPmlPHBbQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 01CC21F01551;
	Fri, 18 Dec 2026 23:12:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797635557;
	bh=gdCHEV5ya8YYRpJfKJnX/qxM0slO7RKardJuTiQmyng=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=oiwXw5GK9Z76krUse3erPgmeZHSL9JgsQK21C+b5A1DXypkbu8HsUC02QyFmK1bS5
	 3THrsjhazhgPH92micJZbiySzhGYiDXl6pOEt4blzM6O4xrpXMEHVo9Cfx+tXCx/0F
	 AkADj+4MZWz/VIcJzro9h5qha9269gUQrHAtKmtw+6y6oRbDlTXaObLA80I129Sxn1
	 ULKgc+zqLOZ945AYBFgK53rI0/6fJlJ50u+ZTXdofh/GaVLR+2ZWpCBfzI1W538jm9
	 I/MrnmuEtYUJTgHBXhZd6umw8c4HR2jeHVYEVsNjS8swTXbV9y2eNccbWE8MkHqvOH
	 zutYU2E/1E4gg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 13BE755591;
	Fri, 18 Dec 2026 23:12:20 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Sat, 19 Dec 2026 01:11:51 +0200
Subject: [PATCH v16 25/70] pmdomain: qcom: cpr-common: read quotient
 offsets split across two cells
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
Message-Id: <20261219-cpr3-gfx-v16-25-34de6f321794@oss.qualcomm.com>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
In-Reply-To: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>, 
 Konrad Dybcio <konradybcio@kernel.org>, 
 Akhil P Oommen <akhilpo@oss.qualcomm.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, 
 Jessica Zhang <jesszhan0024@gmail.com>, 
 Marijn Suijten <marijn.suijten@somainline.org>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Jordan Crouse <jordan@cosmicpenguin.net>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, 
 Mark Brown <broonie@kernel.org>, Oleksij Rempel <o.rempel@pengutronix.de>, 
 Jon Hunter <jonathanh@nvidia.com>, 
 Romain Gantois <romain.gantois@bootlin.com>, 
 Robert Marko <robimarko@gmail.com>, Bjorn Andersson <andersson@kernel.org>, 
 Lee Jones <lee@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Ulf Hansson <ulfh@kernel.org>, 
 Viresh Kumar <viresh.kumar@linaro.org>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>, 
 Ilia Lin <ilia.lin@kernel.org>, Harry Austen <hpausten@protonmail.com>, 
 Yassine Oudjana <y.oudjana@protonmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 freedreno@lists.freedesktop.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org, mfd@lists.linux.dev, 
 linux-clk@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3340;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=K78PJjFo319OU6K/YZcSi4BWGkmKbS+PBk1WFibsanU=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJb2wZJ3RYcEkN6W+4K7pjgcCIzmLc1yA5DvRW
 CDZG0gVRhuJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW9sAAKCRCLPIo+Aiko
 1XQFCACTPht9Sq5C1NuR4hI51xeQhGG56wyaGwAGlmtcwdSQvJ4iC6ECp0iTsRqXM/Yg1L/cIEO
 L6KdjI1zwKMvwNd3tJnejpl14IWfx+9k6Egz3R+Xqh5hfY8hxsbJxcStodBKfLA8t2ixFUYxe6X
 2s3QZcIgfA/+oe9p9JurnSs0fi02LGYpslNIM16gPMc5PEK7BbytmB1wJ8kWsy5JA9V0h0X6LFy
 f2SKMysJK0B6T7X6hYJewZrN9MRWr19HOwh5dilqsJjAmw5yuWpWya4qSC5hDJ9OQXFXeaFx8+V
 nSGKfcgs/NJFsccjKlNoIyIyNPvepbex29Q9nyd0XC0kJW4N
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reply-To: dmitry.baryshkov@oss.qualcomm.com
Content-Transfer-Encoding: 7bit

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

On MSM8998 the first quotient offset fuse of the performance cluster is
made of two bit fields of the same fuse row, bits 13-15 and 21-24, with
other fuses in between. A single nvmem cell can't describe that.

Read such offsets from a "<name>" and a "<name>_msb" cell, combined by
the number of bits the first one holds, and export the helper for
drivers that need the scaled offset itself.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/pmdomain/qcom/cpr-common.c | 37 +++++++++++++++++++++++++++++++++----
 drivers/pmdomain/qcom/cpr-common.h |  4 ++++
 2 files changed, 37 insertions(+), 4 deletions(-)

diff --git a/drivers/pmdomain/qcom/cpr-common.c b/drivers/pmdomain/qcom/cpr-common.c
index af8d15355ece..59831c56abaf 100644
--- a/drivers/pmdomain/qcom/cpr-common.c
+++ b/drivers/pmdomain/qcom/cpr-common.c
@@ -279,6 +279,38 @@ u64 cpr_get_opp_hz_for_req(struct dev_pm_opp *ref,
 }
 EXPORT_SYMBOL_GPL(cpr_get_opp_hz_for_req);
 
+int cpr_read_quot_offset(struct device *dev, const char *quot_offset,
+			 const struct fuse_corner_data *fdata, u32 *offset)
+{
+	u32 val;
+	int ret;
+
+	ret = nvmem_cell_read_variable_le_u32(dev, quot_offset, &val);
+	if (ret)
+		return ret;
+
+	if (fdata->quot_offset_lsb_bits) {
+		char *msb_name;
+		u32 msb;
+
+		msb_name = kasprintf(GFP_KERNEL, "%s_msb", quot_offset);
+		if (!msb_name)
+			return -ENOMEM;
+
+		ret = nvmem_cell_read_variable_le_u32(dev, msb_name, &msb);
+		kfree(msb_name);
+		if (ret)
+			return ret;
+
+		val |= msb << fdata->quot_offset_lsb_bits;
+	}
+
+	*offset = val * fdata->quot_offset_scale + fdata->quot_offset_adjust;
+
+	return 0;
+}
+EXPORT_SYMBOL_GPL(cpr_read_quot_offset);
+
 int cpr_calculate_scaling(struct device *dev,
 			  const char *quot_offset,
 			  const struct fuse_corner_data *fdata,
@@ -294,12 +326,9 @@ int cpr_calculate_scaling(struct device *dev,
 	prev_fuse = fuse - 1;
 
 	if (quot_offset) {
-		ret = nvmem_cell_read_variable_le_u32(dev, quot_offset, &quot_diff);
+		ret = cpr_read_quot_offset(dev, quot_offset, fdata, &quot_diff);
 		if (ret)
 			return ret;
-
-		quot_diff *= fdata->quot_offset_scale;
-		quot_diff += fdata->quot_offset_adjust;
 	} else {
 		quot_diff = fuse->quot - prev_fuse->quot;
 	}
diff --git a/drivers/pmdomain/qcom/cpr-common.h b/drivers/pmdomain/qcom/cpr-common.h
index 6919e7802483..c512ec4aacee 100644
--- a/drivers/pmdomain/qcom/cpr-common.h
+++ b/drivers/pmdomain/qcom/cpr-common.h
@@ -35,6 +35,8 @@ struct fuse_corner_data {
 	/* fuse quot_offset */
 	int quot_offset_scale;
 	int quot_offset_adjust;
+	/* bits of a split quot_offset fuse in its cell, the rest is in "_msb" */
+	int quot_offset_lsb_bits;
 };
 
 struct fuse_corner {
@@ -97,6 +99,8 @@ struct corner *cpr_find_initial_corner(struct device *dev, struct clk *cpu_clk,
 				       struct corner *corners, int num_corners);
 u32 cpr_get_fuse_corner(struct dev_pm_opp *opp, u32 tid);
 u64 cpr_get_opp_hz_for_req(struct dev_pm_opp *ref, struct device *cpu_dev);
+int cpr_read_quot_offset(struct device *dev, const char *quot_offset,
+			 const struct fuse_corner_data *fdata, u32 *offset);
 int cpr_calculate_scaling(struct device *dev,
 			  const char *quot_offset,
 			  const struct fuse_corner_data *fdata,

-- 
2.47.3


