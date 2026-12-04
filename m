Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796370826;
	b=FoeqajFktU4m/5OBxDC0lUILDlQ4MIAkfrk0C/OPfuMnU5F8WOberfHXIizGyxLterwC
	 dFJjg9FBjmtNPoRBeLsJB2GlFxJXz/Q0RZ081WgtakU0RkGfC1nxTaKLzv20Zr06/3NUX
	 IdslldM+DOwlsjEXBWyuMpUO1KCe8KYFm0l1FMbq2n4ghrPJgunsro/EFnFfsg0r1mnaV
	 lPAvW8qHmJvtH1A/z8Bz1R8BiI8luxAtCNMldR5NOMxNqy6ggJ1mUYEubY6s/k8OxeON1
	 PVzQ7y+Xeg6Cn2hlhhHNCJzNLvSJ571+HbTTsO+UcczAwwczEKIQKahoJwGFsXvWxhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796370826;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ljDJ1753XYJ5JuzQZnCyKATy1ytTaTwykF2oAfsgRw0=;
	b=w67+6BMcGxOi5gvRFkiYuwEIRAF88ZCj/+ZCGsfBmUhP4zPpT5WzvXDjiPHqxszaCp8N
	 z3eCLsPzFCl42GW5YhrbgYaA5MIeAisCSZ5I4Gd3A6nJ9bouaGuVaasEbmrNN0g1SoHDF
	 yOd1uim4jSooXNdrdxCAtZ3mkDBx2TwZYt65r1I1yZB8A991Q6vCTNlq5Xk28pEX9yT69
	 r7Fc+vpWX1SiYwNiP5LUZgfn3EfA2IETcZYpNZSc7seIfjm+klmUEt6twR5/ux1kVd38s
	 wQaYGg/wf+3kblUzJITfqMC5ikKWagQFT6XwE15HEWZ63zL0tzr1RlD0XI1oZJsOBCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m35Q83R+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cptDYEc5;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A1FF606A686
	for <linux-pm@vger.kernel.org>; Fri,  4 Dec 2026 07:53:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A1FF606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m35Q83R+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cptDYEc5
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B45GiHi233240
	for <linux-pm@vger.kernel.org>; Fri, 4 Dec 2026 07:53:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=ljDJ1753XYJ
	5JuzQZnCyKATy1ytTaTwykF2oAfsgRw0=; b=m35Q83R+xEDqXuacIWlTzcE5JvS
	77qsP1UjzNZsSuyjYKiQdSrRTlM5IiyaNptJc8+NytCQ9BUiYYliiVvT+9cUYyBn
	QiflSkTDY9ReJHoH6+80OQtwlzjTN1nNEDAPxrLizR4UT0auSxN+71oqz8+RbQNC
	OZXsgvDmof5B8GpcWhlqXJHJTH16JYFbH1QlSiv2LSyjdFjFAGiKku2A5WfeXvTn
	XAAja7nOq8T0lmVwu/wpHdfpJRSRTRE8SU/qMN+TlnipmxhUCCqL+ds7MsIKX3Sd
	lJEo6Vl3vlL5GW7vvOORA7C+TiLI5vxMDMRNKWoj1CO+OCG0uGuK7CBvetQ==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7r0e4x-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Fri, 04 Dec 2026 07:53:45 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7d32175c486so145354137.1
        for <linux-pm@vger.kernel.org>; Thu, 03 Dec 2026 23:53:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796370824; x=1796975624; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ljDJ1753XYJ5JuzQZnCyKATy1ytTaTwykF2oAfsgRw0=;
        b=cptDYEc5JYEAeJxyWDnC72JV/KbUthB2ZJxeIFnBYzlNhai80eg0hO1CgCnTIFE0Yx
         R6gA2dDQhYrJXevcZSjxN2EdD98XFhsU0uwH6vnxZxfb/QNybw46fTt0UFiF+sYroXaB
         q9i3Y/9eo5IIV5CQlkTy+Y3tBsDsUwe5RyO5Zkrd/tnnPXG01q8zMHI58KegGnc6bFGr
         m2wymbp69+U99Ll42x9CJs7ozDXP9+vU4udMoHoaxsX5OR0f9PowY9wu+1x2uzj/B43Y
         8fSWvuFHaqQjuZbOOfJSIT0tLjXsW8SN+0YTzAdXrSYUkGKNJ8XEK/E1PP5ITs1qeIhC
         KlwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796370824; x=1796975624;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ljDJ1753XYJ5JuzQZnCyKATy1ytTaTwykF2oAfsgRw0=;
        b=ppZW4sZLe9/KwiLMPWP4hMI59ndqYceXvbx1PKL2ThUAsxbyMfqgDZMAtMIUBfoxjz
         UJLVOifBtBGJnEKnpKcGRQOnL2vfw+siltu6ekAqpqlc4QYEeLHny+su4KE1hn6CdWyL
         KJsVU4KSHARv6SKLpS5F81bZ5b0IxnaKJhphnjIP38EyWd/YUQfp8Nmf5CawCsdqL8xZ
         Nh6rfYjbhq7rd9k4xUvo2l0iEVHvMj2jnw0CtwDmYj9/tGkO87eyFZTHRWO3kOQw5WQJ
         6gqebANlY28Olfw5Nm3oCK+yu0wDgnAbmmzRfJKr3VIrlNOZJidTsbSRlaVW5ra9pwmq
         49tQ==
X-Forwarded-Encrypted: i=1; AL+hErEtCugkuhcO97OT8SgmXyRep2e6Hqj3NzkXauCSvwL95q/vwutDaEibyMNSGIhfpywJ8vIOpkvP0g==@vger.kernel.org
X-Gm-Message-State: APuU4Z/Q30QjiFxcn8E7Ndd7VYSwo/r/18uObtXOoDf3Gt3TOmhN54NY
	ZYNnvbybo7qQkLvvsRL3La5DUqwnVC6vXL5EUgynW6d/TP9VTMVNEo3NXPWtUnRnRqw+aKosO+T
	xsHmDwPjez7BMyqR4bCCR+a8UJF2bez2ElqB+8NKGR1IroEjDYMppI5KZvbxIuw==
X-Gm-Gg: AZFdTZc/NCh2wi7Jh5jvdFWt2pkSwIFIqixAzQjnZtWl1uYfzAJPbCsOrTDbCXkc1zl
	o2/3PcCPgViR9j7ex3louD07vGMR/CcfUdYwBSGhL2UW6+G9Q84GrythsGiqtZwOTRfOX/RXpU4
	A5Fex+K8oX2/Lson2mHS4anP7tPNn2SIFKBqi6JEt412Z4FCwH2KDRAR8xzO+VDXY7wqJGfUqmK
	KJNwoCHSyR/b663N/4T4rjX3hdqZWhkvytgTeImZd7hW3QAmPximCmmaypdEe6PynalJ5uy9xEi
	Z/Ij8FnBS7gK/GMJm0XAFsBA7z1fr1RXSPVR0DGuM2hmy4mDVwhMTcvQeYrd0YKmn6CkbrMTrfn
	/CC94oWJ3SzyC3bLlFzkATt+fT1AaDPUUGafaSjMHOehGnxoQpG7DbG2DfCFMJZ7jeNeLbjmp
X-Received: by 2002:a05:6102:32d1:b0:7a6:cd7e:72db with SMTP id ada2fe7eead31-7daec86b605mr796140137.26.1796370824251;
        Thu, 03 Dec 2026 23:53:44 -0800 (PST)
X-Received: by 2002:a05:6102:32d1:b0:7a6:cd7e:72db with SMTP id ada2fe7eead31-7daec86b605mr796122137.26.1796370823789;
        Thu, 03 Dec 2026 23:53:43 -0800 (PST)
Received: from lin-0772.qualcomm.com ([212.136.9.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d7csm3994328f8f.41.2026.12.03.23.53.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 23:53:42 -0800 (PST)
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
Subject: [PATCH v2 01/10] dt-bindings: interconnect: add the Qualcomm SM8250 Titan camera NoC
Date: Fri,  4 Dec 2026 09:53:30 +0200
Message-Id: <20261204075339.4077387-2-atanas.filipov@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDAzMSBTYWx0ZWRfX1HpfC8nTIWTi
 +8DDUs2367WQTpAviFQptoSf9K4sMLmusDeq+CmuQUNsyAkDoCBsWK0YveScPD2jilCnstM5SMB
 8lbC2WxccC9O/2oeZPp0aveRiLHgnBM=
X-Authority-Analysis: v=2.4 cv=bIaDs/+Z c=1 sm=1 tr=0 ts=6b127189 cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=dNlqnMcrdpbb+gQrTujlOQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=gEfo2CItAAAA:8
 a=EUspDBNiAAAA:8 a=M41CIS_5RSKsciRy9_IA:9 a=ODZdjJIeia2B_SHc_B0f:22
 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-ORIG-GUID: Vck6mSqdwbJk8elyi003EKYWMxngdan3
X-Proofpoint-GUID: Vck6mSqdwbJk8elyi003EKYWMxngdan3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDAzMSBTYWx0ZWRfX4SwPMQp1tOU2
 crxkteoX6seQh2TRLHipzY/IInJ6LuDT6QO3Qs9Cvy1VBRbhigmNGrjrHrz1uhh3s/PmQA+EshY
 KPaohp9QGrkMmAcAkjxF5Hl1rprPZboAVyf9nuC6I91dk8cevTraufIxK8ATMPlJQRaUVqVpZWD
 ESpVnbAHxZndOCJ6eM5NElW2S3lbFqsRNIDAs2XlGmD3AauKw69EKvcDMcEi8R/AL1tLLnNaf4b
 cnicTQUl/VsOFtjfJ6zZSHiAAIMNHsSnnhGlCIkLjndLSFAJYGrHY2Ff/EsemgxZpNOrYEwlGAR
 lID2KTfy+m7QCkd9zO0UozNOenMCVHSrjt39O64JIlHzWOl1iUzgUhX0ypE0ztBm/wEoSXt34j/
 vDCmg0iUQjh1JPPFopGUmSKi43p90RH7GnUH3+2Pr09E4v+0A+gWgMY0V4Dxd2xP0q5zqtyDbC/
 clVy8+zaoaw7gaWBMrA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 adultscore=0 priorityscore=1501 bulkscore=0
 impostorscore=0 malwarescore=0 clxscore=1015 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040031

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
index 000000000000..7b35a0640c7f
--- /dev/null
+++ b/Documentation/devicetree/bindings/interconnect/qcom,sm8250-cam-icc.yaml
@@ -0,0 +1,149 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/interconnect/qcom,sm8250-cam-icc.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm SM8250 Titan camera NoC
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
+      - description: CPAS AHB clock
+      - description: camera core AHB clock
+      - description: camera NoC AXI clock
+
+  clock-names:
+    items:
+      - const: iface
+      - const: gcc_axi_hf
+      - const: gcc_axi_sf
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
+    #include <dt-bindings/interconnect/qcom,icc.h>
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
+                 <&camcc CAM_CC_CPAS_AHB_CLK>,
+                 <&camcc CAM_CC_CORE_AHB_CLK>,
+                 <&camcc CAM_CC_CAMNOC_AXI_CLK>;
+        clock-names = "iface",
+                      "gcc_axi_hf",
+                      "gcc_axi_sf",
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
+        interconnects = <&gem_noc MASTER_AMPSS_M0 QCOM_ICC_TAG_ALWAYS
+                         &config_noc SLAVE_CAMERA_CFG QCOM_ICC_TAG_ALWAYS>,
+                        <&mmss_noc MASTER_CAMNOC_HF QCOM_ICC_TAG_ALWAYS
+                         &mc_virt SLAVE_EBI_CH0 QCOM_ICC_TAG_ALWAYS>,
+                        <&mmss_noc MASTER_CAMNOC_SF QCOM_ICC_TAG_ALWAYS
+                         &mc_virt SLAVE_EBI_CH0 QCOM_ICC_TAG_ALWAYS>;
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
index 000000000000..0461d32c8ab3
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
+#define MASTER_CAMNOC_IFE_LINEAR_WR	0
+#define MASTER_CAMNOC_IFE_RDI_WR	1
+#define MASTER_CAMNOC_IFE_RDI_RD	2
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

