Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796048384;
	b=0jSYB6kKq7zShPdCKuPW8Zl0g//6kBlHA3rw2f5bWW3YvnuE0MmLGWy9GWUK0mQx3MDL
	 HzSeSa6+ipNb2+BNCzymkkHcwwYEkvYko8rzP3+m0abnK4FrEWFw6fYSuvkUK5FHMGGEO
	 Tf/zsp+ZV2xLlOYPrYqnssI1BMNiHFUR5VBkKOlcg6M9+32YSuWoiGt+rTZJ2Pxi+asuH
	 7s74Pya2zLvBgBx6LuyXlme2u9NexLIsdAMICt/97lV98VW4JJCBKduWeTpKVmB1vPepb
	 d864IrYh+HxFKi8mqUlG6q8dhvFGCfxEHR8RUXi90zQTaMoHCv5YqQNOrWpP8lPBBgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796048384;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=IndhvY8NiqxY3OjxGoSWdeyeGTSo9h0V8eDI3VvYU9w=;
	b=yj2Z8HVs5jtXhHMm2PN107Zp/4FqCah98bDRoRUVMi/Q5DDCMC5K0yIQNAns63XtGHws
	 wXhIcowm1DSL4MRhu/egUQraobkfUHHO5WyV9khFK74mskKA//U4MuOfTvNmAP/+oPEl0
	 mJrCIAWyyQ+YQ80IM62teKbv7wp0wJ1lDSYPzvuPsDzLovfmfv75Z5scqsF6aDtGMgW81
	 6Y/rsRC0IuWwg4btZIpWZTQnDRyIfYNXFCYs6BQuwU5Y/ndfHcvNI19fKnD4mEcPz16Xq
	 UVSEw84geLa0JyzmN+TwbC7Dz3Jtz5bbWewGJajZpt8LdMhOQfXCc29w+2irJIMB9fQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ZjFqkSzL;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D54F1606A690
	for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 14:19:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D54F1606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ZjFqkSzL
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4a214c5c4c0so102454685e9.3
        for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 06:19:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796048382; x=1796653182; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IndhvY8NiqxY3OjxGoSWdeyeGTSo9h0V8eDI3VvYU9w=;
        b=ZjFqkSzLh/L0A8iX4Gdr4GwdFGLQb1pzoMH+3hKZB09UC9J7IEGTa/MPrJBxeIlHDc
         iV8O+wybdH04L+HrYI9BBQxJtsCDNkCKVCny8j1dI5q/9VmCsGqc43YTEcNn5f/O91iw
         WRX+Hb6oJECbKfqS5yFCqhxOgpRwtQ21Vk1bBw1S1QinW2NF1zTlpKrpdRlShlT8l5An
         WbOgLg+QF3mxbreEUmNt+MY+gCfmFrbsSJSvJfgXAVqCbjnjnQd6DYlk4R52r4KU4+N1
         +gR/Co1qnrpz7tlFZtg11g+fzmWPgJelcGALe6q4Mneoyc9IZMOoAqhML2GDSmVC1Lff
         gy3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796048382; x=1796653182;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IndhvY8NiqxY3OjxGoSWdeyeGTSo9h0V8eDI3VvYU9w=;
        b=nbZHQ+LdywCUVj8j1Ffpc+lUgdprAgxQj02gXExEpDCWFzFysfh/SwgfQ8ZHRy8+fM
         WNPvq/5CS8gvsSIbJF5pVf24oDtQh7kt8OisIrHIm/ues40c2kfgqxlLkSJgXUFzz7jr
         M1qFAlxGds0tdUKoOImqqlIzbsMVeEwUsm8Z01mMKSl3W07bqKRimsIr+6RqNov9kxbA
         f9SxEAG9IaGtKShyipMoMoeDuc9rZ/ZEi6P3sOqy6ytXntTZ/GRHZE9X+bqzW+P35cXY
         paer//ck3ZDRJqJRL7sWtMgIQqg7CzJbulYWnK9sn9KlPjVe3yaal/pBpVdHl4FSqaWd
         4A6Q==
X-Forwarded-Encrypted: i=1; AL+hErFrBGjKh9ytgl4CbMgYpRsVcwjE2Vdo1jRghzEYkpOFdvQEGuwIVh/baaFb9vwHcJygLj3MzAaSjQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z+f5qThmfeIbuGHteIUoVwzJpCqUnN0XF/0Qpdaq6/VgAr+JmqJ
	vg9vVEuKWf/O4pYkpsRT5JZ2CwojSeMZ7JlP/86GLzIa2goE19tAOg2qIPc+yQ1y+ns=
X-Gm-Gg: AZFdTZdPJE/QyKuW5n5MM0+B7Go7uSm3LD/UlLZzdvUZKUJxQBQlwKnd4eL7TL9mFcr
	hPk4tDOPfrgCv3jHHK8Abqp0nOdeffR5JcC53zfphRwSiZLL4J14Af9cGvW28+fY1RuWj1QSzWz
	Xfrh8kS6Pu/9gAciNXMFha6CKHhcjRP6bIya64YVuApMyc46s39QFEkAFkcO26VGeGdUaXBcZLB
	r3oQelPWurbnt5HFQ4krHG/lxmLcnQwvPoVwUggzKvOIk+Vw0aC7NxVvq7KNbGjhGlrtbbBCWRU
	wD7J6SiOvNUiMrYWwqOXq1Rr77VVPQQXGowngr8538y+qBHvrKX8XxrB22j2nNgphZ35V3WmJvz
	khTZ0rbEc/XsYSMNPhJJJmgat9XOvWpkNJyHIbz9p4tQTumm4QYsGSgMGMuzZnOspoTPr2+TnUd
	lA3iHXeTfdW5O4sUC6vstu40dO4XNmSJszmUTu6oU97tpiGDPXxGajrgX3dsbNIjDtlnHRYmVt9
	fvrAY5ZP9x1vQ6wu2Q2KZg7poYbXVi0tEEhpgag5gGRAezkFF2l/VJ/UE4ja0hIJTTEv8sQlxDO
	EbbOLPOOds/twkzuGnBT+fXRH9zmyhIha1GB6znrxnJymjydXcU9fEpJ
X-Received: by 2002:a05:600d:1c:b0:4bb:9dbd:feb7 with SMTP id 5b1f17b1804b1-4bb9dbdff35mr396998435e9.9.1796048382128;
        Mon, 30 Nov 2026 06:19:42 -0800 (PST)
Received: from [127.0.1.1] (82-230-44-19.subs.proxad.net. [82.230.44.19])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bb906635c7sm624295435e9.2.2026.11.30.06.19.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 06:19:41 -0800 (PST)
From: Alexandre Mergnat <amergnat@baylibre.com>
Date: Mon, 30 Nov 2026 14:19:31 +0000
Subject: [PATCH 1/3] dt-bindings: power: mt8196-gpufreq: Add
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
Message-Id: <20261130-mtk-mfg-thermal-v1-1-e0617e26f902@baylibre.com>
References: <20261130-mtk-mfg-thermal-v1-0-e0617e26f902@baylibre.com>
In-Reply-To: <20261130-mtk-mfg-thermal-v1-0-e0617e26f902@baylibre.com>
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

From: Moudy Ho <moudy.ho@mediatek.com>

The gpufreq binding does not allow #thermal-sensor-cells, which a
thermal zone requires in the node it names as its sensor. A device
tree therefore cannot use the GPU temperature that the GPUEB reports
in a thermal zone without failing the schema check.

Allow the property, with no cells since the node provides one sensor.

Signed-off-by: Moudy Ho <moudy.ho@mediatek.com>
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

