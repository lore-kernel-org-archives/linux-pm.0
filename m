Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798683362;
	b=MLpiQRIXC0TQJBNdoUOgC4qhjixoyJk9eQxgJflHS+Cl46v1q+T/+k/x5ZNN+aZLxWIs
	 cWNgLhS4m+U6dyj3cBbRF5ehXlIc5V5eHcLbymCjseffTp28DOYd+7QeWoL2x3MiJowao
	 9vU6vM3e66BVnq8rYLDJzKhJvXvOQp/fWV/Du0zOIAdqrR1bTV9FZtMV34T8X9FGIKZUt
	 7+pon5NSCRtEb1UJT+seaQV8WN1/iWbkj7sXMaXvYSRYzQ8peDiIUu4MwDxoVhn2hW9tR
	 uVMhSKiaNwGSpCxI+357+9thMW18qwLVTYJCmfG7elQlKFCF4kFaFHL1x2ikdJWzZcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798683362;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zToVDMgr7hdSxtZx8dD+ZMtU6aCpVMZZFTPR7uqpf9c=;
	b=DJod/gFsjiox+G6gzBztd5dTAUC8XPcFaS8hLC9jo3drDSf2lvnacMTDV97ewVBhaYvR
	 4mgScuvufMm9BmIUCn2og06hPEdFZqNbw39Kx13VLojwZvC/FTaWG/eJi34cMfqI41TlH
	 oMU/JSWfbkztLh4oTaoSCs9DC95nmEG5PbJNizFFx3HSXoeEpa8hYI8s9HFrEycMDaTyq
	 LqcD6iProeorowyu696Cz/2TjpR5IDOUFtTcecI2XAN5ewJz+Be2+5n+PmvNqwtqzJRFd
	 nm2MW1LVPuNH93PM0wL5DRViMMTf4LH9q8yf3NG2//sxOLH/oVv6nB8L+S5w/qxdOWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cu0e4qmq;
	arc=none smtp.remote-ip=209.85.160.173
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 645C4606A6A1
	for <linux-pm@vger.kernel.org>; Thu, 31 Dec 2026 02:16:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 645C4606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cu0e4qmq
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-55fc7e8596fso82549501cf.0
        for <linux-pm@vger.kernel.org>; Wed, 30 Dec 2026 18:16:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798683360; x=1799288160; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zToVDMgr7hdSxtZx8dD+ZMtU6aCpVMZZFTPR7uqpf9c=;
        b=cu0e4qmqkwrkG/KtsAxvSjrfX6SbOAT427p2R0pA4/kLXYtHtm3sdcx46kXySCsOvW
         VmcScMzIZ2hCxr7alTpxCOS9gwni5ut2l2xRoIkDiY0qYEko7Wop63PrdmS/tbkjQ4rs
         YGiSeqefIDpRGjS0jYFU9xkA+Ra6R/J7YCTfg4q0qmGoRJtXjE77cRahFif54K7msZ4v
         cjRf0frjqWX55PucRmJbBTrlcIG4CJpGLK1s2cp3ZcsKhXfAwhS6CkzfzrjgNkEmY1yy
         wXTMoXEnSnQyHt3PuGh11FsFxSCKKNoj5NJmd3Q7cfaIJ/9csuiihZIvzkYd0gBktQXv
         GAIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798683360; x=1799288160;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zToVDMgr7hdSxtZx8dD+ZMtU6aCpVMZZFTPR7uqpf9c=;
        b=dTOtD69AHZZmWD/9TqpSneszZmfkvxH64tWtwl63+U4Pa9I/51USpE0/yeMrvdsdRa
         h2Hc8Emol2+xvFsFpZk2CxlnbR989FWFfGDkcLoY22Vml0FuqfYrpvU5DYK8M9GaoIjv
         SyPTzjlekmUhw6KzW+dXOB9HQqJTicKRSwR2eqj1oUfoiO7iKOy0QFYk/MyqNULpTERT
         BB6CoXhQspWqnnPHDjvyAlkCzFE7cuGtFtXWOAIQfKk8tzxFNUsAGslrXX/exb5sIZoD
         GlwLeproMzcsURpqkwtjRJykAzJIFtrxaUaeXLhukDfjBb66MfoSQW8RH3fjH4PTNMCp
         OAjw==
X-Forwarded-Encrypted: i=1; AL+hErFaOl89YinazOUOX8Rl8Pnt48IA40/vrA3BiHMzjb+2KRPDqrHeRgxjd1FPnL7Ut0m+DRthkfmsPQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uF6OI3vVqrR91dWXmJjraSPw5IFdqxMJ+S99TS27pzlNrQOjZhT
	AtxDmgEVtoo9LPs5qp4SCEFntiEUBG3gfr1Y9TbwW+8lMO62y19D0ApA
X-Gm-Gg: AZFdTZeWwZb5nW40oShK/PW7vpoQv8N49vChVO2WORWKUaVoY+orDpQkKYWEDcDS7XZ
	GrCusPidSqCj/Y7hFLANdgUPzlurdq0TwTrhc6B6A6BaRDu9JIgqhufTqZvzEdORn1CqgOXm2iP
	6wK62yFy1s9sO4bsEgpO8l3Cf8sRk3dPzAl0KnwFiXHRmvzHd1bRwSJixxgIQ5/Jsxt/3LL7LGE
	8/szlomUIyz8y/sBjBbdEwh3qq/c8j2gGH5CWC0+LTzK4UKC76SAvLP2APiZNjib+VRUE1NCy9B
	hxgWLnGhnY21K9Zc8RDlJY3RC2dTtK/KWikePNzvrzH/dYwNY7/B7f3ScnRFYTO6PahXQ6jWeST
	7FdaMHz/fYppAaVjaHxId5IFTbVJXRux4aRP689TCeyRKpsfBLrCWmcBOta55Ri1CUhKLpdNRGe
	iKqPiMgA4+yzd5xhIBVuP36nSG+HUDAe6Yn/v9S8XXLPyIZxPUfDj8/A8AnC5YfUBHxFK/gTJmZ
	kq1mh99SxQge48s8DM9WXrx+bG5+9wsVWEJa8/bJmLG9FxqUuMk5pzobFKwk0wTG3ksm0NHWZM0
	oajj/jXVpUPH7kPP8e3BKls3mZItmvuqPPIA2/dW54cQ1ULV7zbMow/fNgNurfMpG7gzcxTCSze
	I9oe229xXCpaQkLoeJOOCU8gPAJB1riNr0A5jaiim+LedcKzm3ScOR+0uICfu
X-Received: by 2002:a05:622a:1a93:b0:560:8e21:f54d with SMTP id d75a77b69052e-5608f4d4e5cmr500982871cf.29.1798683360350;
        Wed, 30 Dec 2026 18:16:00 -0800 (PST)
Received: from cachyos-mpg-x870e ([142.188.21.115])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5609110ba1esm208872751cf.26.2026.12.30.18.15.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 18:15:59 -0800 (PST)
From: Trijal Saha <trijalsaha2012@gmail.com>
To: brgl@kernel.org
Cc: krzk@kernel.org,
	s.nawrocki@samsung.com,
	cw00.choi@samsung.com,
	peter.griffin@linaro.org,
	alim.akhtar@samsung.com,
	sboyd@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	robh@kernel.org,
	conor+dt@kernel.org,
	p.zabel@pengutronix.de,
	luka.gejak@linux.dev,
	linux-pm@vger.kernel.org,
	linux-samsung-soc@vger.kernel.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/4] dt-bindings: power: Describe the Exynos modem PMU
Date: Wed, 30 Dec 2026 21:15:48 -0500
Message-ID: <20261231021553.365721-3-trijalsaha2012@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231021553.365721-1-trijalsaha2012@gmail.com>
References: <20261231021553.365721-1-trijalsaha2012@gmail.com>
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

The host has to power up the Exynos Modems 5300 and 5400 and release
them from reset before it can train the PCIe link. Describe the supply,
the GPIOs and the connection to the PCIe root port. Only a Modem 5400
needs its clock buffer to start, so the buffer is optional for a Modem
5300.

The PMU provides two resets. A power cycle returns the modem to its boot
ROM. A warm reset keeps the memory of the modem, so that its bootloader
can report why the firmware has crashed.

Co-developed-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Trijal Saha <trijalsaha2012@gmail.com>
---
 .../bindings/power/samsung,s5300-pmu.yaml     | 119 ++++++++++++++++++
 1 file changed, 119 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/power/samsung,s5300-pmu.yaml

diff --git a/Documentation/devicetree/bindings/power/samsung,s5300-pmu.yaml b/Documentation/devicetree/bindings/power/samsung,s5300-pmu.yaml
new file mode 100644
index 000000000000..867fc100dba4
--- /dev/null
+++ b/Documentation/devicetree/bindings/power/samsung,s5300-pmu.yaml
@@ -0,0 +1,119 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/power/samsung,s5300-pmu.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Samsung Exynos Modem 5300 and 5400 power management
+
+maintainers:
+  - Luka Gejak <luka.gejak@linux.dev>
+  - Trijal Saha <trijalsaha2012@gmail.com>
+
+description:
+  The Exynos Modems 5300 and 5400 are PCIe endpoints that have a PMIC and a
+  clock buffer of their own. This node represents the signals and the supply
+  that turn the modem on and reset it.
+
+properties:
+  compatible:
+    enum:
+      - samsung,s5300-pmu
+      - samsung,s5400-pmu
+
+  vsys-supply:
+    description: Supply of the modem's PMIC
+
+  enable-gpios:
+    maxItems: 1
+    description: CP_PWR_ON, turns the modem's PMIC on
+
+  reset-gpios:
+    maxItems: 1
+    description: CP_NRESET_N, resets the modem completely
+
+  warm-reset-gpios:
+    maxItems: 1
+    description: CP_WRST_N, resets the modem but keeps its memory
+
+  pmic-reset-gpios:
+    maxItems: 1
+    description:
+      PM_WRST_N of the modem's PMIC. The host sets it high before it turns
+      the modem on, and low after it has turned the modem off. For a warm
+      reset it is set low while the modem has power, before CP_WRST_N is
+      released, and stays low until the next power cycle.
+
+  dump-gpios:
+    maxItems: 1
+    description:
+      AP2CP_DUMP_NOTI, tells the modem that a warm reset is for a crash
+      report, which the bootloader makes from the memory that was kept
+
+  samsung,clock-buffer:
+    $ref: /schemas/types.yaml#/definitions/phandle
+    description:
+      Phandle to the S5910 reference clock buffer on the SPMI bus. A modem 5400
+      needs it to turn on. A modem 5300 only needs it for the low power mode at
+      shutdown, so leave it out if the host cannot use the bus.
+
+  "#reset-cells":
+    const: 1
+    description: |
+      0: power cycles the modem
+      1: warm reset with AP2CP_DUMP_NOTI, which keeps the memory of the modem
+
+  port:
+    $ref: /schemas/graph.yaml#/properties/port
+    description: Connection to the PCIe root port
+    properties:
+      endpoint:
+        required:
+          - remote-endpoint
+    required:
+      - endpoint
+    additionalProperties: false
+
+required:
+  - compatible
+  - vsys-supply
+  - enable-gpios
+  - reset-gpios
+  - warm-reset-gpios
+  - pmic-reset-gpios
+  - dump-gpios
+  - "#reset-cells"
+  - port
+
+allOf:
+  - if:
+      properties:
+        compatible:
+          const: samsung,s5400-pmu
+    then:
+      required:
+        - samsung,clock-buffer
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/gpio/gpio.h>
+
+    modem-pmu {
+        compatible = "samsung,s5400-pmu";
+        #reset-cells = <1>;
+        vsys-supply = <&vsys>;
+        enable-gpios = <&gpp12 2 GPIO_ACTIVE_HIGH>;
+        reset-gpios = <&gpp12 3 GPIO_ACTIVE_LOW>;
+        warm-reset-gpios = <&gpp16 3 GPIO_ACTIVE_LOW>;
+        pmic-reset-gpios = <&gpp8 3 GPIO_ACTIVE_HIGH>;
+        dump-gpios = <&gpp16 1 GPIO_ACTIVE_HIGH>;
+        samsung,clock-buffer = <&cp_clkbuf>;
+
+        port {
+            endpoint {
+                remote-endpoint = <&pcie_port>;
+            };
+        };
+    };
-- 
2.98.0

