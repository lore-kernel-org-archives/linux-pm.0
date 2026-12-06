Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796558214;
	b=n1csvgxq9Slb6xbMZBN2tiGhVP/uxOF8IQK6yU9poFU1hdnXekmIcMMkLAasWNjyDECV
	 0/BB0A0TW2bgSQi5xn3C990sTfAmpNjHPdAMUxYCWykm4XK5mKqqLO8Gd3AUGWQypdmcq
	 3sBSz0tL3OuJTEJEoApN92bMxgjY7ExudMuUHq/ZsnkoUFG3saC6rg8C184BEswwrMHnR
	 gZUgKSGDFQAzs7doUHx4sOFmIOhoLx3QjkKQIk7n5cjHyAdvb6MYvEDCHaXWAamaX78xf
	 b52INMNIwqL/v/Jpv2n55xMtT58Y/Gk6NteGOPc7WQME76j0dNE81UV/SNIbJQoJOmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796558214;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=N52RZzqa6vHjnyhf8y/NdyYp+6pCdyM2CCQ2OP8ikEE=;
	b=gmSg/pNHqxAJuYcybeaSJwAqvR/FfPcAoivyoj8BOSRtLZciqz37It9vEMhtpdMhZdJ6
	 bxCdGkr+uN3kibcyYQ7Vsf7NKK43pt4nV9pwT/hmwfH2ED+yj/B8et6JEKoHjphI4HkxQ
	 xBh2mdg1X4M5HX/PaqbUgdowv+wyQeKDT0GshKBXRZqx1lDUK84IHYc4dMPHVOZJ2o/gU
	 KojOuJat5pv0YIb858Jb0DG5yl/fbPag8ulQ1hNjaU2hLxlbHMnDg44NqmxY3Al67JtBQ
	 iHWtSHvloyK/qIaOJKjz855oLM5OFxhJHh+k+diq0gCBKpwUgOgblM8nW7LXJfKCnzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Qqn8cPA2;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ll4sDhJ8;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 670FD606A332
	for <linux-pm@vger.kernel.org>; Sun,  6 Dec 2026 11:56:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 670FD606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Qqn8cPA2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ll4sDhJ8
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B6AL04L2657846
	for <linux-pm@vger.kernel.org>; Sun, 6 Dec 2026 11:56:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	N52RZzqa6vHjnyhf8y/NdyYp+6pCdyM2CCQ2OP8ikEE=; b=Qqn8cPA2msdza+y8
	QLbrC19HpWapwo3XLXgoxmYfl2M0Hz7Sa12TpTsHGu2SFR6nmP9AC7geQBbJa6pM
	xKUdaMdXildHtb9McgOqAZ9V7Sm0TTLn0dwRd8xGC1v6HyeB+4vYjFStFEcOSGLJ
	ktmxQAxarRp+n2D2MKnnJ/udmBK5vMMQRqrFBBoemxh96D2xgn9dlAz1dpblESF0
	Ju6cl73O3S/Q5w3kMiDxjbnX5fv1in793hHzwO729EwO4v/ED5ZMEFG0gnatnMuj
	NvDPRRnQkvdvScHj+ifm9rqPFxuY3HZiazMVwRmJGxFsbACvGjeZx/M4D98i7g5F
	013BBQ==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbshkdq9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Sun, 06 Dec 2026 11:56:48 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38355b03cb8so1345044eec.0
        for <linux-pm@vger.kernel.org>; Sun, 06 Dec 2026 03:56:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796558207; x=1797163007; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N52RZzqa6vHjnyhf8y/NdyYp+6pCdyM2CCQ2OP8ikEE=;
        b=Ll4sDhJ80i0+hF6o0T4NcSUCrA6LfvPOpFcdlgyAio6poJF7C0PvSLnb/dLp11wqS/
         h9+DX3nMCnEChfHdJaAKI3BzCWQSFYU3UPQ/m9fVvHK7nr1L/PBOh5So4wR7AEKTy0kR
         zKGiNVWgt+B1QO0nbETGdT+gv3jRwztXuzb29Hg+D4935wH++nGt0lCDW4JSmABhol2e
         UKq4JTpMZjlD7O1fDo7phn0kPAAR/UvzNPgTiGVsJxX3gM6QX7r9Qe5JlnpSS8CgCwjC
         dwo2KcS8yrGUI3XrXvIWT7O5Gj/BNoglJd7qgqipX4PmFE4tpgtFsQmp3n1FngKPTIyP
         Iivw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796558207; x=1797163007;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=N52RZzqa6vHjnyhf8y/NdyYp+6pCdyM2CCQ2OP8ikEE=;
        b=mSYwLgpel9rQiKn98E6AlivM2sD9vURo1bVAjyLc0MxbZ3fvq9813+7VweJD/JU+4K
         k8909OfdK29wrsgXu3FmRRwC2G3GPslFPVzPGv4WOq2ZaVLyWr9Fj6EWYhxhMYhTKhqk
         K4oWQy/bQ0uIflfX4I10+L9OjWOmtfHKLRh75wfHZE2dqcFv1A28IS2yZvfUYA36SUMw
         Ngl5TH6TscbwThru2rJ9k9YBjUSGtY4sr4A70QrZAT3zAmUtp4TW0AjFrD5euMYKjQg6
         XPCl51s2YQsM3YDuJv+YcpoZpC+QSLkY9LujUOWs5YDJixrWHa5akblF4xrIzUGJuMDI
         7EzQ==
X-Forwarded-Encrypted: i=1; AL+hErGyzM89qawSdiqe3Yd1/DdqTZFjy5jXO1tbkkfb5Xia4FmlXXibQuGxIGdycJ42RIK1m8RMdevtAQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEKEAbaRO3EJC/nd47RTpQKMpK4bE6EQyyNgQPhwOSH8CL2C75D
	mZneAswivTczIXLPHWLvQ7bOJdHnFkr2vviS6RS8499//6q7AaQfDiUC6mUV6Qu/E008SvWDKcG
	4iqVxWv+iecJ/LDbP5KgR6AHShJydPeaCMnvRFVM6HLcziV4EzuY4b5NBAZmDng==
X-Gm-Gg: AZFdTZeECA78hwP5Y5ZIh9BFru4dQlJuHRupIdcypseMakfE+NoIhUFTqHIlODrbsjp
	EKRRsxxOAyjBkY5kebsERlulQl5mVQslj7j7uRmjVXS/amQwJ/5smanpmK1MHrtzGe6L0X75FZ8
	HuqEmOs524RgvXjsSlcIvpVKQShP1KPXnywUkiGcEu2R1EnnD14qbIvmoweN3b1wpd3fL1tX3AK
	DcXEtmVWtYnXHzhKmrNYVEDZwZBN4W2hlUspgfUhhPa/Nn0Gpd+1q+t2tz+gVeuBZJMUkYGHITG
	OPS3bMiHLK3oFS3smKlxN7k00VXri2p10gM4W7wR2SIPBmqOv+OtVMS3TP6Tww8KS60dYrl8fME
	CTFgwlvkx7V6tfA7mmRLGhvzwzisqdswBA9EVfGf1kckrSPSf6ZQsKuYfX/BfnVItkKAKLkRpW0
	naTm7fyJGb
X-Received: by 2002:a05:7300:14c2:b0:386:b12f:c693 with SMTP id 5a478bee46e88-3875221805dmr8738383eec.39.1796558207339;
        Sun, 06 Dec 2026 03:56:47 -0800 (PST)
X-Received: by 2002:a05:7300:14c2:b0:386:b12f:c693 with SMTP id 5a478bee46e88-3875221805dmr8738359eec.39.1796558206748;
        Sun, 06 Dec 2026 03:56:46 -0800 (PST)
Received: from hu-manafm-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875224312fsm30568621eec.26.2026.12.06.03.56.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 03:56:46 -0800 (PST)
From: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
Date: Sun, 06 Dec 2026 17:26:29 +0530
Subject: [PATCH v4 1/3] dt-bindings: soc: qcom: Describe Qualcomm SPEL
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
Message-Id: <20261206-qcom_spel_driver_upstream-v4-1-168697736e95@oss.qualcomm.com>
References: <20261206-qcom_spel_driver_upstream-v4-0-168697736e95@oss.qualcomm.com>
In-Reply-To: <20261206-qcom_spel_driver_upstream-v4-0-168697736e95@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796558197; l=3987;
 i=manaf.pallikunhi@oss.qualcomm.com; s=20260206; h=from:subject:message-id;
 bh=HVI9EbzEsBB6ESWH6uGZXUndO/V7OEJfigFoHvUg/lM=;
 b=WpZvgjgi6C2dMpTAo/U53VOr5EXmoclj/oqmAjTEs78rIhNDgfp4Qy4w6rUBC0JN+p8NsM9b9
 FYKVdiNRuRSDRROpKqTaByvj6zwf6S5rkmPq/jUWXLhLwV1bOI9HT8d
X-Developer-Key: i=manaf.pallikunhi@oss.qualcomm.com; a=ed25519;
 pk=oZ3x9jh+FDyPwxHmCbyzEMQHMzKqrH6hUbbL7dEBe2g=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA2MDAzOCBTYWx0ZWRfX0ezpQXfpnAUC
 am2u+vMlE/0O2BW419YriJCLQFOdhWGUwE5w0SsQxTQNnpHcs0W1/k3NxR0KB3dyijrDfoQmLHd
 5mUMr6kDao64bOj16bkGkvN5fAJd2oA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA2MDAzOCBTYWx0ZWRfX0+lybE9WXbjQ
 gGfzNkvsz1PY+oFcBRF9FeH5xiunRxODO1p6JWZnmSwX2BUcSAthCFYqmlJ/qoE1xzDWk0rBwgI
 4kC6JIZoNwjtDwZAv+Yc/C4eNl4agTdrRBO4c9niXLCqEZXgt34vKLbv741BJEPV7gfYQOXYmPU
 Vu+hOczhPdGBBdVBRBbaYNDCDtM/zpVNzrL9M5A5DozMHhSdxpBkL5HtR9KMPKnb3i+JE7lPFwM
 1Rf3x/LDMYzyrEWlghIuEbjwdIA3ehbLztZ1Zt2/fWLbQI1aFeBwYhHKfmb/8hueDoT+Cf4e+ha
 z+bzvZGsgFt5ooAX53qRduq4dfdFBnQKS05vdGUX+knCUOSs6bdsT0T4aYg/cOhJgBdxCjBR7qq
 kWpBjFAIPITM69q8FQ6D39wzrFxLd4LxKnVErny+XAh2FtcCebuiJumRR8CI+fuijFKncTa8sFO
 rRLwkVhOmXssf/hN2HQ==
X-Authority-Analysis: v=2.4 cv=ONiyTiaB c=1 sm=1 tr=0 ts=6b154d80 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=gEfo2CItAAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=1jCPeVIQljjuBcNLk_MA:9
 a=QEXdDO2ut3YA:10 a=6Ab_bkdmUrQuMsNx7PHu:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-ORIG-GUID: MPgI-L30UsZ_FUtKW9YbQD_Fxc3a2Oo3
X-Proofpoint-GUID: MPgI-L30UsZ_FUtKW9YbQD_Fxc3a2Oo3
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 lowpriorityscore=0 phishscore=0
 impostorscore=0 adultscore=0 clxscore=1015 bulkscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612060038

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
CPU clusters, GPU, memory, and peripheral subsystems. Each domain can have
independent power limits and monitoring.

Add a DeviceTree binding to describe the SPEL block on Qualcomm's SoC.

Signed-off-by: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
---
 .../bindings/soc/qcom/qcom,glymur-spel.yaml        | 63 ++++++++++++++++++++++
 MAINTAINERS                                        |  6 +++
 2 files changed, 69 insertions(+)

diff --git a/Documentation/devicetree/bindings/soc/qcom/qcom,glymur-spel.yaml b/Documentation/devicetree/bindings/soc/qcom/qcom,glymur-spel.yaml
new file mode 100644
index 000000000000..ebc77b47b01e
--- /dev/null
+++ b/Documentation/devicetree/bindings/soc/qcom/qcom,glymur-spel.yaml
@@ -0,0 +1,63 @@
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
+  CPU clusters, GPU, memory, and peripheral subsystems. Each domain can have
+  independent power limits and monitoring.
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

