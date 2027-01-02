Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798883597;
	b=C/Fsr8EChBQImckF4tRvAsyfuc26hMnsHfgaWKUWjGSZ6fMyeut70DVy9S4eQFHqfuqD
	 QtXGiRXA1KAj1h/dqq8uyi6yNoNOUltp3KkWzqUHc4tZuQFBIg91QaRCwNUvdNckMhlRd
	 loOT5CACjEdHi7efRQNToVd8ovHXL+udGbhCte10aAIZzQtOPgtGNrro+KjyHNwj8oao0
	 WzdPMwMt+0orD/oAlvXSKb3HF/jkjyHTlwwAGaRCJP2eKwlilkwM/63ZcwFZxsUcbdIBT
	 5wy2aVes/N6rquA4EOyfX2kuJ25OYQimnrxVeM9baDvKB9KbsQO481lrn3l+YZsB8AQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798883597;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=TnwP+F08v9t4HnXKLEhbDxKUbOHOb47Ql0hlrXfnMk0=;
	b=f49b0qTCQIkmEx3/apX45tcZLFvaYZzAUY9AqzjxLIS6SKjtfh0pqgtedatKNwTW5VMo
	 L0vKYYOVbR9deUO+k3iCkQEJKLxSkZ8BoODdd1iUWJA3dpzfEs9SkdIt4pd4oiZNdA2zS
	 wHe2Co3T4RAy9R5KEMkiFl9xz+oOVreAU4ayWWWAEpH/pFevNRwEdSYmKykV6hbZjKrgE
	 P0pLUt2frWffYbgXHCQzu5VIp2U8CRZIjQuDe4o/UlkJUbNVr5O+LuWH8XdaSZg6W9PYU
	 w275JDkU6Z7fGpF3sFXPwln/nP9FomfOye4YjphRKQo+PTHdb9e8CvXjRGtghH9MM5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Tx/Mh79Q";
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EABE606A684
	for <linux-pm@vger.kernel.org>; Sat,  2 Jan 2027 09:53:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EABE606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tx/Mh79Q
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4f16b711e33so3381316f8f.2
        for <linux-pm@vger.kernel.org>; Sat, 02 Jan 2027 01:53:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798883595; x=1799488395; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TnwP+F08v9t4HnXKLEhbDxKUbOHOb47Ql0hlrXfnMk0=;
        b=Tx/Mh79QUd/SlmKjjlBvRkdBJtp68DZzSlEtEuf+iYD/DsIKQtprN7jKwMcwi9Il9Y
         ZfLrixovV5q6BuxYFU/S49IuQgxvJQo4pHev/lirsIPgiYe61+Hf+t4hwacekOBQkN8C
         AT3wPdRIPOcU4oIRCwQPd6dmM2PfKagY7l2niatBkyNo/0n9FzjnZ5OdCetbDK5vqaU2
         Bt+p1UxSn83hzYwauRQndj3Wt/RS7VZga1yDq1mtjdTJQlPAMhPssBkEbQGb9D6olfqg
         ylY9y4KKlYXRvViU/TCxt/hmlb4/iowPDmh8YhyR11tVk3J6eXXJgLqViLis4H5dNYxg
         mfFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798883595; x=1799488395;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TnwP+F08v9t4HnXKLEhbDxKUbOHOb47Ql0hlrXfnMk0=;
        b=vbc6ryilDnV5ovOdHeFMr8GArjxrsCWf8RtWC7pLoAarykFiO+amI/Zv9/JxKWry4X
         Rnq66I64uS3pnPCmb8Ew7OFQ0oZB814bd3El2lKoByLdz97H8uyirD8akoYHykvjct4V
         MeGq1mTwmwxYudb6pyIECxwR8hhC9o81HTTG56zKkbVCea0ROCS+AzkDTYfwEEEGT8kN
         CxNMHksqIiLu7Lu+1NuqPznCFkqHv6dJjqpNXgROp4gCdMIxgNgXJe0uzFL4/9+NEwKK
         a87r2cbhdW4GYikDbzU4VqaR5wks2G3p6bflk1n47xQDbO/4UFuNm68jcJsN15OlNCG8
         5MEg==
X-Forwarded-Encrypted: i=1; AL+hErFhHZTts1pwsjgINcX4fu+JvY5i9YupzWjXej6X3WznA2ykv+6fx0jDLgkbOFN1WSRo5D0B0Pr6lA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFN/5yObRA73tB5dzLDTXdc1juSpXKZHe/YcsdMslS1MRAbiojf
	4MgntWdFyNOBuLKwE0as90a/oQYbBu8KLHlRR3M8nUJ07aDsScmWkp6+
X-Gm-Gg: AZFdTZdU28gUr9IKN6THQ+3pq/WtCXT9QjLj9UBRaREGS23F/SMe3Sksn3QPl5uanwS
	9IwtNl8VGO2IDf/5S4sp6MSfihtIbMiWJT9xygyUHNb9gwGPQCBNmAiI3fP8Y3Xbcm2dsXKuHuy
	PzzbkpPZfpmetuq+z3ZTaHPAxlcIMIradWJOeRQ1ZhFyb4W8IKsW7sA38hABB5P5Dv0GJBHTvTp
	D1mPtVPmSp4N1x8knlvEJvYKct0xmxp4cFTkXLOg92KgdRBZ3H5zwGYHqc23YIXi9bsxXkYAMar
	6sLFUKORWWo+KCFk5S4ifjY4Xg3QBgZUspMIx/oIqfbVSvNxCu6sttL/8pTD0j8KsCKQIud5Uvt
	/ayX04l/0VPOtZi9LHnN/2I3KoUCQbUpKEXAlUXZEF53fRYvzPsHJi+OLoVjaIIbpYgaDI+O7nd
	3g2UJq2mmnPuwBjiMsCo0ihsfHoFbftIidPv+BzewpUoMi59DZnzI0WY1gQ6dpnpr/uGN8TPhCb
	6TafTnggYryvGDYkPA+wtKDYWMaGgtlX5s53d/KsBAssLORZgfK3wIb0nZziFcN3p5verAaGwAF
	ARdCAL27fTsQnHb6t5OIEhICulAK3XS5EvQR2szctYfi7EnS5AU5hYstcTNB
X-Received: by 2002:a05:6000:4541:b0:4f1:6fe3:2066 with SMTP id ffacd0b85a97d-4f16fe3220dmr14010353f8f.22.1798883595418;
        Sat, 02 Jan 2027 01:53:15 -0800 (PST)
Received: from [192.168.0.2] ([197.250.82.197])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef9d2c7288sm84163133f8f.58.2027.01.02.01.53.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 01:53:14 -0800 (PST)
From: =?utf-8?q?Stefan_D=C3=B6singer?= <stefandoesinger@gmail.com>
Date: Sat, 02 Jan 2027 12:51:27 +0300
Subject: [PATCH v3 1/6] dt-bindings: soc: zte: Document zx297520v3 socsys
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
Content-Transfer-Encoding: 8bit
Message-Id: <20270102-zx29usb-v3-1-2faf7ef5fd8f@gmail.com>
References: <20270102-zx29usb-v3-0-2faf7ef5fd8f@gmail.com>
In-Reply-To: <20270102-zx29usb-v3-0-2faf7ef5fd8f@gmail.com>
To: =?utf-8?q?Stefan_D=C3=B6singer?= <stefandoesinger@gmail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
 Lee Jones <lee@kernel.org>, Ulf Hansson <ulfh@kernel.org>, 
 Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Agustin Santiago Isasmendi <isasmendi.agus@gmail.com>, 
 Navid Ghahremani <ghahramani.navid@gmail.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, mfd@lists.linux.dev, linux-pm@vger.kernel.org, 
 linux-phy@lists.infradead.org, linux-usb@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=8052;
 i=stefandoesinger@gmail.com; h=from:subject:message-id;
 bh=x4rY7JnopAxJSQSe3ATd8N7/CBBEx38mZGczJ03vQjI=;
 b=owEBiQJ2/ZANAwAIAT0TvMhUTxoiAcsmYgBrOMi1+XcXnAXwPbp+/Z8yEMMep3g1y1cCRFqqj
 eOqJg1x4ceJAk8EAAEIADkWIQRDFvS2qgVbJ5UyXWw9E7zIVE8aIgUCazjItRsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDIACgkQPRO8yFRPGiI6/g//QuwfcHREu/gcsGyHT/nrVZbEncW1vrA
 g4oIfbdd84/md1i7t3fa7FhWQeL7eDrO8lSXgPqe+ixLdpe1wfj2+XFM+HBYM7e8MmjQZxn+YQd
 shLBgyT7CGOnTtVrjEkD3/g2nDFgOS2VGyOgiij6QnpT5yxWQyqjhkILF02nPFfN4UuEHSK9NWA
 H8j4n46MTcgivcpOgvM54EhNk3ZSAxrXbkcFbczS11v7kF3PymIyyzXZ5HGUlj7gk86i1A/GiFS
 iJX6smw8FW9tpk28PcdDvtcUaITj+7P2XxizhNStt3HPnBGdXcrCSsXWRtKumlOuU6TjpdzgbSf
 alGzHVKh7PvOWMsYEe8Vt2iawTJhZYnDJTd4k+KNIPe1PSXrbcbI41mj59/k6NMlj67nccIAAZs
 sdXiQwI/SFz5T/Y7Ptun9UJRHxvumdyH6BWgHsN9/7d5N9t4UjQGBbt76cCD7rLGpxEwipAR/XM
 unEFkiR8tDoF3usKJLMl9J4BkwgQ8C3e/V29v/t9L1l83x2YVqsROE9+J3Dp7QWd6gn0BH5rafK
 w04cjijs3o2hSe093Dbb1oDkdzqqXmimeF9bNaPASG83NLesBqqudBWhj8wAQD2ESmEa/M42Wm1
 5H9Gk0x48cRKv0T4OnyYyX0sRzOEGty1AjdqgNT2KZBQ/U1bF/F0=
X-Developer-Key: i=stefandoesinger@gmail.com; a=openpgp;
 fpr=4F9C2C8728019633893EBBB98CB81F9A72BBA155

The best way to sum up this controller is probably "misc". ZTE probably
put everything they didn't bother to put in its own mmio area here.
Documentation in ZTE's sources is very sparse and even the blobs only
touch a handful of registers.

The controller contains power controls, resets, DMA multiplexing,
auxiliary USB phy controls, i2s controls, the proprietary DSP boot
address and many others.

For power controls I could confirm that the USB/HSIC and a GSM-related
controls work. There are 5 bits mentioned in ZTE's kernel though and
there is a second register that is used in a very similar fashion by the
LTE blob.

For the Ethernet PHY reset register there are 5 settable bits,
but only one of them produces an understood effect. I am using
reset-cells=1 because it is likely some of the other bits have an actual
meaning.

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Stefan Dösinger <stefandoesinger@gmail.com>
---
Changes v1->v2:
- Add include/dt-bindings/power/zte,zx297520v3-socsys.h to MAINTAINERS
(Sashiko)

ZTE uses the name "SOC_SYS" in their downstream kernel. I am not
particularly thrilled by that name, but couldn't come up with a better
one yet. I am open to suggestions

I do not want to commit to exposing the GSM related bits as power
domains just yet, so no handle for them is defined in this binding. They
are inside the RST/ISO/PWR registers just like their USB counterpart,
but the PWR bit does nothing and the client driver will have to assert
and deassert the reset to wake up the hardware. This is easier to do
with a reset controller than a power domain. The ISO bit kinda works
though, so I can't just pretend they are standalone resets.

The hardware behind the GSM bits has a self-arming watchdog. After
2.5ms it puts itself into a broken state and can only be recovered by
asserting and deasserting the reset in socsys. Like almost everything on
this board it is enabled on boot, so the client driver needs to assert
and deassert the reset before touching it.

How much documentation is appropriate in the binding .yaml? I want to
document the identified registers *somewhere*, and since the yaml lives
in Documentation/ I put it there. I do understand though if the Linux
kernel doesn't want to be a backup SoC datasheet.
---
 .../bindings/soc/zte/zte,zx297520v3-socsys.yaml    | 100 +++++++++++++++++++++
 MAINTAINERS                                        |   2 +
 include/dt-bindings/power/zte,zx297520v3-socsys.h  |  11 +++
 include/dt-bindings/reset/zte,zx297520v3-reset.h   |   2 +
 4 files changed, 115 insertions(+)

diff --git a/Documentation/devicetree/bindings/soc/zte/zte,zx297520v3-socsys.yaml b/Documentation/devicetree/bindings/soc/zte/zte,zx297520v3-socsys.yaml
new file mode 100644
index 000000000000..094409c72333
--- /dev/null
+++ b/Documentation/devicetree/bindings/soc/zte/zte,zx297520v3-socsys.yaml
@@ -0,0 +1,100 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/soc/zte/zte,zx297520v3-socsys.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: ZTE zx297520v3 SoC miscellaneous system controller
+
+maintainers:
+  - Stefan Dösinger <stefandoesinger@gmail.com>
+
+description: |
+  This controller contains registers controlling numerous components of the
+  zx297520v3 board. It is poorly documented by sources available from ZTE.
+  Information about it has mostly been deduced by experimental testing.
+
+  The device contains power controls for USB and at least parts of the GSM/LTE
+  stack, a reset control for the Ethernet PHY, DMA multiplexing, I2S controls
+  and additional (beyond power) USB PHY and controller flags. To round it out it
+  also contains a flag to bring up the SoC's Cortex A53 CPU in arm64 instead of
+  arm32 mode.
+
+  The "include/dt-bindings/reset/zte,zx297520v3-reset.h" header contains reset
+  defines for this device. "dt-bindings/power/zte,zx297520v3-socsys.h" contains
+  the power domain defines.
+
+  The following registers are mentioned in ZTE's kernel and U-Boot code dumps:
+  0x0:
+    Bit 23: Boot ROM and sram2 remap
+  0x20:
+    Bit 13: A USB control "USB PHY COMMONONN", but without noticeable effect
+  0x40:
+    A mailbox system to read DDR mode registers
+  0x60:
+    I2S configuration
+  0x10c, 0x110, 0x114:
+    Power domain controls: RST (Reset), ISO (Bus isolation) and POWERON. ZTE
+    names devices "RAM", "DSP", "EDCP", "USB" and "HSIC".
+  0x120:
+    DMA channel multiplexing
+  0x150:
+    Ethernet PHY reset
+
+  The following registers are used in ZTE's power management and LTE blobs:
+  0x14:
+    Likely the ZSP rproc entrypoint
+  0x180, 0x184, 0x188:
+    Likely more power domain controls for LTE hardware
+
+  The following have been deduced by testing:
+  0x20:
+    USB PHY and DWC2 controller controls:
+      Bit 0: Force PHY into USB 1 mode
+      Bit 1: Unknown
+      Bit 2: DWC2 controller endianness
+      Bit 3: DWC2 DMA endianness
+      Bits 7:4: PHY clock adjustments
+      Bits 9:8: PHY electrical configuration. Setting them both to 1 allows
+                operating in host mode.
+  0x24:
+    More USB controls of unknown nature
+  0x2c:
+    HSIC controls mirroring the USB controls in 0x20
+  0xbc:
+    A53 mode controls. Setting bit 0 enables arm64 mode, others have no observable effect
+
+properties:
+  compatible:
+    items:
+      - const: zte,zx297520v3-socsys
+      - const: syscon
+
+  reg:
+    maxItems: 1
+
+  "#power-domain-cells":
+    const: 1
+
+  "#reset-cells":
+    const: 1
+
+required:
+  - compatible
+  - reg
+  - "#power-domain-cells"
+  - "#reset-cells"
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/power/zte,zx297520v3-socsys.h>
+    #include <dt-bindings/reset/zte,zx297520v3-reset.h>
+
+    syscon@140000 {
+        compatible = "zte,zx297520v3-socsys", "syscon";
+        reg = <0x00140000 0x400>;
+        #power-domain-cells = <1>;
+        #reset-cells = <1>;
+    };
diff --git a/MAINTAINERS b/MAINTAINERS
index a6474e59d1e5..59fa7f469530 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -4062,12 +4062,14 @@ F:	Documentation/devicetree/bindings/arm/zte.yaml
 F:	Documentation/devicetree/bindings/clock/zte,zx297520v3-lspcrm.yaml
 F:	Documentation/devicetree/bindings/clock/zte,zx297520v3-matrixcrm.yaml
 F:	Documentation/devicetree/bindings/clock/zte,zx297520v3-topcrm.yaml
+F:	Documentation/devicetree/bindings/soc/zte/zte,zx297520v3-socsys.yaml
 F:	arch/arm/boot/dts/zte/
 F:	arch/arm/mach-zte/
 F:	drivers/clk/zte/
 F:	drivers/mfd/zte-zx297520v3-crm.c
 F:	include/dt-bindings/clock/zte,zx297520v3-clk.h
 F:	include/dt-bindings/phy/zte,zx297520v3-topcrm.h
+F:	include/dt-bindings/power/zte,zx297520v3-socsys.h
 F:	include/dt-bindings/reset/zte,zx297520v3-reset.h
 
 ARM/ZYNQ ARCHITECTURE
diff --git a/include/dt-bindings/power/zte,zx297520v3-socsys.h b/include/dt-bindings/power/zte,zx297520v3-socsys.h
new file mode 100644
index 000000000000..fb54e5deea2a
--- /dev/null
+++ b/include/dt-bindings/power/zte,zx297520v3-socsys.h
@@ -0,0 +1,11 @@
+/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause) */
+/*
+ * Copyright (C) Stefan Dösinger
+ */
+
+#ifndef __DT_BINDINGS_POWER_ZTE_ZX297520V3_SOCSYS_H
+#define __DT_BINDINGS_POWER_ZTE_ZX297520V3_SOCSYS_H
+
+#define ZX297520V3_PD_USB	0
+
+#endif /* __DT_BINDINGS_POWER_ZTE_ZX297520V3_SOCSYS_H */
diff --git a/include/dt-bindings/reset/zte,zx297520v3-reset.h b/include/dt-bindings/reset/zte,zx297520v3-reset.h
index b21d5901a7b9..7146e479695a 100644
--- a/include/dt-bindings/reset/zte,zx297520v3-reset.h
+++ b/include/dt-bindings/reset/zte,zx297520v3-reset.h
@@ -59,4 +59,6 @@
 #define ZX297520V3_TIMER_L11_RESET		16
 #define ZX297520V3_TDM_RESET			17
 
+#define ZX297520V3_ETH_PHY_RESET		0
+
 #endif /* __DT_BINDINGS_RESET_ZX297520V3_H */

-- 
2.56.1

