Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797234383;
	b=vjsZuU0F83S4O5vLEDXwGM1DswTdIqrpH4z5xXcH7Tb0tiQNAWGmBxZUEoL2c+Jppfph
	 NNjOnNb2WYSjNjA7GljX2MmIN+C3poB+tRzn3ri/ftQ0GcVxbR06vwHi2qma3YtbK2jhg
	 s5+szB/ZQSVOYe1mXnvX2Nv76Ww8d+plCWyVdIKOdi43H7xtddCorjsH1qit4G96SqpBm
	 OOltFaXGsPEh0yRZBW8BrEUtlGH79FJnV1T5rJXwzDOqlxf8YUaRgQL8A1xINhS5r/JPG
	 g8lohMVM1gcxhgJLyKC0BTqen9k+wk9TxuEZkAy2PPi1LpueL6bIAVlJrS6fH2ohyvA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797234383;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=EQEYUl96QmMBAr3NUPQyfh2vJqsx5uY84ivRv3mlbCg=;
	b=e8eYPRGiCxrA1FTAyGaq+8I9PZ5v6B0wpKVs51YHGUfUdrr/rfNSnOO/T8rI055SdGmm
	 lHbNf5xoQPtcxUTrUrdX7Inb8VVTus5UM1O9Xct1WwlUOj1iDXyImgreVN6S04asziCPj
	 5YJfjm/zrYCZwLgWG45lQHil8sO/2uIoCzY3Y//Lrr/Xx0mDSzOIMEPWQg2h77CxX4wUc
	 mZ67MxcKJwc4TNK6mu/WGBNoN8qgahrCYI48c1Dnn6vmTaHVSxeybCrHOdUy0/Wu41uSd
	 St06bVISLDmtnGYIUA2Ov1mcLcje4CRQjDg13TknCcslBBuDUEaJAMpOeej4whxOFNg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=inferno0230.in;
	spf=pass smtp.mailfrom=inferno0230.in;
	dkim=pass header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=QOYVimxL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.53
Received: from sender-of-o53.zoho.in (sender-of-o53.zoho.in [103.117.158.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9018E606A327;
	Mon, 14 Dec 2026 07:46:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9018E606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=QOYVimxL
ARC-Seal: i=1; a=rsa-sha256; t=1797234372; cv=none; 
	d=zohomail.in; s=zohoarc; 
	b=WSP1fcOBd97HdRbw6BaWuNRcrR9T/06isdEbv/VdjrzvCAEtVvPhjA4pKEzAyNmh6tZr9IyNg7YNfLtreq6owwycrDMNgyix64QtO5REQGi4bRcly5bxmRsOYzw66RsxAk4pHAB1Ka4BmzE/con4g/hhjRyBQyxjB0iJZ6wY/rc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.in; s=zohoarc; 
	t=1797234372; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=EQEYUl96QmMBAr3NUPQyfh2vJqsx5uY84ivRv3mlbCg=; 
	b=DZ98e2ERt5qeQMOxNPDYRVGRLtj183WeMvuOblIw3TMfjpiO2L7syq4MM0J+V1Eu2KGAxukgmeVfryKko5CnPi/a9AcFPLSoUdioQht6W4pgASSxxd4esTUNDZERrZvuPTCZNtWGCDOX03XlUDmaU/97QgagZoTfJPnfe1Zyhqs=
ARC-Authentication-Results: i=1; mx.zohomail.in;
	dkim=pass  header.i=inferno0230.in;
	spf=pass  smtp.mailfrom=mail@inferno0230.in;
	dmarc=pass header.from=<mail@inferno0230.in>
DKIM-Signature: a=rsa-sha256; b=QOYVimxLua9oqC1CnLaE64p7H5aMuihFYM3+V/wRSIKDL0xkWzpKfIxFvaD/lKUunNHzujD8+30/C1eRGUmKhMZ6EfYxEq0UDazaF/DZlYKwT0aTyD3GdeZEOVB3zHbuoGBoZN0pN06MaYYE5qjXax15/8S/6heCnoVXzruxiIg=; c=relaxed/relaxed; s=zmail; d=inferno0230.in; v=1; bh=EQEYUl96QmMBAr3NUPQyfh2vJqsx5uY84ivRv3mlbCg=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.in with SMTPS id 1797234372173276.7262633421078;
	Mon, 14 Dec 2026 13:16:12 +0530 (IST)
From: Aditya Choudhury <mail@inferno0230.in>
Date: Mon, 14 Dec 2026 07:46:02 +0000
Subject: [PATCH 1/2] dt-bindings: interconnect: document the RPMh
 Network-On-Chip Interconnect in Qualcomm Camano SoC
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
Message-Id: <20261214-camano-icc-v1-1-c033a3a011a0@inferno0230.in>
References: <20261214-camano-icc-v1-0-c033a3a011a0@inferno0230.in>
In-Reply-To: <20261214-camano-icc-v1-0-c033a3a011a0@inferno0230.in>
To: Georgi Djakov <djakov@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Aditya Choudhury <mail@inferno0230.in>
X-Mailer: b4 0.15.2
X-ZohoMailClient: External

Document the RPMh Network-On-Chip Interconnect of the Camano (e.g.
SM7550) SoC.

Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
---
 .../bindings/interconnect/qcom,camano-rpmh.yaml    | 136 ++++++++++++++++++++
 .../dt-bindings/interconnect/qcom,camano-rpmh.h    | 143 +++++++++++++++++++++
 2 files changed, 279 insertions(+)

diff --git a/Documentation/devicetree/bindings/interconnect/qcom,camano-rpmh.yaml b/Documentation/devicetree/bindings/interconnect/qcom,camano-rpmh.yaml
new file mode 100644
index 000000000000..d5f3682b3d09
--- /dev/null
+++ b/Documentation/devicetree/bindings/interconnect/qcom,camano-rpmh.yaml
@@ -0,0 +1,136 @@
+# SPDX-License-Identifier: (GPL-2.0 OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/interconnect/qcom,camano-rpmh.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm RPMh Network-On-Chip Interconnect on Camano SoC
+
+maintainers:
+  - Aditya Choudhury <mail@inferno0230.in>
+
+description: |
+  RPMh interconnect providers support system bandwidth requirements through
+  RPMh hardware accelerators known as Bus Clock Manager (BCM). The provider is
+  able to communicate with the BCM through the Resource State Coordinator (RSC)
+  associated with each execution environment. Provider nodes must point to at
+  least one RPMh device child node pertaining to their RSC and each provider
+  can map to multiple RPMh resources.
+
+  See also: include/dt-bindings/interconnect/qcom,camano-rpmh.h
+
+properties:
+  compatible:
+    enum:
+      - qcom,camano-aggre1-noc
+      - qcom,camano-aggre2-noc
+      - qcom,camano-clk-virt
+      - qcom,camano-cnoc-cfg
+      - qcom,camano-cnoc-main
+      - qcom,camano-gem-noc
+      - qcom,camano-lpass-ag-noc
+      - qcom,camano-mc-virt
+      - qcom,camano-mmss-noc
+      - qcom,camano-nsp-noc
+      - qcom,camano-pcie-anoc
+      - qcom,camano-system-noc
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    minItems: 1
+    maxItems: 2
+
+required:
+  - compatible
+
+allOf:
+  - $ref: qcom,rpmh-common.yaml#
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - qcom,camano-clk-virt
+              - qcom,camano-mc-virt
+    then:
+      properties:
+        reg: false
+    else:
+      required:
+        - reg
+
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - qcom,camano-pcie-anoc
+    then:
+      properties:
+        clocks:
+          items:
+            - description: aggre-NOC PCIe AXI clock
+            - description: cfg-NOC PCIe a-NOC AHB clock
+
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - qcom,camano-aggre1-noc
+    then:
+      properties:
+        clocks:
+          items:
+            - description: aggre USB3 PRIM AXI clock
+            - description: aggre UFS PHY AXI clock
+
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - qcom,camano-aggre2-noc
+    then:
+      properties:
+        clocks:
+          items:
+            - description: RPMH CC IPA clock
+
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - qcom,camano-aggre1-noc
+              - qcom,camano-aggre2-noc
+              - qcom,camano-pcie-anoc
+    then:
+      required:
+        - clocks
+    else:
+      properties:
+        clocks: false
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/qcom,camano-gcc.h>
+
+    interconnect-0 {
+        compatible = "qcom,camano-clk-virt";
+        #interconnect-cells = <2>;
+        qcom,bcm-voters = <&apps_bcm_voter>;
+    };
+
+    interconnect@16e0000 {
+        compatible = "qcom,camano-aggre1-noc";
+        reg = <0x016e0000 0x14400>;
+        #interconnect-cells = <2>;
+        clocks = <&gcc GCC_AGGRE_USB3_PRIM_AXI_CLK>,
+                 <&gcc GCC_AGGRE_UFS_PHY_AXI_CLK>;
+        qcom,bcm-voters = <&apps_bcm_voter>;
+    };
diff --git a/include/dt-bindings/interconnect/qcom,camano-rpmh.h b/include/dt-bindings/interconnect/qcom,camano-rpmh.h
new file mode 100644
index 000000000000..a4a4e69425bd
--- /dev/null
+++ b/include/dt-bindings/interconnect/qcom,camano-rpmh.h
@@ -0,0 +1,143 @@
+/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause) */
+/*
+ * Copyright (c) 2023, Qualcomm Innovation Center, Inc. All rights reserved.
+ * Copyright (c) 2026, Aditya Choudhury <mail@inferno0230.in>
+ */
+
+#ifndef __DT_BINDINGS_INTERCONNECT_QCOM_CAMANO_H
+#define __DT_BINDINGS_INTERCONNECT_QCOM_CAMANO_H
+
+#define MASTER_QUP_1				0
+#define MASTER_SDCC_1				1
+#define MASTER_UFS_MEM				2
+#define MASTER_USB3_0				3
+#define SLAVE_A1NOC_SNOC			4
+
+#define MASTER_QDSS_BAM				0
+#define MASTER_QSPI_0				1
+#define MASTER_QUP_0				2
+#define MASTER_CNOC_A2NOC			3
+#define MASTER_CRYPTO				4
+#define MASTER_IPA				5
+#define MASTER_QDSS_ETR				6
+#define MASTER_QDSS_ETR_1			7
+#define MASTER_SDCC_2				8
+#define SLAVE_A2NOC_SNOC			9
+
+#define MASTER_QUP_CORE_0			0
+#define MASTER_QUP_CORE_1			1
+#define SLAVE_QUP_CORE_0			2
+#define SLAVE_QUP_CORE_1			3
+
+#define MASTER_CNOC_CFG				0
+#define SLAVE_AHB2PHY_SOUTH			1
+#define SLAVE_AHB2PHY_NORTH			2
+#define SLAVE_CAMERA_CFG			3
+#define SLAVE_CLK_CTL				4
+#define SLAVE_CDSP_CFG				5
+#define SLAVE_RBCPR_CX_CFG			6
+#define SLAVE_RBCPR_MXA_CFG			7
+#define SLAVE_RBCPR_MXC_CFG			8
+#define SLAVE_CRYPTO_0_CFG			9
+#define SLAVE_CX_RDPM				10
+#define SLAVE_DISPLAY_CFG			11
+#define SLAVE_GFX3D_CFG				12
+#define SLAVE_IMEM_CFG				13
+#define SLAVE_CNOC_MSS				14
+#define SLAVE_MX_RDPM				15
+#define SLAVE_PCIE_0_CFG			16
+#define SLAVE_PDM				17
+#define SLAVE_PRNG				18
+#define SLAVE_QDSS_CFG				19
+#define SLAVE_QSPI_0				20
+#define SLAVE_QUP_0				21
+#define SLAVE_QUP_1				22
+#define SLAVE_SDC1				23
+#define SLAVE_SDCC_2				24
+#define SLAVE_TCSR				25
+#define SLAVE_TLMM				26
+#define SLAVE_UFS_MEM_CFG			27
+#define SLAVE_USB3_0				28
+#define SLAVE_VENUS_CFG				29
+#define SLAVE_VSENSE_CTRL_CFG			30
+#define SLAVE_LPASS_QTB_CFG			31
+#define SLAVE_CNOC_MNOC_CFG			32
+#define SLAVE_NSP_QTB_CFG			33
+#define SLAVE_PCIE_ANOC_CFG			34
+#define SLAVE_QDSS_STM				35
+#define SLAVE_TCU				36
+
+#define MASTER_GEM_NOC_CNOC			0
+#define MASTER_GEM_NOC_PCIE_SNOC		1
+#define SLAVE_AOSS				2
+#define SLAVE_APPSS				3
+#define SLAVE_IPA_CFG				4
+#define SLAVE_IPC_ROUTER_CFG			5
+#define SLAVE_LPASS				6
+#define SLAVE_TME_CFG				7
+#define SLAVE_CNOC_CFG				8
+#define SLAVE_DDRSS_CFG				9
+#define SLAVE_BOOT_IMEM				10
+#define SLAVE_BOOT_IMEM_2			11
+#define SLAVE_IMEM				12
+#define SLAVE_PCIE_0				13
+
+#define MASTER_GPU_TCU				0
+#define MASTER_SYS_TCU				1
+#define MASTER_APPSS_PROC			2
+#define MASTER_GFX3D				3
+#define MASTER_LPASS_GEM_NOC			4
+#define MASTER_MSS_PROC				5
+#define MASTER_MNOC_HF_MEM_NOC			6
+#define MASTER_MNOC_SF_MEM_NOC			7
+#define MASTER_COMPUTE_NOC			8
+#define MASTER_ANOC_PCIE_GEM_NOC		9
+#define MASTER_SNOC_GC_MEM_NOC			10
+#define MASTER_SNOC_SF_MEM_NOC			11
+#define MASTER_WLAN_Q6				12
+#define SLAVE_GEM_NOC_CNOC			13
+#define SLAVE_LLCC				14
+#define SLAVE_MEM_NOC_PCIE_SNOC			15
+
+#define MASTER_CNOC_LPASS_AG_NOC		0
+#define MASTER_LPASS_PROC			1
+#define SLAVE_LPASS_CORE_CFG			2
+#define SLAVE_LPASS_LPI_CFG			3
+#define SLAVE_LPASS_MPU_CFG			4
+#define SLAVE_LPASS_TOP_CFG			5
+#define SLAVE_LPASS_ANOC			6
+#define SLAVE_SERVICES_LPASS_AML_NOC		7
+#define SLAVE_SERVICE_LPASS_AG_NOC		8
+
+#define MASTER_LLCC				0
+#define SLAVE_EBI1				1
+
+#define MASTER_CAMNOC_HF			0
+#define MASTER_CAMNOC_ICP			1
+#define MASTER_CAMNOC_SF			2
+#define MASTER_MDP				3
+#define MASTER_VIDEO				4
+#define MASTER_VIDEO_PROC			5
+#define MASTER_CNOC_MNOC_CFG			6
+#define SLAVE_MNOC_HF_MEM_NOC			7
+#define SLAVE_MNOC_SF_MEM_NOC			8
+#define SLAVE_SERVICE_MNOC			9
+
+#define MASTER_CDSP_NOC_CFG			0
+#define MASTER_CDSP_PROC			1
+#define SLAVE_CDSP_MEM_NOC			2
+#define SLAVE_SERVICE_NSP_NOC			3
+
+#define MASTER_PCIE_ANOC_CFG			0
+#define MASTER_PCIE_0				1
+#define SLAVE_ANOC_PCIE_GEM_NOC			2
+#define SLAVE_SERVICE_PCIE_ANOC			3
+
+#define MASTER_GIC_AHB				0
+#define MASTER_A1NOC_SNOC			1
+#define MASTER_A2NOC_SNOC			2
+#define MASTER_GIC				3
+#define SLAVE_SNOC_GEM_NOC_GC			4
+#define SLAVE_SNOC_GEM_NOC_SF			5
+
+#endif

-- 
2.56.1

