Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797603443;
	b=NVFkdOTL3Waa+c52U+ECDX/LhkcsW4mWqPkjq/6Ryhrbly/do0gtv5kJY6RBQ8LkWjYk
	 8A+3N1o3/KkcuinAgINJje4LfyW8X0nN570BPfSbitEEA+/0OlQXg0Zn06i2emW17j25h
	 4VDc28WFWzGSJdjqHdDO+ZXwxC/Lol4QEJHPuyasQCVrFcLdrZj2s+Dvbr+Vy/BX+w25F
	 e/3aGnRMeVdN/FcrQSIVvnEVly1Gt24311ck78sBKi2B44SpOp00XwoF0UzH+162dt9WN
	 OPYfS7bqghmrQNQVXVG+d6ZpMdkVOR4MhEkGrXNSlslAhzmYK6BXmZJQICzN6Puw/0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797603443;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=fifvUEZ8F1lSD9Ge3DJ9XsF/8P/oSFSzyZSxHgBOXho=;
	b=rjhJsgP+HY3//Ca20O6j9IIO3+MOATac5Bn3+MNrti0M3mT5Rw3/2w7w7EF+zXUZj9q5
	 yLn4NdRP6ZJyVmV60vgbtEv46tWazQ0RFmJiwtEsyuyVjrMMWyPvtrP6NGCBUllDdvwZm
	 G8WQZAyB/qmEmkv7psYmesE5isWHcD5BRGtT2uQZ6rRZC5Uww3UeFui5jQ+z/WMi9Hq9Q
	 iP1jYxaPRnxSutxfeLeycwlJSzlyz1Qdip8oNPAfKk1hHlAIsidEewTig/cRJyjA+G2uf
	 1pCgSiJEmcUcg2Q7z95c47theKxFpv7C18iOfol2a8WBfNvkAla/aJ35nM+ZWbbJAVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="fz/Tm2Rg";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bf4QwyE7;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBC6F60A2629
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 14:17:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBC6F60A2629
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fz/Tm2Rg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bf4QwyE7
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfdpH471318
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 14:17:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=fifvUEZ8F1l
	SD9Ge3DJ9XsF/8P/oSFSzyZSxHgBOXho=; b=fz/Tm2Rg7zXS3SHW/aE9ZO87kUu
	Pm7xUa7oGb1qiaDPtDw0NtRowcBP4cDpC2pHUlveSF2jJaonpH1YOeJAkJ0WOD0F
	kzt+PLBS7h78slDOhqk+ZMasbenqJ1qXaWvT95Qu2frqt/kC18/pf788IJjqX8D8
	0ifxiepIguexRUEVIUBMw09BaJp6X/9keJrekEYV0u5iTWSREYEn/t8FCiO7JnPL
	FWZgJThxjEVtcvY+ANGhaAPz7CzljozVqRC64MPk3uiIG8y/rXOk1Ddbqg2tnf32
	nFiWUOv84sAAEKB7m5GHeK/kOEWyVuPHuu1qmlE4pBYEVJyifD4VYGouMaQ==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmwjpab5p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 14:17:22 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-98a829c43f3so364393241.1
        for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 06:17:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797603441; x=1798208241; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fifvUEZ8F1lSD9Ge3DJ9XsF/8P/oSFSzyZSxHgBOXho=;
        b=bf4QwyE7fz3kIkR9SaFLVmWiAsl6vSNaWkxWcwJXoJHB7a1TaaR7Xmguh8AfOqyg7O
         CZ6CYx+yiomv+rvItdTmXRXmvvVkhd11lNkd1H/chcK8V3TyM7ERpvL6Sw/So3/1g2Cy
         FYKF7cZWrR4+XvD8NRgM9JMUQnAQV42mPxMFeIgXmF0Qe5QR4FMRudNqJ7cwpeM28Raq
         fGWr5yPmIP4akVMkhV/1GhRgneZ8Br5jL+UzVsqp7fQOhlVzcEc21KWJ3mz2HXhTgWFv
         ZIu3hrf2uI/yRcjRLaoNTwqQxg6j86Y3e7968P0mptOM34ZY8Cem0V0nKds0U7HjOsNJ
         p+kg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797603441; x=1798208241;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fifvUEZ8F1lSD9Ge3DJ9XsF/8P/oSFSzyZSxHgBOXho=;
        b=Uydn1vEqQkFPBmtjmazGMBK1RSka7q3QiufCNr6PU6qaM41YTXAEpoeqUAezQJ7wHn
         m8got7BgU6yQcSYe2VswOSGssI7vyTdHRC8S6rEInSH6wwMw2s8tXrdI1ZTJuuFc64je
         xahXubtWJhjobcXsuWVU7LtQTYQGPFievLPbUhMHKlU5T05zr0UCEZ0u48iinGcmzdHx
         4Grt4tLb3D3lqgh9DaYZlKUVc01LcXTRVT3Wt4wk4PQ37vhPY9BhLyp5tH+BlbRYyrp2
         xa02ONJfrd5c9YStP9pZ8OQHQ2zZjXJFo37wFxPd9hFiBZbGSeYMY4KtCrZQ/nGBzegO
         BIQA==
X-Forwarded-Encrypted: i=1; AL+hErFyM5RN/Kh7RMNEWwuHm+lfLRrkZriT8DOjOpOcB5QPmsbfIlgyIiHgvFND9xlmOOM+7wg1OZXxdg==@vger.kernel.org
X-Gm-Message-State: AB4q+uF5cAMAudbDFw/m08l595F5+LmMDj5vs0XQwYG6lcANh8IrYMRi
	9YH+B5FBOUjswKdc9Kpklgc4aYT6SvKCJLuY3nCh85hw7ZMjbPAd5KgCkxvR7WJJzKYUYNsqm4g
	uGxFNpM5wJ5HE7q5MTvDlG9shfBCL8i1cpgzNiGZb8Dmu9Sr0ZF+35tNEL72OeQ==
X-Gm-Gg: AZFdTZdMJno2BQJtdJ5QnYCc7wWHR0RExFmtbWX/Y0h4kTidQ6X7QGi0O2MIfYomMUS
	MEKu2Xk/pvNgASwHZOgcoOhN/BAZ3Cqip+qaMvlQDidJ826C/L/vhnEk+wMwxctagmta7Z0GeU1
	bDefA9ShOevXuX4aDkGyaCknsK9HCTNOhFKB9XHDRfsNSXVcxZNqHtGQYcNwRpl7FLHwYF24g6x
	Qa1ED72mo9PaafJZ5EGQIjgz1O4iTBs48Uk5bshWfkDCnsT+qatHyekbEbtMa/zaNpyDW4yHnWk
	fdYw/xfF6pT1x5I2OLZG5Gyk08LV13kBwj6IG+bMYW6+MUF7xQjY8pvnqJRLKiQIym9/uLeJHrm
	XWp+euvWqOCA3joTq11Stagrr1K18iHIyVyR95V7xFcrB92PDu5SKCCrtsQlXMW5aLJwafugnpm
	nVKW7arzXU
X-Received: by 2002:a05:6102:3ec3:b0:7cc:95ed:3147 with SMTP id ada2fe7eead31-7dd6c3448ffmr2429139137.34.1797603441225;
        Fri, 18 Dec 2026 06:17:21 -0800 (PST)
X-Received: by 2002:a05:6102:3ec3:b0:7cc:95ed:3147 with SMTP id ada2fe7eead31-7dd6c3448ffmr2429093137.34.1797603440696;
        Fri, 18 Dec 2026 06:17:20 -0800 (PST)
Received: from lin-0772.qualcomm.com ([212.136.9.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ec0681b1f9sm11700015f8f.55.2026.12.18.06.17.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 06:17:19 -0800 (PST)
From: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
To: djakov@kernel.org, bod@kernel.org, linux-pm@vger.kernel.org,
        linux-media@vger.kernel.org
Cc: mchehab@kernel.org, andersson@kernel.org, konradybcio@kernel.org,
        abelvesa@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, loic.poulain@oss.qualcomm.com,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Prashant Shrotriya <pshrotri@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>,
        Atanas Filipov <atanas.filipov@oss.qualcomm.com>
Subject: [PATCH v3 06/10] interconnect: qcom: cam-icc: add the SC7280 data
Date: Fri, 18 Dec 2026 16:17:00 +0200
Message-Id: <20261218141704.3506896-7-atanas.filipov@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261218141704.3506896-1-atanas.filipov@oss.qualcomm.com>
References: <20261218141704.3506896-1-atanas.filipov@oss.qualcomm.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1NiBTYWx0ZWRfXyvnAawC1Y5f4
 by/IpeDEQbAjz0S4o8Ls/Y8mQIOshDyx4qH2I3L9k85MQbiYYWeV+gYxkt3SKYuWI5yJ8LUYK+F
 K5Ddo/Zmn6uz2rKGQsmFHQPPZipdTFQ=
X-Proofpoint-GUID: ZNEaFdXznKDqr-WQOxdUvlYUHwNr5AeO
X-Proofpoint-ORIG-GUID: ZNEaFdXznKDqr-WQOxdUvlYUHwNr5AeO
X-Authority-Analysis: v=2.4 cv=XuJvqlF9 c=1 sm=1 tr=0 ts=6b254072 cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=dNlqnMcrdpbb+gQrTujlOQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=DHg_8S4HXRWOrcByvV4A:9 a=TOPH6uDL9cOC6tEoww4z:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1NiBTYWx0ZWRfX6bixKZFEnUEe
 7vyKr14+CnglzyYhTGXTDTlxHbLmACQNof3FyCxtH9tCrpzbCttcYe8hALcmg+IEWL3quEMoFeQ
 5jU69uzoesGZXadWv6K4tMZcJl3n3+lrOpTb9u2KqcSEwFdb76ddLGt4ywySV9rdMCmvhG4/TaI
 ktzVZFsqppDv1yn0uIKgHPi4qw+78Euccc1b2ijPjQjD+wY0NnNVJ/C35Nnvt4dofrQJv2jEJFa
 S9a/EuG5W9XpY5CD1i+WcGmisAsyQLJDofRBF4UXlk4acA88m6kdjMOwqPuxoFhEzfGQ7ni6JpA
 dmrkAXheyEI4iNI36dy4LUjw0Mb0Ve2q03Vj9mF8PlksDTt0MKAP2wEurpOBRPfjsMM2z5v70ce
 kl0pS4nFP7RQSAKpt4krhFa4h9BIxrnUIHbJ1C5PDHHKncTrXD3wrIbL3jdj9f/k8uY233VpXAv
 zRMUJ/zeWWnf/rBhZFg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 suspectscore=0 spamscore=0 impostorscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180056

Add the SC7280 camera NoC nodes, CX rail, static QoS settings and
error interrupt sources. The port list, the rail levels and the QoS
values are taken from the downstream camera driver of this SoC.

Signed-off-by: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
---
 drivers/interconnect/qcom/Makefile         |   2 +-
 drivers/interconnect/qcom/cam-icc-sc7280.c | 131 +++++++++++++++++++++
 drivers/interconnect/qcom/cam-icc.c        |   1 +
 drivers/interconnect/qcom/cam-icc.h        |   1 +
 4 files changed, 134 insertions(+), 1 deletion(-)
 create mode 100644 drivers/interconnect/qcom/cam-icc-sc7280.c

diff --git a/drivers/interconnect/qcom/Makefile b/drivers/interconnect/qcom/Makefile
index c2cecc63273d..d91b10a94cda 100644
--- a/drivers/interconnect/qcom/Makefile
+++ b/drivers/interconnect/qcom/Makefile
@@ -4,7 +4,7 @@ obj-$(CONFIG_INTERCONNECT_QCOM) += interconnect_qcom.o
 
 interconnect_qcom-y			:= icc-common.o
 icc-bcm-voter-objs			:= bcm-voter.o
-qcom-cam-icc-objs			:= cam-icc.o cam-icc-sm8250.o
+qcom-cam-icc-objs			:= cam-icc.o cam-icc-sc7280.o cam-icc-sm8250.o
 qnoc-eliza-objs				:= eliza.o
 qnoc-glymur-objs			:= glymur.o
 qnoc-halliday-objs			:= halliday.o
diff --git a/drivers/interconnect/qcom/cam-icc-sc7280.c b/drivers/interconnect/qcom/cam-icc-sc7280.c
new file mode 100644
index 000000000000..af25fb63e791
--- /dev/null
+++ b/drivers/interconnect/qcom/cam-icc-sc7280.c
@@ -0,0 +1,131 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#include <linux/array_size.h>
+#include <linux/bits.h>
+#include <linux/pm_domain.h>
+
+#include <dt-bindings/interconnect/qcom,sc7280-camicc.h>
+
+#include "cam-icc.h"
+
+#define REG_SBM_FAULTINEN0_LOW		0x2240
+#define REG_SBM_FAULTINSTATUS0_LOW	0x2248
+#define REG_SBM_FLAGOUTCLR0_LOW		0x2280
+#define REG_NRT_NIU_2			0x2600
+#define REG_NRT_NIU_1			0x2a00
+#define REG_NRT_NIU_0			0x2e00
+#define REG_IFE_NIU_2			0x3600
+#define REG_IFE_NIU_0			0x3a00
+#define REG_CDM_NIU			0x4200
+#define REG_IFE_NIU_0_QOSGEN		0x4700
+#define REG_IFE_NIU_2_QOSGEN		0x4800
+#define REG_ERL				0x4f00
+#define REG_IFE_NIU_1_QOSGEN		0x5180
+#define REG_IFE_NIU_1			0x5400
+
+enum {
+	SC7280_CAMNOC_RT0_WR = SLAVE_CAMNOC_AHB + 1,
+	SC7280_CAMNOC_NRT0_WR,
+	SC7280_CAMNOC_NRT0_RD,
+	SC7280_CAMNOC_NUM_NODES,
+};
+
+static const struct qcom_cam_icc_node sc7280_nodes[] = {
+	CAMNOC_PORT(MASTER_CAMNOC_IFE_RDI_WR, "camnoc_ife_rdi_wr", SC7280_CAMNOC_RT0_WR, 32),
+	CAMNOC_PORT(MASTER_CAMNOC_IFE_PIXEL_WR, "camnoc_ife_pixel_wr", SC7280_CAMNOC_RT0_WR, 32),
+	CAMNOC_PORT(MASTER_CAMNOC_IFE2_PIXEL_WR, "camnoc_ife2_pixel_wr", SC7280_CAMNOC_RT0_WR, 32),
+	CAMNOC_PORT(MASTER_CAMNOC_JPEG_WR, "camnoc_jpeg_wr", SC7280_CAMNOC_NRT0_WR, 16),
+	CAMNOC_PORT(MASTER_CAMNOC_JPEG_RD, "camnoc_jpeg_rd", SC7280_CAMNOC_NRT0_RD, 16),
+	{
+		.name = "camnoc_ahb",
+		.id = MASTER_CAMNOC_AHB,
+		.link = SLAVE_CAMNOC_AHB,
+	},
+	CAMNOC_LINK_SLAVE(SLAVE_CAMNOC_HF, "camnoc_hf", "hf"),
+	CAMNOC_LINK_SLAVE(SLAVE_CAMNOC_SF, "camnoc_sf", "sf"),
+	CAMNOC_LINK_SLAVE(SLAVE_CAMNOC_AHB, "camnoc_ahb_slv", "cfg"),
+	CAMNOC_INTERNAL(SC7280_CAMNOC_RT0_WR, "camnoc_rt0_wr", SLAVE_CAMNOC_HF, 64),
+	CAMNOC_INTERNAL(SC7280_CAMNOC_NRT0_WR, "camnoc_nrt0_wr", SLAVE_CAMNOC_SF, 32),
+	CAMNOC_INTERNAL(SC7280_CAMNOC_NRT0_RD, "camnoc_nrt0_rd", SLAVE_CAMNOC_SF, 32),
+};
+
+static const char * const sc7280_rail_pd_names[] = { "cx" };
+
+static const struct dev_pm_domain_attach_data sc7280_rail_pd_data = {
+	.pd_names = sc7280_rail_pd_names,
+	.num_pd_names = ARRAY_SIZE(sc7280_rail_pd_names),
+	.pd_flags = PD_FLAG_REQUIRED_OPP,
+};
+
+static const struct qcom_cam_icc_qos sc7280_qos[] = {
+	CAMNOC_QOS(REG_CDM_NIU, URGENCY_LOW, 0x3),
+	CAMNOC_QOS(REG_IFE_NIU_2, PRIORITYLUT_LOW, 0x55554433),
+	CAMNOC_QOS(REG_IFE_NIU_2, PRIORITYLUT_HIGH, 0x66666666),
+	CAMNOC_QOS(REG_IFE_NIU_2, URGENCY_LOW, 0x1030),
+	CAMNOC_QOS(REG_IFE_NIU_2, DANGERLUT_LOW, 0xffffff00),
+	CAMNOC_QOS(REG_IFE_NIU_2, SAFELUT_LOW, 0xf),
+	CAMNOC_QOS(REG_IFE_NIU_2_QOSGEN, MAINCTL_LOW, 0x2),
+	CAMNOC_QOS(REG_IFE_NIU_2_QOSGEN, SHAPING_LOW, 0x07070707),
+	CAMNOC_QOS(REG_IFE_NIU_2_QOSGEN, SHAPING_HIGH, 0x07070707),
+	CAMNOC_QOS(REG_IFE_NIU_0, PRIORITYLUT_LOW, 0x55554433),
+	CAMNOC_QOS(REG_IFE_NIU_0, PRIORITYLUT_HIGH, 0x66666666),
+	CAMNOC_QOS(REG_IFE_NIU_0, URGENCY_LOW, 0x1030),
+	CAMNOC_QOS(REG_IFE_NIU_0, DANGERLUT_LOW, 0xffffff00),
+	CAMNOC_QOS(REG_IFE_NIU_0, SAFELUT_LOW, 0xf),
+	CAMNOC_QOS(REG_IFE_NIU_0, ENCCTL_LOW, 0x1),
+	CAMNOC_QOS(REG_IFE_NIU_0_QOSGEN, MAINCTL_LOW, 0x2),
+	CAMNOC_QOS(REG_IFE_NIU_0_QOSGEN, SHAPING_LOW, 0x07070707),
+	CAMNOC_QOS(REG_IFE_NIU_0_QOSGEN, SHAPING_HIGH, 0x07070707),
+	CAMNOC_QOS(REG_IFE_NIU_1, PRIORITYLUT_LOW, 0x55554433),
+	CAMNOC_QOS(REG_IFE_NIU_1, PRIORITYLUT_HIGH, 0x66666666),
+	CAMNOC_QOS(REG_IFE_NIU_1, URGENCY_LOW, 0x1030),
+	CAMNOC_QOS(REG_IFE_NIU_1, DANGERLUT_LOW, 0xffffff00),
+	CAMNOC_QOS(REG_IFE_NIU_1, SAFELUT_LOW, 0xf),
+	CAMNOC_QOS(REG_IFE_NIU_1_QOSGEN, MAINCTL_LOW, 0x2),
+	CAMNOC_QOS(REG_IFE_NIU_1_QOSGEN, SHAPING_LOW, 0x07070707),
+	CAMNOC_QOS(REG_IFE_NIU_1_QOSGEN, SHAPING_HIGH, 0x07070707),
+	CAMNOC_QOS(REG_NRT_NIU_0, URGENCY_LOW, 0x3),
+	CAMNOC_QOS(REG_NRT_NIU_1, PRIORITYLUT_LOW, 0x33333333),
+	CAMNOC_QOS(REG_NRT_NIU_1, PRIORITYLUT_HIGH, 0x33333333),
+	CAMNOC_QOS(REG_NRT_NIU_1, URGENCY_LOW, 0x30),
+	CAMNOC_QOS(REG_NRT_NIU_2, PRIORITYLUT_LOW, 0x22222222),
+	CAMNOC_QOS(REG_NRT_NIU_2, PRIORITYLUT_HIGH, 0x22222222),
+	CAMNOC_QOS(REG_NRT_NIU_2, URGENCY_LOW, 0x22),
+};
+
+static const struct qcom_cam_icc_sbm sc7280_sbm = {
+	.enable_reg = REG_SBM_FAULTINEN0_LOW,
+	.status_reg = REG_SBM_FAULTINSTATUS0_LOW,
+	.clear_reg = REG_SBM_FLAGOUTCLR0_LOW,
+	.clear_val = BIT(1),
+};
+
+static const struct qcom_cam_icc_irq_err sc7280_irq_errs[] = {
+	CAMNOC_IRQ_ENC_ERR("ife_niu_0 encode", BIT(1), REG_IFE_NIU_0, 1),
+	CAMNOC_IRQ_ENC_ERR("ife_niu_1 encode", BIT(2), REG_IFE_NIU_1, 1),
+	CAMNOC_IRQ_DEC_ERR("nrt_niu_0 decode", BIT(3), REG_NRT_NIU_0, 1),
+	CAMNOC_IRQ_ENC_ERR("nrt_niu_1 encode", BIT(4), REG_NRT_NIU_1, 1),
+};
+
+static const struct qcom_cam_icc_erl sc7280_err_log = {
+	.base = REG_ERL,
+	.sbm_mask = BIT(0),
+};
+
+const struct qcom_cam_icc_data qcom_cam_icc_sc7280_data = {
+	.rate_clk	= "axi",
+	.nodes		= sc7280_nodes,
+	.num_nodes	= ARRAY_SIZE(sc7280_nodes),
+	.num_ids	= SC7280_CAMNOC_NUM_NODES,
+	.ahb_id		= SLAVE_CAMNOC_AHB,
+	.rail_pd_data	= &sc7280_rail_pd_data,
+	.qos		= sc7280_qos,
+	.num_qos	= ARRAY_SIZE(sc7280_qos),
+	.sbm		= &sc7280_sbm,
+	.irq_errs	= sc7280_irq_errs,
+	.num_irq_errs	= ARRAY_SIZE(sc7280_irq_errs),
+	.err_logger	= &sc7280_err_log,
+};
diff --git a/drivers/interconnect/qcom/cam-icc.c b/drivers/interconnect/qcom/cam-icc.c
index a63094235f9d..b0d132c75b56 100644
--- a/drivers/interconnect/qcom/cam-icc.c
+++ b/drivers/interconnect/qcom/cam-icc.c
@@ -512,6 +512,7 @@ static int qcom_cam_icc_opp_init(struct qcom_cam_icc *camnoc)
 }
 
 static const struct of_device_id qcom_cam_icc_of_match[] = {
+	{ .compatible = "qcom,sc7280-camicc", .data = &qcom_cam_icc_sc7280_data },
 	{ .compatible = "qcom,sm8250-camicc", .data = &qcom_cam_icc_sm8250_data },
 	{ }
 };
diff --git a/drivers/interconnect/qcom/cam-icc.h b/drivers/interconnect/qcom/cam-icc.h
index dfec4a4a5dda..4d144423442a 100644
--- a/drivers/interconnect/qcom/cam-icc.h
+++ b/drivers/interconnect/qcom/cam-icc.h
@@ -122,6 +122,7 @@ struct qcom_cam_icc_data {
 		.clear_off = QCOM_CAM_ICC_ENCERRCLR_LOW,		\
 	}
 
+extern const struct qcom_cam_icc_data qcom_cam_icc_sc7280_data;
 extern const struct qcom_cam_icc_data qcom_cam_icc_sm8250_data;
 
 #endif
-- 
2.34.1

