Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796035804;
	b=RO+qhxA+acBVCw1x/tDj4XYCsfRzXqhxVwb0tVULfttj8dUEWpKAInIpIPx3p3AsPofs
	 jjn560zBExnZNpsMR7YJYOinVbN0hWdvVDMPROXdQQWaFmCAA8QSdTec7SshCJ6yMnhvv
	 KJe9Hb+iD8YyA9ve32Xk12DivExZ7uTrkf0zq+OGJwISfyjNlgBb38p1bv+SLqX+yBDYU
	 u9Ftsr+Ms4qdMXHTSlnpS6s5AdaRhp8btaukb05Iz6aAukM1a/KMcw0Nuue0MsKCRQEd2
	 7zZyZXlmgp1ICB2wFNUqu4h9X0SoVZziZkUlnBArz7pMHMx75c5sqbfM8ql+PCMwwmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796035804;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=FvB7ezT+TnvUgf5LBdCzbQGt7UPQq73zm7TpXe7YgR0=;
	b=YRNQucyAcmcUBXVOQO0va95rdJ/ZJIlapkN98n/NMtBu+6KlXOe1MdOgDsqIRONO0Ibj
	 etpfzAGYTmZtQ8CIIX4vDVZe+c1sGxEm+rB2Vq/N8wLkwVOUEKMJVZ6j40OLMLliS+8mn
	 cUDU8xOLcAZMWFxP61DprHqcluBqzIfWTlQvCQnrXHxOGZ2slqYbRX0s99p3eRXyC+2b6
	 qpXUz+fuDKbXda8IewwhwjSTd5ltsb0TgQokDbXcQnVhR+BO+5cE8/vsqYThh54Bb5OE+
	 YxHGppOk4PVF8fjLXPc8r9D9bhicdlfO0+5tR0ryDnfo3z+CNS+MgNG4OaFQ+1b28tA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ylk3ckFP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="RHZzg8Y/";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F556606A339
	for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 10:50:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F556606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ylk3ckFP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RHZzg8Y/
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9V2Mp3018018
	for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 10:50:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=FvB7ezT+Tnv
	Ugf5LBdCzbQGt7UPQq73zm7TpXe7YgR0=; b=Ylk3ckFP7+EhvEO6yGmIEAeFkyL
	nxeY5R81B0dDPPpn0JppknHX6pU0uKP7/o/xxHX4CDvVg05Za05CbBrAbTFUTGy8
	srnKKxLYAiRjRvZqSD4T3ns+6WFH4i0JAMoB/xVgmtiww4ZfSE3B9Q6Ih4aazK11
	rz7Ytb5pXJm76ZlNtn1rrLsPOBugYjdK7UJoc4zpGm+19jJMtHz1JSjPIYn2E715
	3619OkefkKh7RdMLTPOvWjKgB7ECia+IsI4ODSn91b7/jelDCgxf3lbApYvBau6y
	trapD1h/ruY4+lgI0x0LWgNB194ZAw6oLA3OoVqgYATCA8ly+25XTuiTVTQ==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j92qph93p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 10:50:03 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55d53d0bd3dso166746711cf.1
        for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 02:50:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796035803; x=1796640603; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FvB7ezT+TnvUgf5LBdCzbQGt7UPQq73zm7TpXe7YgR0=;
        b=RHZzg8Y/+/9vcOPqH9MYBEaHccYVU6pKzbCNI92umB+swHSSWT6WCI7Ac5YceQdJhk
         t2UgvDsop8VTcF+gY2id5meIBk3TTcrIc/W4/5wklaF5TdvwZ/UTibhE9X0aY7p0mqQc
         3ANDAg/CKNYnRxSUBXahyYxOKPhDeBDV81/X2Xkz4oCxInZltdeQR+VpR+12s9vbg4jm
         F6+DmRwgvruzjZkq1ZyT5MSgw52UpLfD+nGY8h0dc9iRXJYfGwWeaguVrfsqsF3McMRk
         W68AHyIdjwxrR80NF/5k6f9XWRu02Eb/NEnwMEyKEptkLliRD5pIJkeE+zd3rzrPmCtY
         ajNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796035803; x=1796640603;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FvB7ezT+TnvUgf5LBdCzbQGt7UPQq73zm7TpXe7YgR0=;
        b=Yq3ac8fTC1/ul5HSpWcu8uIisCdmWF3ODwE1k43yRO3NoZfqSZId2GdYiZv30Y3kmD
         FhZAE8UuWkDqV1qJAp0UtpOik7g2GKY8keEc1tOuaWn1NJx10Yx1P01Nzsi7cC+UxtAu
         qvTPknBcAqajd5ulbagWI9EY22LheSBGCJt8JUVtAzexf7YkV0ID9mnKfOy28RGgaV36
         IQ0GjO+Bzn901RmP9WXg0Tg5dmAObnDK+IRb++PV855QwoDZBVv2c3tOaXecUQcMYOae
         4/p0II3//MDtd7Sbf0voxhlnBiq+7e/Njxapsua9LlNGmkMnkRkUAAUPGUQbpVP0d534
         +a7Q==
X-Forwarded-Encrypted: i=1; AL+hErGYVpEUEsnlNL4b0DQw1OshYO5ew5kfE7o4yOuqGt99VQWf54ixUJNHZoNElqbSAYjS02+u0VTIdA==@vger.kernel.org
X-Gm-Message-State: APuU4Z/O0/UGts+nSzAHQyWTd4ZsQxsHYSEjIGBvt5o5fIxyZo61OTYb
	sx2EZiWU4sFSf7Ph8KZO961KNp2MJaSbpUPxb5B8pzLQiOAtZDQrs2ZkOKJhYm77zJzcn2kYYr7
	6xCCWEo5Lv1CPDKPEnkuAavaGeTAnzQuFg8exkO1xCFjTToRlqUcWB7FTcqOH+Q==
X-Gm-Gg: AZFdTZeN/KrofpivkEWIIeDaqmlvPIfvcv1d4LEx0TL4mOOWlo1OpMaDtwjpab8uyBI
	QU+r+A+Z/MmxDonuv/ZHgQCj8EUIC2daa8RplK1gTtBhd5FIqIGNLPgK6qy4kE+X+goUubdPRsn
	+pyBXqDmhW57uQc5YHZoiRWQqN3cc3xR3DdSXA16hsIc/fLqnS0aMU3QRTMa7gn/50gEpAHJCP1
	P4fZZGO/ENOY03xV2GNGR2J1tI/5PoJBADWxVDf/HFS5bNKR9dugYJlnSY1UBZR5cCurfqOobrg
	NCnMy+/f/1xbB0/+5TTCuXkyaeqUlKs/xdX0riBue+oM2+zI/x9JX7DoaU371kU/bZd9GSJxcW5
	lGXYkdCu9M4A8Kq1BkyS320/MXbdJva5wUvkGo54sHBcSMS5yGrqX+cSUt6QSjKk9eTnSzINXoA
	==
X-Received: by 2002:ac8:5a0f:0:b0:531:2eb:be76 with SMTP id d75a77b69052e-55d6fcf94aamr607671781cf.22.1796035802677;
        Mon, 30 Nov 2026 02:50:02 -0800 (PST)
X-Received: by 2002:ac8:5a0f:0:b0:531:2eb:be76 with SMTP id d75a77b69052e-55d6fcf94aamr607671421cf.22.1796035802201;
        Mon, 30 Nov 2026 02:50:02 -0800 (PST)
Received: from lin-0772.qualcomm.com ([212.136.9.4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88442693sm845401435e9.1.2026.11.30.02.49.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 02:50:01 -0800 (PST)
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
Subject: [PATCH 02/10] dt-bindings: interconnect: add the Qualcomm SC7280 Titan camera NoC
Date: Mon, 30 Nov 2026 12:49:47 +0200
Message-Id: <20261130104955.1288089-3-atanas.filipov@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: 8KHBaxrdhCzjSLIMykdhmqu-4dFa18kd
X-Authority-Analysis: v=2.4 cv=YMQKWhGx c=1 sm=1 tr=0 ts=6b0d54db cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=dNlqnMcrdpbb+gQrTujlOQ==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=gEfo2CItAAAA:8
 a=EUspDBNiAAAA:8 a=NPQDqd-LYjGnorX5ZkQA:9 a=dawVfQjAaf238kedN5IG:22
 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0MiBTYWx0ZWRfX2Z6Glq4pWCHS
 BSqhn7qvBuDPyHyNCAmwcBZ2uavWQAGeLyK3AbSuc/xE2IpnZg06paZdiiRmxKmHN0qguz0/ZDW
 fhwP37VPnKmjZ6bFMS3yUgP2P1dhDIM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0MiBTYWx0ZWRfX0F3dv8CVnTjo
 w8+UmUFroI+KcEoEvujlFMvSaIYDQUWAtX6LrmKT5JQ/kGoKJZgjhjyC4nqbV6H1BRmIWcgjUi9
 g1rvozRInO/rGBkqGoTjQYJgzP/xR00YzQmFz3e2bCbyxS4t3b4JErE49LzT4sUewJeDjejQLE9
 qIbr0qW0Xa7p1sPtjjlvrFsesEpE/pAoqheaeKGHGzXa9hcNm5fnySR9Vf7XsWomOaMjPeCsvpH
 YQKX+cCIbB/kDZCOiyvex3txaDs9qtwlWDyGmK+v7/du/F0x+9AzscXOb+34jknJktMUArReQRg
 u2slx03RVyuyrVFMcKt6RFJWHuce2BkpBzHBzihGjMbp8NHVKOoYUmmqhqhwU998lRwRkvklzgl
 wsCj0SyLUN7VI34thuxlljBgNW+HE5L4uk2GK6vXzKsoZ4ohk03KNF0cZbZ/7vVlSrIBFeQaZ0+
 W9jGvdD5iTyEAYLOYcw==
X-Proofpoint-GUID: 8KHBaxrdhCzjSLIMykdhmqu-4dFa18kd
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 priorityscore=1501 clxscore=1015 impostorscore=0
 bulkscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300042

Add the Titan camera NoC of SC7280. It is an interconnect provider for
the camera clients, with one node per camera NoC port and one node for
the camera AHB path. Compared to SM8250, it has no GCC camera AHB clock
and no camera core AHB clock, and the camera NoC registers are at a
different address.

Signed-off-by: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
---
 .../interconnect/qcom,sc7280-cam-icc.yaml     | 160 ++++++++++++++++++
 .../interconnect/qcom,sc7280-cam-icc.h        |  21 +++
 2 files changed, 181 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/interconnect/qcom,sc7280-cam-icc.yaml
 create mode 100644 include/dt-bindings/interconnect/qcom,sc7280-cam-icc.h

diff --git a/Documentation/devicetree/bindings/interconnect/qcom,sc7280-cam-icc.yaml b/Documentation/devicetree/bindings/interconnect/qcom,sc7280-cam-icc.yaml
new file mode 100644
index 000000000000..719b8e1ef577
--- /dev/null
+++ b/Documentation/devicetree/bindings/interconnect/qcom,sc7280-cam-icc.yaml
@@ -0,0 +1,160 @@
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
+      - description: camera slow AHB clock source
+      - description: CPAS AHB clock
+      - description: camera NoC AXI clock
+      - description: camera NoC AXI clock source
+
+  clock-names:
+    items:
+      - const: gcc_axi_hf
+      - const: gcc_axi_sf
+      - const: slow_ahb_src
+      - const: cpas_ahb
+      - const: camnoc_axi
+      - const: camnoc_axi_src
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
+                 <&camcc CAM_CC_SLOW_AHB_CLK_SRC>,
+                 <&camcc CAM_CC_CPAS_AHB_CLK>,
+                 <&camcc CAM_CC_CAMNOC_AXI_CLK>,
+                 <&camcc CAM_CC_CAMNOC_AXI_CLK_SRC>;
+        clock-names = "gcc_axi_hf",
+                      "gcc_axi_sf",
+                      "slow_ahb_src",
+                      "cpas_ahb",
+                      "camnoc_axi",
+                      "camnoc_axi_src";
+
+        power-domains = <&camcc CAM_CC_TITAN_TOP_GDSC>,
+                        <&rpmhpd SC7280_CX>;
+        power-domain-names = "top", "cx";
+
+        operating-points-v2 = <&camnoc_opp_table>;
+
+        interconnects = <&gem_noc MASTER_APPSS_PROC 0 &cnoc2 SLAVE_CAMERA_CFG 0>,
+                        <&mmss_noc MASTER_CAMNOC_HF 0 &mc_virt SLAVE_EBI1 0>,
+                        <&mmss_noc MASTER_CAMNOC_SF 0 &mc_virt SLAVE_EBI1 0>;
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
index 000000000000..4c7721fa503e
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
+#define SLAVE_CAMNOC_AHB		9
+
+#endif
-- 
2.25.1

