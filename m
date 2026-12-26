Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798277711;
	b=Io2AAEItmLPpEWqZ6/jBz8oOqrV/Oo6v0b6nL5oAKqoprywrFoboKyYIJPOatgP6laRa
	 /eQ6ZzEu11g8382oLvHQOPQng9OubfU3+h9R3a/Sutu0kydEGivXau45drnWy3JGx6srT
	 WrVLwnZi9Z3bGuDy0iiYBsHYaNGuQDHvp7vfWRdMs9xVZulQeYaTgRS6GMuNVEaPSPr5W
	 aFrLBPfqLw5lpeEEM/G3XXj1YdZRee/JEbWcT8gS/eGUZEMLvRoE9s02LP8/jIq8PL3ik
	 CgwaQ7Xy8DyUBwQAFtMcH8mEE5cP12PdmGBuEKjY8kz2u6DNf39l4IZe/dXQ5snqUlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798277711;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9XpNld4j8N1jDlaHGmjTDn/TJzLG745VO3ReyE/7jns=;
	b=HK54DEv43TJACHojfOqiiFwOBcGidSI82c3JfaYo88AmQw06d4wB6Vu07JqdZ/+a2wu7
	 rf+gzGW7UgzaWQ3vGdtsawdQeZI+f9gLYKtSIh4zId+YjY+Xt4P40mNjEqrY+uJ+nIboR
	 GhyUqPKhmubPnB4MjDs28TglCq78YSZq2phzBYuaFRdCO98lGL93dqbR3LFo8XbTnA+qA
	 dehkGpqab1V1HImh7qDa0W31dFQxWJdE7SvRpBCtkhXRtCaemRToQ1WSjVFPpP69veovl
	 z+kPQOilTYpBFgx01+aUgP1uPzgRwFqNReTvj0yjCLbTXH+hrpf7Xp5mZxIzSp0NleA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=mswin.me;
	spf=none smtp.mailfrom=mswin.me;
	dkim=pass header.d=mswin-me.20260707.gappssmtp.com header.i=@mswin-me.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Puyx81iA;
	arc=none smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD650606A321
	for <linux-pm@vger.kernel.org>; Sat, 26 Dec 2026 09:35:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD650606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=mswin.me
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mswin.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mswin-me.20260707.gappssmtp.com header.i=@mswin-me.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Puyx81iA
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6d9f4089debso796538a12.3
        for <linux-pm@vger.kernel.org>; Sat, 26 Dec 2026 01:35:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mswin-me.20260707.gappssmtp.com; s=20260707; t=1798277709; x=1798882509; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9XpNld4j8N1jDlaHGmjTDn/TJzLG745VO3ReyE/7jns=;
        b=Puyx81iASLWz6z80pYlnpJDcz1HJayzRVHIRpbm44ayTPZ0bZrZTFyIwe1TILpjIrU
         NwIY9ZoZZcP2zlsPt/PLKwza2K2wQG+iPNCYp3FtddT37MdGM3HYvM5dj+xlnWQ6yBzO
         REeIP0n3srrvwTj6fWY8gt8EpF8bJvCplLahdTXMfdSFf8n//IZk104oSlzCrrzTERT/
         HmkKJ/xDftLthprKvXdLoN9LAjhD7J1wfmwXj3x2InFEC9pdU09RMcZ1kcRyRTi3mKw1
         ieNGE/P+yADgtl27rldFt5vrwGre3ZkfUHHzI9McA7wwBqCVWqA8q6WicB5+/GF3k3Fh
         xgZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798277709; x=1798882509;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9XpNld4j8N1jDlaHGmjTDn/TJzLG745VO3ReyE/7jns=;
        b=YigdB/TM7DprdmYVXIYH6oe9N3KOJZQR/k2nQxlhx1aIiKs5lvHJ+FFM+rnRreM1LP
         gvtlRxsjGGHeh+4nLydIZPBxreq289tyXwg/JGlPfG7Ap7SQqQXK8HCGJfHLkeuGq7jn
         CdnE+FMLM2ICa0ROs39Hegg3RJQPfYmvwqE9I9F377DdaiZqx7fLRr/SrZ2w8feDEYn6
         kloI2OjejpHIvKl111KrOhAujnZSsRkHYn2tjrfTIp8fO/2mjfs8wWG8jn0cw5A/ZmYu
         3yzRroqiRN/sLELmLi39Ev3diVYJsC/D0u/8deZBAJltf5xKjUx4fcIekx9Iz9nWmJhE
         Dqaw==
X-Forwarded-Encrypted: i=1; AL+hErFkdXan01MEwSoCESHMeM+c2WS87v0VKHbfiQ6qgArbj+wgeExoCPjmJevk3F2NdPbeBZb0YeYwIg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGctPNbfR6NOmwU7yVQytX+QVhHp1sMnXAuXWRxZcZjdsNPjBaj
	yLI0Y/EDSVT+DXXwiDCTh2y1s+Or0iRNd8KrVvEvnqIxhd4PLM8o+e+0RS4ndevlJCoetrqHP3w
	O0YjZmWk=
X-Gm-Gg: AZFdTZdA+a4DOMhUrubjtgjbVJaO6bz/3pqO5B32x24ZdZ3Cb8eVYdv3VVkI+ogE4oV
	uVxWIceXzWau0AzOIU1OCuhi3jPquyok/Cc9hn6dwz1QgXJuudhX00bzC0Q7jh3TY76d8JUV3+J
	UFhetPh/BkHkXnvk1zknf5WbhuAQz1Ob5ozSIRQ4sLmHk9ebEBKlfzGGeSAiIPfynqBLD6hc2dv
	dygjphE1J9FTNRoGImFQQKK2TvIQRQHH3D1jxneH1N7BwfG/z4QMNGn2ry0Ev7/E3Saumucb/Y5
	AEsfMMluQoYcPUzt7Ns8rJtiYUq/x1Y0RmqzeMFgRiRE4z6HMY+O+3dAJ7FYValFe9KfUveAi+T
	kPTxCLdUCOpMwz8r4dHoUZEw6buxnjwMr9ru757N8ApDsYX8MGd9JDu2cBxovQZgGco9O9r4xAr
	+2o0VxhdyQD77BtVpS5w4/kfTUnpFKtLOeiAZEl0RCr40LCoFWVnyMf5Mf97mM+8APah2Y//Et5
	8UTf8/xx6rb4JHpZsmE/DlPrv4OBPn5a7rIYHc7Tp6GxcpZtIqLuy+yjKW259e44GO9tVmz24t7
	HMzzD19L30VeiD8M8LweFfu0pPKhcOLmDdmDoB4qTeXmIA==
X-Received: by 2002:a05:6402:42ca:b0:6da:7d63:98ee with SMTP id 4fb4d7f45d1cf-6da7d63a2c4mr669086a12.18.1798277709225;
        Sat, 26 Dec 2026 01:35:09 -0800 (PST)
Received: from zephyr.int.serkovo.ru ([169.40.129.30])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d0b9893065sm5050568a12.34.2026.12.26.01.35.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 01:35:08 -0800 (PST)
From: Roman Linev <admin@mswin.me>
To: amitk@kernel.org,
	thara.gopinath@gmail.com,
	andersson@kernel.org,
	konradybcio@kernel.org
Cc: rafael@kernel.org,
	daniel.lezcano@kernel.org,
	rui.zhang@intel.com,
	lukasz.luba@arm.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	abelvesa@kernel.org,
	majidhhdri@gmail.com,
	linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 2/2] arm64: dts: qcom: sm6125: Add TSENS and thermal zones
Date: Sat, 26 Dec 2026 12:34:59 +0300
Message-ID: <20261226093459.3957913-3-admin@mswin.me>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261226093459.3957913-1-admin@mswin.me>
References: <20261226093459.3957913-1-admin@mswin.me>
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

SM6125 has one TSENS v2 controller with 16 sensor IDs. Describe its
TM and SROT register regions and the separate threshold and critical
interrupts so the thermal driver can read die temperatures.

Use the sensor assignments from Xiaomi's downstream trinket device
tree. It does not reference sensor 5, so leave that ID unmapped.
Sensors 9 through 12 monitor CPUs 4 through 7 respectively. Connect
each of these zones to the corresponding CPU for passive cooling.

Link: https://github.com/MiCode/Xiaomi_Kernel_OpenSource/blob/d3766fc8cda2d96de2850faa9ce58e5a37ea9f9c/arch/arm64/boot/dts/qcom/trinket.dtsi#L1151-L1159
Link: https://github.com/MiCode/Xiaomi_Kernel_OpenSource/blob/d3766fc8cda2d96de2850faa9ce58e5a37ea9f9c/arch/arm64/boot/dts/qcom/trinket-thermal.dtsi#L209-L563
Signed-off-by: Roman Linev <admin@mswin.me>
---
v3: Sort the thermal zones, adjust property order and spacing, and
    cite the downstream sources. The binding does not assign sensor
    IDs. The register sizes and trip settings are unchanged from v2.
v2: Add CPU cooling maps and use 4 KiB TM and SROT ranges. Do not
    carry the v1 Reviewed-by after these changes.

An OpenAI coding assistant compared the sources, prepared the v3
patch and message and ran the host checks. The Mi A3 observations
in the cover letter predate this revision.

 arch/arm64/boot/dts/qcom/sm6125.dtsi | 338 ++++++++++++++++++++++
 1 file changed, 338 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm6125.dtsi b/arch/arm64/boot/dts/qcom/sm6125.dtsi
index 5f558b54807e..7b1fcb95f2aa 100644
--- a/arch/arm64/boot/dts/qcom/sm6125.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm6125.dtsi
@@ -11,6 +11,7 @@
 #include <dt-bindings/gpio/gpio.h>
 #include <dt-bindings/interrupt-controller/arm-gic.h>
 #include <dt-bindings/power/qcom-rpmpd.h>
+#include <dt-bindings/thermal/thermal.h>
 
 / {
 	interrupt-parent = <&intc>;
@@ -45,6 +46,8 @@
 			enable-method = "psci";
 			capacity-dmips-mhz = <1024>;
 			next-level-cache = <&l2_0>;
+			#cooling-cells = <2>;
+
 			l2_0: l2-cache {
 				compatible = "cache";
 				cache-level = <2>;
@@ -59,6 +62,7 @@
 			enable-method = "psci";
 			capacity-dmips-mhz = <1024>;
 			next-level-cache = <&l2_0>;
+			#cooling-cells = <2>;
 		};
 
 		cpu2: cpu@2 {
@@ -68,6 +72,7 @@
 			enable-method = "psci";
 			capacity-dmips-mhz = <1024>;
 			next-level-cache = <&l2_0>;
+			#cooling-cells = <2>;
 		};
 
 		cpu3: cpu@3 {
@@ -77,6 +82,7 @@
 			enable-method = "psci";
 			capacity-dmips-mhz = <1024>;
 			next-level-cache = <&l2_0>;
+			#cooling-cells = <2>;
 		};
 
 		cpu4: cpu@100 {
@@ -86,6 +92,8 @@
 			enable-method = "psci";
 			capacity-dmips-mhz = <1638>;
 			next-level-cache = <&l2_1>;
+			#cooling-cells = <2>;
+
 			l2_1: l2-cache {
 				compatible = "cache";
 				cache-level = <2>;
@@ -100,6 +108,7 @@
 			enable-method = "psci";
 			capacity-dmips-mhz = <1638>;
 			next-level-cache = <&l2_1>;
+			#cooling-cells = <2>;
 		};
 
 		cpu6: cpu@102 {
@@ -109,6 +118,7 @@
 			enable-method = "psci";
 			capacity-dmips-mhz = <1638>;
 			next-level-cache = <&l2_1>;
+			#cooling-cells = <2>;
 		};
 
 		cpu7: cpu@103 {
@@ -118,6 +128,7 @@
 			enable-method = "psci";
 			capacity-dmips-mhz = <1638>;
 			next-level-cache = <&l2_1>;
+			#cooling-cells = <2>;
 		};
 
 		cpu-map {
@@ -720,6 +731,17 @@
 			#interrupt-cells = <4>;
 		};
 
+		tsens0: thermal-sensor@4411000 {
+			compatible = "qcom,sm6125-tsens", "qcom,tsens-v2";
+			reg = <0x0 0x04411000 0x0 0x1000>,
+			      <0x0 0x04410000 0x0 0x1000>;
+			interrupts = <GIC_SPI 275 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 190 IRQ_TYPE_LEVEL_HIGH>;
+			interrupt-names = "uplow", "critical";
+			#thermal-sensor-cells = <1>;
+			#qcom,sensors = <16>;
+		};
+
 		rpm_msg_ram: sram@45f0000 {
 			compatible = "qcom,rpm-msg-ram";
 			reg = <0x0 0x045f0000 0x0 0x7000>;
@@ -1635,6 +1657,322 @@
 		};
 	};
 
+	thermal-zones {
+		aoss0-thermal {
+			thermal-sensors = <&tsens0 0>;
+
+			trips {
+				trip-point0 {
+					temperature = <95000>;
+					hysteresis = <2000>;
+					type = "passive";
+				};
+
+				trip-point1 {
+					temperature = <115000>;
+					hysteresis = <1000>;
+					type = "critical";
+				};
+			};
+		};
+
+		camera-thermal {
+			thermal-sensors = <&tsens0 3>;
+
+			trips {
+				trip-point0 {
+					temperature = <95000>;
+					hysteresis = <2000>;
+					type = "passive";
+				};
+
+				trip-point1 {
+					temperature = <115000>;
+					hysteresis = <1000>;
+					type = "critical";
+				};
+			};
+		};
+
+		cdsp-thermal {
+			thermal-sensors = <&tsens0 1>;
+
+			trips {
+				trip-point0 {
+					temperature = <95000>;
+					hysteresis = <2000>;
+					type = "passive";
+				};
+
+				trip-point1 {
+					temperature = <115000>;
+					hysteresis = <1000>;
+					type = "critical";
+				};
+			};
+		};
+
+		cpu4-thermal {
+			polling-delay-passive = <250>;
+
+			thermal-sensors = <&tsens0 9>;
+
+			cooling-maps {
+				map0 {
+					trip = <&cpu4_alert0>;
+					cooling-device = <&cpu4 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+				};
+			};
+
+			trips {
+				cpu4_alert0: trip-point0 {
+					temperature = <95000>;
+					hysteresis = <2000>;
+					type = "passive";
+				};
+
+				trip-point1 {
+					temperature = <115000>;
+					hysteresis = <1000>;
+					type = "critical";
+				};
+			};
+		};
+
+		cpu5-thermal {
+			polling-delay-passive = <250>;
+
+			thermal-sensors = <&tsens0 10>;
+
+			cooling-maps {
+				map0 {
+					trip = <&cpu5_alert0>;
+					cooling-device = <&cpu5 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+				};
+			};
+
+			trips {
+				cpu5_alert0: trip-point0 {
+					temperature = <95000>;
+					hysteresis = <2000>;
+					type = "passive";
+				};
+
+				trip-point1 {
+					temperature = <115000>;
+					hysteresis = <1000>;
+					type = "critical";
+				};
+			};
+		};
+
+		cpu6-thermal {
+			polling-delay-passive = <250>;
+
+			thermal-sensors = <&tsens0 11>;
+
+			cooling-maps {
+				map0 {
+					trip = <&cpu6_alert0>;
+					cooling-device = <&cpu6 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+				};
+			};
+
+			trips {
+				cpu6_alert0: trip-point0 {
+					temperature = <95000>;
+					hysteresis = <2000>;
+					type = "passive";
+				};
+
+				trip-point1 {
+					temperature = <115000>;
+					hysteresis = <1000>;
+					type = "critical";
+				};
+			};
+		};
+
+		cpu7-thermal {
+			polling-delay-passive = <250>;
+
+			thermal-sensors = <&tsens0 12>;
+
+			cooling-maps {
+				map0 {
+					trip = <&cpu7_alert0>;
+					cooling-device = <&cpu7 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+				};
+			};
+
+			trips {
+				cpu7_alert0: trip-point0 {
+					temperature = <95000>;
+					hysteresis = <2000>;
+					type = "passive";
+				};
+
+				trip-point1 {
+					temperature = <115000>;
+					hysteresis = <1000>;
+					type = "critical";
+				};
+			};
+		};
+
+		cpuss0-thermal {
+			thermal-sensors = <&tsens0 6>;
+
+			trips {
+				trip-point0 {
+					temperature = <95000>;
+					hysteresis = <2000>;
+					type = "passive";
+				};
+
+				trip-point1 {
+					temperature = <115000>;
+					hysteresis = <1000>;
+					type = "critical";
+				};
+			};
+		};
+
+		cpuss1-thermal {
+			thermal-sensors = <&tsens0 7>;
+
+			trips {
+				trip-point0 {
+					temperature = <95000>;
+					hysteresis = <2000>;
+					type = "passive";
+				};
+
+				trip-point1 {
+					temperature = <115000>;
+					hysteresis = <1000>;
+					type = "critical";
+				};
+			};
+		};
+
+		cpuss2-thermal {
+			thermal-sensors = <&tsens0 8>;
+
+			trips {
+				trip-point0 {
+					temperature = <95000>;
+					hysteresis = <2000>;
+					type = "passive";
+				};
+
+				trip-point1 {
+					temperature = <115000>;
+					hysteresis = <1000>;
+					type = "critical";
+				};
+			};
+		};
+
+		display-thermal {
+			thermal-sensors = <&tsens0 14>;
+
+			trips {
+				trip-point0 {
+					temperature = <95000>;
+					hysteresis = <2000>;
+					type = "passive";
+				};
+
+				trip-point1 {
+					temperature = <115000>;
+					hysteresis = <1000>;
+					type = "critical";
+				};
+			};
+		};
+
+		gpu-thermal {
+			polling-delay-passive = <250>;
+
+			thermal-sensors = <&tsens0 15>;
+
+			trips {
+				trip-point0 {
+					temperature = <85000>;
+					hysteresis = <1000>;
+					type = "passive";
+				};
+
+				trip-point1 {
+					temperature = <95000>;
+					hysteresis = <2000>;
+					type = "passive";
+				};
+
+				trip-point2 {
+					temperature = <115000>;
+					hysteresis = <1000>;
+					type = "critical";
+				};
+			};
+		};
+
+		modem0-thermal {
+			thermal-sensors = <&tsens0 13>;
+
+			trips {
+				trip-point0 {
+					temperature = <95000>;
+					hysteresis = <2000>;
+					type = "passive";
+				};
+
+				trip-point1 {
+					temperature = <115000>;
+					hysteresis = <1000>;
+					type = "critical";
+				};
+			};
+		};
+
+		video-thermal {
+			thermal-sensors = <&tsens0 4>;
+
+			trips {
+				trip-point0 {
+					temperature = <95000>;
+					hysteresis = <2000>;
+					type = "passive";
+				};
+
+				trip-point1 {
+					temperature = <115000>;
+					hysteresis = <1000>;
+					type = "critical";
+				};
+			};
+		};
+
+		wlan-thermal {
+			thermal-sensors = <&tsens0 2>;
+
+			trips {
+				trip-point0 {
+					temperature = <95000>;
+					hysteresis = <2000>;
+					type = "passive";
+				};
+
+				trip-point1 {
+					temperature = <115000>;
+					hysteresis = <1000>;
+					type = "critical";
+				};
+			};
+		};
+	};
+
 	timer {
 		compatible = "arm,armv8-timer";
 		interrupts = <GIC_PPI 1 IRQ_TYPE_LEVEL_LOW>,
