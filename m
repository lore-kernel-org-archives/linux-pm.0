Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797150839;
	b=EJhET1JRfv/5p8AoCT0ojzXp+M2cMZJqHgI0WKUmQ5h2PRz1SLNuAveiuIUnqtjWK0k9
	 p7ghS3hX/ZrFVT+v+q2RTxl3y56D45U4nSZg13MLdh/tvYwtSU1jgnfSugU9yExzUSsFJ
	 B97FyDG4gn6a7RKfagdv55SLe4Ki9Cl274JCcX2DdKwW4WdXPsaL8wGQBrzZK8UONESy3
	 mlnX9uuuxE56iixyxVt8s1o8kQUBwDLCGZbdufJomAxwGkVRHty9PaL0rwv964jrGWpc8
	 LRC5NCEJ4itOhtsWfXl7z9FWuUVGvAHDbFZcuUW9ZYdzkUnWjAnQuW/JV2AUO4CfyNA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797150839;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=hpw1Yc4rgljvb3orFzAvSspP/GCwLnXYFDbe/N+JoOk=;
	b=yJxkULCk6m8zp9ex5oq0PLnIBF6hzoF+apoQIaLrCS/pbEnu7UMXmwaI21sPP8RBm0PD
	 ZEWZBtVVxtI48nz2gaVagCD3D6G8+ZIHiGWxog5td6SdSPks7nreD8zgjeYip1nOBCYrP
	 L5yELo7tPB62sJm3RVk2NgGUwvCOwzJtXrT8VqMGunsm8GdyK4o2R+zm/+Ali2EfzPdBf
	 5jR7TrhxEoYr+LmyVxtU+cp5594M/DsCZgdtgjQvjmNiRI6HleIDBqp1K2BGUnK3td9Kc
	 aRLx/+XUQttWfyWO9PZt7jZDhTBjpziJaVWdWO6My+zOANXqrS+CClGfCIggs1oGedw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D47cF5Je;
	arc=fail smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B706260A381F;
	Sun, 13 Dec 2026 08:33:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D47cF5Je
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797150839;
	b=2qfVQeRFxpRMXlkoXD1tGwtTp1xWAC4dyNoxEh0zQhKaMxYFq4ZCGtb1eipR3Rp2Hyw1
	 +1onPSxSTudYBICuCmWe3iDtbMYW+w4bzKjaK1b1UILqm3Udg4Kfy3gdyuhRkvtOh6eQr
	 lXG3AeuV0fDvTtGWLf/iCKlX6OR1YN9HDCvKz6LHcKgTUx/VJiKcs9OnOujNpdgDqzmZ3
	 VjjfSbgahPsbS09KEZnu7jXOLA5UeZnG+O6vL+clnQz+2jcegHaQDDSM6x8Ac4c5/ow55
	 yFw5PA6abB9hXmiAAHpg2yUrRE8VgJhIkYjqQHJj6c5OrW63Dw4QI6oawPL2ko0a65A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797150839;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=hpw1Yc4rgljvb3orFzAvSspP/GCwLnXYFDbe/N+JoOk=;
	b=1DRMQQ0qguDlZZ+PlAOZpNXByyR25yDK0AxmgfZe81JT1aw3O66Py3iXalr1dXKxbmSl
	 H/AOZTJdKVJDJoR9gNR8tkoVysaxm2QQephdm4TkNINHldaVEqgGHu0/J2+hnhPUoGi3W
	 ESONOecFHxUdbM4XitLmsuH6KmFcocmvae5iu6gQ3eSRRkdeLc6Jgdh3SsIlCrhCcxAB0
	 9Q6xL/LjIWEwMm5FMackxXB8qmuK9HEpETnppj7qKmTKLibG/VdCduYqBUiQKi70A67RJ
	 pX3/I9V22FrOjkD8LoC4jky0EsUSeUBiMHOmw5AdBAE6dhkzT4Ztucbx+WPQ2LPVgDA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 108751F01565;
	Sun, 13 Dec 2026 08:33:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797150839;
	bh=hpw1Yc4rgljvb3orFzAvSspP/GCwLnXYFDbe/N+JoOk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=D47cF5JeR92hFFhz8fhqdirkBSQO1gGXXMYoKL7w6ZOpkHI13k4H9/NWUKnoC9Y3I
	 CciwzwDN+Kt/mtdgwO6wMSDlGm7yvJtCFqW2p4scvRroiH5fEIqS9IsKg2xn9G/WuJ
	 tkPLs7jGV/HO+AGE6BmO50hVneMMTJaeZDQZMcuYgdi+21W2WqfkmdoLKg1+2Jrpel
	 jgAQb+DsmRyZp7KGvvmB/6V/sGFntIfXNkqfXQy0BYpWPBV8j4ajeKOCxfLTwSnkqi
	 Z1iaH7dF6dBH/BwonDD4xByAiN9qKPT/UiS2MOfGvnPDhpZ/u802AbO43OERRM/qEI
	 9H1xsHYNp+uRw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 92F975330A;
	Sun, 13 Dec 2026 08:33:58 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Sun, 13 Dec 2026 14:03:57 +0530
Subject: [PATCH 1/5] dt-bindings: thermal: mediatek: lvts: Add MT6983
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
Message-Id: <20261213-aries-thermal-v1-1-0629a8ab2e4b@yahoo.com>
References: <20261213-aries-thermal-v1-0-0629a8ab2e4b@yahoo.com>
In-Reply-To: <20261213-aries-thermal-v1-0-0629a8ab2e4b@yahoo.com>
To: "Rafael J. Wysocki" <rafael@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Balsam CHIHI <bchihi@baylibre.com>, Laxman Dewangan <ldewangan@nvidia.com>
Cc: linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, phone-devel@vger.kernel.org, 
 Venkat Yadlapati <venkat.yadlapati@yahoo.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797150837; l=2701;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=Pzp8QofbeesVZkkiQ4Ip5GGLLt56cuFsBIVnZNv60AQ=;
 b=ZtLaHpDo9bLDO9b+wqXYZ17sbf0plR5VY6EQ7GzW7K6sNt0XZ995aPf+cJ8m6F74vsK+Xvlym
 J2s5OJoOacOAWOl1d4TnL5CE7DT5nW7bdizR1rzq1WxHkqNtci1gws5
X-Developer-Key: i=venkat.yadlapati@yahoo.com; a=ed25519;
 pk=e8KStCtEMvUP1Se/riB/KVnDAQFEVR2Dw2PcuA8/eME=
X-Endpoint-Received: by B4 Relay for venkat.yadlapati@yahoo.com/20261023
 with auth_id=1303
X-Original-From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Reply-To: venkat.yadlapati@yahoo.com
Content-Transfer-Encoding: 7bit

From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

The MT6983 (Dimensity 9000) has two LVTS thermal controllers: one for
the CPU clusters (MCU) and one for the GPU, APU, DRAM and SoC sensors
(AP), like the MT8195.

Add their compatibles and the indices of their sensors.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
 .../bindings/thermal/mediatek,lvts-thermal.yaml    |  4 +++
 .../dt-bindings/thermal/mediatek,lvts-thermal.h    | 29 ++++++++++++++++++++++
 2 files changed, 33 insertions(+)

diff --git a/Documentation/devicetree/bindings/thermal/mediatek,lvts-thermal.yaml b/Documentation/devicetree/bindings/thermal/mediatek,lvts-thermal.yaml
index 29f431fcdcd5..5d2b3cbb9bfc 100644
--- a/Documentation/devicetree/bindings/thermal/mediatek,lvts-thermal.yaml
+++ b/Documentation/devicetree/bindings/thermal/mediatek,lvts-thermal.yaml
@@ -18,6 +18,8 @@ description: |
 properties:
   compatible:
     enum:
+      - mediatek,mt6983-lvts-ap
+      - mediatek,mt6983-lvts-mcu
       - mediatek,mt7987-lvts-ap
       - mediatek,mt7988-lvts-ap
       - mediatek,mt8186-lvts
@@ -83,6 +85,8 @@ allOf:
         compatible:
           contains:
             enum:
+              - mediatek,mt6983-lvts-ap
+              - mediatek,mt6983-lvts-mcu
               - mediatek,mt8186-lvts
               - mediatek,mt8195-lvts-ap
               - mediatek,mt8195-lvts-mcu
diff --git a/include/dt-bindings/thermal/mediatek,lvts-thermal.h b/include/dt-bindings/thermal/mediatek,lvts-thermal.h
index 350f98178b26..858c5f75a824 100644
--- a/include/dt-bindings/thermal/mediatek,lvts-thermal.h
+++ b/include/dt-bindings/thermal/mediatek,lvts-thermal.h
@@ -10,6 +10,35 @@
 #define MT7987_CPU		0
 #define MT7987_ETH2P5G		1
 
+#define MT6983_MCU_MEDIUM_CPU0		0
+#define MT6983_MCU_MEDIUM_CPU1		1
+#define MT6983_MCU_MEDIUM_CPU2		2
+#define MT6983_MCU_MEDIUM_CPU3		3
+#define MT6983_MCU_MEDIUM_CPU4		4
+#define MT6983_MCU_BIG_CPU0		5
+#define MT6983_MCU_MEDIUM_CPU5		6
+#define MT6983_MCU_BIG_CPU1		7
+#define MT6983_MCU_LITTLE_CPU0		8
+#define MT6983_MCU_LITTLE_CPU1		9
+#define MT6983_MCU_LITTLE_CPU2		10
+#define MT6983_MCU_LITTLE_CPU3		11
+
+#define MT6983_AP_GPU0			0
+#define MT6983_AP_GPU1			1
+#define MT6983_AP_APU0			2
+#define MT6983_AP_APU1			3
+#define MT6983_AP_APU2			4
+#define MT6983_AP_APU3			5
+#define MT6983_AP_DRAM_CH2		6
+#define MT6983_AP_DRAM_CH0		7
+#define MT6983_AP_SOC_TOP		8
+#define MT6983_AP_DRAM_CH3		9
+#define MT6983_AP_DRAM_CH1		10
+#define MT6983_AP_SOC_MM		11
+#define MT6983_AP_MD0			12
+#define MT6983_AP_MD1			13
+#define MT6983_AP_MD2			14
+
 #define MT7988_CPU_0		0
 #define MT7988_CPU_1		1
 #define MT7988_ETH2P5G_0	2

-- 
2.56.1


