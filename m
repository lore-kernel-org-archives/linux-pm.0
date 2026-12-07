Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796658393;
	b=o0GMLyol14NwRGXYh9EtwqBKqc5VQ7pmc0X093YmZ3SOu/HINwTIXLP1Nrks+ivf2RZ1
	 BjkrF4EQjom11LWDCikKA25XuXI9FibU9JS1KIG60coDaMVn38vKKMEphErE/x7G5Xz3f
	 U+n69cAwW+OLCe399oz8hxWmHk5x103OPeE9DW8lDOKI+OulrIkPQymJU7i4bH09B49Fe
	 M0IBKWdSbedDuqNJHEplNk1Z1oxNWVVZyz2o25UgiLkpxXPTbpw/VyFaLsG+kR15dT/gB
	 3Jd168wQZw11a4vSt9mh4AaWjhNnYS7vCb0+ZjNKrhYu7zNykI6hgkFcietyopoz1Vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796658393;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=IndhvY8NiqxY3OjxGoSWdeyeGTSo9h0V8eDI3VvYU9w=;
	b=SvXN5TG5AZJV8tmHMcCMDKcSuTd1wfckO7JHCB5CWfoDHCNL7tImUlo5Ok2UdiLBG4EA
	 Fm23fkY+pQ9BYYh94iJIkz2TVIOj2xmRregdEFLKIs3Eq3jjYHwgvM9rek9AuiO0w+oM+
	 b7KCRd1GPoxfv8s1GTMFeesExeTw9nbw185SqH7BQ5fbgc7gVTbxkI6bcDiE3PcwtCsUZ
	 5h8LTd8cFhhBUJ8OhMqLoCmTyhPm+T8oVQAhMIKhjEMmCn6PcPkltANKNJgUIji5YmW2H
	 LF2kcgi8vmftgmAdWI8okHv03iOXOdG2yM1XYkhHrTvleLavGdhc4mhWlZsPicKsv1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=mQxM+R0R;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0BB9606A32D
	for <linux-pm@vger.kernel.org>; Mon,  7 Dec 2026 15:46:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0BB9606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=mQxM+R0R
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bb70074ab2so27608305e9.0
        for <linux-pm@vger.kernel.org>; Mon, 07 Dec 2026 07:46:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796658391; x=1797263191; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IndhvY8NiqxY3OjxGoSWdeyeGTSo9h0V8eDI3VvYU9w=;
        b=mQxM+R0RTFLUXXEoAUHlxaIkD6skvUMBuBLc+sTXNoJB+2wizoc1pv3L4tIrmn3A/f
         hGxJ6yNwKKwMJnKOofRJapto/K/5GebvZes425dhuc5srxbZMJgaVueWa7zQPJWzeWnY
         uUm/qv2X4K3QDgIRsBvTEMrCPw06G9cG0G0db+142rPnXOdmyZ6TdtjzuSnvYXviuaMe
         ysA5UpQOMDYTPayhbDP2dhWHc18cF6XjNT+x0/i3RbhBbcM2LTq5SM3IU1qbuW+0sVhi
         msf1dAayv7AmmJX606ouzkpIOZ+EZxJMb8/2XLCT070TCBvbcZhWwTMPzMsS9GQsjtKu
         CQxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796658391; x=1797263191;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IndhvY8NiqxY3OjxGoSWdeyeGTSo9h0V8eDI3VvYU9w=;
        b=B1Q73PaBO8MAR1xWgZ6+PgjPa0+xj4KNItsTXCDsMP9J0v8MG58OAOoYYoGDYTlYxh
         HHBKXRai8iHQKW0lCaADT9SlvMSkuXHM8Gh/YUkg5YMco+EXqdQ1z2ykffNVsqr14UPN
         habInZVUnKI52nlEBttTEfHKf/Jl7hjMNwNcTJcj5Dl7qFTBNLsDj+fArhPIMJ8npQ7X
         ZK6n2R1fnajntqJSf3sJwEG3oWP1llwxjHY1mfmJgMHVtcu9qCZq5c6SscTGJCFvvdAc
         aDa0rlKcdNOY0Rw3r8KR++UBQFcItZPQCRIurCOurVWJRvM6dEEZ94IiK5l11VUcNjz9
         cQfw==
X-Forwarded-Encrypted: i=1; AL+hErFM9PGetGVGj84+wYcpwTbQDN8mOVBQWP6Qd1gk0oMbPWuikLYNrRxNseQpQg8QjKpgA9+Mj078Mw==@vger.kernel.org
X-Gm-Message-State: APuU4Z9iadkmYtNnBt97jOJWR9FQp+cNJsRKWy+CtLHvaLjmT59xVz0+
	/MDaGlzvlcwBcu49oSIvZ6B3vnEMNdqB6jTPgolgBv1eWDOmQteJ8coPBxqQ5c1RXPzhBOAKSGp
	wOwEblM0=
X-Gm-Gg: AZFdTZcY16wy0vO02MCxtsHIft3FKHpd+f+FJfoYYihBQ+p9B+giB9ono+YASnrrf2h
	IZgemg+tM/ckY/OcZhDxEKT+cM5l5SVX2xQoXrIkaJNtAjGYl3NDVg3kN5aSOCtqZd4Ymmzf10H
	lrXzoX74PUXoDENpBe8jtFC9ZYMjxaeWp9kTnl66jSgcBpUvis0Mmtx97ZY1qsz3mtsvrZ7bv+/
	lWTAIim6oMundD6i2TMY/EkjnATtighRKNVz1Ex1IAZGTnz5ykJ9Y436Yrr1LHUTgXhRe8ybqHZ
	zy3ru5v3F5dKhllxRZHl+QuknslL1B/j4YzBkaoAmFoxK+xZkyTwu+GDubVwhEcBfx32G5wwcbf
	5YSv4B0CmlN1aJFN2Nzvvt+fk+SA9XYJ5GHAjOEsDTdQxkMkm8ZwUwsmtC52nBQQW9bsrrR/Eax
	ht6WsxVDky8Zf4bdKjKmzsAcBBWtupO+g/46jCfV4FAlAAArbapsLjgNmhlm90SDAx4qdJij6/4
	iXYQR2yXvKhW9EOK7ZMoOJxIAPFU26rJjV5fOR28rlXXZ0EmYf6TpjZNhPGG3DKkOM58Q9EHZqU
	181ELHGvmojxcjl7gLh3zyVTAS0MUAr8qeWP+F9BmZNDB/aZDMC4GIVSStE5X3LeYE7PRtyg55o
	hDw==
X-Received: by 2002:a05:600c:c08b:b0:4ab:cc03:7f60 with SMTP id 5b1f17b1804b1-4bbeb8d1104mr160174325e9.18.1796658391155;
        Mon, 07 Dec 2026 07:46:31 -0800 (PST)
Received: from [127.0.1.1] (82-230-44-19.subs.proxad.net. [82.230.44.19])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bbea2a0484sm306915845e9.11.2026.12.07.07.46.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 07:46:30 -0800 (PST)
From: Alexandre Mergnat <amergnat@baylibre.com>
Date: Mon, 07 Dec 2026 15:46:20 +0000
Subject: [PATCH v2 1/3] dt-bindings: power: mt8196-gpufreq: Add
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
Message-Id: <20261207-mtk-mfg-thermal-v2-1-794816882aa8@baylibre.com>
References: <20261207-mtk-mfg-thermal-v2-0-794816882aa8@baylibre.com>
In-Reply-To: <20261207-mtk-mfg-thermal-v2-0-794816882aa8@baylibre.com>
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

