Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796313454;
	b=1piODF0fl6CVX4Ep8TAM40OqKuDj9tYbSdMiQjiRgUtRtwuFdjTaq00SeChBetUYlOyZ
	 wM6RoOLjgqpUSOtN11WXSvwg3YOfbFn9tUveV40V3DPOEQ8vR/xmh5pB+841OMunlNW0c
	 r2hYyoKaYtwF02c8qnTWeWeW4vDdj51foRKCxZ/SBffDd3suIYdymFmQKwM6Rx0qVA4Le
	 712l626C6A47FWclIazB85ncNo6ZlFnEwB7B/JHkO//oqOD4CQ4AfGff6XvXizuOU0b9j
	 ZGxalO7stV8403zi4VuuS5S3m0zk56F9mVTYE8njiIQzPW1WnEDwVAt84FGQEIpUWqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796313454;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bq2g9v/f7ZfCZIE+WRUM7Jeo+NW9QM3QQWul+TDVaBw=;
	b=ggcYA8IWuboK2eiRzbuyDQrfIOFwLJys+3qr0jo4eA0msT7zam9ieStMN49v8B+S+ia/
	 Ks1iHu8cNb55Zj60EhRkqTu06FBkbiGkyZnRnfyHfXodOfr54HpkrJFHLjU1hPCfi0MgJ
	 q3+nLxDQWPDEWW1EW1Kvb/kZ/jOS//h0sFrPjAypNf2rAyZCtta84ibL64O0wfuQkOx67
	 XvXngwOK84Rpt/AUMlmK+PXjr7fJCZXuku19S7erCi96U7hqCVbW3HLSQVboMAjl4TLoJ
	 4zMhiLvcWOiX/C4LBX11m0odc9bQA2nRraEr4uq88x5abIPRq/dGKPDvK9taKarAN3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ivapmG53;
	arc=none smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFED2606A33E
	for <linux-pm@vger.kernel.org>; Thu,  3 Dec 2026 15:57:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFED2606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ivapmG53
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6b894d9a075so16000626a12.2
        for <linux-pm@vger.kernel.org>; Thu, 03 Dec 2026 07:57:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796313452; x=1796918252; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bq2g9v/f7ZfCZIE+WRUM7Jeo+NW9QM3QQWul+TDVaBw=;
        b=ivapmG53aw5qmV24qNOKQ134frgq5yShrZ2RjyLwmt/S6guZ7bDShwoorOOl6HZ6wo
         md+qfVO/ekIlqqoxn9Gnadt+H1eQZtS/DN9Mjg8/ekvwmYMnk53+aFgewGVJTSI6tjTY
         X7Z4qkjbaeUCFbZxz5uKy+h9iD7H7+2oyBRNufQeWsyHgPsVCikasohxuDKFhAxVd54G
         OphxvdjsTU0KlIdgEHOIeCN34370F9JoQkjgLhDnvKIEpxCzry64HjnKJRjoCz6tbvqk
         qmGsII9lcXfxMdrkpwOmtI3ZHbuRuKU6NHxm58mVucvo8Ztt7wZF9ERRCaEnjUaWgPU3
         5MQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796313452; x=1796918252;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bq2g9v/f7ZfCZIE+WRUM7Jeo+NW9QM3QQWul+TDVaBw=;
        b=czBG+GGfrsCYcjuDRv1xHTu5ocbIMHjv0wqwYTUHt1ZIgpfW08wZsFxof+DHFqKLTd
         vjyOFHFREfoVSWV4XVzjy0yGGo2nJ/RsamrUv2WVIHna+Q8fhQ0+hgVjymTHlVJQN1Uj
         XdjYNn2qEJ04bK750mbySiKNJVaUFQ+uSIqtT6KHfk8N1ETyuqeENkYQOEX5wOpFoQ9g
         dSYk8BsMA+khdqSZ5LrQlbxOECjYtvM+gesOFlQ/IXZAqCsDdANYrH8/lZK2dhOKPLwZ
         o5FdsB7IHqL4aAK5mSFBrlte1HZ8wUFoJKSQ4W1f3ahbrVSJxeEiwLvgdzYCYXDTTJ4u
         3sxg==
X-Forwarded-Encrypted: i=1; AL+hErHBr0qHwr2Lir1tsPc45gt5ejZ1y4EZPimPJjQowFHiG7cBK77toesOcoZAxY0uL2AP5BOxOM1CHQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z/qIiXpB24T2zERU5mo189G+aHEP3PCCfgQnGSfP7/teuNLZ8bf
	qVv1zJNbgLapPIeuzO9naEwACf24BmUEHeXyH7zjq1L5ERJ44iy4k4uw
X-Gm-Gg: AZFdTZf+dPGwD9u5/X0TzrSPQ7+mBKdJkbhIEgoOm+Xpaq+5lIzXZeIHsrzkB06hcb8
	9BflwC2ML6t83nCGZJ684TG0VmDius4Q/4XgLY2LCUr7UEySorpro8ktW5uuJzfnL4j+ZEx9iKw
	JkahGAUJsUZrS0+wmv1Lrd4phqXjztCiDYIdRImvRFlHVSqSo7P9HtfrOgv2DC+ODTeM0Jwo/uu
	8h11xnoSI8ELPdy4INoXqLVHaRev6+u3Qv4GNXjvovsQ3kRzqDIN9ObczK8Fqcb2NI7P3JyAzEA
	omC0yk1E4i5MJtSs6acE7PaHiwFot/0zQ3p5CMzjPhyN4QUH+gI8uhvy39wlcm8yw/CdqzZx74S
	SDzE97hBNKbGHsPpjIKyWDBIg2jQCMJ4o05vOGVaV410pP4/PfLuEky5IpIp3bvv7r0kIvuVDAL
	XZNGHP/hNQOeDcSt3Vly2d2zEk+nOUpHVjKoySkXTVcuE5gY1qNYsK2Dy5jxkhHES4IoQxBEYrp
	jid9F0fX0Sfu9NiEC1bK83tg6KXbo/X7E1kB6LyL9vd1KBLyH+jmM9LvUewIpsRFMxe84dWlCHl
	g3kx8dJ1KhGBf9Ydsz9zqF4ZMrEtiVxl6iGnn2jROhGVdhSdqW4bXhY5/hJ22/1KZxrHw62BgTM
	8OHirp18b2xeOo8YSIwfTpUmXc6SMX8XYVfySFets2I37
X-Received: by 2002:a05:6402:1e90:b0:6b6:8ed8:765a with SMTP id 4fb4d7f45d1cf-6ba37eb79cdmr30419889a12.38.1796313451916;
        Thu, 03 Dec 2026 07:57:31 -0800 (PST)
Received: from thinkpad16.ts.appmire.be ([94.110.48.221])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bc65ddf159sm1896383a12.10.2026.12.03.07.57.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 07:57:31 -0800 (PST)
From: Jeroen Trappers <jeroen.trappers@gmail.com>
To: rafael@kernel.org,
	daniel.lezcano@kernel.org,
	sven@kernel.org,
	j@jannau.net,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org
Cc: rui.zhang@intel.com,
	lukasz.luba@arm.com,
	neal@gompa.dev,
	towinchenmi@gmail.com,
	konradybcio@kernel.org,
	asahi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/3] dt-bindings: thermal: Add Apple T7000 die temperature sensors
Date: Thu,  3 Dec 2026 16:55:58 +0100
Message-ID: <20261203155600.3911447-2-jeroen.trappers@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261203155600.3911447-1-jeroen.trappers@gmail.com>
References: <20261203155600.3911447-1-jeroen.trappers@gmail.com>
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

The Apple A8 (T7000) has five die temperature sensors, the tempsensor0..4
nodes of Apple's device tree: two in the power manager, sharing one
register page, and three in the CPU complex (TCC), sharing a second
page. Describe them as one thermal sensor whose cell is Apple's
tempsensor index; the TCC page is optional.

The binding was drafted with an LLM coding assistant and reviewed by me.

Signed-off-by: Jeroen Trappers <jeroen.trappers@gmail.com>
---
 .../bindings/thermal/apple,t7000-thermal.yaml | 65 +++++++++++++++++++
 MAINTAINERS                                   |  7 ++
 2 files changed, 72 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/thermal/apple,t7000-thermal.yaml

diff --git a/Documentation/devicetree/bindings/thermal/apple,t7000-thermal.yaml b/Documentation/devicetree/bindings/thermal/apple,t7000-thermal.yaml
new file mode 100644
index 000000000000..c5418ba9697b
--- /dev/null
+++ b/Documentation/devicetree/bindings/thermal/apple,t7000-thermal.yaml
@@ -0,0 +1,65 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/thermal/apple,t7000-thermal.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Apple T7000 (A8) die temperature sensors
+
+maintainers:
+  - Jeroen Trappers <jeroen.trappers@gmail.com>
+
+description:
+  The Apple A8 (T7000) has five die temperature sensors, the tempsensor0..4
+  nodes of Apple's device tree. Two are in the power manager and share one
+  register page; three are in the CPU complex (TCC) and share a second page.
+  Each sensor accumulates samples between a start and a freeze of its
+  control register; the result is a signed fixed-point temperature in
+  degrees Celsius, converted with the calibration the boot chain programs.
+
+$ref: thermal-sensor.yaml#
+
+properties:
+  compatible:
+    const: apple,t7000-thermal
+
+  reg:
+    minItems: 1
+    items:
+      - description: power manager (SOC) sensor page
+      - description: CPU complex (TCC) sensor page
+
+  reg-names:
+    minItems: 1
+    items:
+      - const: soc
+      - const: tcc
+
+  "#thermal-sensor-cells":
+    const: 1
+    description: |
+      The sensor ID, Apple's tempsensor index:
+        0 = power manager (SOC) sensor 0
+        1 = power manager (SOC) sensor 1
+        2 = CPU complex (TCC) sensor 0
+        3 = CPU complex (TCC) sensor 1
+        4 = CPU complex (TCC) sensor 2
+      IDs 2 to 4 need the "tcc" page.
+
+required:
+  - compatible
+  - reg
+  - reg-names
+  - "#thermal-sensor-cells"
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    thermal-sensor@e02b000 {
+        compatible = "apple,t7000-thermal";
+        reg = <0x0e02b000 0x1000>,
+              <0x02230000 0x1000>;
+        reg-names = "soc", "tcc";
+        #thermal-sensor-cells = <1>;
+    };
diff --git a/MAINTAINERS b/MAINTAINERS
index 84cb98ef4c49..667f9f37b824 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -2140,6 +2140,13 @@ L:	linux-hwmon@vger.kernel.org
 S:	Odd fixes
 F:	drivers/hwmon/applesmc.c
 
+APPLE T7000 THERMAL DRIVER
+M:	Jeroen Trappers <jeroen.trappers@gmail.com>
+L:	asahi@lists.linux.dev
+L:	linux-pm@vger.kernel.org
+S:	Maintained
+F:	Documentation/devicetree/bindings/thermal/apple,t7000-thermal.yaml
+
 APPLETALK NETWORK LAYER
 L:	netdev@vger.kernel.org
 S:	Obsolete
-- 
2.47.3

