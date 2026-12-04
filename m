Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796378728;
	b=gH3qPSlalRNEMdqVvIQsklxoynTIs7DKUYs54aCyPs6VyFECsXGWf5c22t1MKcO7xhYv
	 ccfE/6C1N6lH9lEgtA8S3fhbLLXZ2r4x9QtpTHipwlwejzIIzXj2VFt2nf7QtEIYp6wnU
	 mOUY+B3t62fGGwLzmNuZU3AtngckRRBTNch5syTPzlYSouUqVZDgsyI4p+e9GIja9mP2m
	 VmPt9v1iF9QeH9awB5M9qLoFF+IYjsoNK3RHOBPhPumTP5aUJYaCPyfoSq8ceiuH9RJZ0
	 Uz52oWuuIiAHnq4BtWVDC9sAw5Xav83ABTQRWllFnRs0bVleGxfcbnfzdFrnycFcgiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796378728;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=TEqH3Yo4M/9DyubuSiEa4uV7R6KbERy4FUP3UdyRcTw=;
	b=CT1ywS8svrxcgb+Ewba0IqkWqMVSfETsVGpVrOaP4qJGb4lMP3w0kIwOyt6BiBI5ePbJ
	 b6Y6d8iV+QUYcJnRiBn9r0b9yKyVQXXkhO2qay2zlYWmPu8oHcA138tg+079G2ZQttk4T
	 U8A733V2EQFAjJHAIa+zeXShZ3By2D6dOvBxiFxzjx6x5IHAr8LNyLZ43wPvznMtlgVZr
	 5HHCcNXcyaJ6peiEaBOUflcECYXX8RhovYuCMW8fLwG92cKK7F8695DgsVUc9bNp9nFti
	 EwV/Zg4uj+FV62UymqJmi6NUcnNRvVScagqBSgp95ztBPWZiLYKLZn0RSxhrX/55eZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=p9OO1nja;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95CA1606A32D
	for <linux-pm@vger.kernel.org>; Fri,  4 Dec 2026 10:05:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95CA1606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=p9OO1nja
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c4d28f75d62so136004366b.0
        for <linux-pm@vger.kernel.org>; Fri, 04 Dec 2026 02:05:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796378726; x=1796983526; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TEqH3Yo4M/9DyubuSiEa4uV7R6KbERy4FUP3UdyRcTw=;
        b=p9OO1njayQNg5j3gdsF41CYVEL0i0UmRMF3J/PdIj33chE0PxRySe4Cc5azgeYvEV8
         l1kI3m0w6mtPnz0KaHJ76dPQsgiGnjJQ9ryQuSZyPjYGyhEQD97z2g3tnbmytpauw9xD
         arljujNu4IRi5NNHGOJxn83bSk0gaYr/0oGYNiSVh+cWVFRO1VINIejtCl7lu2vx0A6A
         sVkKhRMUynr8bsVvN1w2R8Y5eknddTjPmgyaSGXcRCZ6di80hdaXyDXxxZr82iG49J29
         c8qB8VvctJWziWTQQRU4hvFQPIeOvvaD7qz7isbpBl6GrT6KbH771WoLRM3XIklBisRq
         KTSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796378726; x=1796983526;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TEqH3Yo4M/9DyubuSiEa4uV7R6KbERy4FUP3UdyRcTw=;
        b=AfmnDgpy6q9x7cVq+OPLznIzlwXNPhQEjbIgzLmaZN2dbXDS8OZmCBe8JILTBIGhcQ
         MlM/NM514DyTHlU5ZnQ9p/o2LivsCl00SFlXWrHE+QWJjDjRYsByG89Aas048RbrKBPJ
         mjecalIoIiaBKlWM8LnCewkYQPwR6BSiRkxZ24L5TYvrMeRQVi4C/D/Ri510FE8hbESU
         2+880zJM1j3t4D0POSlLzXjYbsl6IrdruTzFicKfoceTHoJ2rLIiwGoEtVE4PRqqeFx8
         WcJ+nQ++/mCyodTvAcKf3iqLFzpd+UOlDGEevmqGPmDbSDKLnGLDih6CDtraNWWbRw7g
         u03g==
X-Forwarded-Encrypted: i=1; AL+hErH1xhMOUDkOlq01UnjRe15vhLhDgvxKDd8haJLyJgch7G5ojN79mNo+iH2T4b/zmvpZjsgkXJ67Mg==@vger.kernel.org
X-Gm-Message-State: APuU4Z/T3XZEObdLvr7mFQvh6JilZAvWBMKpNAkawqhhcsf9lWJbd6wW
	VXp0ZY/xQCwVuELPDIBRRjaI5PzsJB9TN/pAnf+8euEWuY/kunhfaW+ZQRibM6oV7+Y=
X-Gm-Gg: AZFdTZedsdr0TDEegjavHkn7WJSinaEes66iGY/6uWRwMA4NPGjWr3q2oayHMar8Leh
	BdNm5/ZNFWFb2/2VCRed1SKgKVNpQtGg5hcEee5V+xzHHFpSbHCP0gUE7c8YGYjcWbNDacSI5LA
	PI7t4ncvAfDWcH8lJ6mHxAGxtq+g2ye8QeMxFAeq9ADVNRRzN+J/7E6f0ECyUqvhTuuX2A1oi/1
	BrUYfbO3gYQyqYaey7Ut+8aGwKEJ9o/mujTgcWIBAwTYsBcRtEtsN9nOT779v5Y7XUP0rw0hMnw
	HmnSfo9xYb0lahhKIf+UtL0hVblOg8+4kTFozjAhNf2lG6s+g4l0xZlhXQ/DCwhKzIes15/fuhI
	Wsh4no4dET6WOnwxiqNFzNxZ6dPwGIZGl7MfYcjQFjmJsnOMY252OdKTFmm9Oci7rPixHZt1Sx/
	xCCyfeOUbIbJ1hs0XUMZDIyG9ObY4JXACK7dCXwJY6mdxEQ1O47nBsAhZ1vVORBIuSsaow868sB
	uE1BZEWSZjWY6Tod0sXFg/9dXio6qtEhfStbHnGYHTJVxoiiiG67UNF7ASNoQmDeZXi2+g4Rjep
	YEWKV0PD6BzmQFfFSNoCqfh0uWf4SvdwqzYv2XU9PIUdNaxUmR8pKG2RWW1SFnNt0jmu4UhCS16
	Nk7Bz5h9FVE0V/POjwA==
X-Received: by 2002:a17:907:802:b0:c49:8fa2:4a22 with SMTP id a640c23a62f3a-c52624c4ea0mr97554966b.41.1796378726092;
        Fri, 04 Dec 2026 02:05:26 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b42be89sm96229666b.59.2026.12.04.02.05.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:05:25 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Fri, 04 Dec 2026 10:05:23 +0000
Subject: [PATCH v2 1/6] arm64: dts: exynos: gs101: raise critical trips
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
Message-Id: <20261204-b4-acpm-tmu-irq-storm-v2-1-614fe39140ce@linaro.org>
References: <20261204-b4-acpm-tmu-irq-storm-v2-0-614fe39140ce@linaro.org>
In-Reply-To: <20261204-b4-acpm-tmu-irq-storm-v2-0-614fe39140ce@linaro.org>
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

Raise the critical trips to 115 °C, matching the final trip of these
zones in the vendor gs101.dtsi.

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
2.56.1.915.g69d5ec7298-goog

