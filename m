Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798898721;
	b=x14VZWmyYbzQTi9CQveFr6ZITjng2Ghmpt0ksG5dev5TjQIIgJIcjgyfWr79QBMpNET2
	 eSsPSWWeiC+LBnTDjuIbTNFxnA4FRO0B0DVXja4kP8Ho6RyiwWcBSZZapX4zqS2jWyH8N
	 4eyZ3X6fJiGIj0RUhKIZUU5CEsq+UbgDJlRYw3Cl2CMRCPZQUkGCVTz9OU8oTvxHZxmGT
	 Vfm8oKHJFPkZz8pMobel7YQqKJ14JK81dXsNh0ICNX1Y6QNM1xQV2d7Zo5fVFNShOGac8
	 jJ2ocAXT6qjf+cIu00mCue9J7zEuUkrvd5Ox6Mp3CYaUH48F9cPbTdeP8zS2uhg87uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798898721;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=U9G1h+t1NNyp0CdRuv/f3ejGaTsQOVqt7rDka0EcL2I=;
	b=Fx4pZJDkXoBrFFuiS5fsOHP9Tg28h7ooFK/vfdglu6WxsNritscxfmyj6yF9RwHoeC/J
	 DHsYHqgmJUiNe1QNoUfbXwKoD+1A1T1PKO9GVnRme4fi/iQz+uSIXUuHRYCIXx0XuFTHT
	 MRc2toMODAcnWD9s1on5YeJbmKjZkZDG5LiLZeUmYxKvS0Kp9epwFby5Fsh5j3sXMJxXz
	 Vh19OUaVX+Cst620j0pj38RHtW4ug9boU/vBhtdBIk3pxEISklUQyXgKOdmL+hUBtnjpd
	 U9mgG3mtyKzgguNLJ54CcvUAwZxB5tF3h3jIxBKg0PC+MYlDcSum5CttwyVrsJbdCcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vac9r8yt;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61C8A606A688
	for <linux-pm@vger.kernel.org>; Sat,  2 Jan 2027 14:05:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61C8A606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vac9r8yt
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f7726a6457so42399525ad.2
        for <linux-pm@vger.kernel.org>; Sat, 02 Jan 2027 06:05:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798898720; x=1799503520; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U9G1h+t1NNyp0CdRuv/f3ejGaTsQOVqt7rDka0EcL2I=;
        b=vac9r8ytBIjerwC7/l1NxACNePv0pU7T8Og2tJxhRt/rPInonVgt7ufxz6Zq99E35G
         c0g8o+OqmrdYwCsEwQiu9gOe3D+zUXc6OqdaG3q2oZUv4xD8xHSEeu+QYmryvWMxn9Mq
         lWDu192EWMoQolFBT/gpfkZoTiCiUfvHdIPdRICB+xWMS0MNB/vgG3abg/lO4GFNtV98
         ByJMHC4tAn5pDuz7lGG7QHtG5zt9onfG2GCJok70BnhTS88ttCiwNbnc3tO6/w0dBkQ9
         AVuYYxdMyQoORRla6bsTs//u/krWujMAo6s2tK2HbdYmbd301/SqzfUoJkgFzUh9meQi
         a/jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798898720; x=1799503520;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=U9G1h+t1NNyp0CdRuv/f3ejGaTsQOVqt7rDka0EcL2I=;
        b=zSJ7k5rDZhy04OCYs/vq3eMBxnjIvoEdfJmSNA1iR0s38pONFrcO8uQhHNz+FWfiJx
         CSQSxkNXZTX90bDtJQXKQB6UE9thjP5o416iTig2nzPDs5omFVkqeqJLp3etrDeNDJIC
         boETEpjKekN/eIJj4QTy+TSiW86pbkqV9wxqXINm6PxQdTXInc9DEHhd8BWZ3b6AxYiG
         h/mGxvJaWZVpEtFtSkYDnAUdPODR8eWVa3GmvlQLFDssmibtKoeDgtJpFlwa7rqVis60
         hAC1DqzuNKBOrC/tW9qL8DpDfQij2ajDfiX0Sg6XzXd1oGUyqYaJK0jFwULGglixh/zs
         2nLg==
X-Forwarded-Encrypted: i=1; AL+hErGJNv9NBcW/FNvageHxQOELDp1lUmcP6+parduaZQIZ9a1Zxvb9wj3m4+2oB6nmake7lLvN3HSbKA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFZLdVhQNhGSv6x3LCwOgD2p1qRJvDSjDgW2YlPXmy2h/qSvY2A
	JjGcy58sEkaWRBuST60/LzZEZd0Wdc7/t6sVLYpi0FQhrl7uX2TkTh4e
X-Gm-Gg: AZFdTZdHDJJkKaxZXHZQY421jM+2qsMYxwaqxL4HcGCrT3y2q43j04a/1DH6gG2iAbw
	oJtJYYY+EZDLaTJv1+QH/rrupPLncAvZCJchBHhgBmDG9pyaoH0vpFfXN15v649JCQRHOwlrAVJ
	umaThKR+aVXlpIQ+XfoFdbG4meIxzmkHKEATNPkmi9U0GkgAc226d/EtRKfQZIGOxpd+cHTL7kr
	v7OCNhzPNUVVlvX+e/b+gYRrqvvCejFk2lrnK8J3zL56loSzOvN2O3U4l3z85syU/2PC0ferRFz
	QrRwOkjl+imwnsjzzP/TiGDDGKXdc6PtzgmzTa7ePxg57HJjzCnG566GkU4jlpQm9KKXoTMX66m
	IqzlVwXNyuCW9FtjPqm9nsk5rWeJiWFCltg61t/lAkNYCeK9lsWW4WJdwGx1FqpJ6h/SEtNSmnq
	4+Z4PJg04eqQj3cVZhjCBLYXzIeOV9e9GTuFZ69Ag4FZ1D/SMMVp4nc3j+13gGEnlo3aWuNZbO9
	AN4Z/vs3Z91XQS7gODrSyHp9QhabH7AGXT5REvETZtX8ji8KXg/CWrVpklCcJM2tElSjZn2tUMr
	jek9wBZp+nTbBu2M14xJCtuuVRAxyGJs4qg1BiFrJiiZUznrjP4CtndRgUWE2D7MY/CmxZ98R3I
	QRDboQVLCHWW9UfJ+kFYbH6NKAi1sRlIaW7OveedV3ngUH9KhdA==
X-Received: by 2002:a17:902:e84b:b0:2e9:5714:608b with SMTP id d9443c01a7336-2f7722c9b9dmr288973445ad.34.1798898719467;
        Sat, 02 Jan 2027 06:05:19 -0800 (PST)
Received: from acemagic-m1.lan ([2401:7400:c804:b668:6336:cbd8:5c5c:5bf9])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212454sm289341205ad.19.2027.01.02.06.05.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 06:05:19 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Linus Walleij <linusw@kernel.org>
Cc: Ho Jie Feng <hjf3108@gmail.com>,
	"Rob Herring (Arm)" <robh@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Ulf Hansson <ulfh@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	mfd@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-pm@vger.kernel.org
Subject: [PATCH v2 1/7] dt-bindings: mfd: brcm,bcm6846-pmc: Add BCM47622
Date: Sat,  2 Jan 2027 22:03:56 +0800
Message-ID: <20270102140417.1204477-2-hjf3108@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20270102140417.1204477-1-hjf3108@gmail.com>
References: <20270102140417.1204477-1-hjf3108@gmail.com>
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

The BCM47622 has the same PMC3 Power Management Bus as the BCM6846.

Add its compatibles, and BCM47622 specific data.

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
 .../bindings/mfd/brcm,bcm6846-pmc.yaml        | 35 ++++++++++++++-----
 MAINTAINERS                                   |  3 ++
 include/dt-bindings/clock/brcm,bcm47622-pmb.h |  8 +++++
 include/dt-bindings/power/brcm,bcm47622-pmb.h |  8 +++++
 include/dt-bindings/reset/brcm,bcm47622-pmb.h |  8 +++++
 5 files changed, 53 insertions(+), 9 deletions(-)
 create mode 100644 include/dt-bindings/clock/brcm,bcm47622-pmb.h
 create mode 100644 include/dt-bindings/power/brcm,bcm47622-pmb.h
 create mode 100644 include/dt-bindings/reset/brcm,bcm47622-pmb.h

diff --git a/Documentation/devicetree/bindings/mfd/brcm,bcm6846-pmc.yaml b/Documentation/devicetree/bindings/mfd/brcm,bcm6846-pmc.yaml
index eb01797f8262..fbeea0a01e17 100644
--- a/Documentation/devicetree/bindings/mfd/brcm,bcm6846-pmc.yaml
+++ b/Documentation/devicetree/bindings/mfd/brcm,bcm6846-pmc.yaml
@@ -4,7 +4,7 @@
 $id: http://devicetree.org/schemas/mfd/brcm,bcm6846-pmc.yaml#
 $schema: http://devicetree.org/meta-schemas/core.yaml#
 
-title: Broadcom BCM6846 Power Management Controller
+title: Broadcom BCM6846 and BCM47622 Power Management Controller
 
 maintainers:
   - Linus Walleij <linusw@kernel.org>
@@ -18,7 +18,9 @@ description:
 properties:
   compatible:
     items:
-      - const: brcm,bcm6846-pmc
+      - enum:
+          - brcm,bcm47622-pmc
+          - brcm,bcm6846-pmc
       - const: simple-mfd
 
   ranges:
@@ -46,7 +48,9 @@ patternProperties:
 
     properties:
       compatible:
-        const: brcm,bcm6846-pmb
+        enum:
+          - brcm,bcm47622-pmb
+          - brcm,bcm6846-pmb
 
       reg:
         maxItems: 1
@@ -74,13 +78,18 @@ patternProperties:
           resources required for system operation. CPU and PLL blocks use different
           register layouts and are outside the scope of this provider.
 
+          BCM47622 domain IDs are in dt-bindings/power/brcm,bcm47622-pmb.h:
+            BCM47622_PD_CRYPTO: SPU crypto engine (bus 0, device 1, one zone)
+
         properties:
           compatible:
-            const: brcm,bcm6846-pmb-power
+            enum:
+              - brcm,bcm47622-pmb-power
+              - brcm,bcm6846-pmb-power
 
           '#power-domain-cells':
             const: 1
-            description: Power domain ID from dt-bindings/power/brcm,bcm6846-pmb.h
+            description: Power domain ID from dt-bindings/power/brcm,<soc>-pmb.h
 
         required:
           - compatible
@@ -97,10 +106,14 @@ patternProperties:
           are defined in dt-bindings/clock/brcm,bcm6846-pmb.h.
           The PLLs and crystal output use a 50 MHz reference clock.
           Zone clocks require their associated blocks to be powered.
+          On BCM47622, only the PVTMON acquisition clock is provided, with
+          its index defined in dt-bindings/clock/brcm,bcm47622-pmb.h.
 
         properties:
           compatible:
-            const: brcm,bcm6846-pmb-clock
+            enum:
+              - brcm,bcm47622-pmb-clock
+              - brcm,bcm6846-pmb-clock
 
           clocks:
             maxItems: 1
@@ -130,11 +143,13 @@ patternProperties:
 
         properties:
           compatible:
-            const: brcm,bcm6846-pmb-reset
+            enum:
+              - brcm,bcm47622-pmb-reset
+              - brcm,bcm6846-pmb-reset
 
           '#reset-cells':
             const: 1
-            description: Reset group ID from dt-bindings/reset/brcm,bcm6846-pmb.h
+            description: Reset group ID from dt-bindings/reset/brcm,<soc>-pmb.h
 
         required:
           - compatible
@@ -155,7 +170,9 @@ patternProperties:
 
         properties:
           compatible:
-            const: brcm,bcm6846-pmb-pvtmon
+            enum:
+              - brcm,bcm47622-pmb-pvtmon
+              - brcm,bcm6846-pmb-pvtmon
 
           clocks:
             maxItems: 1
diff --git a/MAINTAINERS b/MAINTAINERS
index acaf7ac989b7..5c61a65f0645 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -5465,8 +5465,11 @@ F:	drivers/hwmon/bcm_pmb_pvtmon.c
 F:	drivers/mfd/bcmbca_pmc3_pmb.c
 F:	drivers/pmdomain/bcm/bcmbca-pmb.c
 F:	drivers/reset/reset-bcmbca-pmb.c
+F:	include/dt-bindings/clock/brcm,bcm47622-pmb.h
 F:	include/dt-bindings/clock/brcm,bcm6846-pmb.h
+F:	include/dt-bindings/power/brcm,bcm47622-pmb.h
 F:	include/dt-bindings/power/brcm,bcm6846-pmb.h
+F:	include/dt-bindings/reset/brcm,bcm47622-pmb.h
 F:	include/dt-bindings/reset/brcm,bcm6846-pmb.h
 F:	include/linux/mfd/bcmbca-pmb.h
 
diff --git a/include/dt-bindings/clock/brcm,bcm47622-pmb.h b/include/dt-bindings/clock/brcm,bcm47622-pmb.h
new file mode 100644
index 000000000000..53eece780500
--- /dev/null
+++ b/include/dt-bindings/clock/brcm,bcm47622-pmb.h
@@ -0,0 +1,8 @@
+/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause) */
+#ifndef _DT_BINDINGS_CLOCK_BRCM_BCM47622_PMB_H
+#define _DT_BINDINGS_CLOCK_BRCM_BCM47622_PMB_H
+
+/* PVTMON acquisition clock */
+#define BCM47622_CLK_PVTMON	0
+
+#endif
diff --git a/include/dt-bindings/power/brcm,bcm47622-pmb.h b/include/dt-bindings/power/brcm,bcm47622-pmb.h
new file mode 100644
index 000000000000..62ca88f27b37
--- /dev/null
+++ b/include/dt-bindings/power/brcm,bcm47622-pmb.h
@@ -0,0 +1,8 @@
+/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause) */
+#ifndef _DT_BINDINGS_POWER_BRCM_BCM47622_PMB_H
+#define _DT_BINDINGS_POWER_BRCM_BCM47622_PMB_H
+
+/* SPU crypto accelerator (bus 0, device 1, one zone) */
+#define BCM47622_PD_CRYPTO	0
+
+#endif
diff --git a/include/dt-bindings/reset/brcm,bcm47622-pmb.h b/include/dt-bindings/reset/brcm,bcm47622-pmb.h
new file mode 100644
index 000000000000..4d53f16b564c
--- /dev/null
+++ b/include/dt-bindings/reset/brcm,bcm47622-pmb.h
@@ -0,0 +1,8 @@
+/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause) */
+#ifndef _DT_BINDINGS_RESET_BRCM_BCM47622_PMB_H
+#define _DT_BINDINGS_RESET_BRCM_BCM47622_PMB_H
+
+/* Process, voltage and temperature monitor analog acquisition reset. */
+#define BCM47622_RESET_PVTMON	0
+
+#endif
-- 
2.98.0

