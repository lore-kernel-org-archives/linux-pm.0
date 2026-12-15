Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797339452;
	b=Lrsjk/I+oy/lhVS7zUAGKuq6y3mYZc12zRkps2LbnaobxU1V1kFp/WpUxbsAw686ieIE
	 7OUG4yAKMvZSDs8+V0/OqUkUnvwWbRn+xIazSRuWhA0p1kRhKl/zdzRwb2ODDf2CIU/Sf
	 Lo/BMzSXhvVRxyirVJKJrIeWLTR2SHqGqKHXF/pt7rXwTXZEvoIeqmoOXcVTJn8QBWtll
	 Cf6sDg9886fyu/RWJKY6HUEMlHjIunwRnLnZnWrEhoAgdDazzUEqosBcfDJy/nN7PrxoN
	 lnuaJKMRJnJZnJjEK8cdxe9AVEOocSySj03S8iiUF9l84ChKvgYlCZ4QWV4ZwZd63bA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797339452;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=+DviUS7LzbOFd8bjSpqguRnpvVkj3cwTY5RwDtNQ6IE=;
	b=0jxzk9nGhjgfR2rnsCtoJWfxtr+wmuYXxPkLvlkj77AV+OgxB6ZsXXQTtIdY059glnhF
	 5p9DX7WuZQaZEuf8QeXDgSBSyZhXicU6xpQodQhhMVN858U4+Y9iy/Tn//LcpMkrWDdOZ
	 H/+s7zx+mJZ6Pk9HEUXvg0ruMyr9hcPIIwOZ/kmuGn12CHa46uUxaJNvT63l+//s2tBx3
	 XSOkZdOtHXsskmBySMiQPT3XcJBOBV7ExV0EduaJkJK2063oYVmTiqcqDsaSylwRbFw1l
	 0FbhkIUbKqp5a/MvibXVj+glgzS+sIBMQYP/P13pPsCj2AmwfJzym524YJQ55FM2HzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="VIHDMkr/";
	arc=none smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E04A1606A326
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 12:57:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E04A1606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=VIHDMkr/
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6b167ffd132so1124324a12.1
        for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 04:57:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797339450; x=1797944250; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+DviUS7LzbOFd8bjSpqguRnpvVkj3cwTY5RwDtNQ6IE=;
        b=VIHDMkr/h2PZcDT6+/d9frH5q4oYnX6zcv26GMwAQPUbHr5JS1CbiVNYWRMuJX1gVl
         EEa0jn210sxMyRujFpQaZGpJ5PiZAoz4YoEmaQopAcT6VWyYocuA+ZTXGcY66y5MHodF
         VFmdqQ2NjsRLNtW0Gd1p2pCaIO4L6IFghxE5bejSOmpfvVfxsd1LtxxlPNDb7GMUNojj
         GIFhb9FvrYDMBn591wIGhAxQ+FCtBHXyDHfb4zW22xZyLe1wL/j1zMASTSeL1Pmqc+fF
         0L1AsajU9XQ6UQ/T0P3hvI1gXOEZpvEW00xPw5gERl5nkA8fjXLYEc267rGuHjom4bL2
         SpvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797339450; x=1797944250;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+DviUS7LzbOFd8bjSpqguRnpvVkj3cwTY5RwDtNQ6IE=;
        b=t7IPTLLGOUVMhd/rxc9aRERxfXjwR+xXwZBjfJmaPWu05ie5uaAr/M3M9h47D9mXUp
         9FCZ5uKeGFdyCD4NYWfED5Ysp6aUHMdgBqNIwcRObNeoFVWa2eWzulHUbtZkRc10gpvL
         gWGrI7KmBm/Tbdep2McWQc9+JFHR5pl2dYKw7cDnTDXCm4ezuXSog6wpC4iBFGMB5AdZ
         6XsiSYq6kEr7CbYpLNdQy6DaG8aglejA0XZCW+k4meaOsiLP665LR+zsrx8GYyaBx7yO
         ArYm5zy4PmnzLF489mMYA4L6Ha5KBrOPqugMRSeg8y2Bvgppia7N1mf9EcaowDQumk26
         hqqw==
X-Forwarded-Encrypted: i=1; AL+hErETAOSGkqUcyaNfnLzR8TmLXFXacpshxLPe5l4f4M+7AJpKhKBNmYdnAnp8GrPP+Sovbu4wePErpw==@vger.kernel.org
X-Gm-Message-State: AB4q+uE2fivHq6nsh4gcFhf3GNXzPoCAa1My2FEmeMULpoAR7QpSk6HA
	FTRilHXCJBpEPg3bfdExQDPMI2/deS5if6tuj0je1RWsvvediYMn0s5l/giVZDztVLA=
X-Gm-Gg: AZFdTZfXwHSTF2RenSiFcc9Ce8ji5EV1gfexnzgMNnQ6JejM1jMGyBvGN/zgxsiGiVu
	tptj7LsWn+6jI5FHjH71eYBnf/HKBkMjx9h1U9JJqJ/L7RHThnbYBMjMlN4ka5o/wmeJswqw9QU
	7IzBZVWfVJKPi1l3fW3dlJJ1K1cXzO2KWGvZG9DUeBiUazVc4TnDJw+Ik5g8IXejYMXjIDSoDwv
	KE3OW/WLKdYQEDiExoDU5NZ0mz7Aj65RWstnaOx1nRBo5TJsm9f5uLCh3rf7jW0L8XjX8id1d14
	TA/uZUdcLKY83cCFJdabSZUgxzSit3zl65TtLdapGZxo1uIj//d28kCFRF1ERPQ9cBIq2KD3e86
	Jz99fSTN1vT97BEp53fSEPqUa571B/BNKcov9dXHWTN+wouMnJIDotjX/rTt2PGsbkvKX1S09Zy
	pwiJko0gfNUcmJGAWTGPkuoU2TtAr+ERgG3OkFWR7rQddSe6v52i7Tjb9jfDFoA7P1tcAeVsKn5
	y5OHumwHwgZeBLSpIJKyh7yN7qw55lQnP/NJmEIiBniw0gGfSU/x+UtjoU/jhVRIKLziUb9Ni+9
	lIWMPsXBgPsSaOpCPNXmKueFEiyWBv2JjsV8iupTctvPW78dG+Nh0twIFUChs3kBGBMIdOqDBbG
	cyhbcxefxIqlli5e1OnoHXvN+q5ye6U8e+hWgUJk=
X-Received: by 2002:a05:6402:913:b0:6ba:1331:9314 with SMTP id 4fb4d7f45d1cf-6c7f77a6924mr1335906a12.4.1797339450272;
        Tue, 15 Dec 2026 04:57:30 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805650f89sm617405a12.12.2026.12.15.04.57.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:57:29 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Tue, 15 Dec 2026 12:57:26 +0000
Subject: [PATCH v4 1/7] arm64: dts: exynos: gs101: tune CPU thermal zones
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
Message-Id: <20261215-b4-acpm-tmu-irq-storm-v4-1-46402d9fa4d8@linaro.org>
References: <20261215-b4-acpm-tmu-irq-storm-v4-0-46402d9fa4d8@linaro.org>
In-Reply-To: <20261215-b4-acpm-tmu-irq-storm-v4-0-46402d9fa4d8@linaro.org>
To: Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, 
 Bartlomiej Zolnierkiewicz <bzolnier@gmail.com>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Alexey Klimov <alexey.klimov@linaro.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Christian Loehle <christian.loehle@arm.com>, 
 Juan Yescas <jyescas@google.com>, kernel-team@android.com, 
 linux-samsung-soc@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.14.3

The GS101 CPU thermal zones are polled every 250 ms while a passive
trip is exceeded, and they have no sustainable-power.

A 250 ms polling period is too slow for these clusters: on Pixel 6 with
both Cortex-X1 cores loaded, the big cluster zone rises from 85 °C to
above 100 °C from one sensor reading to the next (about 13 ms apart).
With all eight cores loaded for 60 s under step_wise, the big cluster
zone reaches the hot trip at 100 °C, where the hardware throttles the
CPUs. power_allocator recomputes its power budget only on zone updates,
which outside TMU interrupts happen once per polling period. Without
sustainable-power, it estimates the budget from the lowest OPPs and
keeps the big cluster at 851-984 MHz for about 90% of an 8 s dual-X1
run.

Poll every 10 ms instead. Add sustainable-power, lower the switch-on
trips from 80 °C to 70 °C and raise little-mitigate from 90 °C to
95 °C; these are the values of the vendor kernel's gs101.dtsi
(sustainable_power, switch-on and control temperature), and boards can
override them.

The vendor kernel polls every 50 ms. 50 ms suffices for step_wise, but
not for power_allocator: with the gains it derives from
sustainable-power (100 mW/K above and 200 mW/K below the control
temperature of the big cluster) it oscillates at 50 ms and at 20 ms,
and is only steady at 10 ms. The vendor kernel's own controller uses
60 mW/K. Using the vendor's k_po/k_pu/k_i/integral_cutoff gains via
sysfs stabilizes power_allocator at 50 ms (5-7 interrupts, 92-93 °C,
1.05-1.11 M iter/s), but those gains have no DT binding.

Pixel 6, non-debug kernel. Columns are TMU interrupts, peak temperature
of the big cluster zone and the throughput of a busy loop on the two
Cortex-X1 cores in million iterations per second. Measured with
"thermal/drivers/samsung: acpm-tmu: fix IRQ storm" and
"thermal/drivers/samsung: acpm-tmu: add .get_trend()" applied; all rows
but the first have sustainable-power and the updated trips applied.

Both Cortex-X1 cores loaded for 8 s, 2 to 10 runs per cell from up to
three boots:

  polling (ms)  step_wise                  power_allocator
  250 (before)  2-6 96-99 °C 1.01-1.12   29-30  81-89 °C 0.48-0.52
  250           4-8 95-99 °C 1.01-1.12   30-32  91-93 °C 0.80-0.87
  50            3-4 93-95 °C 1.09-1.18   97-116 91-93 °C 0.87-1.02
  20            3-4 91-93 °C 1.06-1.15   5-202  90-92 °C 0.79-1.09
  10            3-4 93-95 °C 1.08-1.18   4-6    89-91 °C 1.03-1.14

All eight cores loaded for 60 s, 1 to 7 runs per cell:

  polling (ms)  step_wise                   power_allocator
  250 (before)  11-75 100-101 °C 0.68-0.74  368   84 °C    0.42
  250           44-46 101 °C     0.69-0.73  162   99 °C    0.52
  50            5-6   95-98 °C   0.75-0.80  573   97 °C    0.51
  20            5     92-94 °C   0.71-0.79  5-389 91-92 °C 0.62-0.78
  10            5     91-93 °C   0.70-0.79  4-5   91-92 °C 0.69-0.77

A zone is only polled while its switch-on trip is active (above 70 °C
until cooling below 68 °C), so an idle phone is not polled at all. With
the switch-on trips lowered so that all three zones of an idle phone are
polled continuously, polling takes less than 1% of one CPU at 10 ms,
and the battery current rises by 42-49 mA at 10 ms, 20 ms and 50 ms
alike, and by 24 mA at 250 ms.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 arch/arm64/boot/dts/exynos/google/gs101-tmu.dtsi | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/arch/arm64/boot/dts/exynos/google/gs101-tmu.dtsi b/arch/arm64/boot/dts/exynos/google/gs101-tmu.dtsi
index b81c332e6c42..4be34b4087c8 100644
--- a/arch/arm64/boot/dts/exynos/google/gs101-tmu.dtsi
+++ b/arch/arm64/boot/dts/exynos/google/gs101-tmu.dtsi
@@ -12,8 +12,9 @@
 / {
 	thermal-zones {
 		cpucl0-thermal {
-			polling-delay-passive = <250>;
+			polling-delay-passive = <10>;
 			polling-delay = <0>;
+			sustainable-power = <200>;
 			thermal-sensors = <&tmu_top 2>;
 
 			cooling-maps {
@@ -28,13 +29,13 @@ map0 {
 
 			trips {
 				little_switch_on: little-switch-on {
-					temperature = <80000>;
+					temperature = <70000>;
 					hysteresis = <2000>;
 					type = "passive";
 				};
 
 				little_mitigate: little-mitigate {
-					temperature = <90000>;
+					temperature = <95000>;
 					hysteresis = <5000>;
 					type = "passive";
 				};
@@ -54,8 +55,9 @@ little_critical: little-critical {
 		};
 
 		cpucl1-thermal {
-			polling-delay-passive = <250>;
+			polling-delay-passive = <10>;
 			polling-delay = <0>;
+			sustainable-power = <1000>;
 			thermal-sensors = <&tmu_top 1>;
 
 			cooling-maps {
@@ -68,7 +70,7 @@ map0 {
 
 			trips {
 				mid_switch_on: mid-switch-on {
-					temperature = <80000>;
+					temperature = <70000>;
 					hysteresis = <2000>;
 					type = "passive";
 				};
@@ -94,8 +96,9 @@ mid_critical: mid-critical {
 		};
 
 		cpucl2-thermal {
-			polling-delay-passive = <250>;
+			polling-delay-passive = <10>;
 			polling-delay = <0>;
+			sustainable-power = <2000>;
 			thermal-sensors = <&tmu_top 0>;
 
 			cooling-maps {
@@ -108,7 +111,7 @@ map0 {
 
 			trips {
 				big_switch_on: big-switch-on {
-					temperature = <80000>;
+					temperature = <70000>;
 					hysteresis = <2000>;
 					type = "passive";
 				};

-- 
2.56.1.987.g2ec0ab4260-goog

