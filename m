Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796035802;
	b=1PloS+LqSea1/91vn/nMVG7BYFu+ZxVaV2fCX9DKhg2/6XNVtRBFRW3vJdGV3VGEP4el
	 JkuELEO/jpTNvupESUQO8YHSBskOwRJISBDzodJX0ieyz/HrsEewkZP0roRNlMUFNFxnx
	 ZTY4j76wlATpvvhwNS2vb7BUpeE+mx7/FjUk5XrdxCqFB79aqIQ8SUxOuc1YBbzAqlC5w
	 qrEAAwH8pd2t8v6Fncemc6dxnStMoFfI/cLBaoZFtTbLtc35wYHbRpzAVWjN2hYOvXSEw
	 xxK+YZU+mXtOqbgBsduGeW95vGc48gx485uLBraTDWNpJW8vuRz8j+T9U/mwXdB9irg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796035802;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=OnNvaGswt+cROF2q4aJ4ZEaL4rPRyJw584DkCRKHxJc=;
	b=1/J5FoLL0Sf6+xNaRLPindlQm2E47gNNsr/lIGpLa6oQJffHBpawgUhyTi5/3sZ2d1qO
	 wugIb+CA6wQAm2R2c7zqzIoKxNi7dspaTagB0rDu3V8qYKHGl6XsPYpRx1gR9goTnvODW
	 9XGONxzwa3TIZJ3FZkWRkwpni+oLmpeH2r5HYOkJh7Zd9Y6YE5yNth3wyrBkUDFcmuWzz
	 kNuMrjFEjrCXj0nYg6iLutJIgruNbhazpMs+jBmLEhWmA+V26HTHWrmhH646mCl+lShAZ
	 FxfINnhhC7qHtT7J2lj+8PIg8fHdawPq4R+X8xPgzdZzhnZYdXjAAoJpSMsH21u6HtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mE1t9OZf;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OxtqhRiq;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEBAC606A336
	for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 10:50:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEBAC606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mE1t9OZf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OxtqhRiq
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9V2Mn3018018
	for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 10:50:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=OnNvaGswt+c
	ROF2q4aJ4ZEaL4rPRyJw584DkCRKHxJc=; b=mE1t9OZfvMwUtkdm4mFaW72AFOE
	z8luB6UV94iyH1PCnLvJx2VsX6Jvqj5MEKkDlLeIhaM+U2ZMeiEJ838D2NMBoRQy
	irTcFJmlw1tQKWdwZwhJF+636JoSfXE63hBOAU6JC3WbHWM770vNMKyOC1utUabs
	cUuXHouvoMtCwTMkzV2u0ggTngxLS9DDtsoiLluQ+EjzMu0VqjdM2vm5VqOpfr9X
	XuOrxVXlGo+7KVYeBCY24Go9s2qewBG0bpuDbsauVqLGkpa5DPYCh5CLD97PD/bV
	2l81kqLllxuuyglu4YL5dzKu42G9tx4+i+ixnWNgwiBUCakDFCV550KTJCw==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j92qph931-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 10:50:00 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94960131b4eso937201585a.3
        for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 02:50:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796035800; x=1796640600; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OnNvaGswt+cROF2q4aJ4ZEaL4rPRyJw584DkCRKHxJc=;
        b=OxtqhRiqTkPd4fN323gLWrkjuLb1juf+tVn7CX2yVz9JZk+5S0fLpGrJ/VfjxzcGoI
         uMvEVfbDi96HtqAObBw0cRPCMcvcrdqw+GOC58jRyUIYXjbmwgeEYGPnObSMhq/2A/qZ
         wXY7kqDcR3wzi9QrhQFPX87EY8MOYkpoDbET3pNDiYsWCZ75GMzUGo2K23mNYrmYJSv3
         Ikvt8BTEYdd8ciI+jxledxLClURyTYGG8PotpyT4pY1PCKQqP2Jikb5SLGDarpKOOCSg
         ZOuUTrKnyL+ndpMFBfJjtcbF3tBLFMCXrqPPsox9zdYUbv4SP4AltRMvBT7oipIYn32b
         7egQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796035800; x=1796640600;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OnNvaGswt+cROF2q4aJ4ZEaL4rPRyJw584DkCRKHxJc=;
        b=WWiRdsfpmXiE18ugM2M4LHdFkN6HHIM+ykQhrqjk2ZMhUUI5YBDdvYtyUNnbyNDmRG
         6Dbs3YLm6XsKPG2CEqDuQwNBpPAlRx5bFa9g8d3czmhDmO+7UPDsXYPMFwkfd7PuqlFJ
         Lw2FaKu6LkqwkRPb6YwrIHdQggtUehWrmiQHX9tpcbvlHDcVkRRpsu8oAPLUwuCH3nyZ
         xLCi4YQsEjc5dzVAJ+cYJL69PZTzzDhXuJ/vMBJmf61a1YhcL9l+vlBmsaudUxj5Y6BM
         QbpJgVj1H2GZkOlEjYYmx/8GoG1xlFvn4wMGERcTXQW2DQpftAu/RgV1rT4v0tReDDe2
         7rcg==
X-Forwarded-Encrypted: i=1; AL+hErH8OzcL9eXv7fMF0lTin9yfd6m9XFQxefJxsEz4WtplTBY1lh5E+v5eSw+7rJ6JWUMIPJJ+1MVNFQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z8bMZYt0K7uwrAp1sK6jBlDa4esZWLNPXemE/ZO/n0HQsWAqs/x
	1BiisHAPR4G/QIogzugewuqBGjotB+MKgnd1E9q40xU04SlN8/QeL8hRH2T/ZaGB73IStmmJSpt
	jrHJ3llUHgS+ARs66Rh9rHI9ypP6SRrtab/Y4FP0Zd4kQBCPVTrLTfzVSjMBezg==
X-Gm-Gg: AZFdTZd674SuedXjdYi2foYh4vPE/78xsyQ2r9jpiPW38VnmXJ+Gf2zxMfuCaLRmRAB
	TROGkgUI4orz1gGHylgBPpiOiB9kgqeWSAYqpZ2069d3YJWLItMUpLj9z8dOPU/UTiRo0eJQp3x
	if3TWIwGdYOK8OrP8L0NbgajzXxxI6LugKgzJYJH8kJT4rPp2OBSCmH540glqAr5mh+oOcN2VAw
	UER1Hxt+Q1zGujEHfbVyFKoz5okCtK9tPe8DSi1R5tv4TowyVGgnAwbTzPdRoEUAcFdnTnP+W+H
	g99L3qN6tbV35yOnYz4pPbvZArqy5R43bA/XOd1/F22sQpy2IIJ59AYex4gy1H+DO0QqhaKr7y2
	AXuTfhur7gSmWaanI1h4mmsfpW4iSj4mFW57TXZcO4GZiBUkDeMwKmVVXuWtnjwDhUjm3Jk6SNA
	==
X-Received: by 2002:a05:620a:469e:b0:949:7493:7c09 with SMTP id af79cd13be357-949bab2b324mr5945515685a.47.1796035800145;
        Mon, 30 Nov 2026 02:50:00 -0800 (PST)
X-Received: by 2002:a05:620a:469e:b0:949:7493:7c09 with SMTP id af79cd13be357-949bab2b324mr5945513685a.47.1796035799727;
        Mon, 30 Nov 2026 02:49:59 -0800 (PST)
Received: from lin-0772.qualcomm.com ([212.136.9.4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88442693sm845401435e9.1.2026.11.30.02.49.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 02:49:58 -0800 (PST)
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
Subject: [PATCH 01/10] dt-bindings: interconnect: add the Qualcomm SM8250 Titan camera NoC
Date: Mon, 30 Nov 2026 12:49:46 +0200
Message-Id: <20261130104955.1288089-2-atanas.filipov@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: uuszkr_ROpLhEep4kRiI-BMOWcWNv5OJ
X-Authority-Analysis: v=2.4 cv=YMQKWhGx c=1 sm=1 tr=0 ts=6b0d54d8 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=dNlqnMcrdpbb+gQrTujlOQ==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=gEfo2CItAAAA:8
 a=EUspDBNiAAAA:8 a=M41CIS_5RSKsciRy9_IA:9 a=PEH46H7Ffwr30OY-TuGO:22
 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0MiBTYWx0ZWRfXwORKNRfkOmOK
 eBwwC/TVgn1uyd7YX8tjU5H6m8WxBmNYMGv96fJdBAj9mJJY+PwlYBKfM3YhSmI7SxsqNzSVIPy
 p1NYbTQwHCI6X8TYM1rX0ZF2tKs0gRw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0MiBTYWx0ZWRfX1jUlec29qyiO
 TT5/E3UkHoLUG651Jh8KFmzicl5bDBoKxvh7NSS/nCoPusvarwPjFffz1DiXJq6tJ4VY9zT7ERh
 tUeAopZfH8Xbi6W2+6SEZZ+jTXotx7L1Iop1DPkO/kygmJQhWYVHqThi5Thby5TAW8uCDzWAJQL
 QWjUvor1Qs/XERhe/F+oJhCiPGO7ygh6gU9a2ocJOF4kjTH2p1PLC+omrWH47/7zj39mBbvDlLg
 a5NrQrgsqcy+zz+3dH/So7kWtyMG2jN1tdQOwIwdlT3Q79oJIyR4nktvboGjzdsDTlpJHXvGujQ
 xGmv3wijeBuDIpBXM5HOQq86oUcmLNuFeOgOdtE2wxydW5Wd3ZT4NWUHOtckfkoGIgGhC+cJfCy
 U2R7y/3vnwLwDEiQ1S90gxkEBmt51ZK/S+MusIF+UCHnA7MLI3o6otm7kd8xrDAZXS7Sc/3biwh
 BVAr7OLFZbkLPcG9scQ==
X-Proofpoint-GUID: uuszkr_ROpLhEep4kRiI-BMOWcWNv5OJ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 priorityscore=1501 clxscore=1015 impostorscore=0
 bulkscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300042

Add the binding of the SM8250 Titan camera NoC. The camera NoC connects
the camera blocks to the multimedia NoC and DDR.

It is an interconnect and not only a clock: each camera block has its
own ports on the camera NoC, and the votes on these ports set the
camera NoC clock rates and the rail level.

Signed-off-by: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
---
 .../interconnect/qcom,sm8250-cam-icc.yaml     | 149 ++++++++++++++++++
 .../interconnect/qcom,sm8250-cam-icc.h        |  21 +++
 2 files changed, 170 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/interconnect/qcom,sm8250-cam-icc.yaml
 create mode 100644 include/dt-bindings/interconnect/qcom,sm8250-cam-icc.h

diff --git a/Documentation/devicetree/bindings/interconnect/qcom,sm8250-cam-icc.yaml b/Documentation/devicetree/bindings/interconnect/qcom,sm8250-cam-icc.yaml
new file mode 100644
index 000000000000..a3d77e7e6886
--- /dev/null
+++ b/Documentation/devicetree/bindings/interconnect/qcom,sm8250-cam-icc.yaml
@@ -0,0 +1,149 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/interconnect/qcom,sm8250-cam-icc.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm Titan camera NoC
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
+      - qcom,sm8250-cam-icc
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
+      - description: camera slow AHB clock source
+      - description: CPAS AHB clock
+      - description: camera core AHB clock
+      - description: camera NoC AXI clock
+
+  clock-names:
+    items:
+      - const: iface
+      - const: gcc_axi_hf
+      - const: gcc_axi_sf
+      - const: slow_ahb_src
+      - const: cpas_ahb
+      - const: core_ahb
+      - const: camnoc_axi
+
+  power-domains:
+    items:
+      - description: Titan top GDSC
+      - description: MMCX power domain, for the camera NoC clock rate
+
+  power-domain-names:
+    items:
+      - const: top
+      - const: mmcx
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
+    #include <dt-bindings/clock/qcom,camcc-sm8250.h>
+    #include <dt-bindings/clock/qcom,gcc-sm8250.h>
+    #include <dt-bindings/interconnect/qcom,sm8250.h>
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/power/qcom,rpmhpd.h>
+
+    interconnect@ac42000 {
+        compatible = "qcom,sm8250-cam-icc";
+        reg = <0x0ac42000 0x8000>;
+
+        interrupts = <GIC_SPI 459 IRQ_TYPE_EDGE_RISING>;
+
+        clocks = <&gcc GCC_CAMERA_AHB_CLK>,
+                 <&gcc GCC_CAMERA_HF_AXI_CLK>,
+                 <&gcc GCC_CAMERA_SF_AXI_CLK>,
+                 <&camcc CAM_CC_SLOW_AHB_CLK_SRC>,
+                 <&camcc CAM_CC_CPAS_AHB_CLK>,
+                 <&camcc CAM_CC_CORE_AHB_CLK>,
+                 <&camcc CAM_CC_CAMNOC_AXI_CLK>;
+        clock-names = "iface",
+                      "gcc_axi_hf",
+                      "gcc_axi_sf",
+                      "slow_ahb_src",
+                      "cpas_ahb",
+                      "core_ahb",
+                      "camnoc_axi";
+
+        power-domains = <&camcc TITAN_TOP_GDSC>,
+                        <&rpmhpd RPMHPD_MMCX>;
+        power-domain-names = "top", "mmcx";
+
+        operating-points-v2 = <&camnoc_opp_table>;
+
+        interconnects = <&gem_noc MASTER_AMPSS_M0 0 &config_noc SLAVE_CAMERA_CFG 0>,
+                        <&mmss_noc MASTER_CAMNOC_HF 0 &mc_virt SLAVE_EBI_CH0 0>,
+                        <&mmss_noc MASTER_CAMNOC_SF 0 &mc_virt SLAVE_EBI_CH0 0>;
+        interconnect-names = "cfg", "hf", "sf";
+
+        #interconnect-cells = <2>;
+
+        camnoc_opp_table: opp-table {
+            compatible = "operating-points-v2";
+
+            opp-300000000 {
+                opp-hz = /bits/ 64 <300000000>;
+                required-opps = <&rpmhpd_opp_low_svs>;
+            };
+
+            opp-400000000 {
+                opp-hz = /bits/ 64 <400000000>;
+                required-opps = <&rpmhpd_opp_svs>;
+            };
+        };
+    };
diff --git a/include/dt-bindings/interconnect/qcom,sm8250-cam-icc.h b/include/dt-bindings/interconnect/qcom,sm8250-cam-icc.h
new file mode 100644
index 000000000000..5afbe0372de7
--- /dev/null
+++ b/include/dt-bindings/interconnect/qcom,sm8250-cam-icc.h
@@ -0,0 +1,21 @@
+/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause) */
+/*
+ * Qualcomm SM8250 camera NoC interconnect IDs
+ *
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#ifndef __DT_BINDINGS_INTERCONNECT_QCOM_SM8250_CAM_ICC_H
+#define __DT_BINDINGS_INTERCONNECT_QCOM_SM8250_CAM_ICC_H
+
+#define MASTER_CAMNOC_IFE_LINEAR_WR	1
+#define MASTER_CAMNOC_IFE_RDI_WR	2
+#define MASTER_CAMNOC_IFE_RDI_RD	3
+#define MASTER_CAMNOC_JPEG_WR		4
+#define MASTER_CAMNOC_JPEG_RD		5
+#define MASTER_CAMNOC_AHB		6
+#define SLAVE_CAMNOC_HF			7
+#define SLAVE_CAMNOC_SF			8
+#define SLAVE_CAMNOC_AHB		10
+
+#endif
-- 
2.25.1

