Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798130774;
	b=vBSlELqI8q9KCS97Gbk1uEJ5Ty+1LWP/+Ymd6XF5dOzHaC31RGc9lWfze76d8Ta3rvIZ
	 2w/Ozdza2s5XcQbD/LM0zZEWC/2DVuEKR88pPt2HxD8B8jblhlCgaSPq/hM3SthqCPQ9u
	 +vsePXM+CEw6b0cIPe76BGg14OhHkwP7uyhR2cqQ00Ytl8qObw186LuhHuXXbOVTSndfy
	 qzjczZtMZsLoS4ik/tgU1W2j3Mf+HTeen3yOHwJyyXqp3y2iXlC0RVEqEL9PuKiGvZW0a
	 v9ltIJsKJFS3wH0AAsfGYJMHrkn3F5tcWR9iI2IIDD6FKCBsXeijbA5H67b32pxNbUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798130774;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PZruneQVoqNhr21YutjG3iWWCMqjHmAG3kpi8yFWI6I=;
	b=vW3gD4tYYqTrAGVpgmTmzI7p8so+DhFE0V/b4ixVzRPWg8A4chaq0w57hw7KEZkduwXD
	 TNEjb/SshYw6YIR7dk6dH9+p7jHWcoX3tBxqIHtKXJt5Y7quGtVnDolj5Fh28w5jVco5Z
	 +LuR7zRnaOeDXk1GrU06g5eyr1lZ++UtZ0bCn2KP4TDtSAqB8ftSKOEXxn2ogfpMQ7u8E
	 Yl93bGxgAOS/7xoTpyYgXsoVsZOdCb7DCSzmB9V77HIaFVMvW3k8bvfbGvTHXi01ogabK
	 UsR5nXJY8ukOe17LCAH7Vu+4JOWfE0ZIWIVweSk/2Qo/EXpA6rEqV68K/wtRreQGiJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oYrxjLNl;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9397460A2605
	for <linux-pm@vger.kernel.org>; Thu, 24 Dec 2026 16:46:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9397460A2605
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oYrxjLNl
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bdd1aca78bso18708145e9.3
        for <linux-pm@vger.kernel.org>; Thu, 24 Dec 2026 08:46:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798130773; x=1798735573; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PZruneQVoqNhr21YutjG3iWWCMqjHmAG3kpi8yFWI6I=;
        b=oYrxjLNlSoWIE7TEp6NnjnDfiy3WSZt4fcQQsWZW4BPiO7x3YOrMctGYqaHG3QV8VY
         1M5UWMX0EARK8TvJ6A5xPDnVHLYr3sxIsgrE68GlJZ1+Ezeo3WPfyKSc7Vz1OKwQYK+f
         6SiDaLsvEZIabGN9swIosv2f+wwX49HukA8yozDth9/3VNpsV35RsCrQNy1qITl4nyhI
         BD9AeZVMbA3amR6inISM/B+NkG7u1cfncyB8ZvCNPYDYWHN/pqK8YiutL0G/xUGRAa6l
         H+2OyRAABStLMVrw1AZVngo6sYht5Q4TLwstsKbNgL0hblGPs6IwQ8xpuv7Hpc8k2tbO
         GUWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798130773; x=1798735573;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PZruneQVoqNhr21YutjG3iWWCMqjHmAG3kpi8yFWI6I=;
        b=dZTwIaSMjtaJwI6ZzSFD1WU29Zg6CPDjP0BuqdoY3S57RePWZhiUZVAjMIJhoCktYB
         uZuwjVgPDfyeNZM4mIttkmrOGvl7JZDJ3I7aVIycgeQn0SqHIsf60bOv27wxByrarD3z
         8ER/LMe6X+njDyTObd1cQ6bI2GD+PmrEj3IrpMteD6Ma9AUEjmE1eSVY8yNwUsll2ezo
         tEe+tP49yNTEwW957a8emOiQHPR0ldGoRpJ8flPKGrS9rNE9qCVyyk/YK0++l/qT14tf
         UqkMLBVQ5pGzdHES/O7yStJIVryWBy7uOJORUNtVQdp9ubMKAL9fdFmtBk0ptfNMeBF+
         pyyA==
X-Forwarded-Encrypted: i=1; AL+hErG7gSCtyIspr7X5zWoZloNL7Mf3lYxPuAALxmhGgX3JUgqBh6c6yC5Y04nnRZ4ylsO13NOvLiWu+g==@vger.kernel.org
X-Gm-Message-State: AB4q+uFct+BFyRhmWu0K7iG/8Xs6I9wVXPGlOZLRmfhe5V+5jyz947YG
	2IgdvYW9GcTMWWLu/35xz99B9riF1RHsUESREbbYiZasQmarOKiW2EPU
X-Gm-Gg: AZFdTZcv4451UlghFOKJhpq03mUmgZmi4r/JCKC1W7A194QMVNoH83H0nfRAbey1ARm
	UweUM/EKSjcdebPV9t9/QeSZ97QtC1UxJvCWUZTCXJ8S67V9L8DLw08X3825XKxBvZhJBO3LQ5c
	rrAPlPZiqzVyAXNV5H5Nd1zoBKbksHjgprUdLC2Ur8oixsoE/nCw2A3b9C7Ao59u76NuIqC6Q/D
	oAyVLosvi3R7t89XKS9teQkWh80azH/VdcQCF0ZL7VAtz0M6v54E4qvRBUHp8QcPWG/Bc5Chfc3
	yl/RBq4H9Uo06jYMIATMme1QnmFVjsIF72P1N4LogURNlzrHbgu6zFKBxT/8y+YO8dXNmQwHemg
	vZppB8G3Puo5R5mwAGmnCLu93oM7qhicD/DjkX4cYoZhyFEPgxZKjOZ1TEuEjwDtrGUKBZn0wtG
	eogBYQANdGddYrQ6/Ug9pK2hQR7FzIGOP+H17BC1huR2/9wSN1mVCyTUfgezgj4hrnDQrhlL5Ur
	IHNkyzuqIjczNt/Dwx8l/wxuTdfHnumGLixXv+ZDuDl+go2mUWQyfkqg3yqyUOto7lCqW5Py9Cs
	V1SON5bTH6rpkujPiZgec44QzRkb3MMGRpaVyPpEpMyR3bU1ND5gm7oVSuIYZYAz46jAz6E3xS6
	SScxMlrShIyf0QZJoyWvtxuFb3FiiLwtSsO70FGg90lYnveFIaDtQ4bSQdDju1MOFNc5C/HeEkU
	3kZLGrPnIa4KGy4axwEx9UjUtzaZGCWethly0AxfTQjNsmLoOQthjqlac=
X-Received: by 2002:a05:600c:8708:b0:4bd:ac38:3db8 with SMTP id 5b1f17b1804b1-4bdcf8d62e6mr166439355e9.24.1798130772833;
        Thu, 24 Dec 2026 08:46:12 -0800 (PST)
Received: from threadripper-fedora-workstation (cpe-109-60-82-196.zg3.cable.xnet.hr. [109.60.82.196])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32b42sm268156125e9.1.2026.12.24.08.46.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 08:46:12 -0800 (PST)
From: Robert Marko <robimarko@gmail.com>
To: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	andersson@kernel.org,
	konradybcio@kernel.org,
	abelvesa@kernel.org,
	ilia.lin@kernel.org,
	rafael@kernel.org,
	viresh.kumar@linaro.org,
	zhongqiu.han@oss.qualcomm.com,
	ulfh@kernel.org,
	lgirdwood@gmail.com,
	broonie@kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org
Cc: Robert Marko <robimarko@gmail.com>
Subject: [PATCH v4 6/7] arm64: dts: qcom: ipq8074-hk10: include PMP8074 PMIC
Date: Thu, 24 Dec 2026 17:44:37 +0100
Message-ID: <20261224164554.970498-7-robimarko@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261224164554.970498-1-robimarko@gmail.com>
References: <20261224164554.970498-1-robimarko@gmail.com>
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

Include the PMP8074 companion PMIC description on HK10 boards. This
provides the S3 regulator referenced by the APSS CPRv4 controller and
allows the HK10-C1 and HK10-C2 device trees to compile.

Signed-off-by: Robert Marko <robimarko@gmail.com>
---
Changes in v4
- No changes.

Changes in v3
- No changes.

Changes in v2
- Move this patch ahead of the APSS CPRv4 node so the S3 regulator
  is defined when the controller starts referencing it.

v3 https://lore.kernel.org/r/20261223203117.1652562-7-robimarko@gmail.com
v2 https://lore.kernel.org/r/20261222191825.1086039-6-robimarko@gmail.com

 arch/arm64/boot/dts/qcom/ipq8074-hk10.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/boot/dts/qcom/ipq8074-hk10.dtsi b/arch/arm64/boot/dts/qcom/ipq8074-hk10.dtsi
index f5c125e20ada..2d8d773216b0 100644
--- a/arch/arm64/boot/dts/qcom/ipq8074-hk10.dtsi
+++ b/arch/arm64/boot/dts/qcom/ipq8074-hk10.dtsi
@@ -5,6 +5,7 @@
 /dts-v1/;
 
 #include "ipq8074.dtsi"
+#include "pmp8074.dtsi"
 #include <dt-bindings/gpio/gpio.h>
 
 / {
-- 
2.56.1

