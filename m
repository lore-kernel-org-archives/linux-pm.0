Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796035811;
	b=e49YMMXwvNEWvlXe973cLdGbuFhCwyX/hAEvzNKPzlKLI2BQUwqctOqsC+cPAqah9tSX
	 tXqxzfpCiYdX6EnTJj9gpJGtvu9WHDARsA4S7DKBxDDqYgO9ztnrALHDSxWMYNeAuBpOa
	 EnMs7a7oJ81gQZwijdpsyluSv8nWbDjfmSBZEz+A6dWudhrHk1rdbbPMnNuHmdLaz2qyK
	 zteoEZmx9orx1rN/dbk3pQ+MBZfPRmxuG5l5QFu4y7uf8RRkaKX4WTog6EPGVI7IvvO4s
	 tUTfxMQuk6AQ68VihkQCKuvaKTQsMvqajlP1zfl9gYhjDDTJSRofAUJo73DMFC3XRHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796035811;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=atpUgXtDbBbOIsvyiBgExz47p8EwC7fpH8mqI5EZwZ0=;
	b=eNmTvNE1AhLCOvLZUS8iPOYYtTpoMQDkTJRhMlZLbtUG8m2gtegHCD6aQOkpmlxXlGW2
	 mF9xiD1UIZNrzG4zYBGAVp31+PtHZ4gNS7Vm9/allxdK/pn+WpwHsG2ZKcSiO7EfE8nD9
	 Ugv2InYzTxzyXSq6gN9hiplx/cv8E2ltoRIMuf9Ss5xheMNHjRxK0gpBr+e1dYEj57XVH
	 1v2krR+S7cnsYr6LWXBF02sTOqqNqB/T9ESnQRVL9Xj06QMuXBmBO3cxWM+kJFP2tJxDe
	 RvnpzhYnACRN6lOHPUTDzxWp0c/MTBCh8NBehZUhiegoJGRv3c2q6bqjihi4iNMu9xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YpWIrVTe;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iM2ZeGzs;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58016606A692
	for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 10:50:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58016606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YpWIrVTe;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iM2ZeGzs
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9V8a93018160
	for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 10:50:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=atpUgXtDbBb
	OIsvyiBgExz47p8EwC7fpH8mqI5EZwZ0=; b=YpWIrVTe0K4dOdU6GxZ4yaj8PA0
	L/p5KWn4jThyYwf0xTdNmeZjgoXVVw2Z9z2sGlRcEvMh7Ve0mcX4wHbCu+QyNSV7
	IfkaLaqbm47WaUy56E+5W+dXO7W42cmcDNI7ZcNhVr3f2wxW7nRR88HZ+tf+QDRa
	l6c3jre5zeooPCuOj5KmkxgNAWzIFnSNLyCSWWQkOu5dJHhfMpE/2rd+rJ8LoBVs
	MTnoWGMoYgn03KuXqEQ+8SG2P8PIosxEUdXX6PY34ti0u5VWNg3x4Bji2JdC1lnU
	9q2onyD+Vw2RE541ne2ciJ5nPiHRpg+sZyGXZlMBxAoq4NziR9+B6DNMUag==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j92qph94k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 10:50:10 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55d53d0bd3dso166749351cf.1
        for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 02:50:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796035809; x=1796640609; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=atpUgXtDbBbOIsvyiBgExz47p8EwC7fpH8mqI5EZwZ0=;
        b=iM2ZeGzsHOTuFv19K7vHKjpG5Pb7Z3uNPoNxRLkq9KlBvz8a0rAURJ8aQxcjI/zPNJ
         587/GwAE2MKEqPyUD7sqoM4IQr1A0Um74U1apWSd0Y6fQvfPrUAxDIqZBi0+hR8k1OXB
         OhydvGKJ2KGxj2FIlIcswWVB3uc6Q2uPBmb5HjkD3LUQ/m3eE5WkxS6nj1Wqy6sn54Ej
         W5DoCTb2o9MlL4bYfUsdp/1ZSGZlsPwzhMGGQH0h5IEPhDuVuB1aOa7NfKOoiT7ERDwM
         GfnzLOjbLixYSVXuFRoY06aghoJkj7qvdujhZ3IDakn7eDE/d+4qsFKDC7MMi7BCcHvF
         wCIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796035809; x=1796640609;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=atpUgXtDbBbOIsvyiBgExz47p8EwC7fpH8mqI5EZwZ0=;
        b=WTYXXc0hvFadSDsuvKJjAvao614rCYifl6psfk+Tfq+Torm/gxbzxFhxR/nj7isNyT
         Z+Z1lkVx0c31ZSULy24q1oYzWA9V/EOFoho5b8KMgwOwrNPvEiGqUbFCU5NbarfP9wIG
         VUc8Z8ysp3vtBvMnpn5kf3ne1AeRW1BdbnTQiARYsWSyJrX1PHN+41X5wIQrYDJyEUKR
         /OgSBnpo8/l2NUe6c2a+NYM9sVKrNS7arjjKWG+5ZU1p2ZeLUDYDPxlTHBM/LLSJs9Vi
         BjT4XVWB+lMBdmdIymbB5oDar3ZNTLhgUDZEVEkBMbf/Q1BlqB3n73rFWtG8coE1zLIc
         YDyg==
X-Forwarded-Encrypted: i=1; AL+hErE+ym9xcl9pxbW3ONiG1BaXGALp66rMU2HaMYE2fmLcHKP5+sg31TNS2mAnYfQWRuz1JmoVeFy1xA==@vger.kernel.org
X-Gm-Message-State: APuU4Z+s/3VbQf6k+k7G3OQnyC990ezbDq2Q7/PinoAuiqBTPvWwWWL4
	K3PU4hHvekYzGoIB5tlkYDN3ohC2SlZlGZZAXEgKmWBEhlH5iTt5hCM8N9zhITqv3zf/RJdO3uA
	tP7aQDKhnRrqfTYeqgpchwm5uYEtC8OTSvhKXzgXzKIaPG6ajrXyhy5YdIxAIuQ==
X-Gm-Gg: AZFdTZcurZQML9nzVXBn9JhrxVuCqaJ4svoM+8rCfKuw93apgrxykIGXC90EPLsxNfy
	FbCq9asuFaGlCfmONh4zJHVAIg7lYB79RUQN5MM+NpKiRbnXQCYzJ4y26A8mFeEBHn8xqOmgIEX
	u/ioWjv7GUE7y01+uAdGp0944ca2/IJS3ZXJP5G9zLEd6/Q+j8ZmH/tn/yYfSFtn15Ake4AvcKi
	CAN8ftdOhNr1cDfiKkByn+20XZJ2ZjcxLIKt/IWVpKknTgWzbIrey1nuEMCiIZY5go5o6pDoxRz
	jeRK7V079zELbWSP1Ekn8Fqirn5v/WdppSuWvu4SBNeyEoO8pScwBr3OPZyE9spNMun1TWEJKO0
	MiI84tgjC1gNi5C+pi9Tb7ajZXF8HN/MmSuZPvVPxQKdI2pgkPcSzQ8Go+e+lv/2GTCBl6fbv6w
	==
X-Received: by 2002:ac8:5a43:0:b0:549:bbb2:d050 with SMTP id d75a77b69052e-55d6fce6cdbmr623121331cf.18.1796035809477;
        Mon, 30 Nov 2026 02:50:09 -0800 (PST)
X-Received: by 2002:ac8:5a43:0:b0:549:bbb2:d050 with SMTP id d75a77b69052e-55d6fce6cdbmr623120961cf.18.1796035808977;
        Mon, 30 Nov 2026 02:50:08 -0800 (PST)
Received: from lin-0772.qualcomm.com ([212.136.9.4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88442693sm845401435e9.1.2026.11.30.02.50.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 02:50:08 -0800 (PST)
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
Subject: [PATCH 05/10] media: qcom: cam-icc: add the SM8250 data
Date: Mon, 30 Nov 2026 12:49:50 +0200
Message-Id: <20261130104955.1288089-6-atanas.filipov@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130104955.1288089-1-atanas.filipov@oss.qualcomm.com>
References: <20261130104955.1288089-1-atanas.filipov@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: FZN5xRoVWnPg6JjcJtmIMVA38GQxSmbx
X-Authority-Analysis: v=2.4 cv=YMQKWhGx c=1 sm=1 tr=0 ts=6b0d54e2 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=dNlqnMcrdpbb+gQrTujlOQ==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=lpXxKjWkeYkCnsZDoSMA:9 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0MiBTYWx0ZWRfX2ozxdJc2fKfb
 azJD1WJ06W4C/cDjLYEhNoKrP8OznNrK7aOOzIXggCctLcIqSyMq6pTsZJfDfU5iwkIbAUQdxKy
 N+cJmJcQVtu291Wrr3TPW5ZQwDC0P5U=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0MiBTYWx0ZWRfX+aXWngd+dBR0
 aJMG51xeaBBVPHi8RfElgPtr3fX+qElLBCnqF1ZgsiNa3uJzEZ0EdS97LgRIVKN0C229qYzfazi
 L/DN4ZJKPzyfN+6fIEfGqZXfbJQHv4VJVjx1PRckZQeO+Lb6AQLoh2VbklgXzfgTf1s1rECnhTZ
 G65q/Tj3wUB3DmiinkQVYLfkwx+oZMLisIVnCt6XcvRAnr7alZ6j9hdnJk4GxJnmEhU4Zu9yTpS
 supjz5WbxwCaOVBU2lETekkkYR97Mkpqr+lHEWMrEP8b33Hq3iWgNKkh+6m+4ji/x/77NpiV8sK
 c9eFWf0CzjKxzhfE3JTbJvkpTOX9sNtkS+KEMHtQf1YgwaqZx5mUKXcYcfu5DdoIej0QuAtLfZ8
 6Yh1u+Zkov3E39UvKoCteq+9YtxnFeIr6nxm0CE+Dk9Ao23bEcfFciJ3A5RSLPb1rCRgx7mk8VF
 XRcY3FWS00+UIx9YyaA==
X-Proofpoint-GUID: FZN5xRoVWnPg6JjcJtmIMVA38GQxSmbx
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 priorityscore=1501 clxscore=1015 impostorscore=0
 bulkscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300042

Add the SM8250 camera NoC nodes, AHB levels, MMCX rail, static QoS
settings and error interrupt sources. The port list, the AHB levels,
the rail levels and the QoS values are taken from the downstream camera
driver of this SoC.

Signed-off-by: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/cam-icc/Makefile  |   2 +-
 .../platform/qcom/cam-icc/qcom-cam-icc-core.c |   1 +
 .../platform/qcom/cam-icc/qcom-cam-icc-core.h |   2 +
 .../qcom/cam-icc/qcom-cam-icc-sm8250.c        | 136 ++++++++++++++++++
 4 files changed, 140 insertions(+), 1 deletion(-)
 create mode 100644 drivers/media/platform/qcom/cam-icc/qcom-cam-icc-sm8250.c

diff --git a/drivers/media/platform/qcom/cam-icc/Makefile b/drivers/media/platform/qcom/cam-icc/Makefile
index 4d1cbf60fea0..aa2acbe56285 100644
--- a/drivers/media/platform/qcom/cam-icc/Makefile
+++ b/drivers/media/platform/qcom/cam-icc/Makefile
@@ -1,4 +1,4 @@
 # SPDX-License-Identifier: GPL-2.0-only
-qcom-cam-icc-y := qcom-cam-icc-core.o
+qcom-cam-icc-y := qcom-cam-icc-core.o qcom-cam-icc-sm8250.o
 
 obj-$(CONFIG_QCOM_CAM_ICC) += qcom-cam-icc.o
diff --git a/drivers/media/platform/qcom/cam-icc/qcom-cam-icc-core.c b/drivers/media/platform/qcom/cam-icc/qcom-cam-icc-core.c
index beb0ee0cad7a..0f49e8644de8 100644
--- a/drivers/media/platform/qcom/cam-icc/qcom-cam-icc-core.c
+++ b/drivers/media/platform/qcom/cam-icc/qcom-cam-icc-core.c
@@ -493,6 +493,7 @@ static int qcom_cam_icc_opp_init(struct qcom_cam_icc *camnoc)
 }
 
 static const struct of_device_id qcom_cam_icc_of_match[] = {
+	{ .compatible = "qcom,sm8250-cam-icc", .data = &qcom_cam_icc_sm8250_data },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, qcom_cam_icc_of_match);
diff --git a/drivers/media/platform/qcom/cam-icc/qcom-cam-icc-core.h b/drivers/media/platform/qcom/cam-icc/qcom-cam-icc-core.h
index 0de2aff3fe95..0ab90d22a6fd 100644
--- a/drivers/media/platform/qcom/cam-icc/qcom-cam-icc-core.h
+++ b/drivers/media/platform/qcom/cam-icc/qcom-cam-icc-core.h
@@ -139,4 +139,6 @@ struct qcom_cam_icc_data {
 		.clear_off = QCOM_CAM_ICC_##_type##ERRCLR_LOW,		\
 	}
 
+extern const struct qcom_cam_icc_data qcom_cam_icc_sm8250_data;
+
 #endif
diff --git a/drivers/media/platform/qcom/cam-icc/qcom-cam-icc-sm8250.c b/drivers/media/platform/qcom/cam-icc/qcom-cam-icc-sm8250.c
new file mode 100644
index 000000000000..4a74fc71de67
--- /dev/null
+++ b/drivers/media/platform/qcom/cam-icc/qcom-cam-icc-sm8250.c
@@ -0,0 +1,136 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#include <linux/array_size.h>
+#include <linux/bits.h>
+#include <linux/pm_domain.h>
+
+#include <dt-bindings/interconnect/qcom,sm8250-cam-icc.h>
+
+#include "qcom-cam-icc-core.h"
+
+#define SM8250_CDM		0x0000
+#define SM8250_FD		0x0600
+#define SM8250_IFE_LINEAR	0x0a00
+#define SM8250_IFE_RDI_RD	0x1000
+#define SM8250_IFE_RDI_WR	0x1400
+#define SM8250_IFE_UBWC_STATS	0x1a00
+#define SM8250_IPE0_RD		0x1e00
+#define SM8250_IPE1_BPS_RD	0x2400
+#define SM8250_IPE_BPS_WR	0x2800
+#define SM8250_JPEG		0x2e00
+
+enum {
+	SM8250_CAMNOC_RT0_WR = SLAVE_CAMNOC_AHB + 1,
+	SM8250_CAMNOC_RT0_RD,
+	SM8250_CAMNOC_NRT0_WR,
+	SM8250_CAMNOC_NRT0_RD,
+	SM8250_CAMNOC_NUM_NODES,
+};
+
+static const struct qcom_cam_icc_node sm8250_nodes[] = {
+	CAMNOC_PORT(MASTER_CAMNOC_IFE_LINEAR_WR, "camnoc_ife_linear_wr", SM8250_CAMNOC_RT0_WR),
+	CAMNOC_PORT(MASTER_CAMNOC_IFE_RDI_WR, "camnoc_ife_rdi_wr", SM8250_CAMNOC_RT0_WR),
+	CAMNOC_PORT(MASTER_CAMNOC_IFE_RDI_RD, "camnoc_ife_rdi_rd", SM8250_CAMNOC_RT0_RD),
+	CAMNOC_PORT(MASTER_CAMNOC_JPEG_WR, "camnoc_jpeg_wr", SM8250_CAMNOC_NRT0_WR),
+	CAMNOC_PORT(MASTER_CAMNOC_JPEG_RD, "camnoc_jpeg_rd", SM8250_CAMNOC_NRT0_RD),
+	{
+		.name = "camnoc_ahb",
+		.id = MASTER_CAMNOC_AHB,
+		.num_links = 1,
+		.links = { SLAVE_CAMNOC_AHB },
+	},
+	CAMNOC_LINK_SLAVE(SLAVE_CAMNOC_HF, "camnoc_hf", "hf"),
+	CAMNOC_LINK_SLAVE(SLAVE_CAMNOC_SF, "camnoc_sf", "sf"),
+	CAMNOC_LINK_SLAVE(SLAVE_CAMNOC_AHB, "camnoc_ahb_slv", "cfg"),
+	CAMNOC_INTERNAL(SM8250_CAMNOC_RT0_WR, "camnoc_rt0_wr", SLAVE_CAMNOC_HF,
+			QCOM_CAM_ICC_MERGE_SUM_INTERLEAVE),
+	CAMNOC_INTERNAL(SM8250_CAMNOC_RT0_RD, "camnoc_rt0_rd", SLAVE_CAMNOC_HF,
+			QCOM_CAM_ICC_MERGE_SUM_INTERLEAVE),
+	CAMNOC_INTERNAL(SM8250_CAMNOC_NRT0_WR, "camnoc_nrt0_wr", SLAVE_CAMNOC_SF,
+			QCOM_CAM_ICC_MERGE_SUM_INTERLEAVE),
+	CAMNOC_INTERNAL(SM8250_CAMNOC_NRT0_RD, "camnoc_nrt0_rd", SLAVE_CAMNOC_SF,
+			QCOM_CAM_ICC_MERGE_SUM_INTERLEAVE),
+};
+
+static const struct qcom_cam_icc_ahb_level sm8250_ahb_levels[] = {
+	{ .cfg_kbps = 76800,	.slow_ahb_rate = 80000000 },
+	{ .cfg_kbps = 150000,	.slow_ahb_rate = 80000000 },
+	{ .cfg_kbps = 300000,	.slow_ahb_rate = 80000000 },
+};
+
+static const char * const sm8250_rail_pd_names[] = { "mmcx" };
+
+static const struct dev_pm_domain_attach_data sm8250_rail_pd_data = {
+	.pd_names = sm8250_rail_pd_names,
+	.num_pd_names = ARRAY_SIZE(sm8250_rail_pd_names),
+	.pd_flags = PD_FLAG_REQUIRED_OPP,
+};
+
+static const struct qcom_cam_icc_qos sm8250_qos[] = {
+	CAMNOC_QOS(SM8250_CDM, URGENCY_LOW, 0x3),
+	CAMNOC_QOS(SM8250_FD, URGENCY_LOW, 0x33),
+	CAMNOC_QOS(SM8250_IFE_LINEAR, PRIORITYLUT_LOW, 0x66665433),
+	CAMNOC_QOS(SM8250_IFE_LINEAR, PRIORITYLUT_HIGH, 0x66666666),
+	CAMNOC_QOS(SM8250_IFE_LINEAR, URGENCY_LOW, 0x1030),
+	CAMNOC_QOS(SM8250_IFE_LINEAR, DANGERLUT_LOW, 0xffffff00),
+	CAMNOC_QOS(SM8250_IFE_LINEAR, SAFELUT_LOW, 0xf),
+	CAMNOC_QOS(SM8250_IFE_RDI_RD, URGENCY_LOW, 0x3),
+	CAMNOC_QOS(SM8250_IFE_RDI_RD, DANGERLUT_LOW, 0x0),
+	CAMNOC_QOS(SM8250_IFE_RDI_WR, PRIORITYLUT_LOW, 0x66665433),
+	CAMNOC_QOS(SM8250_IFE_RDI_WR, PRIORITYLUT_HIGH, 0x66666666),
+	CAMNOC_QOS(SM8250_IFE_RDI_WR, URGENCY_LOW, 0x1030),
+	CAMNOC_QOS(SM8250_IFE_RDI_WR, DANGERLUT_LOW, 0xffffff00),
+	CAMNOC_QOS(SM8250_IFE_RDI_WR, SAFELUT_LOW, 0xf),
+	CAMNOC_QOS(SM8250_IFE_UBWC_STATS, PRIORITYLUT_LOW, 0x66665433),
+	CAMNOC_QOS(SM8250_IFE_UBWC_STATS, PRIORITYLUT_HIGH, 0x66666666),
+	CAMNOC_QOS(SM8250_IFE_UBWC_STATS, URGENCY_LOW, 0x1030),
+	CAMNOC_QOS(SM8250_IFE_UBWC_STATS, DANGERLUT_LOW, 0xffffff00),
+	CAMNOC_QOS(SM8250_IFE_UBWC_STATS, SAFELUT_LOW, 0xf),
+	CAMNOC_QOS(SM8250_IPE0_RD, URGENCY_LOW, 0x3),
+	CAMNOC_QOS(SM8250_IPE1_BPS_RD, URGENCY_LOW, 0x3),
+	CAMNOC_QOS(SM8250_IPE_BPS_WR, PRIORITYLUT_LOW, 0x33333333),
+	CAMNOC_QOS(SM8250_IPE_BPS_WR, PRIORITYLUT_HIGH, 0x33333333),
+	CAMNOC_QOS(SM8250_IPE_BPS_WR, URGENCY_LOW, 0x30),
+	CAMNOC_QOS(SM8250_JPEG, PRIORITYLUT_LOW, 0x22222222),
+	CAMNOC_QOS(SM8250_JPEG, PRIORITYLUT_HIGH, 0x22222222),
+	CAMNOC_QOS(SM8250_JPEG, URGENCY_LOW, 0x22),
+};
+
+static const struct qcom_cam_icc_sbm sm8250_sbm = {
+	.enable_reg = 0x3840,
+	.status_reg = 0x3848,
+	.clear_reg = 0x3880,
+	.clear_val = 0x1,
+};
+
+static const struct qcom_cam_icc_irq_err sm8250_irq_errs[] = {
+	CAMNOC_IRQ_ERR("ife_ubwc_stats encode", BIT(1), SM8250_IFE_UBWC_STATS, ENC, 1),
+	CAMNOC_IRQ_ERR("ipe1_bps_rd decode", BIT(2), SM8250_IPE1_BPS_RD, DEC, 1),
+	CAMNOC_IRQ_ERR("ipe0_rd decode", BIT(3), SM8250_IPE0_RD, DEC, 1),
+	CAMNOC_IRQ_ERR("ipe_bps_wr encode", BIT(4), SM8250_IPE_BPS_WR, ENC, 1),
+};
+
+static const struct qcom_cam_icc_erl sm8250_erl = {
+	.base = 0x7000,
+	.sbm_mask = BIT(0),
+};
+
+const struct qcom_cam_icc_data qcom_cam_icc_sm8250_data = {
+	.rate_clk	= "camnoc_axi",
+	.nodes		= sm8250_nodes,
+	.num_nodes	= ARRAY_SIZE(sm8250_nodes),
+	.num_ids	= SM8250_CAMNOC_NUM_NODES,
+	.ahb_levels	= sm8250_ahb_levels,
+	.num_ahb_levels	= ARRAY_SIZE(sm8250_ahb_levels),
+	.ahb_id		= SLAVE_CAMNOC_AHB,
+	.rail_pd_data	= &sm8250_rail_pd_data,
+	.qos		= sm8250_qos,
+	.num_qos	= ARRAY_SIZE(sm8250_qos),
+	.sbm		= &sm8250_sbm,
+	.irq_errs	= sm8250_irq_errs,
+	.num_irq_errs	= ARRAY_SIZE(sm8250_irq_errs),
+	.erl		= &sm8250_erl,
+};
-- 
2.25.1

