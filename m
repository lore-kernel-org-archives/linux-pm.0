Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796370831;
	b=hiVAmhVYw1o6SB4rPgK1UFh9wxyrC46AGGzUZzdJzTBXYp3du3TulMDY5PoU3CNXVBfQ
	 RJmjj4IfgXRzz7rmVya2r+sdshrzN87eBrnaTfKvo625o1FIeGKwUQst5usKQ7QNXmbSg
	 38rIzyLsffc99+ctCsE0Z2wmnnzcvYUFx1VMfsa0BbJZ9LaLl5xLZuHwOIuX/eZWUxtM9
	 izUmexkU0TGLWMui4cEnYVSjC+tNOG7RPk+ktdF7Q+ghh64TMandyBKdxtBQb4EtRspFb
	 hoyNKryxCvHenDx8ZFcTqZlJCH6Le/G5xoocFagSV+xbD7FeOUl71t3RGCDxWnytKrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796370831;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=628gcG1t/VteJYPlb3TC6ssy/pj93jafXYhhFTZCsLM=;
	b=qHJxcu/71Vrgy+x4nvBLGoZZtSczpvAD5iHHGQk7GpDSBLGbHubJU1ku0vWxwDZw32Yh
	 /xJLiTdsxvbMKXFCyCqw4oUAf7JfWyKAD3kG9w31FxHaiDAz3VvmrUrCnAKDmtbtuaz6Y
	 fJLE4oC+QV5MI8BOR2on3V9Uf2UYNqJJZhXwqeACFzc7npbqqZy7tNbYpePELBs4pKMyt
	 MFRorfrAJZA4Iz6dJ+cv33C2+ZHa/zicU/OIvvHsNJXTxFW8VOsQ77sq/fwjgbLQinR07
	 Lj0cwk8xZR2e13femlNbl+3r4j1aVJzIPfFTEmk95QAuu2miUiJ4UcI7O0wJNGdJRVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="cMb/JgPP";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PLhtUbaZ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85CC7606A68D
	for <linux-pm@vger.kernel.org>; Fri,  4 Dec 2026 07:53:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85CC7606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cMb/JgPP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PLhtUbaZ
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B45Gn6v1060690
	for <linux-pm@vger.kernel.org>; Fri, 4 Dec 2026 07:53:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=628gcG1t/Vt
	eJYPlb3TC6ssy/pj93jafXYhhFTZCsLM=; b=cMb/JgPPHcHuj4qhkfmwAW4O/Fx
	Q3ozyebzplgX6C3+QDKnX70hPhEirU94kq8DbMZuGCucGflVackKWLbBqOO+77FL
	IaWlkm4c0ZNOgEexBKhDG6soZZiIKemyTZE0zSszL/3hSeJpFkEfHmZJLT4WkSZt
	2avB8WLe1P3Slo6XxNY1z19LwqRQ8PHdxRDY0MRdVueNvFr2Zj3frKy0uT0qYvdp
	QOOkn8o1EF029BTkPW4AU7CaUGNoFYAT58GSNfNGa+cDGdWPzvRrCuiG53a95AVK
	DH+YckJWir98CTP9CzxNAgJZCZaFl48sjfKPD0CxnrFZCxmbUyj9UB9xjOw==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7q0exu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Fri, 04 Dec 2026 07:53:50 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7cc450e6dc2so609998137.2
        for <linux-pm@vger.kernel.org>; Thu, 03 Dec 2026 23:53:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796370830; x=1796975630; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=628gcG1t/VteJYPlb3TC6ssy/pj93jafXYhhFTZCsLM=;
        b=PLhtUbaZxldu/o9ORJSRbetTmFo/LrekObDHDx4g2oUKXaXEaqZlla/JOhTN2rL6oe
         qkXgJBzsNsWTGXBAvHfcpsnTgWfHcLs5EXkEr6ynH7ymvnD9k/3Rizx61DXJGuYXjpFt
         K7WxMkGJTdA86V696v0yCrOMbpg50dXD9AlinHQaJZ2Os3oP1j8aRuuyo2iYmR1KjIF3
         WBtF/52zapyl8iRnoK5OjOv811hEgh9EfJZWTHng74+Dj6KRs5Ob4zrr2gZ6uc4oP1+U
         KNPKu/usDP4s9XME6LpM5ubsQjs4jpGosSWcL91mQNQb8EE3PZ+3sANopX55QujCLI8Z
         Xq8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796370830; x=1796975630;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=628gcG1t/VteJYPlb3TC6ssy/pj93jafXYhhFTZCsLM=;
        b=V6WkCJDKbG0mQ3NAPecRI54JYiu2ZAFGCQxVAqKHNiMIKBKvd+shwWkr8ISBHiNYbE
         iNnarVuoISJwtMZAJBeZmG+FtTgq9VbrJPWI+YCpnFDauG5AaM8kOcfnUQ7ODeJyTovC
         14RRdGySw6C+MHWHDoJVPlelrngwUsujO/oa1L3CKLkm5T+uQtbwaUqSc+Xyn5jzPIaK
         s8h3hKjjdbAGSL59+diBn7tHYjmN3ZxDd+Hdy/Gkx37WnAAGt0299214qj6aLZT7lVRm
         fjjt/JJjxcUE1f9HAWv7ade80b6JGzK2ta0Wi6MGHCnIsEIVXPD5FBgX5nijI0weVitx
         c4ww==
X-Forwarded-Encrypted: i=1; AL+hErFXNN5rIupH/rMXy9KB8GmMaAjcaw/D8E2koTImEFSn22iEcF2eriw4hx3pkLGYCpbWrc/gdH9sDw==@vger.kernel.org
X-Gm-Message-State: APuU4Z8Yi/Fmbd3HbXD2cVReux34SNMhycQidDojqTM17jjt5Q6VebaK
	7xmbXGD/kFd+1I8vQQSI8LXZjfhwdk5aVfimf+u+dOvEaxiOJyyuh7A7l717BRnv4o5jWVcgp73
	w0w1zAybzu+o+iflnOWSnzLRLU3uyTNASZcND8maKLQzUxVBbqo+tBOMl9bQ2Ng==
X-Gm-Gg: AZFdTZcleUTrkKXcVVa9imkN0cvGzx9E7s4yeAmNiZYE6dlgNQRjmh4iwu8WEQnRk2z
	deCbTUQtpTmQ6EAp6QwUOfQjztrU2bYntyNNTdfCmztG6iHb7KgEUkINDK2eIcLtBnI53EuBCvw
	G7DW7aLbV53xaesYsFdmNAendnmTiSwJoqcoeidwVibahc+Z2x2ukkMSKS3k/xoYzY59fX/aCyG
	cWqUeT1rocqt9WT2cFb6IJJXJTr+FpI6YwrVhIebGVd5zl2ytEIE8vlNDCont3SYCiHxrQkddCn
	881M4H6rGpJ2tlnKsWA1aSn7GPPug0YXpRtm4QC/1mMD8M2rBz8QAWgRFf0vNn4fNwSYLw94vpd
	Tk7RWCWSQFOtEKneXY3tC9pDCQnxhCDqoHN+Nan1IfCtWmECk7PP2hA4muQHkaa4Xt0ETTywX
X-Received: by 2002:a05:6102:5802:b0:7c3:2168:d603 with SMTP id ada2fe7eead31-7daec30d9eemr1177638137.0.1796370829437;
        Thu, 03 Dec 2026 23:53:49 -0800 (PST)
X-Received: by 2002:a05:6102:5802:b0:7c3:2168:d603 with SMTP id ada2fe7eead31-7daec30d9eemr1177612137.0.1796370828893;
        Thu, 03 Dec 2026 23:53:48 -0800 (PST)
Received: from lin-0772.qualcomm.com ([212.136.9.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d7csm3994328f8f.41.2026.12.03.23.53.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 23:53:47 -0800 (PST)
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
Subject: [PATCH v2 03/10] dt-bindings: interconnect: add the Qualcomm SA8775P Titan camera NoC
Date: Fri,  4 Dec 2026 09:53:32 +0200
Message-Id: <20261204075339.4077387-4-atanas.filipov@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261204075339.4077387-1-atanas.filipov@oss.qualcomm.com>
References: <20261204075339.4077387-1-atanas.filipov@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDAzMSBTYWx0ZWRfX8x8lKDvBurAz
 M3bAv+kzmDMGdw4DPX7Tt7A6llLYDJyMwEhdLpWft8B85WJ4hevGIYAgkR2d/KTsM6kXqNBAu0S
 2e00mR7Pb7UESmDKD8DecH3JLZEYkhMPjrJBqGvfG7EqFwtYsZlEaGgXBK4jD5mnZpM6RxXjmOo
 qLj8Okk3oVd6OlwX8d2eNfeibhxxi0UyRkxPez790mUQmvSGO0v3ijGAVMB6010uULeE8SBNzmu
 btX1/lx4yFU/UmNqHjm6Spy80y5pCQpjcYEM+OQa1+aI9qdZ1UkWTEGpcDiV5xeWpfeH0i4/vLy
 HshRgpdqpSfQQelFYRuu4ALeg1rTguK1hHvaGSE3JZJQ1Wk2mxN1EVd4v1q6fWAGBRmS5Z0UD0q
 eckrZN0Ap3XnaJbMIdmhi4nGSKYM38RctTyaFhKNCa5ub8lh/HxG1BMz96b7fjwATE9ptxca+Dd
 R0T8VsK0SuoZxa0NW5g==
X-Proofpoint-ORIG-GUID: Ep8nNIHe_PUhnote35YO_L7oakEBBCEl
X-Authority-Analysis: v=2.4 cv=HOtWhYtv c=1 sm=1 tr=0 ts=6b12718e cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=dNlqnMcrdpbb+gQrTujlOQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=gEfo2CItAAAA:8
 a=EUspDBNiAAAA:8 a=EYUX_RUoUpGXgYuSLRsA:9 a=ODZdjJIeia2B_SHc_B0f:22
 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDAzMSBTYWx0ZWRfX4fZsgXHkMOip
 7+SH1ObEXfc9C///thQM0d65i+marW5DCBHDIsHimNJyPklgg1HCLyHcoageX3pektQAuOSlk2J
 51t2m0ieRPrgApaY3h/I9GEI2BTcXro=
X-Proofpoint-GUID: Ep8nNIHe_PUhnote35YO_L7oakEBBCEl
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 priorityscore=1501 clxscore=1015 phishscore=0 malwarescore=0
 lowpriorityscore=0 bulkscore=0 adultscore=0 impostorscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040031

Add the Titan camera NoC of SA8775P. Compared to SM8250, the camera NoC
has a CPAS fast AHB clock and needs both the MMCX and MXC rails.

Signed-off-by: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
---
 .../interconnect/qcom,sa8775p-cam-icc.yaml    | 148 ++++++++++++++++++
 .../interconnect/qcom,sa8775p-cam-icc.h       |  17 ++
 2 files changed, 165 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/interconnect/qcom,sa8775p-cam-icc.yaml
 create mode 100644 include/dt-bindings/interconnect/qcom,sa8775p-cam-icc.h

diff --git a/Documentation/devicetree/bindings/interconnect/qcom,sa8775p-cam-icc.yaml b/Documentation/devicetree/bindings/interconnect/qcom,sa8775p-cam-icc.yaml
new file mode 100644
index 000000000000..88fe0033074d
--- /dev/null
+++ b/Documentation/devicetree/bindings/interconnect/qcom,sa8775p-cam-icc.yaml
@@ -0,0 +1,148 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/interconnect/qcom,sa8775p-cam-icc.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm SA8775P Titan camera NoC
+
+maintainers:
+  - Atanas Filipov <atanas.filipov@oss.qualcomm.com>
+
+description:
+  The camera NoC connects the camera blocks to the multimedia NoC and
+  DDR. It has one node for each camera NoC port and one node for the
+  camera AHB (config) path. Clients request bandwidth on paths that
+  start at these nodes.
+
+properties:
+  compatible:
+    enum:
+      - qcom,sa8775p-cam-icc
+
+  reg:
+    maxItems: 1
+
+  interrupts:
+    maxItems: 1
+
+  clocks:
+    items:
+      - description: GCC camera AHB clock
+      - description: GCC camera HF AXI clock
+      - description: GCC camera SF AXI clock
+      - description: CPAS AHB clock
+      - description: camera core AHB clock
+      - description: CPAS fast AHB clock
+      - description: camera NoC AXI clock
+
+  clock-names:
+    items:
+      - const: iface
+      - const: gcc_axi_hf
+      - const: gcc_axi_sf
+      - const: cpas_ahb
+      - const: core_ahb
+      - const: cpas_fast_ahb
+      - const: camnoc_axi
+
+  power-domains:
+    items:
+      - description: Titan top GDSC
+      - description: MMCX power domain, for the camera NoC clock rate
+      - description: MXC power domain, for the camera NoC clock rate
+
+  power-domain-names:
+    items:
+      - const: top
+      - const: mmcx
+      - const: mxc
+
+  operating-points-v2: true
+
+  opp-table:
+    type: object
+
+  interconnects:
+    items:
+      - description: config path from the CPU to the camera config space
+      - description: camera NoC HF port to DDR
+
+  interconnect-names:
+    items:
+      - const: cfg
+      - const: hf
+
+  '#interconnect-cells':
+    const: 2
+
+required:
+  - compatible
+  - reg
+  - interrupts
+  - clocks
+  - clock-names
+  - power-domains
+  - power-domain-names
+  - operating-points-v2
+  - interconnects
+  - interconnect-names
+  - '#interconnect-cells'
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/qcom,sa8775p-camcc.h>
+    #include <dt-bindings/clock/qcom,sa8775p-gcc.h>
+    #include <dt-bindings/interconnect/qcom,icc.h>
+    #include <dt-bindings/interconnect/qcom,sa8775p-rpmh.h>
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/power/qcom,rpmhpd.h>
+
+    interconnect@ac1a000 {
+        compatible = "qcom,sa8775p-cam-icc";
+        reg = <0x0ac1a000 0x9400>;
+
+        interrupts = <GIC_SPI 459 IRQ_TYPE_EDGE_RISING>;
+
+        clocks = <&gcc GCC_CAMERA_AHB_CLK>,
+                 <&gcc GCC_CAMERA_HF_AXI_CLK>,
+                 <&gcc GCC_CAMERA_SF_AXI_CLK>,
+                 <&camcc CAM_CC_CPAS_AHB_CLK>,
+                 <&camcc CAM_CC_CORE_AHB_CLK>,
+                 <&camcc CAM_CC_CPAS_FAST_AHB_CLK>,
+                 <&camcc CAM_CC_CAMNOC_AXI_CLK>;
+        clock-names = "iface",
+                      "gcc_axi_hf",
+                      "gcc_axi_sf",
+                      "cpas_ahb",
+                      "core_ahb",
+                      "cpas_fast_ahb",
+                      "camnoc_axi";
+
+        power-domains = <&camcc CAM_CC_TITAN_TOP_GDSC>,
+                        <&rpmhpd SA8775P_MMCX>,
+                        <&rpmhpd SA8775P_MXC>;
+        power-domain-names = "top", "mmcx", "mxc";
+
+        operating-points-v2 = <&camnoc_opp_table>;
+
+        interconnects = <&gem_noc MASTER_APPSS_PROC QCOM_ICC_TAG_ALWAYS
+                         &config_noc SLAVE_CAMERA_CFG QCOM_ICC_TAG_ALWAYS>,
+                        <&mmss_noc MASTER_CAMNOC_HF QCOM_ICC_TAG_ALWAYS
+                         &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
+        interconnect-names = "cfg", "hf";
+
+        #interconnect-cells = <2>;
+
+        camnoc_opp_table: opp-table {
+            compatible = "operating-points-v2";
+
+            opp-400000000 {
+                opp-hz = /bits/ 64 <400000000>;
+                required-opps = <&rpmhpd_opp_svs_l1>,
+                                <&rpmhpd_opp_svs_l1>;
+            };
+        };
+    };
diff --git a/include/dt-bindings/interconnect/qcom,sa8775p-cam-icc.h b/include/dt-bindings/interconnect/qcom,sa8775p-cam-icc.h
new file mode 100644
index 000000000000..4c84a4e14d92
--- /dev/null
+++ b/include/dt-bindings/interconnect/qcom,sa8775p-cam-icc.h
@@ -0,0 +1,17 @@
+/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause) */
+/*
+ * Qualcomm SA8775P camera NoC interconnect IDs
+ *
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#ifndef __DT_BINDINGS_INTERCONNECT_QCOM_SA8775P_CAM_ICC_H
+#define __DT_BINDINGS_INTERCONNECT_QCOM_SA8775P_CAM_ICC_H
+
+#define MASTER_CAMNOC_IFE_RT_WR0	0
+#define MASTER_CAMNOC_IFE_RT_WR1	1
+#define MASTER_CAMNOC_AHB		2
+#define SLAVE_CAMNOC_HF			3
+#define SLAVE_CAMNOC_AHB		4
+
+#endif
-- 
2.34.1

