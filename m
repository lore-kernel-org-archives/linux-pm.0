Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796662391;
	b=FWbJ0XKh/8Jjy6dmPlZ9nP62d8ec1rqsenEduD1eGnIukq44oOv8HVq/PzKN0noACQWk
	 i3Joq1NagPoZmauRnwyDcHx22g1kMUs5LC7Htmp/I62CgOkS9ByoTwBOjBxrVySRlNACV
	 5R+vCU+QZwNRD+nmDhmMIZiXp6lNbbzZYDJ5B0b2nofkzVSZtW3mXyajvN7TfYhhsuPyU
	 vIs3xEhxLPrI+LHV+hCSzmRoDpkxo/L/36kl80a5QEodRFffJ3/O/PyE2pzyZ1+SmgQUi
	 Kp7vHBB2lW7c3iAZ51u+5r1LkuTl0RE435arcH3Xz4tmTm4viD8BVr4QdJC6Jmuik8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662391;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=/JD3YirJJixHkSqqH0Z991jSdoBn0CUunXmYT+zPoKw=;
	b=A/LONgNbRyJEJDVe1Vp1LMaSDkxzNVoq5ybYU7MbaJ8Ba+AvaLIuD3DQX5FVYodNOxeb
	 1W8OQz/W2AG61B8uMZQFP6bKC/ccfnTrVIlpts58/mk25+M4SRZjwOX9FiPxmNRqXBmdi
	 pe8L66ZDjHAC3HCA7A3Y+RSJAAhPLbkJ597sGCTVdbHpSUXwlfMoUZVJG8YFxkh6U/1rp
	 2PnmcI8j4k3J5HXKa0UnGcUJbUVgxLb8PC9penMmHGLWHaNtiqwYq1vIrBjyucJisqxZ0
	 PmAccRngOdzbx1IgLgWMmzR+iuqNonnsDX+tqBdDETMnqUeuGVxhvQQFFQ6kYkPrcWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Am5OTGhx;
	arc=none smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41219606A689
	for <linux-pm@vger.kernel.org>; Mon,  7 Dec 2026 16:53:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41219606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Am5OTGhx
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6b8a2518f7cso3798601a12.2
        for <linux-pm@vger.kernel.org>; Mon, 07 Dec 2026 08:53:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796662390; x=1797267190; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/JD3YirJJixHkSqqH0Z991jSdoBn0CUunXmYT+zPoKw=;
        b=Am5OTGhx2A3hRv1//z/oBhnJ2sDnTOREP5GFSyevMAqm96QoDdvrLiYTfgS0p8Q0uO
         gcvGds13AGH2tkCptBTfzgS2zfjUbwMEdYHuyC31tbVX206/hAQlcMVBlparkUqsPYAZ
         RM3SMRcPq1YBAF6CjsfIN6kNVK0iDjhSADwRvsDOQF7QYDT5MtHLhEb1+9OSk54ZOQje
         BU5C8x5PkuSVh+ItBV+R8Wy5U5G4Os2ww+RpI46ILx9G0/te5q7bolkPLzUJaiaR9XPZ
         ToBvU+XWhKLHcxl16rrs3Qc8Fw4lDJ4GCG/PdCp/mQURbXzY+nywxPZw6Q6jk4nXWJoy
         tW6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796662390; x=1797267190;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/JD3YirJJixHkSqqH0Z991jSdoBn0CUunXmYT+zPoKw=;
        b=q7aDudfTsg2fJW4Qf8qJzp+DUAFNpp3aN204+3NW/hikyEBJm0aQnbx9v9ovEAzh/o
         P5wvKRh8PBY0triyagzojCJc/XiyOfgxMtNsbKtHJOm8GaBVx2Vt6/NK1oqo1fuf1AbQ
         N18Kf4g0vcEMDjuqhLRgExyHAOx/mhMgg5lRi1Es9Btbi0xc+w9j47ZBMbSF0daInbBc
         /7uF/W9qKC1DHw0mg+EaFNML+SfBqHSFfUwoMb0pKA5xLOSSsBPKccxpC8klIeD5JAVP
         StBS9/543mujhVg+bzZ3nCaA0rexePa1grnKVECa+8tkxmPBuf+rHERBexQd2513ZO8r
         2jVg==
X-Forwarded-Encrypted: i=1; AL+hErGCFcVigf8SqQq/6Vcq0R0QJSkU6YcIMtTtKxXVuo6c3DLft/WYcwP/nTanjpgf0SS62m889koeSw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFEv0UWNwWUeJcQp3raebIsZNu3UuJw79LkRLEMvEzR1OrEfUxl
	qLeV1dC34zUAL3q58SJuDWWfzczwjUL7oybJtzyJRsF17HqV4Rg16PBL/rZaDGc77gQ=
X-Gm-Gg: AZFdTZeiafUBEe9m80WpEeT0tei3KQ2JWft7/scKDdA1/kVZMYgKgRwNjrPB8+rK44o
	XCHhgccHd5qhJv6mbbu6BYP7PLWm7QZ19QXJfZ7D1LdLYdqwvFK+4rezx5kQ4ZzMkKXb0BjVnpN
	APcNh3rkbXtmdFE7c/VPpQv+B02GVqT7XuSYQyxionnZc3/m/cHgW1DC1iIXz1n7gVQh93IKSzN
	RabgL69QoP7fPjkfDyxsS11dEogZxQqhWsc2g2X/M47FzuvzrwDkT9uUsa/dOSxPxI+uQS3eqQx
	MRDQo0OkXDjTHfs0BIX6b6xcYCgWsZ7W2+9ijn+bqNJqHA4cUiAN0gHZSeAhByvQbR1Y6m92ley
	33Oo3OB4sFI/gmD5hI1RL78MsMYmbpPHVInhIKHWpAcsZOSF1P2iGFrBa+9l2aL4O4QCJEmGlFZ
	2IQv5Da6241FTepeCF1+tyNA9xVvnuErGkfRg0tK7XC/K0W9namG2tE8Dt4HWmlUe/9rHGXF3rn
	6U86Iv9fzaAggVd6iHtnKU0VHhIMHGESaGUf0/GRrEgJwrmvK530npYDf0rqpLtvWu1MykYy2k3
	R+/TMuXySXv5aJTcYLU8b/v3ZQAvisalRsyLUlWA0YhN4NjfhP/o4++BkPrTAeQx4LVzLYwskKc
	ungX0f/DfftmYlLyJkQ==
X-Received: by 2002:a05:6402:2353:b0:6bc:5f9e:cee8 with SMTP id 4fb4d7f45d1cf-6bcc0c29c8dmr5782239a12.12.1796662389731;
        Mon, 07 Dec 2026 08:53:09 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbc00ed87sm3419771a12.34.2026.12.07.08.53.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:53:08 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Mon, 07 Dec 2026 16:53:02 +0000
Subject: [PATCH v3 2/7] arm64: dts: exynos: gs101: tune CPU thermal zones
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
Message-Id: <20261207-b4-acpm-tmu-irq-storm-v3-2-cf7a288d17cb@linaro.org>
References: <20261207-b4-acpm-tmu-irq-storm-v3-0-cf7a288d17cb@linaro.org>
In-Reply-To: <20261207-b4-acpm-tmu-irq-storm-v3-0-cf7a288d17cb@linaro.org>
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
 linux-samsung-soc@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.14.3

The GS101 CPU thermal zones are polled every 250 ms while a passive
trip is exceeded and have no sustainable-power.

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
2.56.1.915.g69d5ec7298-goog

