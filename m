Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797603440;
	b=nfZ3myxEsOl+Ec3va3JRWGx4pInLxOcXvvZjrzB2Qv6Jz6Lugb55hLHMSo2s0VcgC9B4
	 wj7zSMsZWEVWw898dwco0iGVfvh81DT/qpdbchDx4lXp3mb0pxwGlw3Q4KzJYzGocUjWL
	 ByY6vbDnHhr4yhWgdSXmbopm4acjmTSfgmtBA21pHRyqowBmQxXJXnxZ3iIu4P5HHoIxs
	 VDxt2GMQRQLjgXeqVBe0puGmYMwh0CXlbRp9Ofdcxj3tGeAiKbSWahaJyp92ZS4eKS/H/
	 1YK3LZSuBpQitUnFoCBtSNrKkrAnHbxIi7xnTTdaiVBAOuz9OQ7pAO3U5ZV7QMuYLwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797603440;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=kkaSqiFCr6MHrCvOFSWakNtHU+t/q8ifLaJqgOEQEuQ=;
	b=bvRu5crRelte+v7ECBI+f22R4lBnNblyXyYOH2cQqh7vA51wTh4Rf61nxc47Adr5cS2S
	 BXCWO3SAtnnxfwRIG1r5n2yMQ6/PqqeLFZA2Ggw1n0SaD/433zE+kssW9zSEIGB6mzjHp
	 ukaox4R6Oym7YVFfT2gw195aLg9j8sIOag00fPRelx8oqU2I3c80Gl+tkxoP8l1wVhCHP
	 0rcIMdt68yzwJ8dTKbZVD4og95Oj1R5SmNvAwzxOeuzmhahNZEx9TviMPc9mV/vCI3yVT
	 z8UA2GEbdWvoqMw65tLm5t46VQgBdXeXPNAlQm4Q/hxQLkYvSh+f9aM+RV7V5iUB5Sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CpjL98bk;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="BUh/UbYh";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CADDB60A260C
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 14:17:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CADDB60A260C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CpjL98bk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BUh/UbYh
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfrhe2454440
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 14:17:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=kkaSqiFCr6M
	HrCvOFSWakNtHU+t/q8ifLaJqgOEQEuQ=; b=CpjL98bkAGd3D0ZGEUDiVDhtVD7
	MW5rTqqJVWHTa1df3pPQ0Nk0+sV71BKlC1akjk3ozFCU7hrjb7IvrFHqFC1fJRVy
	yCzH7a5UeTT4EpvgU+J+JzWNxnhVJfUrSorZPw90jwTczBspAzTLM1eRmx/6n2WL
	HRnFf8cniQ9ndd3isL6UuhUPcp/B7dgDm/i3X098znhZCSklfSYRVcL7+NelVEmr
	EBI6eGy8nSOrOZv2vEkO2YloIT81D1IqGaK4z4shPtqnFuSPfep/A297rjAgC/vb
	UYLKsxSVXAJLfd5IvsTOYfTq4vdHp2kKv8QTVZku+G41yG1m1HNBYMnDxIA==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfp1x01-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 14:17:17 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7db14716c4eso602620137.1
        for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 06:17:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797603437; x=1798208237; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kkaSqiFCr6MHrCvOFSWakNtHU+t/q8ifLaJqgOEQEuQ=;
        b=BUh/UbYhy+6US9Wossy7Zsv3wwU2rbQNECQRsMEoxImpkKk2rNjIxx/PfkSHG1/Qth
         x1vshTVqpbaHELfbrbSxzx2MRFNkCDjlaMYFW3nRcwKrnE2xQDoyPx4Lnr0I4+WUZGhO
         Zsyfpx67ZoyYUZA1wDmkE44bWV9UPh1NBLRAdDCyqugRNX4jRpbk9uizCYsSNkhv3C0T
         t4HSILpaQtAsJCyBDY2UwT9kRqcF8gftat3fAcIE0VBnuzEVxLgfWIdG0d+mbLiVf6K4
         XNQIJGdsu53g1igrXacQe0MizlVPkuvuKgqE34UPU0z7CeyexHYAZkfMJdZF9pfVr1XT
         D4Gg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797603437; x=1798208237;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kkaSqiFCr6MHrCvOFSWakNtHU+t/q8ifLaJqgOEQEuQ=;
        b=ZDq/MZKqkxl3zjfole90IKoSnp7GWycNSTVQZRcMulbTMzwmZAucxdAbnhADg0anxL
         /AXFH5de+WqYDFw21x3boh2CdyOFBb9/QYaBjsrjUubTOiE8jJGXFFAGDWhYiJuP2tdt
         g3iTAmsMAcGR1o7LLrhO+56xShJE7QhNx0KsQFwbM9L+T72qUgudmMVwpbIDE2HM2SeI
         bRa0spfdEh7kskm4wuzwwjbub8c8BJLa6h4z1iLl68vKvsCSq1VkuRJPBnC1ZXQHHzXf
         OL8BLAuJiQHeqrA5aXIAgldM4KRsK/jMnjbbzF2+UfdIFrPssY0zbOztHqd7W0PMiFKq
         Jm5w==
X-Forwarded-Encrypted: i=1; AL+hErHpg/xZ2jWpNX69fL/Wrchg49YSwnFMcVwIQQTRCV2PvDa7/+L4JGTh+pmHp/gaQj/cWQYK2psW2Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uHtJev873KI42FPqLQb5/f0qIfBvsD8CPFDTu81Z5UW2JfxTR/z
	vIx4VDFVqX9TDYEnEAuuR7QIc392QTDu9TSWJyNWVU3x7oyQT5z+MPuBbWilMjSy8O8fmT0vz+w
	YmL/42WgZ0gqz8tyW2swjXLZxrkG2FLJSQDC982bQVTB2fRilthkgUJn5DutLtA==
X-Gm-Gg: AZFdTZdYC31lHZsN204w/1GcWcQ3Zo+rKfJGB/+F4cVnWx29Lau3L5w5NH7GVvoZD7H
	FhVNkhq+z781BQprj0hPK/euWcXYRN8DkQSi/0r+5X8EAnJdJmNPVYFkTcjvCFRnL+AZCLUOTCY
	An7XTfAxYB0K6eKseVo1XUjoctofoflyz45W1g6rBsnBl9eEh2caYlhu/67X5FL9HxHTbC+58FM
	upJ94ebm6GXbdyjHqhA56P/b2AOWvzLtGFnRvR0j/4AOj5E6KajGnMVSoySRgrHd99ZlK5uO7Ay
	Y/8igoBhKE5saBLuEYjPMInYDMlV+2RHnQFt2BIRrElnhVgSV/zq71Uvd3gY5zN5TNYNNsv5ES3
	vUyx3CaGdH9LXDg6Ht8e6IL7BgHGMTGLOHkH5rnxWimgZWbYrEw7t8ijf68ejJnKyH2/hXhXomV
	tnWybvXIfq
X-Received: by 2002:a05:6102:509f:b0:7ba:b5ea:c4b8 with SMTP id ada2fe7eead31-7dd8ae13f31mr53613137.1.1797603436693;
        Fri, 18 Dec 2026 06:17:16 -0800 (PST)
X-Received: by 2002:a05:6102:509f:b0:7ba:b5ea:c4b8 with SMTP id ada2fe7eead31-7dd8ae13f31mr53563137.1.1797603435913;
        Fri, 18 Dec 2026 06:17:15 -0800 (PST)
Received: from lin-0772.qualcomm.com ([212.136.9.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ec0681b1f9sm11700015f8f.55.2026.12.18.06.17.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 06:17:14 -0800 (PST)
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
Subject: [PATCH v3 04/10] interconnect: qcom: cam-icc: add the Titan camera NoC driver
Date: Fri, 18 Dec 2026 16:16:58 +0200
Message-Id: <20261218141704.3506896-5-atanas.filipov@oss.qualcomm.com>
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
X-Proofpoint-GUID: QHZn6j9YSE2eR33gXdQ4MH_flSWBi-3v
X-Proofpoint-ORIG-GUID: QHZn6j9YSE2eR33gXdQ4MH_flSWBi-3v
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1NiBTYWx0ZWRfX2gj1DkPzcqLu
 Cqd9lEp/TmdvsppqJLOIrQH50A/VgEGQ8zKp2Ph+rF8UsqPw9J991bJblKsWsnGCtJTbhqTmALx
 wzHyUokjaMjlsvfL8+dX45QKXmKdRf9Q1MkDXKlSx6dnUjdEaDTzyszG4yPYfy1R9zGQ8p4Yq3n
 WCXYLkxXDKPGOataLL9F5TDwyhLMfFeCYO5YTQdlPuU6BXBgmYqvds+0kLmRLRmATY5KAIRvqC+
 GIq0GO5q1SC2orWmKrYU/pS8mJ/d6wm+nFFvL9OSMllIx8NkvF5kjSawQNJlvv+L+l5+0+hN0L/
 WV3A+ssEE2MXSMcm7CvjoHsvkcpxevCNc9Tm0UrKNbQgISk3/Xrf+ydUvQo6wa1KmWwhTemk/kD
 WjInE7IsC9pbTs9A4HxWFRhoJD3rEcbwkdiScDE4gl8yfEom2GFLczZzocsJJEO8V1/CH3aJ99/
 HJRjInzBww+950oDFYg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1NiBTYWx0ZWRfX4wzxCnrHeUE0
 XKr3xNe50YhmggAajkFIJ+eYpdBhoLvyk9Vv63O+oF0/KhvYDvaTGAnkWNUtejxHX+lgtTpTqS1
 bQjvRsTxepniYyTCtUWttQYNwIYAZfU=
X-Authority-Analysis: v=2.4 cv=U60Hnuru c=1 sm=1 tr=0 ts=6b25406d cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=dNlqnMcrdpbb+gQrTujlOQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=3W7WzvGxGL_VApbHPx4A:9 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 priorityscore=1501 spamscore=0
 impostorscore=0 suspectscore=0 bulkscore=0 adultscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180056

Add an interconnect provider for the Titan camera NoC. CAMSS blocks
vote bandwidth on their camera NoC port to DDR and on the camera AHB
path. The driver sets the camera NoC AXI and AHB clock rates from the
aggregated votes, and the rail level through an OPP table.

On every runtime resume the driver writes the static QoS settings and
enables the camera NoC error interrupt.

Signed-off-by: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
---
 drivers/interconnect/qcom/Kconfig   |  15 +
 drivers/interconnect/qcom/Makefile  |   2 +
 drivers/interconnect/qcom/cam-icc.c | 602 ++++++++++++++++++++++++++++
 drivers/interconnect/qcom/cam-icc.h | 125 ++++++
 4 files changed, 744 insertions(+)
 create mode 100644 drivers/interconnect/qcom/cam-icc.c
 create mode 100644 drivers/interconnect/qcom/cam-icc.h

diff --git a/drivers/interconnect/qcom/Kconfig b/drivers/interconnect/qcom/Kconfig
index e22113028759..e5ed63a91a39 100644
--- a/drivers/interconnect/qcom/Kconfig
+++ b/drivers/interconnect/qcom/Kconfig
@@ -9,6 +9,21 @@ config INTERCONNECT_QCOM
 config INTERCONNECT_QCOM_BCM_VOTER
 	tristate
 
+config INTERCONNECT_QCOM_CAM_ICC
+	tristate "Qualcomm Titan camera NoC interconnect driver"
+	depends on ARM64 || COMPILE_TEST
+	depends on COMMON_CLK && PM
+	depends on INTERCONNECT_QCOM
+	select PM_OPP
+	default ARCH_QCOM
+	help
+	  This is a driver for the Titan camera Network-on-Chip on Qualcomm
+	  SoCs. It sets the camera NoC clock rates from the bandwidth votes
+	  of the camera drivers.
+
+	  To compile this driver as a module, choose M here: the module
+	  will be called qcom-cam-icc.
+
 config INTERCONNECT_QCOM_ELIZA
 	tristate "Qualcomm Eliza interconnect driver"
 	depends on INTERCONNECT_QCOM_RPMH_POSSIBLE
diff --git a/drivers/interconnect/qcom/Makefile b/drivers/interconnect/qcom/Makefile
index 7fdb3967d391..06490e0d20fe 100644
--- a/drivers/interconnect/qcom/Makefile
+++ b/drivers/interconnect/qcom/Makefile
@@ -4,6 +4,7 @@ obj-$(CONFIG_INTERCONNECT_QCOM) += interconnect_qcom.o
 
 interconnect_qcom-y			:= icc-common.o
 icc-bcm-voter-objs			:= bcm-voter.o
+qcom-cam-icc-objs			:= cam-icc.o
 qnoc-eliza-objs				:= eliza.o
 qnoc-glymur-objs			:= glymur.o
 qnoc-halliday-objs			:= halliday.o
@@ -56,6 +57,7 @@ qnoc-x1e80100-objs			:= x1e80100.o
 icc-smd-rpm-objs			:= smd-rpm.o icc-rpm.o icc-rpm-clocks.o
 
 obj-$(CONFIG_INTERCONNECT_QCOM_BCM_VOTER) += icc-bcm-voter.o
+obj-$(CONFIG_INTERCONNECT_QCOM_CAM_ICC) += qcom-cam-icc.o
 obj-$(CONFIG_INTERCONNECT_QCOM_ELIZA) += qnoc-eliza.o
 obj-$(CONFIG_INTERCONNECT_QCOM_GLYMUR) += qnoc-glymur.o
 obj-$(CONFIG_INTERCONNECT_QCOM_HALLIDAY) += qnoc-halliday.o
diff --git a/drivers/interconnect/qcom/cam-icc.c b/drivers/interconnect/qcom/cam-icc.c
new file mode 100644
index 000000000000..9ee547e9d016
--- /dev/null
+++ b/drivers/interconnect/qcom/cam-icc.c
@@ -0,0 +1,602 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#include <linux/bitfield.h>
+#include <linux/bits.h>
+#include <linux/clk.h>
+#include <linux/device.h>
+#include <linux/err.h>
+#include <linux/interconnect-provider.h>
+#include <linux/interrupt.h>
+#include <linux/io.h>
+#include <linux/math64.h>
+#include <linux/minmax.h>
+#include <linux/module.h>
+#include <linux/mutex.h>
+#include <linux/of.h>
+#include <linux/platform_device.h>
+#include <linux/pm_domain.h>
+#include <linux/pm_opp.h>
+#include <linux/pm_runtime.h>
+#include <linux/property.h>
+#include <linux/slab.h>
+
+#include "cam-icc.h"
+#include "icc-common.h"
+
+#define QCOM_CAM_ICC_AHB_RATE		80000000
+
+#define QCOM_CAM_ICC_ERL_MAINCTL		0x08
+#define QCOM_CAM_ICC_ERL_MAINCTL_FAULT_EN	BIT(0)
+#define QCOM_CAM_ICC_ERL_MAINCTL_STALL_EN	BIT(1)
+#define QCOM_CAM_ICC_ERL_ERRCLR			0x18
+#define QCOM_CAM_ICC_ERL_ERRLOG0		0x20
+#define QCOM_CAM_ICC_ERL_ERRLOG0_CODE		GENMASK(10, 8)
+#define QCOM_CAM_ICC_ERL_ERRLOG1		0x28
+
+struct qcom_cam_icc {
+	struct device *dev;
+	const struct qcom_cam_icc_data *data;
+	void __iomem *base;
+	u32 irq_mask;
+	/* serialises powered and the QoS/SBM register access */
+	struct mutex lock;
+	bool powered;
+	struct clk *axi_clk;
+	struct clk *ahb_clk;
+	struct icc_provider provider;
+	struct icc_onecell_data *icc_data;
+	u64 axi_rate;
+	unsigned long ahb_rate;
+	struct dev_pm_domain_list *pd_list;
+	struct dev_pm_domain_list *rail_pd_list;
+};
+
+static u64 qcom_cam_icc_axi_rate(struct qcom_cam_icc *camnoc)
+{
+	const struct qcom_cam_icc_data *data = camnoc->data;
+	u64 rate = 0;
+	size_t i;
+
+	for (i = 0; i < data->num_nodes; i++) {
+		const struct qcom_cam_icc_node *desc = &data->nodes[i];
+		struct icc_node *node = camnoc->icc_data->nodes[desc->id];
+		u64 bw;
+
+		if (!desc->width)
+			continue;
+
+		bw = max(node->avg_bw, node->peak_bw);
+		rate = max(rate, div_u64(icc_units_to_bps(bw), desc->width));
+	}
+
+	return rate;
+}
+
+static int qcom_cam_icc_set_axi_rate(struct qcom_cam_icc *camnoc, u64 rate)
+{
+	unsigned long freq = min_t(u64, rate, ULONG_MAX);
+	struct dev_pm_opp *opp;
+	unsigned long old;
+	int ret;
+
+	if (!rate) {
+		old = clk_get_rate(camnoc->axi_clk);
+
+		/*
+		 * Set the lowest OPP before the OPP table is disabled. The OPP
+		 * core keeps the last OPP as the current one, so the next vote
+		 * is then handled as a scale up and the rails are voted before
+		 * the clock is raised.
+		 */
+		opp = dev_pm_opp_find_freq_ceil(camnoc->dev, &freq);
+		if (IS_ERR(opp))
+			return PTR_ERR(opp);
+
+		ret = dev_pm_opp_set_opp(camnoc->dev, opp);
+		dev_pm_opp_put(opp);
+		if (ret)
+			return ret;
+
+		ret = clk_set_min_rate(camnoc->axi_clk, 0);
+		if (ret)
+			goto err_restore_opp;
+
+		ret = clk_set_rate(camnoc->axi_clk, 0);
+		if (ret)
+			goto err_restore_opp;
+
+		ret = dev_pm_opp_set_rate(camnoc->dev, 0);
+		if (ret)
+			goto err_restore_opp;
+
+		return 0;
+	}
+
+	opp = dev_pm_opp_find_freq_ceil(camnoc->dev, &freq);
+	if (IS_ERR(opp))
+		opp = dev_pm_opp_find_freq_floor(camnoc->dev, &freq);
+	if (IS_ERR(opp))
+		return PTR_ERR(opp);
+
+	ret = dev_pm_opp_set_opp(camnoc->dev, opp);
+	dev_pm_opp_put(opp);
+
+	return ret;
+
+err_restore_opp:
+	if (!dev_pm_opp_set_rate(camnoc->dev, old)) {
+		clk_set_min_rate(camnoc->axi_clk, old);
+		clk_set_rate(camnoc->axi_clk, old);
+	}
+
+	return ret;
+}
+
+static int qcom_cam_icc_update(struct qcom_cam_icc *camnoc, u64 rate, unsigned long ahb_rate)
+{
+	u64 old_rate = camnoc->axi_rate;
+	int ret;
+
+	if (rate == camnoc->axi_rate && ahb_rate == camnoc->ahb_rate)
+		return 0;
+
+	if (rate != camnoc->axi_rate) {
+		ret = qcom_cam_icc_set_axi_rate(camnoc, rate);
+		if (ret)
+			return ret;
+
+		camnoc->axi_rate = rate;
+	}
+
+	if (ahb_rate != camnoc->ahb_rate) {
+		ret = clk_set_min_rate(camnoc->ahb_clk, ahb_rate);
+		if (ret)
+			goto err_restore_axi;
+
+		ret = clk_set_rate(camnoc->ahb_clk, ahb_rate);
+		if (ret) {
+			clk_set_min_rate(camnoc->ahb_clk, camnoc->ahb_rate);
+			goto err_restore_axi;
+		}
+
+		camnoc->ahb_rate = ahb_rate;
+	}
+
+	dev_dbg(camnoc->dev, "axi %llu Hz, ahb %lu Hz\n", rate, ahb_rate);
+
+	return 0;
+
+err_restore_axi:
+	if (rate != old_rate && !qcom_cam_icc_set_axi_rate(camnoc, old_rate))
+		camnoc->axi_rate = old_rate;
+
+	return ret;
+}
+
+static int qcom_cam_icc_commit(struct icc_provider *provider)
+{
+	struct qcom_cam_icc *camnoc = container_of(provider, struct qcom_cam_icc, provider);
+	struct icc_node *ahb = camnoc->icc_data->nodes[camnoc->data->ahb_id];
+	unsigned long ahb_rate;
+	u64 rate;
+
+	rate = qcom_cam_icc_axi_rate(camnoc);
+	ahb_rate = (ahb->avg_bw || ahb->peak_bw) ? QCOM_CAM_ICC_AHB_RATE : 0;
+
+	return qcom_cam_icc_update(camnoc, rate, ahb_rate);
+}
+
+static int qcom_cam_icc_get_bw(struct icc_node *node, u32 *avg, u32 *peak)
+{
+	*avg = 0;
+	*peak = 0;
+
+	return 0;
+}
+
+static int qcom_cam_icc_link_path(struct qcom_cam_icc *camnoc,
+				  struct icc_node *node, const char *path)
+{
+	struct device_node *np = camnoc->dev->of_node;
+	struct icc_node_data *link_data;
+	struct of_phandle_args args;
+	struct icc_node *link;
+	int idx, ret;
+
+	idx = of_property_match_string(np, "interconnect-names", path);
+	if (idx < 0)
+		return idx;
+
+	ret = of_parse_phandle_with_args(np, "interconnects", "#interconnect-cells", idx * 2,
+					 &args);
+	if (ret)
+		return ret;
+
+	link_data = of_icc_get_from_provider(&args);
+	of_node_put(args.np);
+	if (IS_ERR(link_data))
+		return PTR_ERR(link_data);
+
+	link = link_data->node;
+	kfree(link_data);
+
+	return icc_link_nodes(node, &link);
+}
+
+static int qcom_cam_icc_init(struct qcom_cam_icc *camnoc)
+{
+	const struct qcom_cam_icc_data *data = camnoc->data;
+	struct icc_provider *provider = &camnoc->provider;
+	struct icc_onecell_data *icc_data;
+	size_t i;
+	int ret;
+
+	icc_data = devm_kzalloc(camnoc->dev, struct_size(icc_data, nodes, data->num_ids),
+				GFP_KERNEL);
+	if (!icc_data)
+		return -ENOMEM;
+
+	icc_data->num_nodes = data->num_ids;
+	camnoc->icc_data = icc_data;
+
+	provider->dev = camnoc->dev;
+	provider->commit = qcom_cam_icc_commit;
+	provider->aggregate = icc_std_aggregate;
+	provider->get_bw = qcom_cam_icc_get_bw;
+	provider->xlate_extended = qcom_icc_xlate_extended;
+	provider->data = icc_data;
+	icc_provider_init(provider);
+
+	for (i = 0; i < data->num_nodes; i++) {
+		const struct qcom_cam_icc_node *desc = &data->nodes[i];
+		struct icc_node *node;
+
+		node = icc_node_create_dyn();
+		if (IS_ERR(node)) {
+			ret = PTR_ERR(node);
+			goto err_remove_nodes;
+		}
+
+		ret = icc_node_set_name(node, provider, desc->name);
+		if (ret) {
+			icc_node_destroy(node->id);
+			goto err_remove_nodes;
+		}
+
+		icc_data->nodes[desc->id] = node;
+		icc_node_add(node, provider);
+	}
+
+	for (i = 0; i < data->num_nodes; i++) {
+		const struct qcom_cam_icc_node *desc = &data->nodes[i];
+
+		if (desc->link_path)
+			ret = qcom_cam_icc_link_path(camnoc, icc_data->nodes[desc->id],
+						     desc->link_path);
+		else
+			ret = icc_link_nodes(icc_data->nodes[desc->id],
+					     &icc_data->nodes[desc->link]);
+		if (ret)
+			goto err_remove_nodes;
+	}
+
+	ret = icc_provider_register(provider);
+	if (ret)
+		goto err_remove_nodes;
+
+	return 0;
+
+err_remove_nodes:
+	icc_nodes_remove(provider);
+
+	return ret;
+}
+
+static void qcom_cam_icc_qos_init(struct qcom_cam_icc *camnoc)
+{
+	const struct qcom_cam_icc_data *data = camnoc->data;
+	size_t i;
+
+	for (i = 0; i < data->num_qos; i++)
+		writel(data->qos[i].value, camnoc->base + data->qos[i].offset);
+}
+
+static void qcom_cam_icc_irq_init(struct qcom_cam_icc *camnoc)
+{
+	const struct qcom_cam_icc_data *data = camnoc->data;
+	size_t i;
+
+	for (i = 0; i < data->num_irq_errs; i++) {
+		const struct qcom_cam_icc_irq_err *err = &data->irq_errs[i];
+
+		writel(1, camnoc->base + err->base + err->clear_off);
+		writel(err->enable_val, camnoc->base + err->base + err->enable_off);
+	}
+
+	writel(1, camnoc->base + data->err_logger->base + QCOM_CAM_ICC_ERL_ERRCLR);
+	writel(QCOM_CAM_ICC_ERL_MAINCTL_STALL_EN | QCOM_CAM_ICC_ERL_MAINCTL_FAULT_EN,
+	       camnoc->base + data->err_logger->base + QCOM_CAM_ICC_ERL_MAINCTL);
+
+	writel(data->sbm->clear_val, camnoc->base + data->sbm->clear_reg);
+	writel(camnoc->irq_mask, camnoc->base + data->sbm->enable_reg);
+}
+
+static int qcom_cam_icc_access_on(struct qcom_cam_icc *camnoc)
+{
+	int ret;
+
+	ret = clk_prepare_enable(camnoc->ahb_clk);
+	if (ret)
+		return ret;
+
+	ret = clk_prepare_enable(camnoc->axi_clk);
+	if (ret)
+		clk_disable_unprepare(camnoc->ahb_clk);
+
+	return ret;
+}
+
+static void qcom_cam_icc_access_off(struct qcom_cam_icc *camnoc)
+{
+	clk_disable_unprepare(camnoc->axi_clk);
+	clk_disable_unprepare(camnoc->ahb_clk);
+}
+
+static int qcom_cam_icc_program(struct qcom_cam_icc *camnoc)
+{
+	int ret;
+
+	mutex_lock(&camnoc->lock);
+
+	ret = qcom_cam_icc_access_on(camnoc);
+	if (ret)
+		goto out;
+
+	qcom_cam_icc_qos_init(camnoc);
+	qcom_cam_icc_irq_init(camnoc);
+	camnoc->powered = true;
+
+	qcom_cam_icc_access_off(camnoc);
+out:
+	mutex_unlock(&camnoc->lock);
+
+	return ret;
+}
+
+static void qcom_cam_icc_erl_handle(struct qcom_cam_icc *camnoc)
+{
+	void __iomem *erl = camnoc->base + camnoc->data->err_logger->base;
+	u32 log0 = readl(erl + QCOM_CAM_ICC_ERL_ERRLOG0);
+
+	dev_err_ratelimited(camnoc->dev, "slave error, code %lu, errlog0 %#x, errlog1 %#x\n",
+			    FIELD_GET(QCOM_CAM_ICC_ERL_ERRLOG0_CODE, log0), log0,
+			    readl(erl + QCOM_CAM_ICC_ERL_ERRLOG1));
+	writel(1, erl + QCOM_CAM_ICC_ERL_ERRCLR);
+}
+
+static irqreturn_t qcom_cam_icc_irq(int irq, void *dev_id)
+{
+	struct qcom_cam_icc *camnoc = dev_id;
+	const struct qcom_cam_icc_data *data = camnoc->data;
+	irqreturn_t ret = IRQ_NONE;
+	u32 status, pending;
+	size_t i;
+
+	mutex_lock(&camnoc->lock);
+
+	if (!camnoc->powered) {
+		ret = IRQ_HANDLED;
+		goto out;
+	}
+
+	if (qcom_cam_icc_access_on(camnoc))
+		goto out;
+
+	status = readl(camnoc->base + data->sbm->status_reg);
+	pending = status & camnoc->irq_mask;
+
+	if (pending & data->err_logger->sbm_mask)
+		qcom_cam_icc_erl_handle(camnoc);
+
+	for (i = 0; i < data->num_irq_errs; i++) {
+		const struct qcom_cam_icc_irq_err *err = &data->irq_errs[i];
+
+		if (!(pending & err->sbm_mask))
+			continue;
+
+		dev_err_ratelimited(camnoc->dev, "%s error, status %#x\n", err->name,
+				    readl(camnoc->base + err->base + err->status_off));
+		writel(1, camnoc->base + err->base + err->clear_off);
+	}
+
+	writel(data->sbm->clear_val, camnoc->base + data->sbm->clear_reg);
+	ret = IRQ_HANDLED;
+
+	qcom_cam_icc_access_off(camnoc);
+out:
+	mutex_unlock(&camnoc->lock);
+
+	return ret;
+}
+
+static int qcom_cam_icc_irq_request(struct platform_device *pdev, struct qcom_cam_icc *camnoc)
+{
+	const struct qcom_cam_icc_data *data = camnoc->data;
+	size_t i;
+	int irq;
+
+	for (i = 0; i < data->num_irq_errs; i++)
+		camnoc->irq_mask |= data->irq_errs[i].sbm_mask;
+
+	camnoc->irq_mask |= data->err_logger->sbm_mask;
+
+	irq = platform_get_irq(pdev, 0);
+	if (irq < 0)
+		return irq;
+
+	return devm_request_threaded_irq(camnoc->dev, irq, NULL, qcom_cam_icc_irq, IRQF_ONESHOT,
+					 dev_name(camnoc->dev), camnoc);
+}
+
+static int qcom_cam_icc_runtime_suspend(struct device *dev)
+{
+	struct qcom_cam_icc *camnoc = dev_get_drvdata(dev);
+
+	mutex_lock(&camnoc->lock);
+	camnoc->powered = false;
+	mutex_unlock(&camnoc->lock);
+
+	return 0;
+}
+
+static int qcom_cam_icc_runtime_resume(struct device *dev)
+{
+	struct qcom_cam_icc *camnoc = dev_get_drvdata(dev);
+
+	return qcom_cam_icc_program(camnoc);
+}
+
+static const char * const qcom_cam_icc_pd_names[] = { "top" };
+
+static const struct dev_pm_domain_attach_data qcom_cam_icc_pd_data = {
+	.pd_names = qcom_cam_icc_pd_names,
+	.num_pd_names = ARRAY_SIZE(qcom_cam_icc_pd_names),
+};
+
+static int qcom_cam_icc_pd_init(struct qcom_cam_icc *camnoc)
+{
+	int ret;
+
+	ret = devm_pm_domain_attach_list(camnoc->dev, &qcom_cam_icc_pd_data, &camnoc->pd_list);
+	if (ret < 0)
+		return ret;
+
+	ret = devm_pm_domain_attach_list(camnoc->dev, camnoc->data->rail_pd_data,
+					 &camnoc->rail_pd_list);
+	if (ret < 0)
+		return ret;
+
+	return 0;
+}
+
+static int qcom_cam_icc_config_clks(struct device *dev, struct opp_table *opp_table,
+				    struct dev_pm_opp *opp, void *data, bool scaling_down)
+{
+	struct qcom_cam_icc *camnoc = dev_get_drvdata(dev);
+	unsigned long freq = dev_pm_opp_get_freq(opp);
+	int ret;
+
+	ret = clk_set_min_rate(camnoc->axi_clk, freq);
+	if (ret)
+		return ret;
+
+	return clk_set_rate(camnoc->axi_clk, freq);
+}
+
+static int qcom_cam_icc_opp_init(struct qcom_cam_icc *camnoc)
+{
+	struct dev_pm_opp_config config = {
+		.clk_names = (const char *[]){ camnoc->data->rate_clk, NULL },
+		.config_clks = qcom_cam_icc_config_clks,
+	};
+	int ret;
+
+	ret = devm_pm_opp_set_config(camnoc->dev, &config);
+	if (ret)
+		return ret;
+
+	return devm_pm_opp_of_add_table(camnoc->dev);
+}
+
+static const struct of_device_id qcom_cam_icc_of_match[] = {
+	{ }
+};
+MODULE_DEVICE_TABLE(of, qcom_cam_icc_of_match);
+
+static const struct dev_pm_ops qcom_cam_icc_pm_ops = {
+	RUNTIME_PM_OPS(qcom_cam_icc_runtime_suspend, qcom_cam_icc_runtime_resume, NULL)
+	SYSTEM_SLEEP_PM_OPS(pm_runtime_force_suspend, pm_runtime_force_resume)
+};
+
+static int qcom_cam_icc_probe(struct platform_device *pdev)
+{
+	struct device *dev = &pdev->dev;
+	struct qcom_cam_icc *camnoc;
+	int ret;
+
+	camnoc = devm_kzalloc(dev, sizeof(*camnoc), GFP_KERNEL);
+	if (!camnoc)
+		return -ENOMEM;
+
+	camnoc->dev = dev;
+	camnoc->data = device_get_match_data(dev);
+	if (!camnoc->data)
+		return -EINVAL;
+
+	ret = devm_mutex_init(dev, &camnoc->lock);
+	if (ret)
+		return ret;
+
+	camnoc->base = devm_platform_ioremap_resource(pdev, 0);
+	if (IS_ERR(camnoc->base))
+		return PTR_ERR(camnoc->base);
+
+	camnoc->axi_clk = devm_clk_get(dev, camnoc->data->rate_clk);
+	if (IS_ERR(camnoc->axi_clk))
+		return dev_err_probe(dev, PTR_ERR(camnoc->axi_clk), "no %s clock\n",
+				     camnoc->data->rate_clk);
+
+	camnoc->ahb_clk = devm_clk_get(dev, "ahb");
+	if (IS_ERR(camnoc->ahb_clk))
+		return dev_err_probe(dev, PTR_ERR(camnoc->ahb_clk), "no ahb clock\n");
+
+	platform_set_drvdata(pdev, camnoc);
+
+	ret = qcom_cam_icc_pd_init(camnoc);
+	if (ret)
+		return dev_err_probe(dev, ret, "failed to attach the power domains\n");
+
+	ret = qcom_cam_icc_opp_init(camnoc);
+	if (ret)
+		return dev_err_probe(dev, ret, "failed to add the OPP table\n");
+
+	ret = qcom_cam_icc_irq_request(pdev, camnoc);
+	if (ret)
+		return ret;
+
+	ret = devm_pm_runtime_enable(dev);
+	if (ret)
+		return dev_err_probe(dev, ret, "failed to enable runtime PM\n");
+
+	ret = qcom_cam_icc_init(camnoc);
+	if (ret)
+		return dev_err_probe(dev, ret, "failed to register the interconnect provider\n");
+
+	return 0;
+}
+
+static void qcom_cam_icc_remove(struct platform_device *pdev)
+{
+	struct qcom_cam_icc *camnoc = platform_get_drvdata(pdev);
+
+	icc_provider_deregister(&camnoc->provider);
+	icc_nodes_remove(&camnoc->provider);
+}
+
+static struct platform_driver qcom_cam_icc_driver = {
+	.probe = qcom_cam_icc_probe,
+	.remove = qcom_cam_icc_remove,
+	.driver = {
+		.name = "qcom-cam-icc",
+		.of_match_table = qcom_cam_icc_of_match,
+		.pm = pm_ptr(&qcom_cam_icc_pm_ops),
+		.sync_state = icc_sync_state,
+	},
+};
+module_platform_driver(qcom_cam_icc_driver);
+
+MODULE_DESCRIPTION("Qualcomm Titan camera NoC interconnect driver");
+MODULE_LICENSE("GPL");
diff --git a/drivers/interconnect/qcom/cam-icc.h b/drivers/interconnect/qcom/cam-icc.h
new file mode 100644
index 000000000000..c1c923fe5f58
--- /dev/null
+++ b/drivers/interconnect/qcom/cam-icc.h
@@ -0,0 +1,125 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#ifndef __DRIVERS_INTERCONNECT_QCOM_CAM_ICC_H__
+#define __DRIVERS_INTERCONNECT_QCOM_CAM_ICC_H__
+
+#include <linux/types.h>
+
+struct dev_pm_domain_attach_data;
+
+#define QCOM_CAM_ICC_PRIORITYLUT_LOW	0x30
+#define QCOM_CAM_ICC_PRIORITYLUT_HIGH	0x34
+#define QCOM_CAM_ICC_URGENCY_LOW	0x38
+#define QCOM_CAM_ICC_DANGERLUT_LOW	0x40
+#define QCOM_CAM_ICC_SAFELUT_LOW	0x48
+#define QCOM_CAM_ICC_MAINCTL_LOW	0x08
+#define QCOM_CAM_ICC_SHAPING_LOW	0x20
+#define QCOM_CAM_ICC_SHAPING_HIGH	0x24
+#define QCOM_CAM_ICC_DECERRSTATUS_LOW	0x110
+#define QCOM_CAM_ICC_DECERRCLR_LOW	0x118
+#define QCOM_CAM_ICC_DECERREN_LOW	0x120
+#define QCOM_CAM_ICC_ENCCTL_LOW		0x188
+#define QCOM_CAM_ICC_ENCERRSTATUS_LOW	0x190
+#define QCOM_CAM_ICC_ENCERRCLR_LOW	0x198
+#define QCOM_CAM_ICC_ENCERREN_LOW	0x1a0
+
+struct qcom_cam_icc_node {
+	const char *name;
+	u16 id;
+	u16 link;
+	u8 width;
+	const char *link_path;
+};
+
+struct qcom_cam_icc_qos {
+	u32 offset;
+	u32 value;
+};
+
+struct qcom_cam_icc_sbm {
+	u32 enable_reg;
+	u32 status_reg;
+	u32 clear_reg;
+	u32 clear_val;
+};
+
+struct qcom_cam_icc_irq_err {
+	const char *name;
+	u32 sbm_mask;
+	u32 base;
+	u32 enable_off;
+	u32 enable_val;
+	u32 status_off;
+	u32 clear_off;
+};
+
+struct qcom_cam_icc_erl {
+	u32 base;
+	u32 sbm_mask;
+};
+
+struct qcom_cam_icc_data {
+	const char *rate_clk;
+	const struct qcom_cam_icc_node *nodes;
+	size_t num_nodes;
+	size_t num_ids;
+	u16 ahb_id;
+	const struct dev_pm_domain_attach_data *rail_pd_data;
+	const struct qcom_cam_icc_qos *qos;
+	size_t num_qos;
+	const struct qcom_cam_icc_sbm *sbm;
+	const struct qcom_cam_icc_irq_err *irq_errs;
+	size_t num_irq_errs;
+	const struct qcom_cam_icc_erl *err_logger;
+};
+
+#define CAMNOC_PORT(_id, _name, _link, _width)		\
+	{						\
+		.name = _name,				\
+		.id = _id,				\
+		.link = _link,				\
+		.width = _width,			\
+	}
+
+#define CAMNOC_INTERNAL(_id, _name, _link, _width)	\
+	CAMNOC_PORT(_id, _name, _link, _width)
+
+#define CAMNOC_LINK_SLAVE(_id, _name, _link_path)	\
+	{						\
+		.name = _name,				\
+		.id = _id,				\
+		.link_path = _link_path,		\
+	}
+
+#define CAMNOC_QOS(_base, _reg, _value)				\
+	{							\
+		.offset = (_base) + QCOM_CAM_ICC_##_reg,	\
+		.value = _value,				\
+	}
+
+#define CAMNOC_IRQ_DEC_ERR(_name, _mask, _base, _enable_val)		\
+	{								\
+		.name = _name,						\
+		.sbm_mask = _mask,					\
+		.base = _base,						\
+		.enable_off = QCOM_CAM_ICC_DECERREN_LOW,		\
+		.enable_val = _enable_val,				\
+		.status_off = QCOM_CAM_ICC_DECERRSTATUS_LOW,		\
+		.clear_off = QCOM_CAM_ICC_DECERRCLR_LOW,		\
+	}
+
+#define CAMNOC_IRQ_ENC_ERR(_name, _mask, _base, _enable_val)		\
+	{								\
+		.name = _name,						\
+		.sbm_mask = _mask,					\
+		.base = _base,						\
+		.enable_off = QCOM_CAM_ICC_ENCERREN_LOW,		\
+		.enable_val = _enable_val,				\
+		.status_off = QCOM_CAM_ICC_ENCERRSTATUS_LOW,		\
+		.clear_off = QCOM_CAM_ICC_ENCERRCLR_LOW,		\
+	}
+
+#endif
-- 
2.34.1

