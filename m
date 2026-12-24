Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798097684;
	b=UjXnqZcnVsJoDUtKlkX3yll0TnJDepnKkYU3qgHYtIIOgDcgG+S6MA2rUy9GsgFJBpVt
	 G29gVUg6ty0ei2L86d6074PzM/ZBVX4Z8DzLams6iDqFK/16pD46i6PfFz4fP4NHOy4cE
	 wFy8SU07o/LzbETfqkDI3/VLgwTMlwNGojIjgeuv7FrB67okzJW7Tj+NPjzkVbe2TuIgd
	 aEnayQA00dbAh8sf1CvOUTe5GG6KWNuMpfiyc0VaIp33vkpScxMKvuyyqp2YHI/Cq5BM4
	 ZLte5zlys0XuE8RFCcgVdTEeEuEogBlGv/b3Kfuj0BAk/aR0upoxFOOtd+J5CCW9iOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798097684;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+pkQ5AfF/fP3fYkAFe6JLe4BdL13159U/qLhThBMMCE=;
	b=zpsYyuklE/CDXw7L36xo4GyaU6tY+1CMXqgowjZYU+wV004urOPYK4idtRn5LQsgBVSG
	 F+++7gqval2BdjWbaeIgDgCr4VkQALjt/kO+wL3E51YJaoy04sU2RUOlvv8ZJyQbgXhPf
	 nVTPx12/7OAzdSh5UDI/a8LgDYQJwP4CLIhy+OFn4fBa7i/F+THeTT7vc4YndL0CpimQ7
	 iXV2x6q6hnfnoXJDyBnLEBDRj/K9uimXN294ExpPZgMveTZJ8AM4FGg05fnwhoR5vw/yt
	 RmmGWbs0o/qthj3N6/3IO5voOhRrfFdefEW2PXdHgQ80zJEZeEnlwkK0P6Cx6yYPNlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DMY8xOhQ;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3D05606A324
	for <linux-pm@vger.kernel.org>; Thu, 24 Dec 2026 07:34:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3D05606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DMY8xOhQ
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38aa42d64daso4294117eec.0
        for <linux-pm@vger.kernel.org>; Wed, 23 Dec 2026 23:34:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798097683; x=1798702483; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+pkQ5AfF/fP3fYkAFe6JLe4BdL13159U/qLhThBMMCE=;
        b=DMY8xOhQY1AnztBtLBzU4t92Jit2qSnNBCMPsmRxB3qjiYuK6wKdtICIxu0GmAkTlu
         +YZmAbbTOtDWHTULe8wwF/TjZJ3tukzQSRc1YhuQACYPbWiDIzgloikK2IJmaZABhSvt
         ih2ppGzUg2FVBm8+mXOc7f6cBUXu/LGV8PTxjApoeJdOlXjfUr7Kt4p2F8utdE+KxIjF
         HqNX/q6HMx/Igh4AVRew+6FnpBvUK/oVpplzWtKwlE3OaFch/ezVS/ILXtcFI1Rw1q7f
         EP54BqhIv1id9DbB69My3eO4fShow2Wb79CQErajcZYzh97NDObhvQT89Fpg5H5YN+Bk
         NwAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798097683; x=1798702483;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+pkQ5AfF/fP3fYkAFe6JLe4BdL13159U/qLhThBMMCE=;
        b=o3xxOeNZGr0Tw7DmPOpfk8rANDDZR4bW7SF3tLFJU1sGbF+8M7M1uk6/sLQRUCOdK+
         9BseUCCVNaYLMfsyzjsWZna79pFfB5B69nPxNMgMNfGL6CaFqwybF6ccOHGNoQyPThV3
         hKhblVE3t7hjuvFXVwpzmJ6s+YHpMnGheXgd0SgHVj9CR9m1ZKy2AERoh2vYmWKhaZo0
         l5hGcXKOzosVJGXKFeWtJBbA3C5QQef0Uo3BJ/MMa0QB4epjaV7lKIS/Tt1eZKOrE61I
         tXCuoiFqjkemSZRcHgzJkhtW4G0D5pxFE5f/Ej2OGOyUFWc6y0cC6q+YEzfotqUagzkS
         TdCA==
X-Forwarded-Encrypted: i=1; AL+hErHmejTMd3ogbSjTRjau55Kl1foLIoz3r1cN1jD5+eIGTVfXVo9vno8bsIChClwHaiocLd0u70abDA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHcJZwbDNzgZ4xDtQ5bvQmfYaIY7Rmvl6Mnd/byUnyOxvq6R0Om
	odECIIFpBLOJFSCsoiZys0NgE1qm9TjX0LkEG+aut2GsrCkFB1bPqTc0
X-Gm-Gg: AZFdTZfT0pSCGSpo3he1MOinNwzCcba+R2sz6s7dKRplK1Li+Ax2+BDZSlWBqOKE00u
	qPvhsvYAE1zFlX7aRHfJiaIq7YdaMHhikLHIXPMLfI0vQWs6imONqANhCMI/JWzCZJViVmeiaOY
	0yT8JWP6EQd/j1DsDgnHs7bganXGbvpkREvdT1SSM3Cp1uPMyZxrcj03z9dWrdBDR+5lvhvP3MA
	LLIs0+xFimgUEDjl5QbiZbwHFBh2ODIXywK30P66bWap2bue3jz46zwCuV5oU7XPBA4EchjBfC2
	/IpFaEPjNQ2rMWrWaV4FsoFOKadWVRKF/HdZH/KxZjgJPEkDlyA//cruNQNih4tfH+up2wT3HYr
	9RCirc0tf4aICYijksa+LxIXdtGJ4CG46HFgLO3egjz0PX57M91A1IKWEDiQeIAsN4YFl4jeNLJ
	vtOzkfJ3ISVq38Yw0Xl/BQo7MgY7OYYy80tU+1/IKF8X00vvfb0KfiLBvNZHE3uSIuuHDMby9NC
	jF23TiwEu/ArMNK3Y0ctV7nHAVS2N6fWjIYE7MCQnOKUIWHgpOPtK3aGqEFjpQ0phL6y6dfl6Z8
	ItGaOCljZuU6ULD1mcSG3Hd/wSVG+oaPBZX9x7Fyo4B8LcF+ftOqm/iOKddOXNDNXLB3gNfBUtZ
	DaMJJ4+m70eWMuCrQa5sZDD/RAbXnTYJc47ra8IxUQHIAgJ4YCzKWcIbJL2cQob34oYru6h7/dj
	fzSFWwC3aNQdc=
X-Received: by 2002:a05:7300:dc05:b0:38a:45de:f6d5 with SMTP id 5a478bee46e88-38b182d2085mr10542063eec.7.1798097682859;
        Wed, 23 Dec 2026 23:34:42 -0800 (PST)
Received: from acemagic-m1.tail4fb79.ts.net ([2401:7400:c804:b668:f24c:77d3:9d5d:77e7])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d243a58afsm1348958eec.27.2026.12.23.23.34.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 23:34:42 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Linus Walleij <linusw@kernel.org>
Cc: Ho Jie Feng <hjf3108@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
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
Subject: [PATCH 7/7] ARM: dts: broadcom: bcm47622: Add PMC
Date: Thu, 24 Dec 2026 15:32:59 +0800
Message-ID: <20261224073316.285601-8-hjf3108@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261224073316.285601-1-hjf3108@gmail.com>
References: <20261224073316.285601-1-hjf3108@gmail.com>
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
2.53.0

