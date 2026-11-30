Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796048383;
	b=CggL0nMpUnXxAC1Auv4RlY+axhJ0lDP1BGN/rMRjkmQy6nkvkyALfIIXFYope/7ErV7V
	 egl8LHeUQX517DcOnrK3laRYTW2DQOKdMkmKfp0soYHkB1CCkZsFg/DyT/VigT8ExIUZV
	 G0jNc10K8DrC405IKwWoV+xuzJLCMvwaqF0k7lAcFOEBcSfobGAXjqxss2PGN5ckyCnpi
	 8dbZEYqwfsxgaMvKjMppzLvSd1lFQ9wymgcufrIb9xx3aqZ+y+FElboOxke8HTXj/hyMf
	 rYuOVqbxaAdHTG8s+VlLYNLnlCI1StmJ75uVK/Burhk/uSwrB7xcXzE9lT7qIdDSADg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796048383;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=If16dFkWs4SCc2HeigqHU5n3Yr/lJou/ylqgH330dfQ=;
	b=DemGkVEIUw9SxxKbbiOibWpH82VsD4eAD4eUm8IM0Du9Z6nd6IuY3g2kpi4W6C7Pybbj
	 RqkTYjcqXfrLfpePUwVj8EE/nC3VDGUTB8uFRNFQiRS4783XF5Neint+PyB611O82Jf7I
	 NioV/V40015f3PvLfzi3pOLG1xNPE+7EG5UcUVPQ8Km/9CNkF+oXwd5ccJQiqKxSP7zpq
	 oQNmSTM3PumqxvJbd+AcpVhws6ekqGwv06QvN1XreZmMeC/w2TVKR5EZ7o46cJd7YvYmk
	 AYI41ufahRpbZqjyJ+FQpP0oO+iqV1u1rSdmwkZZaDAEj4eufFmTbLonE/MHwbobxbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=mj0lUJ2Y;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6345F606A686
	for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 14:19:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6345F606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=mj0lUJ2Y
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bb85e07aadso130106945e9.1
        for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 06:19:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796048381; x=1796653181; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=If16dFkWs4SCc2HeigqHU5n3Yr/lJou/ylqgH330dfQ=;
        b=mj0lUJ2Y5VMUl/YQoiJXV2gJ465v5rF1bAQiRLWziM1JQdPrMeoOoc8qFHE3n0eKeu
         7YmmlwychYxniAy5/aFM5lj8Uc9G9/JD0IpXtHEtleTkrCFgfRdE/PPs7HqXB3hD3Z+F
         sHBfONa1SYEOjuBCcXTZiDbbqRLWCBWimhnzsVHc4Wlebro57veqb1g5Soe7xk4yw3Oy
         6tUMhTdY4hVAmR/8dpN/sNAoCjeBuD/ueFoDm8H/McghrnTi84dCE9dx8FzBpfgYQjcU
         lsqoAxINgq8LoEbpICVWh3j6kOsytKm///P5Ce7FkkZyGKtjaXtR2dcsmA7q95RTevAb
         2X0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796048381; x=1796653181;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=If16dFkWs4SCc2HeigqHU5n3Yr/lJou/ylqgH330dfQ=;
        b=wykleBZ9PHOvyFa/MXoGDhqjX18KQpRQySgdriE1rTtOU4ySW6t3htQuN93B6mhlyV
         dNWG87u0mLj+RwXcb0fFgBNoQOlONfmhqJx5aPgDYAEEbrSdTfGuH2b5Kb1QyNPLDLOj
         2xJMtrpsizPdPDcgy9uoIqNG53F5N2yvD+kyj4K2uMTwZi3Rhdwjv2opIC0XEZowW/sT
         fx3Mi2ZboQPCuoEI2KzLQEk/QH3UAeTWwOD6elGM8QQjklcNavrK2NZVToZqcGJkwQft
         s1ZjvaAfU2z5tFiJ67SNn56BajLDrtMc+9xisoTw8sx6DSD2XD4t+gWEyTBxgtyN+hJw
         +2Cg==
X-Forwarded-Encrypted: i=1; AL+hErHaHYBJCul+aTRtuAKdd0JFhTZ1yNPaZ6+24YS3YwTtcYO+kKUN2428fliGE9BqbBk5w/ZR2D4Q1g==@vger.kernel.org
X-Gm-Message-State: APuU4Z85ZHPa0DpnyLyllvnBXTxvurs+k38pead1zMVhiHxmMB2MFqSu
	nUksTHxA498gtU3T7ltg7DMeiNzWC+ZVkuViIsBrlg5aKqO8rMRmnu17BntsYPKhxQQ=
X-Gm-Gg: AZFdTZevQ+vyhkDwMDMIK8TZ3yPCw/2fj1FzBjBcfnkFbE4SPWGoMeCtruSFxr8WUj5
	EV1HXOFh+uX8ZlZgGyzHOejp95cDP1Ok2iJETEhaN80i2wzm2HVI6M3OTAIjq8sMJ7arPDGQ5Gm
	QXh+YKPfEYxdXPA4z9npMtOGrYa3aUYGd5SoFQgHu4kBF1E13sQrlkBLCFgU5KdsiroeU767YaW
	L8yj82uL5KGemi6tS+OpCHxU7AjWFzCuE+AgcIkWk2uJcDGRlR0azdV9KE1at2xCtQCWNuqNj7z
	LsIjmVbToMmkeB/N2PqzJS8aV2g4GjULPdKqhBYVs5Ba9JbdRuNdaUu/oZOqXr6BZeLkOy4gplE
	u3LDTzM35tMdvzzDWLYEz2Ii8xkI5XUYQSCNk1Xtqxy4dSgSGRKw23kMdXy9HKYAHQRA5La9vZP
	OIeMQLXzFrrw7qGCwiVE8YrdeulpGoPZGtJlBKFdW/1Ss+RmdSOEvIcMY7oo26PdnSR2BTSJlHw
	c3l/xubQJb1bl6DNrVoITSwhOgxhQAlNUw1GTz3pPHcmowlpPh5ou0zINhsxrApcznCbzyVyABC
	nk5oYqIedDl2oBT+YLluOCOcGFgMkImpjtyS+15DuinFvRsmZuMAmF0e
X-Received: by 2002:a05:600c:5303:b0:4a2:1655:87db with SMTP id 5b1f17b1804b1-4bb88785d2fmr652202725e9.0.1796048380687;
        Mon, 30 Nov 2026 06:19:40 -0800 (PST)
Received: from [127.0.1.1] (82-230-44-19.subs.proxad.net. [82.230.44.19])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bb906635c7sm624295435e9.2.2026.11.30.06.19.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 06:19:40 -0800 (PST)
From: Alexandre Mergnat <amergnat@baylibre.com>
Subject: [PATCH 0/3] Add the MT8196 GPU temperature sensor
Date: Mon, 30 Nov 2026 14:19:30 +0000
Message-Id: <20261130-mtk-mfg-thermal-v1-0-e0617e26f902@baylibre.com>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAPKFDWsC/y2Nyw7CIBQFf6VhLQkgD/FXTBc8Li0qrQI1Jk3/X
 bQuJ5kzZ0UFcoSCzt2KMrxiifPUgB465EYzDYCjb4wYYZJSKnCqN5zCgOsIOZk71oEb5Zw6SQO
 orR4ZQnz/ipd+57LYK7j6zfyNDM+lXdVdQ9YUwG5OKdZzF6TkUnutibBH7ZljkhgqvPLSWy5I4
 N5K5Sjqt+0DautZvb8AAAA=
X-Change-ID: 20261115-mtk-mfg-thermal-9f4a7cc786ae
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Nicolas Frattaroli <nicolas.frattaroli@collabora.com>, 
 Ulf Hansson <ulfh@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 linux-pm@vger.kernel.org, Alexandre Mergnat <amergnat@baylibre.com>, 
 Moudy Ho <moudy.ho@mediatek.com>
X-Mailer: b4 0.16.0

No mainline driver reports the temperature of the MT8196 GPU, so a
thermal zone cannot throttle the GPU when it heats up. This series
takes the temperature that the GPUEB, the microcontroller managing
the GPU power and frequency, reports to the kernel, and makes it a
thermal sensor that a device tree thermal zone can use.

The usual way to get this temperature would be to extend the driver of
the SoC thermal controller (LVTS) to its GPU sensors. This series uses
the value that the GPU firmware reports instead, because the firmware
already reads these sensors. Any read clears the flag that marks a new
measurement, so this flag cannot be shared by two readers: a read by
one makes the other miss that a new measurement is there. A prototype
Linux reader of these sensors often found the flag already cleared
without having read it. On the test board, the value that the firmware
reported stayed within one degree of the average of these sensors.

Signed-off-by: Alexandre Mergnat <amergnat@baylibre.com>
---
Alexandre Mergnat (2):
      pmdomain: mediatek: mfg: Expose GPU temperature
      thermal/drivers/mediatek: Add GPUEB thermal driver

Moudy Ho (1):
      dt-bindings: power: mt8196-gpufreq: Add #thermal-sensor-cells

 .../bindings/power/mediatek,mt8196-gpufreq.yaml    |  4 ++
 drivers/pmdomain/mediatek/Kconfig                  |  1 +
 drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c       | 29 ++++++++++++
 drivers/thermal/mediatek/Kconfig                   |  9 ++++
 drivers/thermal/mediatek/Makefile                  |  1 +
 drivers/thermal/mediatek/gpueb_thermal.c           | 52 ++++++++++++++++++++++
 include/linux/soc/mediatek/mtk-mfg.h               | 13 ++++++
 7 files changed, 109 insertions(+)
---
base-commit: f66469d9905b39d2c260a15d7d6db450f4db67c1
change-id: 20261115-mtk-mfg-thermal-9f4a7cc786ae

Best regards,
--  
Alexandre Mergnat <amergnat@baylibre.com>

