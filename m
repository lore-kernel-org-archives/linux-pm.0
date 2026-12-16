Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436067;
	b=TUZXef5QTGyvvslW5PSvHY13YDvY2H0ak7/Yi3LPfX0dzpyZ5ZW6wbxpizbYbUIvYHIH
	 AUlqLA/ulUly9u4U2pYRzDG6g1GTzZKMRTlzGpa0APaCHaZpErxndMMHodBhRq81x0qxM
	 eRQZY6yEI+ziHNgBL9fSectaIbQQ0HCGCOPyxmMjbZkCAvzSeGz3Maf13cwTzW75WiT76
	 +eo+w9XI17OgpzVASG+zN9O8EpM8MyO+d6rIjcKgxy2RYYOezAbev0txGnuAoe/jeFE8S
	 R0ITn3dAXsDJT2a2DaifcOqXCeMKRBR34WyQRtFq5tPwGL2/CF2v14FYVVXTyR4wq9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436067;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=W0aO4ipShtITlNldVfpZIWLiBYSwfztOwd8OiQ3Wk3g=;
	b=3uQKmE5G6ab1OfH8shYN2Wnrv/hicGU+YHGE/VCw2HbyKgCnQ5sxWfmfuLbkMctShVnN
	 N2Zxth4TmtOMnRgK0jsGhIoP07TltKGOiy9srRS65sfazr4BWp0JM+VyZkiUUF5jF6Pc8
	 0AEZu8M24nrvGnlkU/hXVoQc5JE7vV3P3y1hOKn9C17xvXW4AaLlgZac/GBMZw+vF8ztg
	 wIm1TRHrHIDNNqqxfKP//HGkUB6a6W6zkb/+exjdDkn7jJcE4FQenzK49kuGt5tH30dY3
	 okOmu3OIqZ42ik/53lKpmx7Emweu/SCH81iV7GpUPRdb3QH8drlt9WwGymaBFkHIkxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ORfFYvUV;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06056606A331
	for <linux-pm@vger.kernel.org>; Wed, 16 Dec 2026 15:47:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06056606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ORfFYvUV
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-48e47347279so1552423f8f.1
        for <linux-pm@vger.kernel.org>; Wed, 16 Dec 2026 07:47:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797436064; x=1798040864; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W0aO4ipShtITlNldVfpZIWLiBYSwfztOwd8OiQ3Wk3g=;
        b=ORfFYvUVkTXp8/zsS91zQDvpFnqjDnqZHC1CYJ1RfwkViffSeNbwvEGJ/K1hGuqUKr
         n4qEM5VrnXRj50rT5pnBiwHVNgttw+oeN9t8f9UMrifOJaDcx/SXO385g3ap+AF1XDZI
         iA0UzK9ZtNcEO5a+klyM/q8v3hdatjm1CmSqILQ7GsvYp5eD1+1m/dIn71KqhsGdPJwm
         ty6yoI6yQp0pHnvzgU/xm22to/6dm+kHO5bfCRIpLeceh/cyZrZlvE2H98mEwp+Q7oYq
         EmxIgEBT5wmRN/XJjiZVJFgJU303vNZ50Y9LftvqJ9X0xOmKbFseYl5CGcWe5pxYOi6p
         FGsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436064; x=1798040864;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W0aO4ipShtITlNldVfpZIWLiBYSwfztOwd8OiQ3Wk3g=;
        b=wPc3OxYeT3LQRwdIes6JZEQCqZhwKOh/u9d29wHyg8sP5wWUsxr10VX4si+lEaqqd3
         r6Zp0zNU3PO361FOgKfHhwd5Sne7L986tY3D2A01ez6UmSLZA5zm2tA9R8X7V19uGFyy
         bew2BtDhxMZ2NaO99+4aZa/YpCiiQDKIgXxRWIeoCiiEY54mP48fWzzjNDpJIVIdppa1
         XIiT2upfn0P+5hYXTTZfb/luRd6CUFojwPZBbO0cAZvGtx8cnd+fMvM+fYyjdyGUYZFT
         InzHVQKWPpnodYo+MC2SapeMpzfjuGu28vGwMlrI8PtBRqSS1GqRKwSXnjS/uLnBhkpy
         I3XA==
X-Forwarded-Encrypted: i=1; AL+hErFVIhpydyeInmcytxIOwKjGzIAl9NBm8bfbGl3q8CdcsqOx1x8wYmh4gy6S7sAiKXpMaY02GIORVA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHLk4IJKHFULjDkMy5V1XDUI3MjXvyqQRowQnlBJMfjgaFRJTrs
	fllFXgqcGb6Idb4AbTk36r9UA81K2dZJfR47FZUoPBCo2YLzFCIMl2tv1imaw/kPZAE=
X-Gm-Gg: AZFdTZdOikxs3UMaAgtJGISCMKK5eE+8mXyR73Jf3SZD1A4VI+tpYF4uYSM04bZEEsm
	DKT/hHpLB7Yi3GzfqaHtgVZInV84LIVHkf3XenKjiviV1PcwS7Exa2CUbobWwDrEKgLCo5gaEjT
	dnXuhR3ILDiLkFNcz69WBBLQByD+p6bgzXsvsDp/g/LC75SqJm1xlKDIQP9ecK4+1ejMumwiJuA
	49mgwQguXToblhU0oeDqd1IyfrZGaCAxfJp51hDzZlaLQmunNoJyRAKRYesZhfELL3TVihtU7kF
	/sHy5n3hEVD2f7NueQM89moTqxMsfWGgdeRBVZztRzGDtXjQSX0Y54if5b/zmxvWeqpJjfKv06f
	JWbxOrBwOpwv+8WDVBCIgkK+chJqMR6BcTbCpgpUBQ+rZ4baEAEFS71W05pRJmcq30jC/RJBFZQ
	LA8NHQfMgOZQDnpMdPTwddU8TNoPQuu547FuGy247Bq5/ecXUP0gcPhnywWmp4fxiDm/wvw0s7t
	GLMjXOaFVrNFupAY0y4xnqye21NhzaATFDAj/FlKuWO89sAxI3QmpzVL4dCgmNMfYW7QeehohOI
	VjLc0tI7DOlkv78x/U3QgcVQLd+Cn0emXSWEhqOfraYuXGea/UUvXCNSWjezhayYIHNFxHjVnrJ
	ZvbYj9gtp7+B8JljY2jNO7aE=
X-Received: by 2002:adf:e19a:0:b0:4e2:157d:9ec with SMTP id ffacd0b85a97d-4ea7d9938b5mr5036801f8f.43.1797436063830;
        Wed, 16 Dec 2026 07:47:43 -0800 (PST)
Received: from [127.0.1.1] (82-230-44-19.subs.proxad.net. [82.230.44.19])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4ea5c7f2715sm6529341f8f.49.2026.12.16.07.47.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:47:43 -0800 (PST)
From: Alexandre Mergnat <amergnat@baylibre.com>
Date: Wed, 16 Dec 2026 15:47:38 +0000
Subject: [PATCH v3 1/3] dt-bindings: power: mt8196-gpufreq: Add
 #thermal-sensor-cells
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
Message-Id: <20261216-mtk-mfg-thermal-v3-1-46e033a34aa2@baylibre.com>
References: <20261216-mtk-mfg-thermal-v3-0-46e033a34aa2@baylibre.com>
In-Reply-To: <20261216-mtk-mfg-thermal-v3-0-46e033a34aa2@baylibre.com>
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
 Moudy Ho <moudy.ho@mediatek.com>, Conor Dooley <conor.dooley@microchip.com>
X-Mailer: b4 0.16.0

From: Moudy Ho <moudy.ho@mediatek.com>

The gpufreq binding does not allow #thermal-sensor-cells, which a
thermal zone requires in the node it names as its sensor. A device
tree therefore cannot use the GPU temperature that the GPUEB reports
in a thermal zone without failing the schema check.

Allow the property, with no cells since the node provides one sensor.

Signed-off-by: Moudy Ho <moudy.ho@mediatek.com>
Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: Alexandre Mergnat <amergnat@baylibre.com>
---
 Documentation/devicetree/bindings/power/mediatek,mt8196-gpufreq.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/power/mediatek,mt8196-gpufreq.yaml b/Documentation/devicetree/bindings/power/mediatek,mt8196-gpufreq.yaml
index ba7f506dee9e..173a5a72ecfd 100644
--- a/Documentation/devicetree/bindings/power/mediatek,mt8196-gpufreq.yaml
+++ b/Documentation/devicetree/bindings/power/mediatek,mt8196-gpufreq.yaml
@@ -89,6 +89,9 @@ properties:
   "#power-domain-cells":
     const: 0
 
+  "#thermal-sensor-cells":
+    const: 0
+
   shader-present:
     type: object
 
@@ -133,6 +136,7 @@ examples:
         #clock-cells = <1>;
         #nvmem-cell-cells = <0>;
         #power-domain-cells = <0>;
+        #thermal-sensor-cells = <0>;
 
         shader-present {
         };

-- 
2.43.0

