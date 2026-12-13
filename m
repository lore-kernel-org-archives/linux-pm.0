Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797161669;
	b=XAIZrKTxTbTWId/8ISwubBuQqKDLgDitM5CEIgHPTuqJOR+tci8Bh5JV+DsqG7b6I4cZ
	 wLtbqaFSlEfU3k096VWBzqS6jDNazhR4TdLYZVF00JXBhkUcgPyQ3sAiKAXn9w4cLwv1s
	 4z2iTFEmFpIRp1JZ6leY8hXdCUoVyEDvsMNWji6d0Q457DFuaXoS+sOuYM/hp/4iwXMoa
	 DzKOCj7naI98/6Oq6CQfooqboyuSbUwi1e2onG95uQ7lXsL4sEsWtxKy0jNZPXEpNRHAF
	 3PBzXC4Kj4jKoinsJG5BIwUNuLc/xinmQsb0T9XSvnFZ4q+HHCKDoC5G5P8b3w8Px4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797161669;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vhX2McOTHpm471iuuhE06e17Hw1/6CbE/0d/P50Tr2w=;
	b=hVtXisjI9k7t4lKS+JDTaOBeVmg4yqTqMT0lgTgGPIQHGwHeXtbskdApu+O9/L1BXSxp
	 fqu9lxFsoRw8J/etjwQGISYLcdOeivvoyuH/QiQ7tAz8bXcKEtyW14wj5nH6e0XwnK+Ks
	 y0/c2RJ8zM0QBCqv5faN39+3xCMTrS5+D9m2npAUk2SbKqAn7kH1ags8FHcVaAPIMwZ1Z
	 Jr0qoIlGRxbn5mCmysweqLw9bQzexaXISnMnzD55tWlOoXGe9L3d0cyQdigS19bXpiPmh
	 LN2ytvqo0MMkL4m2YGaMsU6FywSr9MNFsg8J+gFPsiCRGT/6CGCvnrjeZHnyGGkTbNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bFdcLwk4;
	arc=none smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FE5F60A2617
	for <linux-pm@vger.kernel.org>; Sun, 13 Dec 2026 11:34:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FE5F60A2617
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bFdcLwk4
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6bc91681ccbso2672644a12.3
        for <linux-pm@vger.kernel.org>; Sun, 13 Dec 2026 03:34:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797161667; x=1797766467; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vhX2McOTHpm471iuuhE06e17Hw1/6CbE/0d/P50Tr2w=;
        b=bFdcLwk4a1wXWLJlowvMxe4SfPr8D0alay4quJaIuwHhOFxWldXtVIc/c7d/dXc4p5
         43dtNnpX35906NRWeLrOBGadgRbCXqhAgDtI41Bp6VZQdByiglPG9ASEbIjyhFoHu2vN
         Qt/wy2NmjxRaI1tkSfonvrYgtKKTZOQrjiteenEbrLl/W6bXMJQvKxLCVL/TLxJi1t5R
         yxzwEcXQcEV+shP8FuLNTBtL4kL8YMph3I1mk5qPc7bXcxl44yw6tAOkCHfDn5CSbWLR
         ajcTLSvvSnXHloWC3d3tj8yTv3pSDwMvv+TqgQvK4xaalbDxkPCIREZSTkgLQ8+9VGru
         Dxkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161667; x=1797766467;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vhX2McOTHpm471iuuhE06e17Hw1/6CbE/0d/P50Tr2w=;
        b=GJnjupD6ryBflJKOsP7BgTIcDxXs1oH+cmbOpFo29jwYChzG7sn6GDm1cmGrs/2xCf
         U/6G2UqQ6rOrK5WLFYYU8TjEN9AVAlKEZ+LQQ2lJpYAJTa4ZB0bSwvqMI+MQDF4s3DKQ
         lOJVB5ZgPdiLa6C3FwSF2E4qxpwPH1WOkOLCW+TycUHv77fkAM2UDnMW16x1tW/aQEwy
         m+xunCZMrqm0zR4DF5HxBB1i59D6+Br+pmipOUcti1QEgiHFW2aSPEddn5oEO02CuElV
         XaInHmuoQvx7G0QHZkuCJXtsah3w73S8rWjRVn8svuOs9uRxe35EePgpDU1DtDMnh0+1
         wetw==
X-Forwarded-Encrypted: i=1; AL+hErEi4/ZuULMcpz/aGsNenqRCDZ8tgDAMeMiXMpRoeMG+BzNK1KtiyU/FVl076blaOPB5ImriSzDgtg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHJd+Y3w8pwmYuJnitN7DQXP9ZYyYIgHE0lKCbLs0oTDuESUq0+
	gXXctXZPRR9aqByoXJVYQdjUlpl9be5n6tOBWl5+J3DrANk1Bdiebdqy
X-Gm-Gg: AZFdTZd5v/6KnjgJiVmibj69C+EPIRpJU6LzfdOOlwMxgjx6LLZIHcJZ8vURkWQULTq
	yUY8s45TKbH5trAnYa9pAWd4OEFlNeh3RKErLv9JjbBbwKgAmt2Fux/D0J7fDVle558JamLsBIf
	SDleAi2kAOwxQRNXgGvp3mQT3DoLKst5p1JEh5nNu8Gscc6EtGNzX7nsIwnrJ1rztbvHHwfEufx
	ZVltOmOUTIj+i9omy8O0guUMUf1ZlgTZlbjenWPcgUAL1uLJuqiQzODZd15XEUUCpjSZUDLIzNU
	wm27vrgNjSj+M+09ZAtGIOijHslb6qGv3vuYJq2xjdVgjOMYfTxM8Q7L06TbVtgxWLMIvtzmgI8
	w8/v/WXsf3LcRLbvBE50PFqw4CsitldVx9CEg7XJtNfFaLMTkf6bHOFFYU9j3/5N+PRWh5iSr6k
	ffWl/Xsb51sEIhIvlQUPfzmZZgNAaCFkCxV6TsBxpj2AzcRcxSW+8GFmlF11VKEfVFGQvNSkcuc
	PKpnpEw+o7yK/eybRfbA2VXcWC+fzdspMcuyV8GL+W248LRQV981y+FjGKsaGF3EHSxdXkBrhe4
	6c4jpJQRDh4JWwXuYg6EkWJ7rA==
X-Received: by 2002:a05:6402:2351:b0:6c3:a4be:d6f1 with SMTP id 4fb4d7f45d1cf-6c3c78ed8ebmr1429305a12.26.1797161667073;
        Sun, 13 Dec 2026 03:34:27 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c40d04b1dcsm992329a12.7.2026.12.13.03.34.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:34:26 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: linux-wireless@vger.kernel.org,
	Arend van Spriel <arend.vanspriel@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <zajec5@gmail.com>,
	Johannes Berg <johannes@sipsolutions.net>
Cc: Ulf Hansson <ulfh@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	bcm-kernel-feedback-list@broadcom.com,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [RFC PATCH 05/25] dt-bindings: bus: brcm,bus-axi: Add BCM47622 WLAN subsystem
Date: Sun, 13 Dec 2026 12:33:40 +0100
Message-ID: <20261213113411.2139181-6-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213113411.2139181-1-wafgo01@gmail.com>
References: <20261213113411.2139181-1-wafgo01@gmail.com>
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

The BCM47622 has two WLAN slices. Each one is a small AXI bus with
its own ChipCommon, enumeration ROM and power domain. The ROM uses
internal bus addresses, so ranges is needed to map them.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 .../devicetree/bindings/bus/brcm,bus-axi.yaml | 61 ++++++++++++++++++-
 1 file changed, 60 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/bus/brcm,bus-axi.yaml b/Documentation/devicetree/bindings/bus/brcm,bus-axi.yaml
index 14a59b4828b6..6aea7898e817 100644
--- a/Documentation/devicetree/bindings/bus/brcm,bus-axi.yaml
+++ b/Documentation/devicetree/bindings/bus/brcm,bus-axi.yaml
@@ -26,7 +26,9 @@ description: |
 
 properties:
   compatible:
-    const: brcm,bus-axi
+    enum:
+      - brcm,bus-axi
+      - brcm,bcm47622-wlan-axi
 
   reg:
     description: ChipCommon core registers
@@ -47,6 +49,9 @@ properties:
 
   interrupt-map-mask: true
 
+  power-domains:
+    maxItems: 1
+
 patternProperties:
   "@[0-9a-f]+$":
     type: object
@@ -57,6 +62,30 @@ required:
   - "#address-cells"
   - "#size-cells"
 
+allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: brcm,bcm47622-wlan-axi
+    then:
+      description:
+        WLAN subsystem inside the BCM47622 SoC. The enumeration ROM uses
+        addresses of the internal bus. The first entry of ranges maps
+        them into the CPU address space.
+      properties:
+        ranges:
+          maxItems: 1
+      required:
+        - ranges
+        - power-domains
+        - "#interrupt-cells"
+        - interrupt-map
+        - interrupt-map-mask
+    else:
+      properties:
+        power-domains: false
+
 additionalProperties: false
 
 examples:
@@ -100,3 +129,33 @@ examples:
             #gpio-cells = <2>;
         };
     };
+
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/interrupt-controller/irq.h>
+    #include <dt-bindings/soc/bcm-pmb.h>
+
+    gic1: interrupt-controller {
+        compatible = "arm,cortex-a9-gic";
+        #interrupt-cells = <3>;
+        #address-cells = <0>;
+        interrupt-controller;
+    };
+
+    pmb: power-controller@80320100 {
+        compatible = "brcm,bcm47622-pmb";
+        reg = <0x80320100 0x20>;
+        #power-domain-cells = <1>;
+    };
+
+    axi@85000000 {
+        compatible = "brcm,bcm47622-wlan-axi";
+        reg = <0x85000000 0x1000>;
+        ranges = <0x84000000 0x85000000 0x1000000>;
+        #address-cells = <1>;
+        #size-cells = <1>;
+        #interrupt-cells = <1>;
+        interrupt-map-mask = <0x00ffffff 0>;
+        interrupt-map = <0x00001000 0 &gic1 GIC_SPI 47 IRQ_TYPE_LEVEL_HIGH>;
+        power-domains = <&pmb BCM_PMB_WLAN0>;
+    };
-- 
2.56.1

