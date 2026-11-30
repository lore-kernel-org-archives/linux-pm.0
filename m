Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796035807;
	b=ZLgcWjLE8fW1C/aI9//AMIRzRhmEeqPtCiyAY48CgQfXxx9Obn48maFcF+FI66xe6Xm/
	 3Go/CIP47tdJrRIG63K35Ui1MKRvMT24YAnDcaH+bnY51J/WKI6VTJ3xNYuh4ijM+naLU
	 JFmyCtX5yu6E75e0bMR+LTlVa61wGL5E+9H1AsTV85GRYN4tBG7dkUOumCHE4yTlQCf+u
	 6qJ8Rt8ZctzU5IMF2meqn7QTV8fvPwXZIoiJL9TEr5vEgcmR+UtEv5mgYd3/VQeqGuwyq
	 9+Lg+hPbfT0U2wLDzh0yzEmkeKv6nGy5ME68Xm7tRzAK00STGfkHwbKK57vj/9O1S/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796035807;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ABjMHfSguU0VcxHqLYF93z88HQFqRbGQfMHRLCfSqck=;
	b=W54b1N8x431BkXk1MYyDZiMoyJuJG4CkNM69ZlXxZeUMx6xnpW2ucGX7YrpLA+288Ld9
	 BNuNQH/YkPfIA1KcEPOxjDG0izjnqyIR7dznca61eU6tuiTtrSty4hBHQfrQUr4A4yY71
	 ecq5L+11GLPXHIQwPsfYGwcTVwc7Lenvm1lBYdDe5cpq31vz3cKUMfk7O6UK8QTvC85ec
	 fiLDMEsBo01wW8IwxjxSGapi0yEBmU82NIkMLKHuW9ZBv+pxzOfMLAw9kbadVCjwSrL1J
	 CiQqZ1MrsyY3alcpGW1Coq9cEkD8Pu7iH13RdpzfgbLXiuccEu9g941PgLjcE1hhfXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Yg+zbYtS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UE+zv6yQ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D01A9606A31C
	for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 10:50:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D01A9606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Yg+zbYtS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UE+zv6yQ
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9V956367245
	for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 10:50:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=ABjMHfSguU0
	VcxHqLYF93z88HQFqRbGQfMHRLCfSqck=; b=Yg+zbYtS5b/eLjxCgsJrDOWbSxK
	iQaGmA7ijjU+CXDinywpO7ndH8wKVXwNqipOh/G4eFYjE7mfA2BKQBe3aI3mUE+x
	JpS15m4rkiqjFtPc50BGNLfA99D0UMSPSfoiVerN/J1qSfK52Kcl2iQUE8x4cu49
	YEtSP7AgqAMaycPKBCxR+PFwWnTNVTd9qicjghaf4nsb5Ar45fPR2d2tWl5NYcFL
	7vt92mlLVAhgytYTKCZgAB7IL2ETIqBBgsT41SM1ta35s8sA5wjlSuqgSdjUR8xg
	c49Xo7/v+FtcvCUFVNyzpE8AU3y/y000MRYAwuo0wuCtNYxeyIzcRxcNnIw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j90c1sqam-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 10:50:05 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-949b0d322fcso76708885a.2
        for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 02:50:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796035805; x=1796640605; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ABjMHfSguU0VcxHqLYF93z88HQFqRbGQfMHRLCfSqck=;
        b=UE+zv6yQRF2MdJLM7RUquVRyVgTdHTwXNZvfEZ+x17YD1SpkDuyC6ATD7XOmGnpAxr
         Xz+3h5ckk6PsJurx9LVqH2ocRIlJnbXaUowRyfJ5g81DiCI+z7NBodKm+K+IIPun6zKe
         2wyvkkbSouFTQpY2w2DOexGsLV3u4HJ3EmXdOO/JzJZClQCt7QSGhlay3YGPlE6M00FB
         QtkQoCIoKjD3u7bfX+zpV+lg7IHMRHgjPwxzXCxQTSv0pSULgwJFVfILHIYVYRPBE/Sr
         DTWhhCkTFzB9fJFGPjUGlYG/SLx/t1Ic4Z8byGfwQMoa/5+RjGoDOPFqhnJMGgAj5Otf
         GPWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796035805; x=1796640605;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ABjMHfSguU0VcxHqLYF93z88HQFqRbGQfMHRLCfSqck=;
        b=Eq6kjSXSKoSPzrL4IArR6irpnDgznKP148tHASKzdG2QCCVPhyxDJh6xHwXH7O2+r4
         Y8c5r4fcudsA2O4L9I33TZ7OBVi2N5godKVyMQUTWMaTa91mvmoet6OaK+HIHTfyF4lH
         rrSl/NfxxOGuO9RZcfVJMLJ4Pd/M5MMgUd+d+RJlcel6VYLSI5lEEsAd/PLFKVZLjuVe
         0SIhey+8KW0u0XzTcqEZ+zMKQO4OfnlAN3Mqklf80cy1TWxmb3X92Z1T9kZfQnyAuy+z
         aUxoNYPhzVYtXyjnBAgN6UF2LItcqBU6MXRONV7GfnpTONlkHrH62UwZaM3zxqQ1nbAt
         ijuw==
X-Forwarded-Encrypted: i=1; AL+hErF8hM4ERiD2HjVoCkeIdraS5ng4NrsMi2afN5/1pDaoVWRF+gqYNwkbv2C2FuKH3VsG2L7+UWKybQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z8KQ6/GpphirsjjNqym6PVeAY1Zp2fNfh/ZqSd2irz4ejuvjs2e
	t1YqhrTYMbI2OQZR8QrEVZ+l7PoUyDLs043yb0Wpn9/nk/vA1YvvAdqacicpvSywIry2OCQjZ6N
	tJc25bPND2fmYnYOsYHCm8lMi8EO5oDfjo1BMPyU0F78qDU0scXJOpAWPt3bp9Q==
X-Gm-Gg: AZFdTZclkuYDboF5W7UpgnE020BuMuVaB+sJr1zMIaRz7XeaptpUJAv8DhzRwFs79Vy
	piJ+gWzxhIXQk2xCfINHmM4sGQpA8T8Q6dQOEBoF17/B8YZdspnr75toz4BMRazScv2Nlv2q0tg
	uPdh1JP1sENZ9taReJBC4HccbzC3HMUuYSo7Jyx8VpP7tJ/Zg8cjFNUpZl2eOGlO+6U69YNhIF1
	WRd8bNCk2qtAM3SxHnT+LkPmG7Z0hUsKaGU9hYRg9J0Z5oCc601twVyP3uIVtC+kt6t3EgUv3LP
	Fgtej1d125wR1KdBpP+oEYFhMXuk1ZcncJqNuMzbvlUYakc2qMMhkA9p8SXk1CvaA5nvmglZRbz
	BE8LWUqWagAHE7tq+dVMP8rlyMrfh6BMMwAEOEa0n4vCdr1NTd43ay02+UB+x2z/6gW+sCGRVCg
	==
X-Received: by 2002:a05:620a:1d0b:b0:93e:6c4f:bdf1 with SMTP id af79cd13be357-949ba96e85bmr5658008485a.17.1796035804865;
        Mon, 30 Nov 2026 02:50:04 -0800 (PST)
X-Received: by 2002:a05:620a:1d0b:b0:93e:6c4f:bdf1 with SMTP id af79cd13be357-949ba96e85bmr5658004985a.17.1796035804387;
        Mon, 30 Nov 2026 02:50:04 -0800 (PST)
Received: from lin-0772.qualcomm.com ([212.136.9.4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88442693sm845401435e9.1.2026.11.30.02.50.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 02:50:03 -0800 (PST)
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
Subject: [PATCH 03/10] dt-bindings: interconnect: add the Qualcomm SA8775P Titan camera NoC
Date: Mon, 30 Nov 2026 12:49:48 +0200
Message-Id: <20261130104955.1288089-4-atanas.filipov@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=R7+WitRX c=1 sm=1 tr=0 ts=6b0d54dd cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=dNlqnMcrdpbb+gQrTujlOQ==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=gEfo2CItAAAA:8
 a=EUspDBNiAAAA:8 a=wxX7yoH8r4fqE3wKPSIA:9 a=bTQJ7kPSJx9SKPbeHEYW:22
 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-ORIG-GUID: CgP900dkInHLCYDGjK2uXE6KLo2Z14wU
X-Proofpoint-GUID: CgP900dkInHLCYDGjK2uXE6KLo2Z14wU
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0MiBTYWx0ZWRfX4n8HIEao6RD/
 rAQQL3ApFs6ZsGjgJsWwgmKwhvWVkJgU7rL8ctuySKNq9o6sM4bWTF5WUsf8MPSfHQelcIefmzv
 HeOev3ypnHfHnX+lZ3KHOr9KjH7azZOISTOVNfF0kvzVV2H0HLXSWPs2bXWsG7it/Arlcqeqe0E
 v9+aFBCTqORMGA/MuSkj2cDnaZDLzLc3UolO65HUceKOiTbJLQ/YjPTBuHq00vgCfyh4+60PRov
 78VV86aCB3BAGmSX7gxL1qidDuMTdaEXEjjM3AS6AcZo9XIZtD4jRBF7XbQJJoDcOpQF6RkiK27
 falepnWVr9pI3T2D4+wnjY1RgbxDZqT2MKeCHQeTAOQxVpWlCr84tJpHU6D8xFQbp4ECSXGuRLB
 GjpuK65jsk+kR38FD85Mr1hE6t/u0BGotMVVxFV52YUTgK2rLiHx3OS+bQ2+YGEx/njPkZZw1br
 3lnbTyUL+tnn8El07qg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0MiBTYWx0ZWRfX1T0+MnH4fn87
 WflyYpjmrdeUqdqwROSp1b+APpvQrhsKc7zJTE+vVXBcjEEbqKV9r/1qKrS3/XwsHR8pYxO0pbY
 ztB7515kFZyMkmxhHOGO8Ky1GZ8DkE8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 lowpriorityscore=0 malwarescore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 impostorscore=0 suspectscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300042

Add the Titan camera NoC of SA8775P. Compared to SM8250, the camera NoC
rate is set on the fast AHB clock and needs both the MMCX and MXC
rails.

Signed-off-by: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
---
 .../interconnect/qcom,sa8775p-cam-icc.yaml    | 163 ++++++++++++++++++
 .../interconnect/qcom,sa8775p-cam-icc.h       |  17 ++
 2 files changed, 180 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/interconnect/qcom,sa8775p-cam-icc.yaml
 create mode 100644 include/dt-bindings/interconnect/qcom,sa8775p-cam-icc.h

diff --git a/Documentation/devicetree/bindings/interconnect/qcom,sa8775p-cam-icc.yaml b/Documentation/devicetree/bindings/interconnect/qcom,sa8775p-cam-icc.yaml
new file mode 100644
index 000000000000..6e771d8d0e7b
--- /dev/null
+++ b/Documentation/devicetree/bindings/interconnect/qcom,sa8775p-cam-icc.yaml
@@ -0,0 +1,163 @@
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
+      - description: camera slow AHB clock source
+      - description: CPAS AHB clock
+      - description: camera core AHB clock
+      - description: camera fast AHB clock source
+      - description: CPAS fast AHB clock
+      - description: camera NoC AXI clock
+      - description: camera NoC AXI clock source
+
+  clock-names:
+    items:
+      - const: iface
+      - const: gcc_axi_hf
+      - const: gcc_axi_sf
+      - const: slow_ahb_src
+      - const: cpas_ahb
+      - const: core_ahb
+      - const: fast_ahb_src
+      - const: cpas_fast_ahb
+      - const: camnoc_axi
+      - const: camnoc_axi_src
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
+                 <&camcc CAM_CC_SLOW_AHB_CLK_SRC>,
+                 <&camcc CAM_CC_CPAS_AHB_CLK>,
+                 <&camcc CAM_CC_CORE_AHB_CLK>,
+                 <&camcc CAM_CC_FAST_AHB_CLK_SRC>,
+                 <&camcc CAM_CC_CPAS_FAST_AHB_CLK>,
+                 <&camcc CAM_CC_CAMNOC_AXI_CLK>,
+                 <&camcc CAM_CC_CAMNOC_AXI_CLK_SRC>;
+        clock-names = "iface",
+                      "gcc_axi_hf",
+                      "gcc_axi_sf",
+                      "slow_ahb_src",
+                      "cpas_ahb",
+                      "core_ahb",
+                      "fast_ahb_src",
+                      "cpas_fast_ahb",
+                      "camnoc_axi",
+                      "camnoc_axi_src";
+
+        power-domains = <&camcc CAM_CC_TITAN_TOP_GDSC>,
+                        <&rpmhpd SA8775P_MMCX>,
+                        <&rpmhpd SA8775P_MXC>;
+        power-domain-names = "top", "mmcx", "mxc";
+
+        operating-points-v2 = <&camnoc_opp_table>;
+
+        interconnects = <&gem_noc MASTER_APPSS_PROC 0 &config_noc SLAVE_CAMERA_CFG 0>,
+                        <&mmss_noc MASTER_CAMNOC_HF 0 &mc_virt SLAVE_EBI1 0>;
+        interconnect-names = "cfg", "hf";
+
+        #interconnect-cells = <2>;
+
+        camnoc_opp_table: opp-table {
+            compatible = "operating-points-v2";
+
+            opp-300000000 {
+                opp-hz = /bits/ 64 <300000000>;
+                required-opps = <&rpmhpd_opp_svs_l1>,
+                                <&rpmhpd_opp_svs_l1>;
+            };
+
+            opp-400000000 {
+                opp-hz = /bits/ 64 <400000000>;
+                required-opps = <&rpmhpd_opp_nom>,
+                                <&rpmhpd_opp_nom>;
+            };
+        };
+    };
diff --git a/include/dt-bindings/interconnect/qcom,sa8775p-cam-icc.h b/include/dt-bindings/interconnect/qcom,sa8775p-cam-icc.h
new file mode 100644
index 000000000000..06c5769c9541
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
+#define SLAVE_CAMNOC_AHB		6
+
+#endif
-- 
2.25.1

