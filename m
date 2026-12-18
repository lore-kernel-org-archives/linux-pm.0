Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797603434;
	b=LVtRusxMkpld+HqPwL7UJzZO026Uy1fUV1nSb3DaPe+3GEQHPGHz5slf3PDeUGrs6mtx
	 dxUFeA+44FKQxAGIaX0RvmVd9Q/zJG/Zt0ApeCEJakJ/i0IoIfCVEjvQQqFqGnjfBj7cH
	 P+oVUq/50wyYvY7toJHf31CUkfGKKhA5oKkUgpKrEGhUCm9CmzoMpYgUC4qM7tmEdoumt
	 6GMHflAMkqaUmdQ87wyItm5SgmuzUQ/u+G1KzN09ec8n5Suc4C0yMR1RwOOP0DoxpJpwp
	 PziuxOW/QYOeCx3gbSFfM45ucAXBqF/wyLC0PdvwCWJAfm+mqYrDrjwadWHvYl3lU5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797603434;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Zl7atQMVpkxcl16W/81BkUgXWYkezc1lngvp0hTmjbw=;
	b=UdYRdv2nFgDVK1PCiyia4P5qv3Ifa4O3E4FpG04bLUDhmGtfPQWNucq3/Jv0gWhYAH9u
	 kMU4HSKWw/BiWGuk1BRQ0gFS0/Pf3eGtKvfXn+St+eAU3ZsEHqq6cVwZYTns6uIj7DKNm
	 gXb9a5hyeTzWuAFWLkwpV8WGIplbcDuwoT2uxKAzbHhrSwHFhmpved9C2z/x8NDpfAwB8
	 ZrElVvo4/ktvsMXtl77aE22t6lqa3ctOeepdG64yB2ifvBNGtsA8OGFJpcTwh5VE/M9We
	 enJ9gv5+IpNNPvAmMsWyGagkErQGbx7Zg6qXi6XGpWJYTUZs9zCqhlu482d9LeCTN7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SYOrBoSU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Cki6ggpt;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 837E8606A6A6
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 14:17:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 837E8606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SYOrBoSU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Cki6ggpt
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBg6Qh2620393
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 14:17:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=Zl7atQMVpkx
	cl16W/81BkUgXWYkezc1lngvp0hTmjbw=; b=SYOrBoSUmFlhYwES2eUUI3MAXVO
	pndUq9jJ8C9sJKsX6U40hXAd842yL2PN+ksZ0p9/drFIDl+QWERrFsmusTuSKLfX
	5Kk5PTtmnzyfP0Decs44dSUzBzDdD/f0zhzPn/QyWUazKzC20EIXRFQ3E/XbgLhG
	FAnRxA1P2DG5YOyMEwjgdBxuLnTXBpeus2EF/wSZNhQiiXLZeqbRTvoX3Pe4J7qC
	XSkkIyl1MQOUMSgWWJ42A7czkVAYYFKs+Ii6ZQll/iZb9FK5adqy3ROmA331m5rc
	cZOUVMs68l8xNJV+iTNpjgV+J7a6w51oIcM+HrYf+DWIUs17RynQEs3vn4A==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7ac352-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 14:17:12 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7dd82e1a896so34654137.1
        for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 06:17:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797603432; x=1798208232; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Zl7atQMVpkxcl16W/81BkUgXWYkezc1lngvp0hTmjbw=;
        b=Cki6ggptsrDdED/vRI5m+QUHuGhaWOoe5EXwzTrriFKWDYa2BESDhtIQFylcSW49PI
         VXK9wbuBZJhrBYtd3OSxR6fXEfgRe1otpYan4nPnLPLXwXuYOzcjp+oTr9faJPTrkJUY
         X6m1mu1dFf5j7vfeQEGMNYoB6Mr4T2ZK2cynmPVZnol3vskR5iRzoHVG4MSTYxVc39jK
         TCq8SFCLWwWmSBM48qPUnvnBTf+qCqoBm56aUTvl3oNbJB0aHr2r/ifXlRfUEGiGGT2R
         O64siib4o2Z+gBwIE0tHOKE43l1h+MieG6AorkGhjoSUFQqCATHze1EhMQNxC+CQWlJr
         tNAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797603432; x=1798208232;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Zl7atQMVpkxcl16W/81BkUgXWYkezc1lngvp0hTmjbw=;
        b=YJd9SkmYSGiuSSoY5+uDkTJdl48qBuooOEe81Z3AfmTZAaLXXLW4sze32F/SmgsAz9
         rYUpKhQm3xuJHLO1SWYCLiyv30nzB4tUEEoCPcqVOueF6YJHEn5ddmnFdHfbR+KJGgv9
         Z/Y3G7DtJZ2gi/KgvVYbKIgT0W9/XmVBM/TKdjHTpg3clk2EQ3OWWL/eLWoOYQV4OxSg
         YQ+LvIgvCL60zDy4JG3lSZhJdwvIZnNfKrUtAOtiPZQ08CE+OXFOYLMENhqO7uExPlYH
         bKBIqxq7CCwQW8uNL0fEhNuEPd6p8EwRddDamq6nQ72XYvx/tUnSMFGzl9w6HdyD97iP
         CM3g==
X-Forwarded-Encrypted: i=1; AL+hErEPop79MWAMZyLEjXF2Z8ng7i1rWHbpRzB8/cq+tBMOFaL1NY6Lz7sQ3SfDjWSbTxommbvNi2OQHQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGWkbTE5L7Z/A0H6hkdUg1HyBr/mYj47hzj06Dl5v08MybibBbg
	P5s/b/DQmiUmMJwR+Kv98Cc2x3yxYjT/lTcJBgMIMzy+EqZhplg21p+7d48mJq58Hz1c8jGENYZ
	GnAJnZyHCuq9W3C+JZ4IiTBr+btlrBP2PC5v3rFNOWpd9VwhnclJ021JVdXt+9CZ9fF8Pae0E
X-Gm-Gg: AZFdTZcQwey0jsV+Wdsad9DU/1vwJwntuKlsAW5COApVJeD9vNPepWCmzR6kDx355Gv
	sOtd20QsN02FwFsxOcwgd1h1DcBSa/Kq5VvZjfvYW4VizpyG7SeW3Uu5/drZT8d6uQVzQstcEag
	7o/cHFVjiMEWrYA53PkXlXP66eVbz9qiyvcMmYtkssJXVQ0nmBZjNHzKYqrslMO0nDzL3DstWpG
	WcosJJw0Rayb1CbNP0k3rCev+LIV7VhWlZvhTm5mgBJENLRVVSrA8XSC4adz0RRbQl8ezOgbENE
	kJneaPzq4Yu5V0ufYdJwTJEIHpqn+0CwG+yM006RcxlSOX02nvkMMW5Fg5m0+O4OW3Mx8c8EjJy
	NJAkc7KzpZdzY+RcBAIeFl8yAgGGnFqXmJUNz6xrCNB0JnIdwzFIUfG9q+P20rq2p9NkNbUz/WO
	ts0rCrx67h
X-Received: by 2002:a05:6102:3913:b0:7d2:cc5a:f0bd with SMTP id ada2fe7eead31-7dd7cf93939mr653229137.19.1797603431552;
        Fri, 18 Dec 2026 06:17:11 -0800 (PST)
X-Received: by 2002:a05:6102:3913:b0:7d2:cc5a:f0bd with SMTP id ada2fe7eead31-7dd7cf93939mr653184137.19.1797603431067;
        Fri, 18 Dec 2026 06:17:11 -0800 (PST)
Received: from lin-0772.qualcomm.com ([212.136.9.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ec0681b1f9sm11700015f8f.55.2026.12.18.06.17.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 06:17:10 -0800 (PST)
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
Subject: [PATCH v3 02/10] dt-bindings: interconnect: add the Qualcomm SC7280 Titan camera NoC
Date: Fri, 18 Dec 2026 16:16:56 +0200
Message-Id: <20261218141704.3506896-3-atanas.filipov@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=feo4WEQF c=1 sm=1 tr=0 ts=6b254068 cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=dNlqnMcrdpbb+gQrTujlOQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=gEfo2CItAAAA:8
 a=EUspDBNiAAAA:8 a=NgPdl7v4M63TEMipKm8A:9 a=crWF4MFLhNY0qMRaF8an:22
 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1NiBTYWx0ZWRfX5UWT8oSb6EoZ
 4nN5BL8HddRbPoIuqeFsKvq9ZYGPm9+ZlnkQ1gXCW+dgNvCec6C1JpcIsziwEWwm2xQ2xUORNwH
 DzFpYI1F4kLtfeJa+kZUbPKVFhOCuPM=
X-Proofpoint-GUID: bXymZsrBjDE10SW1DS2MCla4j_OyIvSq
X-Proofpoint-ORIG-GUID: bXymZsrBjDE10SW1DS2MCla4j_OyIvSq
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1NiBTYWx0ZWRfX1/N+tZYLhncD
 vu901dG4i6aKLGk+0fv6HAUy8VERScAsFunTE7D26WDZ1XnxlFK1zFSmGtEVbl4iKtI8Fia9qgx
 PYF6kBsJLsFa36yKrPqYGmPRImZD8WGvfolC06J9oDazmg5dQU3V2NKs4zrc1X5R1u8bBE2Sn52
 5vHQjEtrUgcACwy5TLQ8IW8VoNedjvXMGI9A9e7F10EMRugrOAx3w5AJMyMrjXnz7cPDFTFlBox
 Fhl6XIjXcS6jgYEWNhFPYkskBmgJ17BH93rsYuvA2cnbLKzyb1mJOP+arDB+vy6N92cG2ZlIlZb
 F68B3itWNVaHY/EFfb3hfSHWP1JmGgf14816CBNZcRTdwV9qNRSntS4PxDXPTvNugskpT78fiMi
 WyIfayHegcQDLW31P989/WzjqPI0yuflrO4ZavV65AIcv6KFbM5GUQ0sX0D/Yd7IHnZcvQanP5z
 Y4BKSo1t145/eOkIg8A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 spamscore=0 bulkscore=0 adultscore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180056

Add the Titan camera NoC of SC7280. It is an interconnect provider for
the camera clients, with one node per camera NoC port and one node for
the camera AHB path. Compared to SM8250, the camera NoC registers are at
a different address.

Signed-off-by: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
---
 .../interconnect/qcom,sc7280-camicc.yaml      | 147 ++++++++++++++++++
 .../interconnect/qcom,sc7280-camicc.h         |  21 +++
 2 files changed, 168 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/interconnect/qcom,sc7280-camicc.yaml
 create mode 100644 include/dt-bindings/interconnect/qcom,sc7280-camicc.h

diff --git a/Documentation/devicetree/bindings/interconnect/qcom,sc7280-camicc.yaml b/Documentation/devicetree/bindings/interconnect/qcom,sc7280-camicc.yaml
new file mode 100644
index 000000000000..f8b3d5b2e886
--- /dev/null
+++ b/Documentation/devicetree/bindings/interconnect/qcom,sc7280-camicc.yaml
@@ -0,0 +1,147 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/interconnect/qcom,sc7280-camicc.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm SC7280 Titan camera NoC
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
+      - qcom,sc7280-camicc
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    items:
+      - description: CPAS AHB clock
+      - description: camera NoC AXI clock
+
+  clock-names:
+    items:
+      - const: ahb
+      - const: axi
+
+  interrupts:
+    maxItems: 1
+
+  power-domains:
+    items:
+      - description: Titan top GDSC
+      - description: CX power domain, for the camera NoC clock rate
+
+  power-domain-names:
+    items:
+      - const: top
+      - const: cx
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
+      - description: camera NoC SF port to DDR
+
+  interconnect-names:
+    items:
+      - const: cfg
+      - const: hf
+      - const: sf
+
+  '#interconnect-cells':
+    const: 2
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - clock-names
+  - interrupts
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
+    #include <dt-bindings/clock/qcom,camcc-sc7280.h>
+    #include <dt-bindings/interconnect/qcom,icc.h>
+    #include <dt-bindings/interconnect/qcom,sc7280.h>
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/power/qcom,rpmhpd.h>
+
+    interconnect@ac9f000 {
+        compatible = "qcom,sc7280-camicc";
+        reg = <0x0ac9f000 0x10000>;
+
+        clocks = <&camcc CAM_CC_CPAS_AHB_CLK>,
+                 <&camcc CAM_CC_CAMNOC_AXI_CLK>;
+        clock-names = "ahb",
+                      "axi";
+
+        interrupts = <GIC_SPI 459 IRQ_TYPE_EDGE_RISING>;
+
+        power-domains = <&camcc CAM_CC_TITAN_TOP_GDSC>,
+                        <&rpmhpd SC7280_CX>;
+        power-domain-names = "top", "cx";
+
+        operating-points-v2 = <&camnoc_opp_table>;
+
+        interconnects = <&gem_noc MASTER_APPSS_PROC QCOM_ICC_TAG_ALWAYS
+                         &cnoc2 SLAVE_CAMERA_CFG QCOM_ICC_TAG_ALWAYS>,
+                        <&mmss_noc MASTER_CAMNOC_HF QCOM_ICC_TAG_ALWAYS
+                         &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>,
+                        <&mmss_noc MASTER_CAMNOC_SF QCOM_ICC_TAG_ALWAYS
+                         &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
+        interconnect-names = "cfg", "hf", "sf";
+
+        #interconnect-cells = <2>;
+
+        camnoc_opp_table: opp-table {
+            compatible = "operating-points-v2";
+
+            opp-150000000 {
+                opp-hz = /bits/ 64 <150000000>;
+                required-opps = <&rpmhpd_opp_low_svs>;
+            };
+
+            opp-240000000 {
+                opp-hz = /bits/ 64 <240000000>;
+                required-opps = <&rpmhpd_opp_svs>;
+            };
+
+            opp-320000000 {
+                opp-hz = /bits/ 64 <320000000>;
+                required-opps = <&rpmhpd_opp_svs_l1>;
+            };
+
+            opp-400000000 {
+                opp-hz = /bits/ 64 <400000000>;
+                required-opps = <&rpmhpd_opp_nom>;
+            };
+
+            opp-480000000 {
+                opp-hz = /bits/ 64 <480000000>;
+                required-opps = <&rpmhpd_opp_turbo>;
+            };
+        };
+    };
diff --git a/include/dt-bindings/interconnect/qcom,sc7280-camicc.h b/include/dt-bindings/interconnect/qcom,sc7280-camicc.h
new file mode 100644
index 000000000000..44aa3b00693c
--- /dev/null
+++ b/include/dt-bindings/interconnect/qcom,sc7280-camicc.h
@@ -0,0 +1,21 @@
+/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause) */
+/*
+ * Qualcomm SC7280 camera NoC interconnect IDs
+ *
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#ifndef __DT_BINDINGS_INTERCONNECT_QCOM_SC7280_CAMICC_H
+#define __DT_BINDINGS_INTERCONNECT_QCOM_SC7280_CAMICC_H
+
+#define MASTER_CAMNOC_IFE_RDI_WR	0
+#define MASTER_CAMNOC_IFE_PIXEL_WR	1
+#define MASTER_CAMNOC_IFE2_PIXEL_WR	2
+#define MASTER_CAMNOC_JPEG_WR		3
+#define MASTER_CAMNOC_JPEG_RD		4
+#define MASTER_CAMNOC_AHB		5
+#define SLAVE_CAMNOC_HF			6
+#define SLAVE_CAMNOC_SF			7
+#define SLAVE_CAMNOC_AHB		8
+
+#endif
-- 
2.34.1

