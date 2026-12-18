Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797635539;
	b=IOb7LXw608RTwNNq7acBgxB+DON3iEk9VI1AK/UGd9wure2Uii3EAaohzHc90nXm7Qz8
	 Zytj3DNxwC5WhUCH8oYJzwvuGJHIRL/eHtvgdfR8qWIJvwhFLcjjgQxmjC+30KCOQCgUT
	 1PBeeajYp/+ME183tlXe5Z1ccAXflQhFgi8ahXcX1brKKVG09+c1mr0XIv/0VzYxJkCkg
	 bsgS9YkVgOYw1OvpV7Pmb0a+ASURbVlrjsTq4VBKq/IBCDKAGXcCan2N6pzKRiVMnaiYz
	 OUJVgSgfL+Pe8fI22F9aXgA0cc/dEYs4jqLwvtNUENDVDhlhAWrwotdF4+NominUAeA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797635539;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=HZ89Lh/xzUGgTOy24bRXMp03pbwj6k+8y3LAvWfQvKU=;
	b=sgYIywl8TuJzEJRTViws33pnwiHS7cwkGFin2/gD1WtU5WOX5Y4BLlZ8EWTXyTTr1J0z
	 MRUMJliM1j2pVbxrzEhI+mvYiHGzPqq7s05nTZ9NCmZ8Qr+79Qp8U81eQ7UFFo/NLlhQj
	 Bp8ODlFn5vc9rpDa1mSFVTmGZHBN3oEIkVlFtqmxaHPl2+suhOqCzQk7S62THfVueo0wT
	 RGTX0WGx8OhP00Fbbfg/E7P3t9tL5avHLym6ACCWzLgMzhMYeS7g4rZhECI+/ehUkvlXL
	 G5LTnFDwhWPCjYmqAWLd3UGPbDYvZrrG1ThapZZX3loKhSfTrlQ/XqDrOVk3dbt5veg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KDK6MrDt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BF2160A2613;
	Fri, 18 Dec 2026 23:12:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KDK6MrDt
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797635539;
	b=sWxErBxqNlPsBt2UR5+yhqikmfVquQkI+WQ94QSEJC2dXAuMXAZpkK0a/ADZipyh3lYi
	 uDdOwOgwu2X5RueOkXNCoC02SsFbEvl7zTsKGy5Gco7kUlxJVadTfEKLptgt8/VYG+/Xq
	 7qsHPaoTFqovpYO9zX1hlbsaCzzfFEEUrX6mEba19ljkVnjn8FOW820jXa7yTANje4Dpv
	 pQU8n5Da6oBrtL+j36I43HnPLE8CEDcTyFEm1s5goz8+85VttFLnrCEL097PGUaoXEzzk
	 HOSC1iBWWrMHpWWUk4E7dBQo5ljyGdjryMabSV7R0ypDHqpHgdO60zpve9+KAFEjKsA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797635539;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=HZ89Lh/xzUGgTOy24bRXMp03pbwj6k+8y3LAvWfQvKU=;
	b=OWIiQNJFqeN57oWLGSpT+UxLwBbfvQsoKmpo5GoFsPIbdazwoQIKqcmrhT/z9gt7UABn
	 rUOlSKpeRIvNIcaNLORQhftkFLoUAaGz/GzhcxEni3yuSEBLQW8syFbYp1RhCX6XyMGFR
	 xTu1kXLf9k0rM0Fgk5Xz5ucL8mBE65KLWlAeUj8wyyjw/JZ5Aw4euDV6OPMbRFMWMLF2a
	 r4Qe0M+E8HtCh3pOy0+XitM5qo5qQyfcT13RX5n8pDPexlC2t2CZt1VIo6PCwWoYvRUoE
	 LkZr7Bz86sht29oHifIt1Mfl+ohXCGGQ/K7d/b6Wrk/XtvTskBx5hac23GmQZ1HFyzA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 298151F008B5;
	Fri, 18 Dec 2026 23:12:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797635539;
	bh=HZ89Lh/xzUGgTOy24bRXMp03pbwj6k+8y3LAvWfQvKU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=KDK6MrDtS2tHNcbU+Ko4oWap4n4olUezHrmvvMAoVhSW2uqK4bui/4m5m8BXGNLqQ
	 MfLlml8dognNS+cZ8CxUBkPqyg0xAW/zfrQqVaf2fkNMuA0fg9bgetazsHM7V7GTNp
	 FUIh/AhfmoM+jzyV/nN6OuxuPC0MhdqXWpZQGWQ6OiAnRxEMDwfm+/slbpqOeeCRqK
	 YaG5cFCSvR/ALHpF0uy5QZUPolbkUk5Hp+5biu6cc5ltH1UgSrMt6WFzB5xLU10LAI
	 89p8AEAMt85Qa7LRkmbBs47DzrifNbkHi1nHnnKCJVq1FTUYTDJCLk9nfneKwmbs8n
	 qdjX5PsVSpzQw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AD72A5555F;
	Fri, 18 Dec 2026 23:12:16 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Sat, 19 Dec 2026 01:11:37 +0200
Subject: [PATCH v16 11/70] soc: qcom: smem: add a helper to read the SoC
 version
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
Message-Id: <20261219-cpr3-gfx-v16-11-34de6f321794@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1998;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=jd8Lb37q9OnsShQq78U+mn6GW96V4daOP09QZnIGV7E=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJb2p2pX46ihQ/a+YgR5otes9Qe3pjOgGdTnil
 sdWpJvxhwuJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW9qQAKCRCLPIo+Aiko
 1f4QCACkpJSuR11TlI6XcfinbxxZ5SMgPkqfAOdk1G9dm1YpkwHwRZkDjqDLGRT0Mz4GCZZnb01
 d7pUev4CQFPO2w36b/Gz+2JvxtkRl+uUJjVWRSETfJhNqoR4kJmIzo3BAM2Nlo11UKWtAM60Hv4
 OOgy4TuJaNQEWgp+U9tmXtdWXAD5ivKx3G03bnEXVtGBRFT4mnXXF/2A0JeKbPYLcWaIj0/FM31
 DUO/2OWnaFrx9vR8VzyIdzlzUS1wfGQUsq3/wkL6AIsX27oXn+fZ8AHROjpDCfrWoyAueiS3rci
 jDr+b97SFZut8G/Fa/h1TEpt/HHhoVDobE64KzItZUisJSr5
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reply-To: dmitry.baryshkov@oss.qualcomm.com
Content-Transfer-Encoding: 7bit

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

Drivers can read the SoC ID from SMEM, but not its version, even though
some SoC revisions need different tuning data, as MSM8996 v3.0 and v3.1
do for the GPU rail.

Add qcom_smem_get_soc_version() next to qcom_smem_get_soc_id().

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/soc/qcom/smem.c       | 23 +++++++++++++++++++++++
 include/linux/soc/qcom/smem.h |  1 +
 2 files changed, 24 insertions(+)

diff --git a/drivers/soc/qcom/smem.c b/drivers/soc/qcom/smem.c
index 78b9d8b9229b..a5129cd6ba6d 100644
--- a/drivers/soc/qcom/smem.c
+++ b/drivers/soc/qcom/smem.c
@@ -879,6 +879,29 @@ int qcom_smem_get_soc_id(u32 *id)
 }
 EXPORT_SYMBOL_GPL(qcom_smem_get_soc_id);
 
+/**
+ * qcom_smem_get_soc_version() - return the SoC version
+ * @version: On success, return the SoC version here, with the major number
+ *	     in the upper and the minor number in the lower 16 bits.
+ *
+ * Look up the SoC version from SMEM and return it.
+ *
+ * Return: 0 on success, negative errno on failure.
+ */
+int qcom_smem_get_soc_version(u32 *version)
+{
+	struct socinfo *info;
+
+	info = qcom_smem_get(QCOM_SMEM_HOST_ANY, SMEM_HW_SW_BUILD_ID, NULL);
+	if (IS_ERR(info))
+		return PTR_ERR(info);
+
+	*version = __le32_to_cpu(info->ver);
+
+	return 0;
+}
+EXPORT_SYMBOL_GPL(qcom_smem_get_soc_version);
+
 /**
  * qcom_smem_get_feature_code() - return the feature code
  * @code: On success, return the feature code here.
diff --git a/include/linux/soc/qcom/smem.h b/include/linux/soc/qcom/smem.h
index 3249cbd2016b..98908e426e2f 100644
--- a/include/linux/soc/qcom/smem.h
+++ b/include/linux/soc/qcom/smem.h
@@ -13,6 +13,7 @@ int qcom_smem_get_free_space(unsigned host);
 phys_addr_t qcom_smem_virt_to_phys(void *p);
 
 int qcom_smem_get_soc_id(u32 *id);
+int qcom_smem_get_soc_version(u32 *version);
 int qcom_smem_get_feature_code(u32 *code);
 
 int qcom_smem_bust_hwspin_lock_by_host(unsigned int host);

-- 
2.47.3


