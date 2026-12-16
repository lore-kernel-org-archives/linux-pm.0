Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797453093;
	b=IYZKMkoCwQSvz+JJ9jdL8oLCXkoJm0KRZ3IT2wOr2yJODUiHaVk1UjR/lHd9R7g7UG9p
	 lU1aCkCnKY/x7MthHnAV3BV0WT+f/iUfonULDDl1eV2v/V0dPlXsQVw+TFrRxchPGWXNw
	 EGgPabZbUs2djB8dgrlPENHHL54Wwf5dQ+ri0JAQV1lImP5OAudfNo30F9hwosG+rllGb
	 1bq4rM16TYF9T6JoRypnhEzIN++cei26EqSwHZvSTPYUOpBb1M3vroPP+e/WzeqBFLp80
	 ZDEERsd6QloP9i2FU2x/U0iIzwHglOKscS7Tln0PFS2inTJfaFST0IqSFWSVN5Kqrfw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797453093;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=UchYDcEtgrB/wFi/8JGcIHSnFPKakDTmWXMJwRcyT2s=;
	b=oQO1VyDqPNxmsncuwDcmOTo9nZQD+04D1cp4B3JdyOCoQmsQcnrbtXD6FsMzD6OwamzM
	 7LD8z2KSJYQb/wJ8RjuYPtgxS7gWrZruUsJiYd3dKiW0Nlbnek11VJWJ5lVoB3ul0yNuh
	 skARpy1d5gVUbqWM8l3PrleSrV/VidlB/Tt9gnPVjBiamgyJBGBaRmWcK9ArlPJat55hw
	 xjuoftNOEuRc4jliRCX0bY1Xxgf5X5ferMoRbtK7HzCd2CkhhmFVmf2vMtJo4vl95+y89
	 eddK2W5dv3OPJWNjRtDJu0sLUrtO23CRyu6Q+pj31jFD2Hk5VD0cvZXjJn/drIE4mLA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QyTUl4ma;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82044606A6B6;
	Wed, 16 Dec 2026 20:31:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QyTUl4ma
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797453093;
	b=hr+2YoeB6Ucl6J3WIKpvZxaVLnu1x62FSs+uJQrW7U3OYJzR5lF3wpHiutGEUYrll+6H
	 8B9fX05Znx3eKRWKraJqPrVnT7LbPXPWqgYISEYzRbxE/AhbDe2hBwzkrdje2z7nkvXVY
	 p2Y+OgCtWkkD9Aia9Mw8oaYsJdgm4enNXtnv3tIUaS43DC9cDyLO+nzrlFMhO+bNB0ftc
	 ikTbb2tlGeH8sn2631CQQV5JhbBbuuSr210BbfWaE9Zs7FcLK8A6fJr6c/UvDE/Bx391I
	 89fyJxBg17i77r5+ceYlcLG9Od5iP2QiWXVmHZ0rPNlsfqyHb/yysMWeTOO7sdA2q4Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797453093;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=UchYDcEtgrB/wFi/8JGcIHSnFPKakDTmWXMJwRcyT2s=;
	b=JOy8J2vU5vfJk9LrD/t3Lb/a6XcDJ2z9a2LWOPsMtR0Lkal2cMuzVa/yFZXKBHAbIwgx
	 fRDJ48c/xbovX5haYOSaPUmIc8zccLgrrh7squc3oKMmP+0CpXoyB3NQdhmWH1jll61/O
	 hHhRwuxis6EsoGKonMMH9BjqgEXmTHYomANxcmxeoI3UikvcRupCCbulsmSP6+mSvf1ai
	 9KdF5G678w94zV9vQxvv/LGgB9kQNyDL6az/P1t5MxmfD0/YnYhevNCuvLSmMY+x3g/Ql
	 JGdqpbq/NAzx6lPhNukDTQltVAqUZI20UcYTWy1MjTxpAGvNH0mV0Prw9kw1AUMbaSA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5D4951F01568;
	Wed, 16 Dec 2026 20:31:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797453093;
	bh=UchYDcEtgrB/wFi/8JGcIHSnFPKakDTmWXMJwRcyT2s=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=QyTUl4ma/XIhYxPvvr2DRfRdbwZf+rawLWevGzmINfx4OR+5N3Lc1ffOM6HQs540S
	 PHIcFVRMkmh+VEXeFmcNQoOlttHquPgbpErKU/x4yr6qfB8CL36XFI8//eS2dBV4QC
	 ikE83q12SWUpqFXePW957KgfkkzUgCjcL0k9jB1J58zompiWbBRtZkXMPWxb3IOC5k
	 8ykXMKcvY8jCosvji6VUX0qwTXSQfpzvA0hB/ktBlzF1CJupB6+OJbG6rgSyAisylE
	 SbDz1qqCjIjDZ6B8Nm+v4POSiM/lcOwNV4txHVDsmw20ixAoPjmrE7uP3ztRFLVUkX
	 hSRMjyk3Ruydg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DC579548E1;
	Wed, 16 Dec 2026 20:31:31 +0000 (UTC)
From: Roman Vivchar via B4 Relay <devnull+rva333.protonmail.com@kernel.org>
Date: Wed, 16 Dec 2026 22:31:13 +0200
Subject: [PATCH 2/3] dt-bindings: power: mediatek,power-controller: add
 mt6768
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
Message-Id: <20261216-6768-pd-v1-2-290fc3556bfb@protonmail.com>
References: <20261216-6768-pd-v1-0-290fc3556bfb@protonmail.com>
In-Reply-To: <20261216-6768-pd-v1-0-290fc3556bfb@protonmail.com>
To: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Ulf Hansson <ulfh@kernel.org>
Cc: mfd@lists.linux.dev, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, Matthias Brugger <mbrugger@suse.com>, 
 linux-pm@vger.kernel.org, Roman Vivchar <rva333@protonmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797453089; l=2769;
 i=rva333@protonmail.com; s=20260510; h=from:subject:message-id;
 bh=uHvcpmrdANvGbdShpHnHEUongNAOJCyT2xKM/HIT/6I=;
 b=weIglZEHOf/9/qeJ2u9/t43ZAz2IYyFNzP7idoVBADxg7ja0Zc5+kv4j4hwkFe9xirhKD4Yo6
 0kWZsQDPbEnBV9JakGBXv1JCznFkdxc3SzX5laa2h/gk4p1PC6AYuOx
X-Developer-Key: i=rva333@protonmail.com; a=ed25519;
 pk=zww/nWjBGoQ4POXCG0BV6fx2iuXK6jx77rsKPA5YK5Y=
X-Endpoint-Received: by B4 Relay for rva333@protonmail.com/20260510 with
 auth_id=777
X-Original-From: Roman Vivchar <rva333@protonmail.com>
Reply-To: rva333@protonmail.com
Content-Transfer-Encoding: 7bit

From: Roman Vivchar <rva333@protonmail.com>

Add compatible string and binding header for mt6768 power domains.

While here, convert mt8183 to explicit schema with INFRACFG and
SMI_COMMON access-controllers order and group with mt6768.

Signed-off-by: Roman Vivchar <rva333@protonmail.com>
---
 .../bindings/power/mediatek,power-controller.yaml      | 16 +++++++++++++++-
 .../power/mediatek,mt6768-power-controller.h           | 18 ++++++++++++++++++
 2 files changed, 33 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/power/mediatek,power-controller.yaml b/Documentation/devicetree/bindings/power/mediatek,power-controller.yaml
index d03e4a925163..182037331dee 100644
--- a/Documentation/devicetree/bindings/power/mediatek,power-controller.yaml
+++ b/Documentation/devicetree/bindings/power/mediatek,power-controller.yaml
@@ -24,6 +24,7 @@ properties:
   compatible:
     enum:
       - mediatek,mt6735-power-controller
+      - mediatek,mt6768-power-controller
       - mediatek,mt6795-power-controller
       - mediatek,mt6858-power-controller
       - mediatek,mt6893-power-controller
@@ -158,6 +159,20 @@ required:
   - compatible
 
 allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - mediatek,mt6768-power-controller
+              - mediatek,mt8183-power-controller
+    then:
+      properties:
+        access-controllers:
+          items:
+            - description: handle to INFRACFG register block
+            - description: handle to SMI_COMMON register block
+
   - if:
       properties:
         compatible:
@@ -180,7 +195,6 @@ allOf:
         compatible:
           contains:
             enum:
-              - mediatek,mt8183-power-controller
               - mediatek,mt8196-power-controller
     then:
       properties:
diff --git a/include/dt-bindings/power/mediatek,mt6768-power-controller.h b/include/dt-bindings/power/mediatek,mt6768-power-controller.h
new file mode 100644
index 000000000000..3dd89154c496
--- /dev/null
+++ b/include/dt-bindings/power/mediatek,mt6768-power-controller.h
@@ -0,0 +1,18 @@
+/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause) */
+
+#ifndef _DT_BINDINGS_POWER_MT6768_POWER_CONTROLLER_H
+#define _DT_BINDINGS_POWER_MT6768_POWER_CONTROLLER_H
+
+#define MT6768_POWER_DOMAIN_MD1		0
+#define MT6768_POWER_DOMAIN_CONN	1
+#define MT6768_POWER_DOMAIN_MM		2
+#define MT6768_POWER_DOMAIN_ISP		3
+#define MT6768_POWER_DOMAIN_CAM		4
+#define MT6768_POWER_DOMAIN_VDEC	5
+#define MT6768_POWER_DOMAIN_VENC	6
+#define MT6768_POWER_DOMAIN_MFG		7
+#define MT6768_POWER_DOMAIN_MFG_CORE0	8
+#define MT6768_POWER_DOMAIN_MFG_CORE1	9
+#define MT6768_POWER_DOMAIN_MFG_ASYNC	10
+
+#endif

-- 
2.56.1


