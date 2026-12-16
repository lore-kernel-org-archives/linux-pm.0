Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797427874;
	b=eAKA7t5bG2y9UYC4JZZkamVm+EdcWBWqnpfw+2xzRwL8NjUiMBEyKGjypDK2FfAEE+i0
	 UG9vGWib4lxiMcxSaap8/bf1liAm6mIOva2vf+WsPURGamno/thn9gLNPjU9guVEj1ocR
	 K3vJSGReAB17F2Bn5Z+DPIKQG60+6e5+LkMXF75EaiJ4wHMMyjJXiv7s4xQiUYPjlDirx
	 EQWuFaPdJeC8oi7UzPPd5GNF0qNmSinEMLmehVferXRV0cMvbJLzRs78I98l5+FjfKXL3
	 eYF47qZk8IQLQeLcz0yT6+edBsmjqoJW6x+4WKyvFaFl21mKMUzVz/Gzr5C9GAwKhCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797427874;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=tGYDBtILi3861XTSyJJlCIIM2gn8gm+4fQFhgIz8TMA=;
	b=MaTeX+FRb0zFlotsCwkMaMYVW5yk0gN4TXGG390EO7elZ9WOOx7k6qjrDisESPsmNuOv
	 Gq5rrMHcaw0J86TG8ojV2PyoozM9DNqmU6CCmDYE2iA244MXIAs4SJRPSbRQMxAwBPuDK
	 qQ6lsE0KQBZuXHmt5o4+krSHJZ9x8pI9MT/eKbXNl5W8qhj8xHDjT44wk5OPIKxUCiHPI
	 e5clX+ol0QWAeuCCz0HAwB8DYPvg4O1fE/LT7RR0gTgiEIwv3jXJRiAZQQQNu6qsyYoUH
	 RJUVMUwiBpk292+CpBVaA7IhXWYQsLWDIlFqBjcWnJqNMk7ZZ9EqiLL9q/nDInhNRPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=c5H8ZFtq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GI5VcvD+;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A72F9606A687
	for <linux-pm@vger.kernel.org>; Wed, 16 Dec 2026 13:31:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A72F9606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=c5H8ZFtq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GI5VcvD+
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbdP52331402
	for <linux-pm@vger.kernel.org>; Wed, 16 Dec 2026 13:31:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	tGYDBtILi3861XTSyJJlCIIM2gn8gm+4fQFhgIz8TMA=; b=c5H8ZFtqmzwyiTPi
	1jTBqT8wRK8TdMurEURsdBQ6P0HV3VImZnswZGOTywB4+4bcXNzP1n+J5Zpgj16k
	WH7tckl4oNVKyKnJ+vB686GNDkx/16A32M8m3mONaffjuo9a5mNqlNWQB2mjzap1
	PsZ/3qupQ15pHDZz6ko/xiMmkUVP9+4XJfMgw8j755ywQUvUGaWxH4h6kJ+CzjUE
	GG8hiIZp4jpp1qgKHx7zQxjLe6T3IXnUKorPalveA5X3Tv8UUTnAZnemcW0fHokM
	KQWYdU42o5JohB8jwcdPruaC5US1/qWrzIsctDMS7V1EUW9Kale2siMFVfC9fX6m
	G86Vdg==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbn53ytw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Wed, 16 Dec 2026 13:31:05 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e0e9e61bc9so1540114b3a.1
        for <linux-pm@vger.kernel.org>; Wed, 16 Dec 2026 05:31:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797427865; x=1798032665; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tGYDBtILi3861XTSyJJlCIIM2gn8gm+4fQFhgIz8TMA=;
        b=GI5VcvD+6VyJfq6Lbph2sGxrNHNHE7NOCu23YLSF3zGBVVfYbDIBYdUGnHW0atx7dZ
         oPPLVBt9LcbIkfkyLwoD9LrTl/JNUykWi68J0IHmQMG2/P8JkEuB832TcJylGczSJGMO
         i1ArLkFAiOtFMcwT8E1h4bzS1MGmajr8bmAeSgD2OhvhYF0kMpkuKTr7tO/DztXeGpqn
         FHnG1P9u4Eg/rd8JAwTerP6ivQIL5n3Sww77TEd8/JY37OxT9B830F4VJtmjZ8pJ6JX3
         lbX1zOCaJVG3bAGftwT0LPefdsnE33gO5H/TfDYQYvDY7RtB+yRuJUp4lKr7eQxJKgsI
         kIdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797427865; x=1798032665;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tGYDBtILi3861XTSyJJlCIIM2gn8gm+4fQFhgIz8TMA=;
        b=TVV5qxE9eGBFZuaHK4yIFgNgwReIcEtcMgI49nL6ES0k8yS+oJy6J9PMLGA/MUbaCn
         zxSV5sHgMyBPltuhCc35H/9qCOyhtcFIJH+OpcJMBep5Lu+dO3us/AzdGQ9Tk1o9gIM1
         sbo04HW8cqLLX5+NLHC1PHtUphuF8hbS9zQJLhiEDGPXyRo34aCv5C6RGCipKgfd1My0
         F51MztQERmXcJdd4xnPU3U7+BOfmtDrBC6TAYHS6HeogKq1NvTMeN6EPy9Q40OH1cB4g
         36q2XCELU6eZ7IRuduD9UHpYkXVvrz8BwHORiODYSB/MKtmwI1sbQURsOJ0vZZRk6Yle
         Q8OQ==
X-Forwarded-Encrypted: i=1; AL+hErGV48zHdSJlvi6vFOeYbR4A/+iIUbueqdmjVlzfnOt3CCzy1+a3dVhrPtfzH1fO0cfEr8PGCbO2Ng==@vger.kernel.org
X-Gm-Message-State: AB4q+uEn8X9cX85TZMfWS4ivR3EuFo5OWmN4ZaRZHg0dbTh0F08EBbM9
	/fFUP073AyZtJBEPEj44Vg5xJdCMyd7TC7PVo+XPrRxkpzE3VLKJ2t6rX9vfZpyk9XYh8r9rsjS
	4KKp80T3y1ono3zCavEU9Qh6WJEVU6ZlAXDh0sEp2LCPGHgWiCsfVrmfuuD4C7A==
X-Gm-Gg: AZFdTZfiT5maRehISH+hAABzclgYSkHn/30HobLr7LW2w3f8/XvjUadvtMgFzHC80g0
	505BPSNFFAXqp/3UD/VCbhDry8YjRbqDe1GXV7MLo93Gvd11Gd8/CxisqNC4610zeN4/WY3bmYR
	WWE9rJTKgqPX7EmRxLYIZ6Il0Z0rmQTGGODhEUI0E6ifDl9osvaGMhJzzCWO5WUFiJsdqED2Ofb
	HokN+liNQWa0vRLf69Zox5+ULISVU1oF5plxkhkCJrUElVwUpoPf0BkKFFHQrztWhptG6PAwBWW
	UAy/16uVtbjpIHt/N4pnBrMFlMkvOb1kBcxaPDT5DctwRaR7b+hmD5T4bqTlSJK+dtVCdji0e+R
	kaSgPLdBjp2Oi3dRIZ8F05C3x5mY26KrHqdjPNTMVpdHAApoK/cX24uKcGpQD91dwUNQBLERyHP
	DTL9IaRQ7a0yK7Hm1D6ys=
X-Received: by 2002:a17:90b:17c7:b0:3b8:b72f:440 with SMTP id 98e67ed59e1d1-3b94c8e7b71mr2134071a91.13.1797427864530;
        Wed, 16 Dec 2026 05:31:04 -0800 (PST)
X-Received: by 2002:a17:90b:17c7:b0:3b8:b72f:440 with SMTP id 98e67ed59e1d1-3b94c8e7b71mr2133979a91.13.1797427863300;
        Wed, 16 Dec 2026 05:31:03 -0800 (PST)
Received: from hu-manafm-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7970567fsm5126638b3a.12.2026.12.16.05.30.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 05:31:02 -0800 (PST)
From: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 19:00:44 +0530
Subject: [PATCH v7 1/3] dt-bindings: soc: qcom: Describe Qualcomm SPEL
 hardware
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-qcom_spel_driver_upstream-v7-1-f278b31eb4ef@oss.qualcomm.com>
References: <20261216-qcom_spel_driver_upstream-v7-0-f278b31eb4ef@oss.qualcomm.com>
In-Reply-To: <20261216-qcom_spel_driver_upstream-v7-0-f278b31eb4ef@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>,
        Troels Vognbjerg <hekatombe@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797427853; l=4178;
 i=manaf.pallikunhi@oss.qualcomm.com; s=20260206; h=from:subject:message-id;
 bh=IoK+Jlp/yu3orHwGvnv6QwUwQyH+KSned7SIyIrGdzQ=;
 b=w1yRPI+Y2cbV+3wh2kt9BHwgCJ/mNBwhIMihTRmRjCjD9qY4Eepm5WHeAyiBDxnygOPIET1HZ
 11cj/XnBhgIBeZkAydK6IwpWaGAeJ1PXM5N1SyraUK7h0oLJ4LBasKF
X-Developer-Key: i=manaf.pallikunhi@oss.qualcomm.com; a=ed25519;
 pk=oZ3x9jh+FDyPwxHmCbyzEMQHMzKqrH6hUbbL7dEBe2g=
X-Proofpoint-GUID: uca6yJyeHrDWDkln3zdfXB36ChT3VOYs
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1MyBTYWx0ZWRfXysv3NApE1QRN
 DrjYZJUpGSRbUmNpWFq293wEe6sF7LSJgfqz/SfW8FzD0NDvnufewEUNsP/JO2wht11pdoW/loS
 wNqLeO/NPGQYriM1dsE/MoszoAH+u0I=
X-Authority-Analysis: v=2.4 cv=YJsKWhGx c=1 sm=1 tr=0 ts=6b229299 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=gEfo2CItAAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=fCl0h3FBMmny1odEQuoA:9
 a=QEXdDO2ut3YA:10 a=IoOABgeZipijB_acs4fv:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1MyBTYWx0ZWRfX4mUrpyRQ41nL
 o9SqLWFMNzNwxzp3d5M2wbbAY6MciCCZQkX6qcV0qd3XkUgY6Lgca4Cwpel8jFGdzAipT+VVay7
 2KJnwwN9yy5iN/j8eNBJ440PXgvcuwBQRIGmBiJqkO+rF5u2QCRXGsasaIQ4aVoMmNP61HMmqyc
 ZpoMNDVld7eiWa9ETrgl+ONK5/XR8OdcQla0iOyu941lmaBofz5kKVLxjIKpZ8yYckK7+Oot+H9
 bVOcZ51GR/pfIr/Xgykyp2jgFgzHFdvAv8OGjH5yug9vSBfzHVV/QKCDUxdb8MWQCCZ69rkLV97
 0XVAUCj2e0CyVwrAwd4nrdK5KQniwI0Yp+2qb7j0Oeleswf4EkU6IBxa1SLcrTEZpuMZbpInqeg
 3l2X5oOoQ+FfiVq4Dk2dW5OVROL78OjpkOoLWpLEAxYXXj03THTkpFe0PVD9i7jux+KsSFh9bYE
 GiqLtpnYBlpv+fxjwIQ==
X-Proofpoint-ORIG-GUID: uca6yJyeHrDWDkln3zdfXB36ChT3VOYs
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 suspectscore=0 malwarescore=0
 phishscore=0 bulkscore=0 clxscore=1015 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160053

The Qualcomm SPEL (SoC Power and Electrical Limits) is a hardware block
that provides power monitoring and limiting capabilities for various
power domains in Qualcomm SoCs.

SPEL enforces power consumption limits to prevent thermal overload,
maintain system stability, and comply with platform power budgets.
It provides:
- Hardware-enforced power capping with configurable power limits
- Time window controls for power averaging
- Energy counter monitoring for each power domain
- Automatic throttling when power limits are exceeded

The hardware supports multiple power domains including system (SYS), SoC,
CPU clusters, GPU, memory, and peripheral subsystems, each with independent
energy monitoring. Configurable power limits are currently supported on the
SYS and SoC domains.

Add a DeviceTree binding to describe the SPEL block on Qualcomm's SoC.

Signed-off-by: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 .../bindings/soc/qcom/qcom,glymur-spel.yaml        | 64 ++++++++++++++++++++++
 MAINTAINERS                                        |  6 ++
 2 files changed, 70 insertions(+)

diff --git a/Documentation/devicetree/bindings/soc/qcom/qcom,glymur-spel.yaml b/Documentation/devicetree/bindings/soc/qcom/qcom,glymur-spel.yaml
new file mode 100644
index 000000000000..0a2233908cff
--- /dev/null
+++ b/Documentation/devicetree/bindings/soc/qcom/qcom,glymur-spel.yaml
@@ -0,0 +1,64 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/soc/qcom/qcom,glymur-spel.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm Glymur SoC Power and Electrical Limits (SPEL)
+
+maintainers:
+  - Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
+
+description: |
+  The Qualcomm SPEL (SoC Power and Electrical Limits) is a hardware block that
+  provides power monitoring and limiting capabilities for various power domains
+  in Qualcomm SoCs.
+
+  SPEL enforces power consumption limits to prevent thermal overload, maintain
+  system stability, and comply with platform power budgets. It provides
+    - Hardware-enforced power capping with configurable power limits
+    - Time window controls for power averaging
+    - Energy counter monitoring for each power domain
+    - Automatic throttling when power limits are exceeded
+
+  The hardware supports multiple power domains including system (SYS), SoC,
+  CPU clusters, GPU, memory, and peripheral subsystems, each with independent
+  energy monitoring. Configurable power limits are currently supported on the
+  SYS and SoC domains.
+
+properties:
+  compatible:
+    const: qcom,glymur-spel
+
+  reg:
+    maxItems: 3
+
+  reg-names:
+    items:
+      - const: config
+      - const: constraints
+      - const: nodes
+
+required:
+  - compatible
+  - reg
+  - reg-names
+
+additionalProperties: false
+
+examples:
+  - |
+    soc {
+        #address-cells = <2>;
+        #size-cells = <2>;
+
+        power-limits@ef3b000 {
+            compatible = "qcom,glymur-spel";
+            reg = <0x0 0x0ef3b000 0x0 0x1000>,
+                  <0x0 0x0ef3d000 0x0 0x1000>,
+                  <0x0 0x0ef3e000 0x0 0x1000>;
+            reg-names = "config",
+                        "constraints",
+                        "nodes";
+        };
+    };
diff --git a/MAINTAINERS b/MAINTAINERS
index bb36b126e531..d256df53948d 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -23534,6 +23534,12 @@ F:	Documentation/networking/device_drivers/cellular/qualcomm/rmnet.rst
 F:	drivers/net/ethernet/qualcomm/rmnet/
 F:	include/linux/if_rmnet.h
 
+QUALCOMM SPEL POWERCAP DRIVER
+M:	Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
+L:	linux-arm-msm@vger.kernel.org
+S:	Maintained
+F:	Documentation/devicetree/bindings/soc/qcom/qcom,glymur-spel.yaml
+
 QUALCOMM SPMI CONTROLLER (PMIC ARBITER) DRIVER
 M:	Abel Vesa <abelvesa@kernel.org>
 M:	David Collins <david.collins@oss.qualcomm.com>

-- 
2.43.0

