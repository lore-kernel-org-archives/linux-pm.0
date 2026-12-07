Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796662390;
	b=X8aFv4eIuyWOxnoNwSX26OoLw9E9CjGRTA5D0C5mulh6/uZMQy/Lrbk7GAK38ecoqSao
	 4wAtnxhYHFzDhWZyBP6R6ayzlyA0FEGqgP29AqMGIzqlhjZDVglvB43Tj5/LS4MPvpaht
	 /XMeACQFZMkzPnLVlbxWii3Oclq4TPtSfWIXWAwIKHeECcw+t9Vwr+72/SYyTC34whvXH
	 exE1K/rBVj9fiFjOVlpszri3FoGJJ2dtaJ6Lnh7xw+h8zNygmca/4NdzLHvpNJLXmOnhz
	 J4/YaJGa2ONreRdhSVRzOXE3lU+2gGxhjvDCmVDt5XHZ/EObS0Dw6qoq7sruKLJ+ACg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662390;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=AzP/BepOGJN9bB0Cv8U3xsEXsUmPefBAW8/5sKoMzd0=;
	b=z+c8mlJ9cPTiSBF/LRTGVl8l1GzS3uFV4EjaOBv5/NOQL8gNlyH+uTLAyGt7SwUIXPN6
	 /uUKAtGsYdEZLopeexxYDRfUAhKy1p9iJZPf0ozeR8mQ6hhkXgVggqu1MMvBWxfmF5FU1
	 j2LfSz/Iy/N/WTSV1a47puAgZH40wFIgLb24zPfqD2tyErrK4mTj6E4YpP3/1nYkeru1z
	 uFmXM1Cz2PRgIKoFEaJ/4PeGjaaqopkkT4FDfx5s0lF30vUfCU8ANUVs3zqEezXmUnFr9
	 bz1NScRWTKlypPb/0vjoiNhPnSm4XzMac68kwC1ygjnZ48RtpIP0s2OiVm6ACHTDJ6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="soK6wu/Q";
	arc=none smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 017B2606A32D
	for <linux-pm@vger.kernel.org>; Mon,  7 Dec 2026 16:53:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 017B2606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=soK6wu/Q
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6b8815693e2so3943662a12.0
        for <linux-pm@vger.kernel.org>; Mon, 07 Dec 2026 08:53:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796662387; x=1797267187; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AzP/BepOGJN9bB0Cv8U3xsEXsUmPefBAW8/5sKoMzd0=;
        b=soK6wu/Qq7nGyaCc2bA2BGFJTzsFZflw+jMja7VFW6VzfS5kz6WgMjALHd5+3FGy4M
         ER27angAidjNPYa3fraAKGSGSuXbGbqek0fB62yrOJlzoDrv3ZaAK70yNc4F8DbwJHur
         kSgBz3jvxVi3g6n1WsfZ9o9g8YgDP+Q3NyJU03Dnqjp9ywyYXe4ZdiJJq4whvaz0u21o
         dYXZT4Bf0EdTFPREUvygNb9HY2chUK3sYOLZHzpi4V4+lKhF/m/0uJFTPsjb63H16yyt
         plk7yJ1o0FXUEZqPwSdYuj6SanpCzv8JFUEiEAeHnODuOSpPNiG//FAXyY6/UjbFxCVD
         h/SQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796662387; x=1797267187;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AzP/BepOGJN9bB0Cv8U3xsEXsUmPefBAW8/5sKoMzd0=;
        b=ZrxKZUu/u1ZOdE0gGr1iW+th63bm6gIleB8mDZ3JxIi7gxrV0+iIpHS82x1IFO43rr
         xz0LBDJZ/B0CBjmvFfEV+kKiboFhU0VNeUg80/w9IfdgMSfKCgkOQwWgnqWQicyGA69f
         EHMIqaedRHskIDzGet5LlkheqwPO25KOVwTdKbZMZodItUFtbbMirSQab3wMiEcqs9q1
         DvrT8DT1y0mSOqeH9MBUNxmAinkDAuZzqqQjjK6dJ50Xf5oCpKFN7oCES1KSbMHI/NQk
         JdgPOLga4dfyn2T4RDX7RbZxx2GJgiHI1hllAXLstsWmRiISBMeMLcpIte4wBUtaXb6X
         qgVg==
X-Forwarded-Encrypted: i=1; AL+hErFsqDJMGdVDNipDZ7TdBf+8pf3NqLuSIZ9+10quN3dFc6V8xnL7lOfC7VAQ9m6raKDEFxz65b4roQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGAlRdc/7033SZlcl+psEYdcp6hRthxeXHp3e5CsiEGTxNC08Ud
	Ny/xrpHuovLHwGTj4yUyd6ZMNezm4ebWs5eLsVlv8WPx/E6pL5Duj/YLG/m3Tps/ZqY=
X-Gm-Gg: AZFdTZcTJ7mDg7TL9x/7RuiHfOxzb5+KFpmMpkIfBBjsqyHj4T38Rnul0qebBCAIn01
	cGRQAUR9qyRUyYcllVMYhxEopxlPX/kJ4orqPi87Twf/cK0O1fuHYiLHqAoNzFqjQV0zFAp9N5I
	8dYjMRr+aK7bNvbGCbDvMltAv1tUjs8c5xuWYzeC/0IxQkETsWUiKTXqTAY2A3piNGPtzl/cfUZ
	My3fOXxN7T03yvP8iEagp9Ogpmv9gsUCi/3CNS4wRPU6j8iKPazTe9nR9ERgKGWf912UgzsuJEQ
	yA/JkI/fr7uj/5qoR8FMWxrEv+8nj7978UMjQO/UACqmQkgevcM3a7ESTNDu3CtevBF81jBmvku
	vzUoZeURc4LmGjmu5sFY8gXcZp5t/ChEG7tlNmKIgBc85Czne7Ru/+C9tSWPbdc9baL/hJv0dpp
	X6Yyusr6O2BasuqhCxAHzkjauTC9ose2fEW5f8OO2nLGUz1xnA/ZP7ZpohUJVI6iwNZLfypM6io
	1LZVlFMkkUMJhc4f9sdgU/sQNkvnhMyGuImi0l5usLsSklyfFpqZeu6/jVN1wKjfvPpY45Bdjq7
	rHyxEPoh68Eaqk/rEgyrQb3DTub5EHCPYUQ7dTgxDYWav57m5XPbEAUewGK+QYAhpJ/EdX37/Y3
	4f6Ew6UBBmycvDF7UDCzbHmyrAMgvnYZjDmgj6H8=
X-Received: by 2002:a05:6402:249e:b0:6b8:791e:5d4d with SMTP id 4fb4d7f45d1cf-6bcc0c6220bmr6103035a12.27.1796662387534;
        Mon, 07 Dec 2026 08:53:07 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbc00ed87sm3419771a12.34.2026.12.07.08.53.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:53:07 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Mon, 07 Dec 2026 16:53:01 +0000
Subject: [PATCH v3 1/7] arm64: dts: exynos: gs101: raise critical trips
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
Message-Id: <20261207-b4-acpm-tmu-irq-storm-v3-1-cf7a288d17cb@linaro.org>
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

Pixel 6 can shut itself down for overheating shortly after boot. A
debug kernel (KASAN, lockdep) based on next-20261123 with
"thermal/drivers/samsung/acpm-tmu: Fix spurious CPU throttling" [1]
and unrelated pending fixes did so in two boots, 67 s and 68 s after
the kernel started and about 12 s after the login prompt, with no load
test running:

    thermal thermal_zone0: cpucl2-thermal: critical temperature reached
    reboot: HARDWARE PROTECTION shutdown (Temperature too high)

The critical trips of the three GS101 CPU thermal zones are at 105 °C,
only 5 K above their hot trips at 100 °C. The acpm-tmu driver programs
the hot trip into the TMU as the temperature at which the hardware
throttles the CPUs, so a loaded cluster is expected to reach 100 °C and
to exceed it briefly. On a non-debug kernel with all eight cores loaded
under step_wise, the big cluster zone reaches 101-102 °C within 22 s
in four of four test runs (two boots, sampled every 100 ms, load
stopped at 101 °C), leaving only 3 K of margin.

Raise the critical trips to 115 °C, matching the final trip of these
zones in the vendor gs101.dtsi.

Link: https://lore.kernel.org/r/20261125173959.2198116-1-christian.loehle@arm.com [1]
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

