Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796131189;
	b=jHTd+08jpKn+HuWRnseexGQNzZsaSC6tlX+/dZb8/S5YymYiqniU/ROikkHyTd7FstlR
	 JgYutymh6py5muVEiSYF/qPl1ZBoM5c7G1IozIzZidXky50yZjQuRbl++wFULEGGUtGKl
	 jjA7a5gb2BOPc5zpGVYia3EMI/PGYwRVVVEbFCz55DpkXSHXrRt3BYNFkEzJaA3eu/E8q
	 Lo3Rw9TG1ab6gzK1xWafHU+02+1aOW5llf68dJzCqbGO1oan9jDKNtf2f7bmEz2UDHWun
	 GONFpdGuEGO/POml5jwfwJvP687XVola4EUCyG8PpMnSbL4kFA2vFOvhFR415uq8xCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796131189;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=hzcNdq+LKjA/8TIdvw1XlDMPlFi4AXtfe4yhVP04TEI=;
	b=0B34Kc1NIqCCWmqHuTFKyKPbVjpDbI7Q3jgeI4bxFSNWSsZsgRUbF5NkN8zJtTuZL9pE
	 33YRcoQoGDOgDVQiOIA3vHyp2CzSwUDNQ5HE+ZhE2mm12rwNh9ro8Fx3blOkhn83wm7su
	 YXbNBohKNl6Qat8QAipEiPU2TKmyKLAa7twSL4a7KXiZBpK9enAzRvfOi50ap47FB/4Jm
	 aZEGUFs7UqSP/AEnaoo7SjsQ29ZcrSub7X/4b9UI7UJpY2UBH0J6QQuVyjj1jtQfvV2kd
	 183MmJPQMcuLwgoVA4JkZDkoN4NsOkU150LjU7Fl4UVG57x3ImJuJqdMdmpHAJBPpWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="E/Fb1TnG";
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23824606A338
	for <linux-pm@vger.kernel.org>; Tue,  1 Dec 2026 13:19:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23824606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=E/Fb1TnG
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c5188e4980fso1021600266b.2
        for <linux-pm@vger.kernel.org>; Tue, 01 Dec 2026 05:19:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796131187; x=1796735987; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hzcNdq+LKjA/8TIdvw1XlDMPlFi4AXtfe4yhVP04TEI=;
        b=E/Fb1TnG8qMQsZ3RRM/PPyB9i5hD0DDmLChpSKyRPzI33lLXPbsgz0wleiGk7gABUa
         8bJCEdc+JiaOBTNb1V1kH9BXAu6c4KQqv7KsC2N0ctbZfiWVQ94KRIidVgtqNXQ9qXgn
         7l2W+conRqadtlTtT1CwnNYYyXCiW1yAvxN43xUxr2kR7omyILT0FV4kXRzeLImcYlLC
         FU/zKm9LkyMJ5M8eTjlO+n6JTmn1AIhFSrHQgwNG7FyxgTeA9DJuQ/7BVMxPu2iVFbA/
         C6jaC/KKb7U1K4RGow1W/mRJZ29JfDn7okrVn4LZf6PbpJ/VO6r65sJcicygZdMVR738
         yd5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796131187; x=1796735987;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hzcNdq+LKjA/8TIdvw1XlDMPlFi4AXtfe4yhVP04TEI=;
        b=zu/lZnHImZH4sRIDXLhVi4hW+8Gyg504Zv+/+SMDIM7xi/RHLiJMUNzXm2323rSbOt
         J7Cxo/vErzDWkk6t6ASDaQWPmofvX0SRPmxJyXxSTFekBfyH525OXk57MtN6t16iVjpd
         pdSupQZYLLi2OOVLvsZ4TcjtGLyF0plqS7byuDoStBpuyu7tJ+Ck8RUHCyqNc/54q59s
         0ao5WyT60YL+fmXS5pvIoIatandLUBFGNZC89oFooI8GRC2hlj31tOSDo5fTSRebjcmz
         A+5Q4VCiJ1uHOJeozgSiBldSKoK/FhaWe3EcZ5c2gveyfQ1UeYI1Uw+i/elW5paoMQGy
         6GLw==
X-Forwarded-Encrypted: i=1; AL+hErFHww6XSYgzrwjeXssXpS5p09frSRw7s0zu5RTBlAyoq5dTs7+71ENKO+M2nvyp6O7AHw43TUtRlA==@vger.kernel.org
X-Gm-Message-State: APuU4Z+se53HKGXwDi4hGjDr6Qx8hvI6GCX3mkKwgLqm4omDdsOFMGYw
	wYd3BYPp4xKyPH/AegFc6S9KFVrO3xoKOH7e00o8JYuaIdpFSKgxfCgCuVz7FhVnCxA=
X-Gm-Gg: AZFdTZfN7dPiYJcbFsMQ7MtU7rspP8aKZt3QPfcPlQf0VAN6TY8BwyXRNaIsIC/7y+h
	rUa2gZR56Qv5hX8jiE9QfxAhXjA+RwRnU+t9j5AcApQOvXKw8BFlY8BYuESsPx/CZ4TJXiHVnnX
	lP177kyAc7lldFOmsc3XYCHBCNCpEhqCtjINqa3fxST0Oxqp9Bw6A83QNaIFQoNE7oxNv7/E7i2
	pfltGSsWfI3sjZubwXcfiGQWepAWeri3XKhFgbq2r3eMqlCZq/VYc0v1bqIOMqKMDdPraZqeRqS
	I0gIlFlxqbVcE5wmdvE+I1MYNSlzWpqe2XUgiLPS/GrTi/0kpnqDjNfqMfdyT1q2NiWT+liNV16
	iFxjwECLmLnQTAnvRClAGyUjljt40ayCnHyj8csQjeo7rYY9Nejzc/EgMTnxvGzzPWGmAYizmNJ
	zvaLZM2LHlGsh1mLwymZcVnHdndCldZfOaRs/MuP5bwSTla2bhKV9CiYEwHFE9+5SS0YX2gZZdv
	dUy55hfyRWuWRJyPdvovSurBLjQbqzeN4EqbKSzsvmPcCUdDDm07Zslx+IYUlKlYS29Go+HWdvS
	lvoMaT7MvCf9m7qJ6seETcP8uW6Now9luDYuGQCeN+O58ka5rr1R9RxlN3cKBiM/SYFybsm4jm3
	p/redD/IFLGBOYVhtBGC62EhIYrMtw6pbZvpOQ1o=
X-Received: by 2002:a17:906:2445:b0:c51:257b:6c3e with SMTP id a640c23a62f3a-c513a84d6dbmr2365707766b.10.1796131187585;
        Tue, 01 Dec 2026 05:19:47 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afc6fb3sm1243292966b.62.2026.12.01.05.19.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 05:19:47 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Tue, 01 Dec 2026 13:19:45 +0000
Subject: [PATCH 1/4] arm64: dts: exynos: gs101: raise critical trips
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
Message-Id: <20261201-b4-acpm-tmu-irq-storm-v1-1-265039ee23d5@linaro.org>
References: <20261201-b4-acpm-tmu-irq-storm-v1-0-265039ee23d5@linaro.org>
In-Reply-To: <20261201-b4-acpm-tmu-irq-storm-v1-0-265039ee23d5@linaro.org>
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

The critical trips of the three GS101 CPU thermal zones are at 105 °C,
only 5 K above their hot trips at 100 °C.

The acpm-tmu driver programs the hot trip into the TMU as the
temperature at which the hardware throttles the CPUs, so a loaded
cluster is expected to reach 100 °C and to exceed it briefly. On Pixel 6
with all eight cores loaded under step_wise, the big cluster zone
reaches 101-102 °C within 22 s in four of four test runs (two boots,
sampled every 100 ms, load stopped at 101 °C), leaving only 3 K of
margin before emergency shutdown.

Raise the critical trips to 115 °C, matching the temperature of the
final trip of these zones in the vendor kernel's gs101.dtsi.

Fixes: c916d3263609 ("arm64: dts: exynos: gs101: Add thermal management unit")
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 arch/arm64/boot/dts/exynos/google/gs101-tmu.dtsi | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/arch/arm64/boot/dts/exynos/google/gs101-tmu.dtsi b/arch/arm64/boot/dts/exynos/google/gs101-tmu.dtsi
index 5ca8360ee97e..b81c332e6c42 100644
--- a/arch/arm64/boot/dts/exynos/google/gs101-tmu.dtsi
+++ b/arch/arm64/boot/dts/exynos/google/gs101-tmu.dtsi
@@ -46,7 +46,7 @@ little_hot: little-hot {
 				};
 
 				little_critical: little-critical {
-					temperature = <105000>;
+					temperature = <115000>;
 					hysteresis = <2000>;
 					type = "critical";
 				};
@@ -86,7 +86,7 @@ mid_hot: mid-hot {
 				};
 
 				mid_critical: mid-critical {
-					temperature = <105000>;
+					temperature = <115000>;
 					hysteresis = <2000>;
 					type = "critical";
 				};
@@ -126,7 +126,7 @@ big_hot: big-hot {
 				};
 
 				big_critical: big-critical {
-					temperature = <105000>;
+					temperature = <115000>;
 					hysteresis = <2000>;
 					type = "critical";
 				};

-- 
2.56.1.839.g22a8290db9-goog

