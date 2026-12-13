Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797150826;
	b=F0hLRw+y8yjkwgZYSa/Si7rhFgReR+0P+lt4SSvtWwIRQJYX4eI9bW9I6NCT+IMI7epO
	 JShu1Ko7i7M76sP1fZmFpsTruzgHqvM+rJKnoG7fsSb08yuLiIClm4OUEmCUFVYRrhuKy
	 fgU6DYVkV2sAcSV2JwhKZpaZUN1AsNtr5/KYIjIiK5pCbMpryvkzggnMv2C7fVmkTgnnL
	 MxxMv5wAhCSmzrK90TuIxdfhaPzGUVbA9Gv0W8tGMlsIvVrdi746JSQjeY1ao7mCYmOV2
	 BB4BqwUXJ1zaCwlcOgKXICTQey6VU92fEPLJVp+EAYRO/F5r/OGUjgiC/qvI/mdjRBg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797150826;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=3T1rlYLf0J3i4z5wk+F5mc04jtpuhvFt1w/lpIUR8TE=;
	b=IEI7+Y1Y3lGqdGQGN3HnnWTjJiU2CTRRNcJ0hQAmZFPdV0+0uI/gNfBwe4z+3MjLilBe
	 vJ3+oJVmDjxIpN0d0Fbjq/yyihyCfA6ALKYTgNvMBXgDwLsZwFegB6k7/qGcUXJ3vLKXl
	 8BWIQTXsMDzMWbens3NLXjit0Ou0G0GLFfSmnVK2scq5yBZoD9/Z9hoOUug373zU4WstZ
	 BQTHKbqu5syOWOhc98TA/6tDNpKeWYHleVMGGys1pOhkTRF+7q5b2QdC5YMTvzh+04NvD
	 sV+SpFje2XBpQyC6XgzspwMgRPdsTBEjmy9oggXah+DgEPsserWfvKlZOPM8JODA7xw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hcx2Rq7C;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B065606B57C;
	Sun, 13 Dec 2026 08:33:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hcx2Rq7C
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797150825;
	b=YPgLmproV3vyPGuyUDpkFhp1c5Vg3OA+p+X5cDLoMqMjkmuy+NFih6OCsgKmAw4953Oc
	 ji3aHTP/Y+VRF7DT1OmztELOBA/TFqaBfJ81Nf7jCGhpccQl5uHkNVvKlJizDW7CiSyaN
	 N23wRHHCrgdQcbfbnBx/Ow3PoExvwfOu3sGMSPdUm7pFewkdyADTe33NjUH29oTUTvEKk
	 bgFbJ7oYplcGCryVu4Css8DIYMZE6YCcbGX6igDjEm1NmPx8fNdSNGKNFLUAtS1u9PUuj
	 ZV0Tvdhz67AbGhyuG+95lQWrncFzhewmoRB0OrOVLaNcdNhs+OmH2gn0CMMQV3FA95A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797150825;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=3T1rlYLf0J3i4z5wk+F5mc04jtpuhvFt1w/lpIUR8TE=;
	b=nw8XFLEwVUd434YzVj3O+SCxpp8DDDdzcHmg1G24A1V03TvyUUeaH/CkSK5gzAiy9WPz
	 aHMfNxj63+/Ma3G5VucfU7pWyI21zwkvDwPkFL/pevgytMINJ+Oo8LTvjsePmNDppsnGp
	 +J6BPLPhDyG0l7qi3B0ZiUDrljyeZvwc8RY3r6S7cUlbvxkq8jehgrvZrkn+zm/8yewVM
	 UbLdf0/UKjlL6lCDcG5lPL9eYfSozgupAaN+/CJii67RnJcsibQzvO4mkyk2GRQRi9ctA
	 F0U1c1DF8fqCs+pjgVl1IvhvinRXyNy+hAu700S2leZF6SwqJqTivwmPSXwVlXImwgw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1DEB01F01573;
	Sun, 13 Dec 2026 08:33:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797150825;
	bh=3T1rlYLf0J3i4z5wk+F5mc04jtpuhvFt1w/lpIUR8TE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Hcx2Rq7CWXp4jSfJAtJYXaj9aT0g4hp2n4goNKFM3L4jNV0I8KjgyC5iPvWgrOdjU
	 O5iS3K1Kdd+brI7ljpu7E22egQ14Pn+CPy9hdThy2SNGbehXdKRy8+Y82iiwYkRTMP
	 4AHbjxkx2YFNXze2rfSDjZsbuLeCYNWHwHK29IqzCy2DSx8/0ZAwjVRMFge0MJ57tT
	 c0vUQRk4v0RtUAhIDYhFOzBuB9HMZMZqxVch/Ij7RQzeNkl8otWQXrU7vJvI1RBNfq
	 JG7UA/Es/K7cvXHIO1ru58wuc31L5ggj34R6M6BlJIFqgnawAatXC5WLwXvCN+s5PF
	 SCv9jxHWnO+5g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9F08B532DE;
	Sun, 13 Dec 2026 08:33:44 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Sun, 13 Dec 2026 14:03:43 +0530
Subject: [PATCH 1/6] dt-bindings: power: mediatek: Add MT6983 power
 controller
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
Message-Id: <20261213-aries-pmdomain-v1-1-325880e0685d@yahoo.com>
References: <20261213-aries-pmdomain-v1-0-325880e0685d@yahoo.com>
In-Reply-To: <20261213-aries-pmdomain-v1-0-325880e0685d@yahoo.com>
To: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Ulf Hansson <ulfh@kernel.org>
Cc: mfd@lists.linux.dev, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, linux-pm@vger.kernel.org, 
 phone-devel@vger.kernel.org, Venkat Yadlapati <venkat.yadlapati@yahoo.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797150822; l=4470;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=iPVNUyt2QFrZnHlKFL83VyHUBHx2Z4NcyJ7QanYlHOM=;
 b=V4IuC54psCIn+IhEBHNQcpQREFObGaQ3kTXgVI/gxv5WtLH0fr0yusWlqBlUfuS+eefgDsRs8
 FkMBIrP142EA6hAvLMEz6IiHXR/82I0wlRH4d55QUrRPh/MV8TQwtMZ
X-Developer-Key: i=venkat.yadlapati@yahoo.com; a=ed25519;
 pk=e8KStCtEMvUP1Se/riB/KVnDAQFEVR2Dw2PcuA8/eME=
X-Endpoint-Received: by B4 Relay for venkat.yadlapati@yahoo.com/20261023
 with auth_id=1303
X-Original-From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Reply-To: venkat.yadlapati@yahoo.com
Content-Transfer-Encoding: 7bit

From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

Add the MT6983 (Dimensity 9000) SCPSYS syscon and its power controller,
and the indices of the power domains currently described: modem,
connectivity, the multimedia infrastructure, the two display domains,
the audio DSP infrastructure and audio, the VCP multimedia processor,
camera, and the two video decoder and two video encoder domains.

The power controller uses the bus protection registers of INFRACFG_AO,
and those of VLPCFG for the VCP, audio DSP infrastructure and audio
domains. VLPCFG is a plain syscon
without a driver, so referencing it from access-controllers makes
fw_devlink defer the power controller, and with it every consumer of a
power domain, until the deferred probe timeout. Take it through a
separate mediatek,vlpcfg phandle instead, which only MT6983 allows.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
 .../bindings/mfd/mediatek,mt8195-scpsys.yaml       |  1 +
 .../bindings/power/mediatek,power-controller.yaml  | 22 ++++++++++++++++++++++
 include/dt-bindings/power/mediatek,mt6983-power.h  | 22 ++++++++++++++++++++++
 3 files changed, 45 insertions(+)

diff --git a/Documentation/devicetree/bindings/mfd/mediatek,mt8195-scpsys.yaml b/Documentation/devicetree/bindings/mfd/mediatek,mt8195-scpsys.yaml
index 9f073d0c28ef..8bb8ffc4ecee 100644
--- a/Documentation/devicetree/bindings/mfd/mediatek,mt8195-scpsys.yaml
+++ b/Documentation/devicetree/bindings/mfd/mediatek,mt8195-scpsys.yaml
@@ -21,6 +21,7 @@ properties:
       - enum:
           - mediatek,mt6795-scpsys
           - mediatek,mt6893-scpsys
+          - mediatek,mt6983-scpsys
           - mediatek,mt8167-scpsys
           - mediatek,mt8173-scpsys
           - mediatek,mt8183-scpsys
diff --git a/Documentation/devicetree/bindings/power/mediatek,power-controller.yaml b/Documentation/devicetree/bindings/power/mediatek,power-controller.yaml
index d03e4a925163..cc07d6ad4e1f 100644
--- a/Documentation/devicetree/bindings/power/mediatek,power-controller.yaml
+++ b/Documentation/devicetree/bindings/power/mediatek,power-controller.yaml
@@ -27,6 +27,7 @@ properties:
       - mediatek,mt6795-power-controller
       - mediatek,mt6858-power-controller
       - mediatek,mt6893-power-controller
+      - mediatek,mt6983-power-controller
       - mediatek,mt8167-power-controller
       - mediatek,mt8173-power-controller
       - mediatek,mt8183-power-controller
@@ -59,6 +60,10 @@ properties:
     minItems: 1
     maxItems: 6
 
+  mediatek,vlpcfg:
+    $ref: /schemas/types.yaml#/definitions/phandle
+    description: The passive VLPCFG syscon contains the VCP bus protection registers.
+
 patternProperties:
   "^power-domain@[0-9a-f]+$":
     $ref: "#/$defs/power-domain-node"
@@ -175,6 +180,23 @@ allOf:
             - description: handle to IPE_SUB0 register block
             - description: handle to VLPCFG register block
 
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - mediatek,mt6983-power-controller
+    then:
+      properties:
+        access-controllers:
+          minItems: 1
+          items:
+            - description: handle to INFRACFG_AO register block
+            - description: handle to VLPCFG register block
+    else:
+      properties:
+        mediatek,vlpcfg: false
+
   - if:
       properties:
         compatible:
diff --git a/include/dt-bindings/power/mediatek,mt6983-power.h b/include/dt-bindings/power/mediatek,mt6983-power.h
new file mode 100644
index 000000000000..4c4b39303cc2
--- /dev/null
+++ b/include/dt-bindings/power/mediatek,mt6983-power.h
@@ -0,0 +1,22 @@
+/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause) */
+
+#ifndef _DT_BINDINGS_POWER_MT6983_POWER_H
+#define _DT_BINDINGS_POWER_MT6983_POWER_H
+
+/* SPM */
+#define MT6983_POWER_DOMAIN_MD1			0
+#define MT6983_POWER_DOMAIN_CONN		1
+#define MT6983_POWER_DOMAIN_MM_INFRA		3
+#define MT6983_POWER_DOMAIN_ADSP_INFRA		5
+#define MT6983_POWER_DOMAIN_MM_PROC_DORMANT	6
+#define MT6983_POWER_DOMAIN_DIS0		8
+#define MT6983_POWER_DOMAIN_DIS1		9
+#define MT6983_POWER_DOMAIN_CAM_VCORE		10
+#define MT6983_POWER_DOMAIN_AUDIO		13
+#define MT6983_POWER_DOMAIN_VDE0		15
+#define MT6983_POWER_DOMAIN_VEN0		16
+#define MT6983_POWER_DOMAIN_VDE1		18
+#define MT6983_POWER_DOMAIN_VEN1		19
+#define MT6983_POWER_DOMAIN_CAM_MAIN		21
+
+#endif /* _DT_BINDINGS_POWER_MT6983_POWER_H */

-- 
2.56.1


