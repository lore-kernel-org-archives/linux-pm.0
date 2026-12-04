Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796370829;
	b=5Mp4ABLG5ijqpoth3+v0M+w5e2GYD1akUF8G0GX8qAKkxx9F+++99HQAE0xAfGntf9GS
	 scdnjmEeSO72Yb0uvkT2PyufXA9R+P93WFaFdwB91DCbuaNYODOanDRiR3BX/cjH3PcXR
	 4rEXWnD6+eYaBkzvM5+eIeHvfz/SSxxCnDKMeAvIW/ppuBbnfzOCQIqwiu2LFdrrWVqwz
	 tPanTLI7TtNR2kiIv0dLyTPjLJx54QxpR/wnX1b+inGUtnSXveJmBFfUBM4teVl6iwXJU
	 Igvdv54vODx/hWAdaAQWso/lOvLaVMdmhsFCztrEFhEo3sMxYmlJxEPym0aYKlu/8UQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796370829;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Wi48TD7boje+L9ZlKGjnWL+nwfQQh4E0yywgZGaHHGM=;
	b=Y0O06+gXaWqR31MR41MIlzr3lo3v9gheAcF/SpKtE3kVZoh0DB6BVNB6wweHYprj6Bu5
	 /W1Rb8axOp8dSNBvLCuTcyNyFCk1TtNB4JKie0LEdCLTVwQmeNmWxb2KZ7qliYA6yAvIr
	 CIaiL0/htsxkrTMDRFr6xfkBg8R3Z8fyImwY46zQJMjGRQeTdC4FLhGFPnIFWGholqYAE
	 QYFbTYPzKamlMKgp0J5O9re9GmjLZl8mquuBKMDLMxbFe/Y+4I+upNG6WWS6owaTis321
	 VMY6Nj2nkEvIl/eszgG1fTtVYM9X6dc/1KYHItJV5cuGgdr6sfTTTvFMMFlkalQNxNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Xru30iCh;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=djsds4oY;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6770E606A691
	for <linux-pm@vger.kernel.org>; Fri,  4 Dec 2026 07:53:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6770E606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Xru30iCh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=djsds4oY
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B45GYiT2348252
	for <linux-pm@vger.kernel.org>; Fri, 4 Dec 2026 07:53:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=Wi48TD7boje
	+L9ZlKGjnWL+nwfQQh4E0yywgZGaHHGM=; b=Xru30iChkTQISPQheodAzxRp/iH
	RV8Jx1fke8b0jZLK4rp1CajbmgYEKNYlrk4c5W19IDaElG5lEYc1LsfwyIHv5Nxn
	1CU84vhmR9kbrcBAKqb9TsDlFhZs+JuPNBEWlpxsJNutd8aqNO1yMmALCJ2F55HY
	09nJ9GhANlec3urH5WQuhOUyZms3FfLi1jzidJ0fW9Qf/Y4I2d8sjOku/8Y4nUiD
	nnsXY4XZYlaCl9Inave6KrbRNBFsFXnHWW+H5aXb7PAxpZKS3HZ1kTikNuPR2bVW
	0fEPQ6Q8+7GMh7KrwnlpuPVGTLsrb7JbRgXQ8LsDn1uFcLg86QFlNc2ROsw==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7uge35-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Fri, 04 Dec 2026 07:53:47 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7d2c415bb8fso142178137.0
        for <linux-pm@vger.kernel.org>; Thu, 03 Dec 2026 23:53:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796370827; x=1796975627; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Wi48TD7boje+L9ZlKGjnWL+nwfQQh4E0yywgZGaHHGM=;
        b=djsds4oY26k+NpbeOk4ojDYjmekCS0Z1TtreGRIxUaJsqIOfyILjLrMSzsO8navcfy
         sjfWR2f2ePN2ooUaP1ST3ig3yLnwiwwAeMSVNdIDJWJbHb286E1YmyR/3kw46h2b/PKR
         3WAC8UaGctm4lhm7Ai1aPcTJuy008bG7G5Rdh2tcwQC2Fw2C3CLQ6KQOt1kU/1p35vrW
         iN+ACbbguWZxrqvYOdQjt5sWvgS697cLqTWNCm8MH2rNgAHJ5Qh5HQ2ZG2GLzXZ1aEg0
         DJjb6GxlIc/+pOMHO7o+fJJ5ihVAiI1swy9szn+2yFc6SPXUmO8DiJscn9Pi1FJq1seB
         +svQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796370827; x=1796975627;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Wi48TD7boje+L9ZlKGjnWL+nwfQQh4E0yywgZGaHHGM=;
        b=Eq6z9w5vqOroxcCoKhw09HGo1zve9aWoC5RoypqeDCV0sLkFPad01u2H2OhsaPhK1z
         +1ZJJHDCfwJlotBQZcKHtMIt1th5cFuN3AYfv0y3EEAgMohcuZncx4vThjl3UVfaAOsJ
         bBW1ZQh1tW8xdavgc9PsSpV91PabpnUGH2o2EAFfs5o0xOul+PMsRAK3lUNOJE/UW8A6
         IjG1tGRK6JfAUPZbYTKE/x1NRhlzJUIhomCjw8VaIMWg14+DoGbYyGOaebU5MfqqUwJE
         /ACAqYsQpMkYPUIyJ11c6qxpCSQLxTzmGbFH0/X/ZUdy0zgAu3/lqEV4I3602nJrJeHR
         d7CQ==
X-Forwarded-Encrypted: i=1; AL+hErEmO8ryLd7qQvvq0yoF+Gt6Ir9ErUC/1btnpw/ne70NXUuznAbbwV+t7wZgIxeuSDJbpoyhF/+lSA==@vger.kernel.org
X-Gm-Message-State: APuU4Z9iYGMj0q33VuMyrAk0tdYeWl2an32F9CUXpk77D00+psH/ayOb
	cPOUmY5j1d5y/GPemtqE+wcP5p1FPT6D6EFNGQvMeDnpoL+Z67L9p1pyL4ul6s2yjfDCnycHY3C
	ErAfSdbMkk7Gpjas2OrfB4afQ9RllxhFSdWGwSPI9Yo2YCnG15sjfBj256LIGL1ziOYV1Wikm
X-Gm-Gg: AZFdTZdDNgfXxdvsm2DShpVCe3Kzp1CJXJicQykFJxB65CXb87bGrEXzAeGKBsr5IXE
	TSrnhYd1q0JmexT7fYxvHakxQQf9JDalfGtlnN84+gJht2XuBRQdLfypFr88OG14rR0fidjbNeD
	mK8HGf+sqeRThJ4anwRsWk55PMsMssRMhmXK9Ctzvri2jDH4VCGhrP8Lb6zuaM6VRy4R1A8oCM6
	FpQfjVyvT23rZMmuxVziVa95B20nI9AJs8M/uoVq3No/cjIIrpiqRk0WpVSGYaq6Jt482jNCAwr
	FStVCzsIC0tdlUUxl8+c/NM/3wbplG6fHFrszzCheHGojy5wu2ho7q71OPi/a4qZ0MW2l7MO4x8
	i3/VFZ4OqiM1WcWubC4oGD+bqZS3sxi7SvLaebmwuldUwjCeY/EzKELPDXrmqAKuBKjhXxCyp
X-Received: by 2002:a05:6102:604c:b0:7d2:7c63:59fd with SMTP id ada2fe7eead31-7daec8ee919mr756411137.34.1796370826669;
        Thu, 03 Dec 2026 23:53:46 -0800 (PST)
X-Received: by 2002:a05:6102:604c:b0:7d2:7c63:59fd with SMTP id ada2fe7eead31-7daec8ee919mr756389137.34.1796370826111;
        Thu, 03 Dec 2026 23:53:46 -0800 (PST)
Received: from lin-0772.qualcomm.com ([212.136.9.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d7csm3994328f8f.41.2026.12.03.23.53.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 23:53:45 -0800 (PST)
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
Subject: [PATCH v2 02/10] dt-bindings: interconnect: add the Qualcomm SC7280 Titan camera NoC
Date: Fri,  4 Dec 2026 09:53:31 +0200
Message-Id: <20261204075339.4077387-3-atanas.filipov@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: t2iLtbfcVFZZDAwSKf_s379Fc3-ZzYEl
X-Authority-Analysis: v=2.4 cv=fo9J914f c=1 sm=1 tr=0 ts=6b12718b cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=dNlqnMcrdpbb+gQrTujlOQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=gEfo2CItAAAA:8
 a=EUspDBNiAAAA:8 a=NPQDqd-LYjGnorX5ZkQA:9 a=crWF4MFLhNY0qMRaF8an:22
 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDAzMSBTYWx0ZWRfX9O8JtKKzeXgt
 pljIjQNTPB0TmjQbnpPBd8RXuUMM9VGR5zS7zWsXoz17wPcDvymnHHg/QrqWn1oodsSl6T0gRH/
 jcixVWR2DHa3Ppd++se4Nwnw6hHNA2njX7rOyhNwA8HMZBUuEbzuYu/ISUorusZebR+FVg/oqQg
 FR2kbjCGB/8KDx0Kcc9JPbMStCqbBDuMsPeYtN+Ib3SffVpAoGONPvYrWkow45Ha540QOsEiIC1
 XEwNagppTw5bQMgcWAL6/m6iDjcUCEyMWwYfx7PNdSrRLP5P5TXU3o4B7rpWjn/oAciiMdcJqZb
 TPl+C6E8vAoc7S8AjlV3K4PX9QtdT5r2OSbL0R/H4sFaZhKXZOk1HU5zIl3e24992Rj6uRSvRhG
 vQqLZXxOWF+CAQNQIo9eq0Z5LROpWrQOhgbN9KLR83mUlkLlx+qhAUv6RE0qCxOvVafnBbAFxHN
 k/KVGAhK/HcKghzKt7Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDAzMSBTYWx0ZWRfX59yLXGv/jowL
 G1uByRO3vM0wXnTsAGmLpKlOVAr71AarXDr5BgpM0wgvdzgfwrGg1k4IqClK/8sPykg/6uSCemA
 EKxluBvxCtWLfOw7kRqX9+b3h62DwZ8=
X-Proofpoint-GUID: t2iLtbfcVFZZDAwSKf_s379Fc3-ZzYEl
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 suspectscore=0 adultscore=0 priorityscore=1501 lowpriorityscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040031

Add the Titan camera NoC of SC7280. It is an interconnect provider for
the camera clients, with one node per camera NoC port and one node for
the camera AHB path. Compared to SM8250, it has no GCC camera AHB clock
and no camera core AHB clock, and the camera NoC registers are at a
different address.

Signed-off-by: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
---
 .../interconnect/qcom,sc7280-cam-icc.yaml     | 156 ++++++++++++++++++
 .../interconnect/qcom,sc7280-cam-icc.h        |  21 +++
 2 files changed, 177 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/interconnect/qcom,sc7280-cam-icc.yaml
 create mode 100644 include/dt-bindings/interconnect/qcom,sc7280-cam-icc.h

diff --git a/Documentation/devicetree/bindings/interconnect/qcom,sc7280-cam-icc.yaml b/Documentation/devicetree/bindings/interconnect/qcom,sc7280-cam-icc.yaml
new file mode 100644
index 000000000000..2d8bc60dd3be
--- /dev/null
+++ b/Documentation/devicetree/bindings/interconnect/qcom,sc7280-cam-icc.yaml
@@ -0,0 +1,156 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/interconnect/qcom,sc7280-cam-icc.yaml#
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
+      - qcom,sc7280-cam-icc
+
+  reg:
+    maxItems: 1
+
+  interrupts:
+    maxItems: 1
+
+  clocks:
+    items:
+      - description: GCC camera HF AXI clock
+      - description: GCC camera SF AXI clock
+      - description: CPAS AHB clock
+      - description: camera NoC AXI clock
+
+  clock-names:
+    items:
+      - const: gcc_axi_hf
+      - const: gcc_axi_sf
+      - const: cpas_ahb
+      - const: camnoc_axi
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
+    #include <dt-bindings/clock/qcom,camcc-sc7280.h>
+    #include <dt-bindings/clock/qcom,gcc-sc7280.h>
+    #include <dt-bindings/interconnect/qcom,icc.h>
+    #include <dt-bindings/interconnect/qcom,sc7280.h>
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/power/qcom,rpmhpd.h>
+
+    interconnect@ac9f000 {
+        compatible = "qcom,sc7280-cam-icc";
+        reg = <0x0ac9f000 0x10000>;
+
+        interrupts = <GIC_SPI 459 IRQ_TYPE_EDGE_RISING>;
+
+        clocks = <&gcc GCC_CAMERA_HF_AXI_CLK>,
+                 <&gcc GCC_CAMERA_SF_AXI_CLK>,
+                 <&camcc CAM_CC_CPAS_AHB_CLK>,
+                 <&camcc CAM_CC_CAMNOC_AXI_CLK>;
+        clock-names = "gcc_axi_hf",
+                      "gcc_axi_sf",
+                      "cpas_ahb",
+                      "camnoc_axi";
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
diff --git a/include/dt-bindings/interconnect/qcom,sc7280-cam-icc.h b/include/dt-bindings/interconnect/qcom,sc7280-cam-icc.h
new file mode 100644
index 000000000000..01645008582d
--- /dev/null
+++ b/include/dt-bindings/interconnect/qcom,sc7280-cam-icc.h
@@ -0,0 +1,21 @@
+/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause) */
+/*
+ * Qualcomm SC7280 camera NoC interconnect IDs
+ *
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#ifndef __DT_BINDINGS_INTERCONNECT_QCOM_SC7280_CAM_ICC_H
+#define __DT_BINDINGS_INTERCONNECT_QCOM_SC7280_CAM_ICC_H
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

