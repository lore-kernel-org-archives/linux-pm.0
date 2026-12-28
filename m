Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798469703;
	b=kb+eLnVL92aoWARhDVgwV96QQ4NvOaQ4taMZPVQ4PSjN0+3Ae0D0uuLzMO5lzlDJ8eJn
	 +0dCKIUPBLiIs8Zt3X/oneAIDSr4ZgcNU3BPdYUcz5C1Ks+bP6wZ588SpHjhc/au0/B0b
	 yxt0KvDyoaz7vC/EKcEx8JTljJP+EQnLPzkmFBikcbhzOy09Jss5wrEmUl8pH0nUJWMuF
	 n6G/OCfRWjlqsv6Tw3Z0Kja7p+7V9s/X+J6Sy+whOnwhmoXjLiuX2OVzujy3R9nxK77Xv
	 3WPmf1g5S0RtZlA0rVHIIxfNmDmZIjf1c1gyXyEnRf7X90LEXDb5hbhDUM9cMY34RnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798469703;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TwKWfSrgNcAAY+cFq++LtomArDmr/xer8vj79kjg0Zo=;
	b=jDuIMUYwPXuT2rzcPesxaAYVYWJs/ps8B8h9Q4tpo9H3gaXjxSCq0+ifvAYQnRUiZ0YJ
	 hKlW+9JhQhTQbAUs0yOxztMalLLAI+GIYZMQ21YnODRbFAJbt7EUdXaxiK5UD/N+uVxFA
	 96bp5EMj71cgNu4sShV4Z40PQzreZnHeZ0RXLLLpMVCiUKEucGen7ZXnNmMuW6Jlp5dyy
	 K8QA9E0/PoafWT91EQxfn4DGc+rkGSzBw/TPRW7JLd11PcF6Ooko2dS3FAN8h3lEJXlkn
	 1wzhb+ypYnCor8tmShpkjdAjdt21elWJgeVj6GONZVl3N5NAobjb9k5jEm8BTfMOGyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eRVZYocg;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27BA7606A6AB
	for <linux-pm@vger.kernel.org>; Mon, 28 Dec 2026 14:55:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27BA7606A6AB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eRVZYocg
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3bc6a363646so742805a91.0
        for <linux-pm@vger.kernel.org>; Mon, 28 Dec 2026 06:55:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798469702; x=1799074502; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TwKWfSrgNcAAY+cFq++LtomArDmr/xer8vj79kjg0Zo=;
        b=eRVZYocgdxRlHntVgC+CR3MximaM+wivsd0G0lHMsN07UDprhguq1ldwcHNZ+TBCI4
         u7YS/soPj0jWx0/Mb2nfbLJNoIjH9rhEi0MXFO7815xa2KIFJHm7fkEckOjR9OQBf35M
         iJHb1ajdEDDXm6YZUlZ+XH3eRG7hSjXHnhQ8ZV/5yC5Ex9sCbAzuFHXPkewfhie5cDgK
         rhkZaRPY63Np33He/pin++LllAVN9ZQcwyj13YYiHaQYw6KEfG/s8if/ygzd17KjaHI4
         pmJhibagb3Lovm6cZ64ehpt7ITLwczdna0yPsURmb4exNyEdKlcsGA6ToAffGGEPUO+1
         07nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798469702; x=1799074502;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TwKWfSrgNcAAY+cFq++LtomArDmr/xer8vj79kjg0Zo=;
        b=V/J1KgQRH40/6xK6OuqVIye19aEpVVbMgTKDvMX1rk08JXfgz6xdXUPLxrHmLx4ppM
         uPsqVST+IdKhPaG4JTrFOgPEO9gTbbhfXMprV3QUrSqv1hmj9fJmedqdCcz+m73zjLuU
         oBkmHg21UfdOHlBi8vwxfYSbZkNkyeP2nmO5rups2KbqwVTA9zhW5v3MDruzQci6On5v
         3RQwy8g/5/uATasQWlpH2/VA+rNTbb3BkZ9QyAs4lFN4Ed1ofoPvq/Q9oLhiCYn6QS5q
         eFNUbg+9Hno35i68jJl3AnOAiWPy7RER+ibw6urS0b1mQnoQbwUYfHepoSg3rKS/wjpB
         Zygg==
X-Forwarded-Encrypted: i=1; AL+hErGeAiwfRX7FuYoSXnO35R4RDei+oZdN/wNug4W0UPvwrDz+on/ERES3S8ei7cRAC30320DexiRIHQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFBTzQzQZXwM6MZOwIeBLUvA20NUzH8flJd0sGjCs73UObA45NQ
	F10svThqzG8JRJEItZTvgTsid1rxLlqIE8iulTQVQdOk4NgED2+LXins
X-Gm-Gg: AZFdTZcgj4CtJXF6QRbWwd3tNugmYrjhyEFYYkyoKccwuQgpKTy8JJO+MrEBkofLxEj
	AI+jxpYJja+Mh4wGCwAjvAQjeCEsIp559s2uahG0Jl+UujM7+hSY0b9xXmowCJpIE1TelICqeoc
	nHp4vjlZ0CoCLbq6wDiX0iYhI0ZcteOZ1MPu3FC0r5aJ05PycDdxgAkoVrKS1EPd46IsMK37PBR
	FQ7qpCAdZwz18uJA7LFntA0sDQ7SbNULSVmh7+yPjHejp5oSju8Y3KxLy+okrDhW9zfGDSAIc/j
	3hAb4CqHKy3NM77Y+i/nw2tq/LkhqhRR3eWJ+LjixtWstpGd0GiT2R/Sctl/0s00B010P4Zhau/
	4IZ9WFWGF491HwdLGiEbx9WsBALE4MMxsFJNWWluHpkKnC1bBGxKQXXMWXqsEwnkYIOwryJ/D4E
	yDV8UXWYO15vijI1jj2scVM4lVHQ1d0EhpzLrV2l+PHleX9wVclsxYlsGGUXxWd3HcTujXxVHuF
	OMeL5rpZiyhVROPqYtOG7rKyoi4svpH+lej//NBG9a2+JSWg5RV2aHw/xCPpWarQI4WzcjaRraP
	Xu2Q6h3uX7NeOzi4wYmOSjiiu7w0XWbEAB30KngkNMEmgF032qfrxq5EqgLA22wlCflg9MA=
X-Received: by 2002:a17:90b:1dce:b0:3bb:ac72:12de with SMTP id 98e67ed59e1d1-3bbbb458ceamr15435150a91.15.1798469702458;
        Mon, 28 Dec 2026 06:55:02 -0800 (PST)
Received: from duge-G3-3500.taila331c7.ts.net ([138.199.21.229])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcad1da1bfsm259912a91.3.2026.12.28.06.54.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 06:55:02 -0800 (PST)
From: Jiayu Du <duge1256@gmail.com>
To: daniel.lezcano@kernel.org,
	rafael@kernel.org
Cc: rui.zhang@intel.com,
	lukasz.luba@arm.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	dlan@kernel.org,
	troy.mitchell@linux.spacemit.com,
	pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	p.zabel@pengutronix.de,
	me@ziyao.cc,
	linux.amoon@gmail.com,
	shuwei.wu@mailbox.org,
	ipedrosa@redhat.com,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	spacemit@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Jiayu Du <duge1256@gmail.com>
Subject: [PATCH 1/3] dt-bindings: thermal: Add SpacemiT K3 temperature sensor
Date: Mon, 28 Dec 2026 22:54:32 +0800
Message-ID: <20261228145434.47765-2-duge1256@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261228145434.47765-1-duge1256@gmail.com>
References: <20261228145434.47765-1-duge1256@gmail.com>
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

Describe the K3 on-die temperature sensor controller, its seven sensor
channels, two clocks, reset and NVMEM voltage reference calibration cells.

Signed-off-by: Jiayu Du <duge1256@gmail.com>
---
 .../bindings/thermal/spacemit,k3-tsensor.yaml | 83 +++++++++++++++++++
 MAINTAINERS                                   |  5 ++
 2 files changed, 88 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/thermal/spacemit,k3-tsensor.yaml

diff --git a/Documentation/devicetree/bindings/thermal/spacemit,k3-tsensor.yaml b/Documentation/devicetree/bindings/thermal/spacemit,k3-tsensor.yaml
new file mode 100644
index 000000000000..17eeeb125136
--- /dev/null
+++ b/Documentation/devicetree/bindings/thermal/spacemit,k3-tsensor.yaml
@@ -0,0 +1,83 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/thermal/spacemit,k3-tsensor.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: SpacemiT K3 Thermal Sensor
+
+maintainers:
+  - Jiayu Du <duge1256@gmail.com>
+
+$ref: thermal-sensor.yaml#
+
+properties:
+  compatible:
+    const: spacemit,k3-tsensor
+
+  reg:
+    maxItems: 1
+
+  interrupts:
+    maxItems: 1
+
+  clocks:
+    items:
+      - description: Core clock
+      - description: Bus clock
+
+  clock-names:
+    items:
+      - const: core
+      - const: bus
+
+  resets:
+    maxItems: 1
+
+  nvmem-cells:
+    items:
+      - description: Primary voltage reference calibration
+      - description: Backup voltage reference calibration
+
+  nvmem-cell-names:
+    items:
+      - const: soc_rtemp_trim
+      - const: soc_rtemp_trim1
+
+  "#thermal-sensor-cells":
+    const: 1
+    description:
+      Sensor ID, 0 for SoC, 2 for VPU, 3 for GPU and 4-7 for CPU clusters.
+      ID 1 is unused.
+
+required:
+  - compatible
+  - reg
+  - interrupts
+  - clocks
+  - clock-names
+  - resets
+  - nvmem-cells
+  - nvmem-cell-names
+  - "#thermal-sensor-cells"
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/spacemit,k3-clocks.h>
+    #include <dt-bindings/interrupt-controller/irq.h>
+    #include <dt-bindings/reset/spacemit,k3-resets.h>
+
+    thermal@d4018000 {
+        compatible = "spacemit,k3-tsensor";
+        reg = <0xd4018000 0x100>;
+        interrupts = <61 IRQ_TYPE_LEVEL_HIGH>;
+        clocks = <&syscon_apbc CLK_APBC_TSEN>,
+                 <&syscon_apbc CLK_APBC_TSEN_BUS>;
+        clock-names = "core", "bus";
+        resets = <&syscon_apbc RESET_APBC_TSEN>;
+        nvmem-cells = <&soc_rtemp_trim>, <&soc_rtemp_trim1>;
+        nvmem-cell-names = "soc_rtemp_trim", "soc_rtemp_trim1";
+        #thermal-sensor-cells = <1>;
+    };
diff --git a/MAINTAINERS b/MAINTAINERS
index e0af83ecee37..b852a90873a0 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -26531,6 +26531,11 @@ S:	Maintained
 F:	Documentation/devicetree/bindings/nvmem/spacemit,k3-efuse.yaml
 F:	drivers/nvmem/spacemit-k3-efuse.c
 
+SPACEMIT K3 THERMAL DRIVER
+M:	Jiayu Du <duge1256@gmail.com>
+S:	Maintained
+F:	Documentation/devicetree/bindings/thermal/spacemit,k3-tsensor.yaml
+
 SPACEMIT RESET CONTROLLER DRIVER
 M:	Guodong Xu <docular.xu@gmail.com>
 L:	linux-riscv@lists.infradead.org
-- 
2.43.0

