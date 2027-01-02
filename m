Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798898772;
	b=Go27/ZsqL3UoRcm99IY0+xr44xxAbwVQD7a9J35zQwey4PXXF2B1gtKrkesR+nTbag/m
	 R4VEd4+OUYA7jstdJMsC5uzE5J6h4tAhYsjq5pYnGeO7YQicM9LkCGVSXS7ymILGCwXUY
	 OrY6H7tfvXZFEFCbJAqaMuQ4Yr6vUWoScFbNSD6S8gFCYH1GddM08tuOX+eMoYNfKXAUm
	 gPEXaGLo0nD7Zl2w5P0aVxZCUIExLxpUxmgisomc2I2VM8czHf9myu38Izwb2Gg4s3xvc
	 apH4SWd6SnvH+M6mZwlHUrXd1LWwf73iA4tLhsrplMtzGUxxmPLhr2uuB3OYMUc3e+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798898772;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LLv7RTfM/eFwcv1Q8Exrl51JEb7qrKLASdQarpFBOHw=;
	b=FPeJDuu08q57AYDvWzl0b42mPEo4o5DyE7P38SZe2N0HhBOBz/+OyZJx0gwr/6JvHWcQ
	 GWEo78hTv4nn9juy4oG7poclzR7uXv2fjM5K//6ngd2RvxLcmZklhSGbPYlXbJUQhCp7l
	 F6OsMMStdU3lExfunJOQoaJaZ9xyHigZjXnSmnMXU5iJ+Kh/9l3AxycTfqTyC/gavz/Ej
	 a1G8JURvaJI4QViiREXjj0Vu38THyw/oEWlP/YQsxmdbwfLaXPZzZXEbd5YxQxVc4y7KR
	 URvKoBwwlzgBVRJ4qE0X5St+uUeYaeVOUD8Rr9aDDX+COYcTjPQde2mEstmxinC31SQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sZVpxzKE;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44FBB606A684
	for <linux-pm@vger.kernel.org>; Sat,  2 Jan 2027 14:06:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44FBB606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sZVpxzKE
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f7a7d28898so64277265ad.0
        for <linux-pm@vger.kernel.org>; Sat, 02 Jan 2027 06:06:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798898771; x=1799503571; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LLv7RTfM/eFwcv1Q8Exrl51JEb7qrKLASdQarpFBOHw=;
        b=sZVpxzKEVZPiIzfn3zCx/u7ZoPq+/+Ql7Ys1ePX3zNp0IJ2DbihRxqehauewFuSfGe
         qywAvC7iJ+5xPy0fn1xb8Ix3xTHlqlnEqfaXRUSxnBG4zJpzcZBuKjc/5NZOX08xvOR1
         SGiLyK2zP9jZ6LWQPYRd+8e2GTz/d4k5E1KHL65it8lVx5e8MnCIRJSZpWQACockkj+u
         WhKuYbw8i8DFlXZbnTYhaQu6f/ErE1ipOGfIydMITvXK/yJlxG8BwlsFU0N06c5HHBgW
         JiF3VJ2MoP7Tzgk8vl0GCQKwGlZXHmfDwIohFHBQ7kgUTnCSZBtZrMzQm3K6+dbf7iiM
         rlRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798898771; x=1799503571;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LLv7RTfM/eFwcv1Q8Exrl51JEb7qrKLASdQarpFBOHw=;
        b=rPZg7h9M7scGTZnkzIPrVqeqpaPKd66P7s35o8HbN4uAG/cEZUvwdErKW57RjAxf47
         Ny3OwRCBCmfvVyBAvoqXkkqdAiiHF+0GtjSZReQ8Q7hckqb5xmFh5xN8cRL4TR9VDWcS
         XjF+dOfRb02L1ydC8KmL6Z1cEqclMLkhpzVKr62WSHxkqgPNehdkDvXqMVufarXnaypc
         1d+sxGv0YViDjxgLYazhBOPKQMhhOd0fEXHyQ+SY2qLewgBR5Fu5n+THicbQG3gX3o4w
         ObA9vuMIvPPR5CkeWtg3Lq8FVTM1eDmV13BY1vOIeRKO9lBHEGpBDXN9NSnYT14eJbsT
         GMWQ==
X-Forwarded-Encrypted: i=1; AL+hErGuQWCvbLucGTW9GjHjPF0nWC4U4ImBqPW7+qe4+QEWlf6l+XcPTXJJ3jsHWHwQ0IdJmu+WfLyaUg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFzYUghI5wUyXHmp8fkUovkyTqReii76PjsjKh06s3FYd5vZCz4
	2wQNpOjrP2SD4CLxOcbOIxOIObN3Ez4D/imc0d6VOi5uRrvvy3zn9Cwf
X-Gm-Gg: AZFdTZcHIZh2IOxf7LBGvkW+S+5Pg9qAMbUcouuB97yMTc7nNCMNzAgMCPkEByYpnFw
	oXzhT3+22PBRR4SnxWLOKiqIRHjHBM0rqtPP+8KhHexvDA0fuiLhIUixFbW38iyRucKuPunSpSC
	BlZE4vq0TgqcAaMUDX53QvsQVn1GxG1aJiQtlWfT6Z1B5hc7v3lh+KJgusELh7/lHV2B5Mo+3rh
	rCynvAZXBnBsnrMrn3qRfxetqeBzvNijrclP68U6yEDmRjvZlycsOZOCQAIoaUHtZqWxGDfyA7H
	2lFdcQG1qSGtMOkWYnjUfqJFC22ESnIaQrlFYRvos8TSaWdxU0vViuipSE6pb3Lfhr201fWIZ0L
	ZQmAhKIcQKqEtCAscyqqfaEAuRM7xYJv/o3cPdWdBhtqv4IFoNTugLUBg6UM+C/d82IOLG3k5Rr
	0xMnmDOIgZnYLOcJVZQNDwQP3zWSZvUW7YG59Hn29J+w3/IIRe8XZ3s0AAycooHlKXPzO5PVCxg
	PUOQzGpeLdSImKZKqW3qVL75VXpBDsD5tTNYtlAtmIyDafRvjfivIwRm674c0t7Cp4WyyvqeWqx
	b2/xJx0EwrI7tW0u2Vacotq0O2YXFCoe08kRUEAoAExn36Yd9C+CicDz5WuZ/0x+t8n3MXKaCln
	WBAS1ZnCG3L19fLmWIaCWouBGu+OD3MLzZEDEm0wUx7zOZqBD
X-Received: by 2002:a17:903:1a4e:b0:2ed:146c:cbbb with SMTP id d9443c01a7336-2f77210dd0bmr291478655ad.17.1798898770585;
        Sat, 02 Jan 2027 06:06:10 -0800 (PST)
Received: from acemagic-m1.lan ([2401:7400:c804:b668:6336:cbd8:5c5c:5bf9])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212454sm289341205ad.19.2027.01.02.06.06.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 06:06:10 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Linus Walleij <linusw@kernel.org>
Cc: Ho Jie Feng <hjf3108@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Rob Herring <robh@kernel.org>,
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
Subject: [PATCH v2 7/7] ARM: dts: broadcom: bcm47622: Add PMC
Date: Sat,  2 Jan 2027 22:04:02 +0800
Message-ID: <20270102140417.1204477-8-hjf3108@gmail.com>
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

The BCM47622 has a PMC3 complex with the Power Management Bus.

Add it with its own specific data.

Acked-by: Florian Fainelli <florian.fainelli@broadcom.com>
Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
 arch/arm/boot/dts/broadcom/bcm47622.dtsi | 46 ++++++++++++++++++++++++
 1 file changed, 46 insertions(+)

diff --git a/arch/arm/boot/dts/broadcom/bcm47622.dtsi b/arch/arm/boot/dts/broadcom/bcm47622.dtsi
index 485863f9c420..91e06d9ac6e2 100644
--- a/arch/arm/boot/dts/broadcom/bcm47622.dtsi
+++ b/arch/arm/boot/dts/broadcom/bcm47622.dtsi
@@ -3,8 +3,10 @@
  * Copyright 2022 Broadcom Ltd.
  */
 
+#include <dt-bindings/clock/brcm,bcm47622-pmb.h>
 #include <dt-bindings/interrupt-controller/arm-gic.h>
 #include <dt-bindings/interrupt-controller/irq.h>
+#include <dt-bindings/reset/brcm,bcm47622-pmb.h>
 
 / {
 	compatible = "brcm,bcm47622", "brcm,bcmbca";
@@ -95,6 +97,13 @@ hsspi_pll: hsspi-pll {
 			#clock-cells = <0>;
 			clock-frequency = <200000000>;
 		};
+
+		/* Crystal on the board */
+		refclk: clock-ref {
+			compatible = "fixed-clock";
+			#clock-cells = <0>;
+			clock-frequency = <50000000>;
+		};
 	};
 
 	psci {
@@ -120,6 +129,43 @@ gic: interrupt-controller@1000 {
 		};
 	};
 
+	/* PMC3 complex; the Power Management Bus is in Procmon */
+	system-controller@80300000 {
+		compatible = "brcm,bcm47622-pmc", "simple-mfd";
+		ranges = <0x0 0x80300000 0x21000>;
+		#address-cells = <1>;
+		#size-cells = <1>;
+
+		bus@20100 {
+			compatible = "brcm,bcm47622-pmb";
+			reg = <0x20100 0x200>;
+
+			pmb_clk: clock-controller {
+				compatible = "brcm,bcm47622-pmb-clock";
+				clocks = <&refclk>;
+				clock-names = "ref";
+				#clock-cells = <1>;
+			};
+
+			pvtmon: hwmon {
+				compatible = "brcm,bcm47622-pmb-pvtmon";
+				clocks = <&pmb_clk BCM47622_CLK_PVTMON>;
+				resets = <&pmb_reset BCM47622_RESET_PVTMON>;
+				#thermal-sensor-cells = <0>;
+			};
+
+			pmb_power: power-controller {
+				compatible = "brcm,bcm47622-pmb-power";
+				#power-domain-cells = <1>;
+			};
+
+			pmb_reset: reset-controller {
+				compatible = "brcm,bcm47622-pmb-reset";
+				#reset-cells = <1>;
+			};
+		};
+	};
+
 	bus@ff800000 {
 		compatible = "simple-bus";
 		#address-cells = <1>;
-- 
2.98.0

