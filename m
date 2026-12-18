Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797603445;
	b=sz5alDpzQ6dTZAqeoY7W9hKCESmFR2/LlvTia8EstokD8R0ZybH28tT/sCzb0K6l33qw
	 fPBPxVynZ0Daw4xbuAFkewGQ95AgyUpx+kZdnNj2lVs3GbsBKZhIB67UTbd7y9xuX7U3+
	 iciiP1r8jjoW9lkloCFktchY+VzByfcvnE+2VZHCv2EUdO09RpQDsXi8kHC7fG30ztucm
	 ih4LISt/480uJYugJYAy+ZhJnFkBWk7UKWj1mjD2vjeGd/gvsh1z7Jbb586LdI9+UJffz
	 o8v3QMxl3SWqieDCAm4rVPzBQv6Ww+2Me1+nJ0c590b4t6QFuL/TpvQfAa6J1o9K7Bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797603445;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=26H99q2Uxb68pglqu9MTEST/agaOGp57RAyLAPC0IiI=;
	b=ynp4kzUrXDvwqfpIEEn8bJEkccO4FCbFaJ9u8HY9QcV16OKaVXT1MRn4+Pv3PIDYvGEg
	 ShhcMqLWYRmV49fEI3dBuFFiG9+yXRx56MLAaL0O1i5Ey/ITf37fLnlj+xazdSyH5/KoR
	 dx/uVQE1IGxG/Qf4IWOx6eJK6HVejPaHstPdisOCwitPJ8iLJW44R8qkx+5wgXgOYKFMk
	 +HA3APCsVOHNsHh+a9C/Zf72nIAn7LHfwsVdgJ1iTQ/LfjbITX7cGsJrneIdi5YKfdq0p
	 9h6xzCwpowQfMwrac4guK/CvnAJOgm7TGEx1+avZhHS/W8G5vfC+gjgOlsVckNW/20A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Tc3iKti5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TlCXPnEF;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85C1660A262D
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 14:17:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85C1660A262D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Tc3iKti5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TlCXPnEF
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BICbFTi303304
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 14:17:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=26H99q2Uxb6
	8pglqu9MTEST/agaOGp57RAyLAPC0IiI=; b=Tc3iKti5CzkyFTkOoLAWOQuxHqe
	8H50hag8u8d+9ot87sk5ikQA+d9p0RRyZHJqbdVlVguAfcIeQjvRR5dCKBJPPBJY
	HZK07X8FVNM3Q+wElrdPFU1GDE8j1MM5mIk0TWkzjvBQY+0WvaXYkCXnU7hiO7Jt
	Sy6X+PQ5ojzU/tsPUj2sIjQoiEPi5wGdWwHOWQ3tyUW+iFBN73srXK546qIKzqZo
	GbQrEhqeoXc3ODxgwGgx2J/xlQtWH1BhIlGQzCiUmiXnm46eRH+flv/WrQ+TB+qr
	JBgXdPbke0svXNxclIrbFa0dSV5vKla7zxU1Sw1l4wsO8nz2DHLpb0lmXJw==
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com [209.85.221.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn50e0bhu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 14:17:24 +0000 (GMT)
Received: by mail-vk1-f198.google.com with SMTP id 71dfb90a1353d-5c83124d530so1875413e0c.2
        for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 06:17:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797603443; x=1798208243; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=26H99q2Uxb68pglqu9MTEST/agaOGp57RAyLAPC0IiI=;
        b=TlCXPnEF1S1GbXZKW+wk25d2/rcsYKwVImcnJ8p5w2LkpU9VFzI8Be/maoXtRcLaIk
         UQSA/KeKcZ9hl5gChnKGfBEVmRmyclJ+O83nhNPGkuG20gXgrvNyEqS3YEzZoweriRB8
         STCSCsBvmN27JjZ1m5wcHgbBJKJH9w6+lbje/ChQgpIs441I5SkONBuvwx7vK1FtxWNT
         BVpjVRVQFzQYEXAjNOvMi9Tw95DW3cfS5yV4Lv/blUDQONQAfuELxzl0T5/r8GcaEola
         tMaR8+3Rvs3j6wtJnvk7GMeVd7qUm/NtC0pNEegFX/dNF5HdghiOfyiN+ECSVo7aT9+I
         JF1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797603443; x=1798208243;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=26H99q2Uxb68pglqu9MTEST/agaOGp57RAyLAPC0IiI=;
        b=cYja43RNe8j/cd+QpFOEnbnHj9812C268deL1u6znVPUSBtjwJ2zXcBgsM9z6FTKI7
         jP8zktrOnNVEKUeytUvJQSCDFaq+YpRqCqptufNBAvRcSqvYhC62mQYXvjR469KrL+G4
         /eyVB/DwxCUxC6F8TXsk1+TA+1BE1NAuSi9k9slQFzXCePfvFgree30dIyx3dQ4vC6r9
         nggKjofhhf59tQcrBomfMBtoxPOsjIO6R7XqJN5fO0wS7wFSvRzzeT+aCOTDmerYKBMs
         7l+DU6L5G+EbA//i1XeDFthrAHQGgHgoUiQHQ4bPFo7XqUvW/dWO3jWatKcNI9f1VNRc
         nFLw==
X-Forwarded-Encrypted: i=1; AL+hErEBybMDmmysiPsKEczv/dqPmj6COTQ6HPjgZSFdi766HFmk2APySEST657TfV5ODD9VfClMoH1R5A==@vger.kernel.org
X-Gm-Message-State: AB4q+uHZDjFFwzj1nIIIfdWdbLsykEa5+GUPrRTfvR/FeiQ79QPkZ1jq
	5WdoW3Y4EfJLZqyD8xtoxHHwrKpix000dIqLIYHLcoUXQYp5XmJ9yBg2ia2sCJ947MZyOjyc/12
	Z9QdyGLGuLweOdFO01lnUTVkdifo2HmC99fwxdnRDTXyVfYMALIA2RsxOHtCrvw==
X-Gm-Gg: AZFdTZcyTOstigo3ioHeF4wPQJWQCF8gdWO+fTy/M28qoEMFs0dPduMMUfrPkgDJgjz
	FksknhvDpFgJKaPg8FGh6N9K1rYEeTpqIX5kaFm8ftJAmSJ0nN+ZetYUDcRQ8N66bNLxAmqbyqU
	4BKnnWM5GfJnSS8OO8NwioaPJpqXrN67PyCykLUMnKf71du66uMdj7nlkcbiOllCHk6CyqSVzGs
	1YplgB9Lb2jqKqbkpMHNyfzjO8lT/REr5hOWMPRhmcFw5YWZH8hOxy7uRwKFB+TTGSH/+Wa8rzK
	4tXL2wo9vT+3DHYe9SE58Y25ubDRcYLyyhZgBizBDaONJ6UyD/JbmvDLgtJAQ+Vuuer07eEBpp8
	B+0rVuqDD0diDhfVCrJxodY7a7harpQWHzHnQv8/3nB1BhJ8nxnT3gyzJRhA9NjtcldVV15jVkt
	E29ZCeCjoO
X-Received: by 2002:a05:6102:158b:b0:7cc:2cef:b330 with SMTP id ada2fe7eead31-7dd6c1f99bbmr2700634137.12.1797603443495;
        Fri, 18 Dec 2026 06:17:23 -0800 (PST)
X-Received: by 2002:a05:6102:158b:b0:7cc:2cef:b330 with SMTP id ada2fe7eead31-7dd6c1f99bbmr2700593137.12.1797603443048;
        Fri, 18 Dec 2026 06:17:23 -0800 (PST)
Received: from lin-0772.qualcomm.com ([212.136.9.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ec0681b1f9sm11700015f8f.55.2026.12.18.06.17.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 06:17:22 -0800 (PST)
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
Subject: [PATCH v3 07/10] interconnect: qcom: cam-icc: add the SA8775P data
Date: Fri, 18 Dec 2026 16:17:01 +0200
Message-Id: <20261218141704.3506896-8-atanas.filipov@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=DbaCOftW c=1 sm=1 tr=0 ts=6b254074 cx=c_pps
 a=1Os3MKEOqt8YzSjcPV0cFA==:117 a=dNlqnMcrdpbb+gQrTujlOQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=gErnTkoyMdDM2d9bGOIA:9 a=hhpmQAJR8DioWGSBphRh:22
X-Proofpoint-GUID: 6MNK5jouKZ_n-IRIf9T_k3FzUvp8t1c2
X-Proofpoint-ORIG-GUID: 6MNK5jouKZ_n-IRIf9T_k3FzUvp8t1c2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1NiBTYWx0ZWRfXyz7CgL3YRD/S
 LxW2pgU6efTz2P9LqJlVbBJn7BR02uGwtYAQokEtIc6OM07Wvu6sEzfWA5KmbW8MvB40E6YhyFb
 FHKp+Tifr3KC778ud21l4PxSpLlyurIsA4SyxfISt6srZdDIJGgQt/CukiS0qwky3LDKpjxK7mQ
 hRxG0eDSP/7VI1HoIcz7/pnPlxyn1xPugu1KmvtQp0HPVMqY/ELS6zEqulhz7OOC6dbBbQnZxpP
 KMe/tCnQOVCwC7+jYkZbzpVssNYeEhtzKREDA8UWXOjQiVF0rrggwmPN6nk6AP7IMACDm1SUNNf
 l8Hxf2BMmA9Mjbid7fuZ74TGGO2N+Bi3KZWRxHOmu9D08kJdGlWzOGcxZ7DepYZmyqJHYcwCFDP
 7usALXSvZubnG/PJs+QgeqAb3R6yEo48jlRKMJEJn8HoNEmDXwbB0HqSvGcHWOMsScR29Vd55V/
 x+UTnJ+z4Iy3UDVEYKg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1NiBTYWx0ZWRfXwTObzTMEdntr
 KsBbtVDN40wHy2b9YnJ3K7TJnZn1cd7Ao7Vn6b1WX7cPg2hE4rhUVQ7+nbFDKitSWVJ1bv9rgvp
 v0ZaYiDVR3xT8Ac/j5dlORWuFPNmYus=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 suspectscore=0 phishscore=0 bulkscore=0
 priorityscore=1501 impostorscore=0 spamscore=0 lowpriorityscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180056

Add the SA8775P camera NoC nodes, MMCX and MXC rails, static QoS
settings and error interrupt sources. The port list, the rail levels
and the QoS values are taken from the downstream camera driver of this
SoC.

Signed-off-by: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
---
 drivers/interconnect/qcom/Makefile          |   3 +-
 drivers/interconnect/qcom/cam-icc-sa8775p.c | 107 ++++++++++++++++++++
 drivers/interconnect/qcom/cam-icc.c         |   1 +
 drivers/interconnect/qcom/cam-icc.h         |   1 +
 4 files changed, 111 insertions(+), 1 deletion(-)
 create mode 100644 drivers/interconnect/qcom/cam-icc-sa8775p.c

diff --git a/drivers/interconnect/qcom/Makefile b/drivers/interconnect/qcom/Makefile
index d91b10a94cda..c5c0226649ad 100644
--- a/drivers/interconnect/qcom/Makefile
+++ b/drivers/interconnect/qcom/Makefile
@@ -4,7 +4,8 @@ obj-$(CONFIG_INTERCONNECT_QCOM) += interconnect_qcom.o
 
 interconnect_qcom-y			:= icc-common.o
 icc-bcm-voter-objs			:= bcm-voter.o
-qcom-cam-icc-objs			:= cam-icc.o cam-icc-sc7280.o cam-icc-sm8250.o
+qcom-cam-icc-objs			:= cam-icc.o cam-icc-sa8775p.o cam-icc-sc7280.o \
+					   cam-icc-sm8250.o
 qnoc-eliza-objs				:= eliza.o
 qnoc-glymur-objs			:= glymur.o
 qnoc-halliday-objs			:= halliday.o
diff --git a/drivers/interconnect/qcom/cam-icc-sa8775p.c b/drivers/interconnect/qcom/cam-icc-sa8775p.c
new file mode 100644
index 000000000000..a23006a17c8f
--- /dev/null
+++ b/drivers/interconnect/qcom/cam-icc-sa8775p.c
@@ -0,0 +1,107 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#include <linux/array_size.h>
+#include <linux/bits.h>
+#include <linux/pm_domain.h>
+
+#include <dt-bindings/interconnect/qcom,sa8775p-camicc.h>
+
+#include "cam-icc.h"
+
+#define REG_ERL				0x0000
+#define REG_SBM_FAULTINEN0_LOW		0x0240
+#define REG_SBM_FAULTINSTATUS0_LOW	0x0248
+#define REG_SBM_FLAGOUTCLR0_LOW		0x0280
+#define REG_NRT_0_NIU			0x5c00
+#define REG_NRT_1_NIU			0x5e00
+#define REG_NRT_2_NIU			0x6000
+#define REG_RT_0_NIU			0x6200
+#define REG_RT_1_NIU			0x6400
+#define REG_RT_2_NIU			0x6600
+
+enum {
+	SA8775P_CAMNOC_RT_WR0 = SLAVE_CAMNOC_AHB + 1,
+	SA8775P_CAMNOC_NUM_NODES,
+};
+
+static const struct qcom_cam_icc_node sa8775p_nodes[] = {
+	CAMNOC_PORT(MASTER_CAMNOC_IFE_RT_WR0, "camnoc_ife_rt_wr0", SA8775P_CAMNOC_RT_WR0, 32),
+	CAMNOC_PORT(MASTER_CAMNOC_IFE_RT_WR1, "camnoc_ife_rt_wr1", SA8775P_CAMNOC_RT_WR0, 32),
+	{
+		.name = "camnoc_ahb",
+		.id = MASTER_CAMNOC_AHB,
+		.link = SLAVE_CAMNOC_AHB,
+	},
+	CAMNOC_LINK_SLAVE(SLAVE_CAMNOC_HF, "camnoc_hf", "hf"),
+	CAMNOC_LINK_SLAVE(SLAVE_CAMNOC_AHB, "camnoc_ahb_slv", "cfg"),
+	CAMNOC_INTERNAL(SA8775P_CAMNOC_RT_WR0, "camnoc_rt_wr0", SLAVE_CAMNOC_HF, 32),
+};
+
+static const char * const sa8775p_rail_pd_names[] = { "mmcx", "mxc" };
+
+static const struct dev_pm_domain_attach_data sa8775p_rail_pd_data = {
+	.pd_names = sa8775p_rail_pd_names,
+	.num_pd_names = ARRAY_SIZE(sa8775p_rail_pd_names),
+	.pd_flags = PD_FLAG_REQUIRED_OPP,
+};
+
+static const struct qcom_cam_icc_qos sa8775p_qos[] = {
+	CAMNOC_QOS(REG_RT_0_NIU, PRIORITYLUT_LOW, 0x0),
+	CAMNOC_QOS(REG_RT_0_NIU, PRIORITYLUT_HIGH, 0x0),
+	CAMNOC_QOS(REG_RT_0_NIU, URGENCY_LOW, 0x1003),
+	CAMNOC_QOS(REG_RT_0_NIU, DANGERLUT_LOW, 0x0),
+	CAMNOC_QOS(REG_RT_0_NIU, SAFELUT_LOW, 0xffff),
+	CAMNOC_QOS(REG_RT_1_NIU, PRIORITYLUT_LOW, 0x66665433),
+	CAMNOC_QOS(REG_RT_1_NIU, PRIORITYLUT_HIGH, 0x66666666),
+	CAMNOC_QOS(REG_RT_1_NIU, URGENCY_LOW, 0x1b30),
+	CAMNOC_QOS(REG_RT_1_NIU, DANGERLUT_LOW, 0xffffff00),
+	CAMNOC_QOS(REG_RT_1_NIU, SAFELUT_LOW, 0xf),
+	CAMNOC_QOS(REG_RT_2_NIU, PRIORITYLUT_LOW, 0x66665433),
+	CAMNOC_QOS(REG_RT_2_NIU, PRIORITYLUT_HIGH, 0x66666666),
+	CAMNOC_QOS(REG_RT_2_NIU, URGENCY_LOW, 0x1b30),
+	CAMNOC_QOS(REG_RT_2_NIU, DANGERLUT_LOW, 0xffffff00),
+	CAMNOC_QOS(REG_RT_2_NIU, SAFELUT_LOW, 0xf),
+	CAMNOC_QOS(REG_NRT_0_NIU, PRIORITYLUT_LOW, 0x0),
+	CAMNOC_QOS(REG_NRT_0_NIU, PRIORITYLUT_HIGH, 0x0),
+	CAMNOC_QOS(REG_NRT_0_NIU, URGENCY_LOW, 0x3),
+	CAMNOC_QOS(REG_NRT_1_NIU, PRIORITYLUT_LOW, 0x0),
+	CAMNOC_QOS(REG_NRT_1_NIU, PRIORITYLUT_HIGH, 0x0),
+	CAMNOC_QOS(REG_NRT_1_NIU, URGENCY_LOW, 0x3),
+	CAMNOC_QOS(REG_NRT_2_NIU, PRIORITYLUT_LOW, 0x33333333),
+	CAMNOC_QOS(REG_NRT_2_NIU, PRIORITYLUT_HIGH, 0x33333333),
+	CAMNOC_QOS(REG_NRT_2_NIU, URGENCY_LOW, 0x30),
+};
+
+static const struct qcom_cam_icc_sbm sa8775p_sbm = {
+	.enable_reg = REG_SBM_FAULTINEN0_LOW,
+	.status_reg = REG_SBM_FAULTINSTATUS0_LOW,
+	.clear_reg = REG_SBM_FLAGOUTCLR0_LOW,
+	.clear_val = BIT(0),
+};
+
+static const struct qcom_cam_icc_irq_err sa8775p_irq_errs[] = {
+	CAMNOC_IRQ_DEC_ERR("nrt1 decode", BIT(2), REG_NRT_1_NIU, 0xff),
+};
+
+static const struct qcom_cam_icc_erl sa8775p_err_log = {
+	.base = REG_ERL,
+	.sbm_mask = BIT(0),
+};
+
+const struct qcom_cam_icc_data qcom_cam_icc_sa8775p_data = {
+	.rate_clk	= "axi",
+	.nodes		= sa8775p_nodes,
+	.num_nodes	= ARRAY_SIZE(sa8775p_nodes),
+	.num_ids	= SA8775P_CAMNOC_NUM_NODES,
+	.ahb_id		= SLAVE_CAMNOC_AHB,
+	.rail_pd_data	= &sa8775p_rail_pd_data,
+	.qos		= sa8775p_qos,
+	.num_qos	= ARRAY_SIZE(sa8775p_qos),
+	.sbm		= &sa8775p_sbm,
+	.irq_errs	= sa8775p_irq_errs,
+	.num_irq_errs	= ARRAY_SIZE(sa8775p_irq_errs),
+	.err_logger	= &sa8775p_err_log,
+};
diff --git a/drivers/interconnect/qcom/cam-icc.c b/drivers/interconnect/qcom/cam-icc.c
index b0d132c75b56..13e8c196933b 100644
--- a/drivers/interconnect/qcom/cam-icc.c
+++ b/drivers/interconnect/qcom/cam-icc.c
@@ -512,6 +512,7 @@ static int qcom_cam_icc_opp_init(struct qcom_cam_icc *camnoc)
 }
 
 static const struct of_device_id qcom_cam_icc_of_match[] = {
+	{ .compatible = "qcom,sa8775p-camicc", .data = &qcom_cam_icc_sa8775p_data },
 	{ .compatible = "qcom,sc7280-camicc", .data = &qcom_cam_icc_sc7280_data },
 	{ .compatible = "qcom,sm8250-camicc", .data = &qcom_cam_icc_sm8250_data },
 	{ }
diff --git a/drivers/interconnect/qcom/cam-icc.h b/drivers/interconnect/qcom/cam-icc.h
index 4d144423442a..4423bcd72b61 100644
--- a/drivers/interconnect/qcom/cam-icc.h
+++ b/drivers/interconnect/qcom/cam-icc.h
@@ -122,6 +122,7 @@ struct qcom_cam_icc_data {
 		.clear_off = QCOM_CAM_ICC_ENCERRCLR_LOW,		\
 	}
 
+extern const struct qcom_cam_icc_data qcom_cam_icc_sa8775p_data;
 extern const struct qcom_cam_icc_data qcom_cam_icc_sc7280_data;
 extern const struct qcom_cam_icc_data qcom_cam_icc_sm8250_data;
 
-- 
2.34.1

