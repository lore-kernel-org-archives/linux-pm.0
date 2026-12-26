Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798273745;
	b=45kb6Oclis5oWQIGF1Jo/UwkiI6NRgTTJhjeb0sAGbPO6U46pm2vGmUOGR3caaU4WjWm
	 AnmnJQvd1FOYJqg77w90AWJbxlERew+e2Oa1wAdNUiBERB7ImzxwHLxSFesLAAbZ9Jouy
	 KaaCbC4GvV4iF6Bxn0Vf+uEwJ7UwGyuWFyPGNcrdXqaXR6KdHM42CKqhfurqfA2JapX2H
	 z85kTgZ4pkwgo3uHW465vFvufYD2dLgqtNDtrr8pfm9DGxgdTwh6DLCaW79WRgl1wS2YK
	 d2UHpvcL2Er0cZioNkLe7gyE8NRI9IuqqpPdIlRRwJAS5JR5DeOuB7f8K0i/SJHsAVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798273745;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=PkDP/50EXhJzGT6VKEvH6jwSjkpbOQ/E9unL2oyvPio=;
	b=YH+qq2FHuxorqQYY9IlBKLMfb7tnN+PToWhs2mLaxAIit0rH51T+HnxehqVENp4x5jkN
	 M0Mwc4L5xKDQq2IWP7/gM++So29ed3ypt75kpFwWe5gPQsn5MUlrH4lVpgg2GzPup9f52
	 1SRN+kCLWjwEu3Mt4O6TO7DY9ZNafuMJUcJhdGs16l8fhf/xvoWENJwlXlami4O0WsRBg
	 7Fjsh3WZKTrhNSY+sJceydRLCmgqdulWR/sIgorrK5N3EtV5zte3MkT87sx6bBwdeQ7HM
	 VXzU6vsIlevbkbBkcQq6DBIQ+0XX0/w8Z0xgZGKg9DYiZgYrgf3TF6wYUh/kyaiiE/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=OIMcytNV;
	arc=none smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D29B606A333
	for <linux-pm@vger.kernel.org>; Sat, 26 Dec 2026 08:29:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D29B606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=OIMcytNV
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6d1cbe8fcc8so5389662a12.2
        for <linux-pm@vger.kernel.org>; Sat, 26 Dec 2026 00:29:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798273743; x=1798878543; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PkDP/50EXhJzGT6VKEvH6jwSjkpbOQ/E9unL2oyvPio=;
        b=OIMcytNVtc9/tj9D2rI2DzLvocROINELGyW6at3ryiQOPk9Prek26s3xc2ByPeow4L
         CA7IKW+vo5JAeACiAQGxU9lsgfPMJ+SV2/1xSGOxGP+i2SZrii7a/m+nvlBp8eu315Vw
         O4Y3e9wRk8cde0psjdV1Ml/WaYkDDxN5fAOtlLqxuCBHRT71+H8rF7GC10ZS3xypQxED
         KgiqYzTZazYkhdEdUKCAGK3ASbPmmWz4LkfBRmGoIlm6v8ZK+ARB1TK95SG2ypiKChou
         YTJNAsxn7VXGntvIA7uH3eXxdCsHChHdC5yF2u1yFofRq5vioIklGXpJK6pyI0sbLVM2
         pMtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798273743; x=1798878543;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PkDP/50EXhJzGT6VKEvH6jwSjkpbOQ/E9unL2oyvPio=;
        b=gxe2SGaA4a1TD3+v+EAoeuy+u55yFsJOSB4h/JCVzbDrpX9ILfxRu4C1CAE1KhcvOW
         XJ9admTw+IRfNaWuP/Fa4bSm5olyJWvY83M2tLZLoVdrH2vFUrks39AmE+UhNS2fyUxP
         VGGFckzhE4kFqvPzoZY/lurOSIO7jAG73m3/EYG5GVDGCDbp9y9y3VyYQblGK9i5czXG
         Zlajwt8m12HGKzzhIpUiRE+bqZq4hhlrqAs+beYCrlEGQd54b+GhgUp4uE/UIOwA9HJq
         hZMf+JNpY10WmR6yL97oCFkgxxmuRk6rgaSrQUYhUA4BfYDZXMKNEa3CZgOhiiDJ4Amr
         VUFQ==
X-Forwarded-Encrypted: i=1; AL+hErGYwKAIvqpLwq6gFWQT322aZPgM0Z9yLqnDQIRl3MvyLbiTDzwj0hQalhIfDJieThXHEoP23jX8cg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHkCOh62L7ShuLtjZzptWKkQFuUngD1M1Iq/tjEd3xM0Kt+mx4O
	NGefqL3UhVqwkfDVE3IRLTDRXSZBhm93DtAWh7yyRLQeAX9BGzb21S33uKS5l2LjMYnW2xTAjfp
	wffhzcvg=
X-Gm-Gg: AZFdTZfwVAMZwSfRFOUiSBzfL7uIRAb0F3T5AqR0i1osKwLMAAsl1iQzxRZbJZzGhjj
	z2iiPtmsgdfbZq3mveAe1xd5kr3MePwoSmlBGRKo0SzWcoF/EYif2Wi9gediiH2h5VDYtffo4yd
	zLiH97i0EoJLVHnLHGaXjtX64haLZIB9PJgdaAVwJk6rolWUi7LlTVT4o1nPPWCn23UfEVUwUoO
	JdifBDG7JuYAE0IZYB0cFN/Tb/mgvYl6yIirG+UdC70wK8F0WD+iUxE8p6qWXy3MqfcgGp+yPBE
	0uXMxhLzStz54t7sh03WaAS7LLxP426dB6vTiftTYgXC0uCQwmYOGw4Cdp33ktDAk70sLRz9KP4
	lORYZSqqux5zBOxrvw2Nbh39HFDNSBYS3Op3rucx7nA3pfyNVYlia234Ojxd/v7rfXXH1czR3Ju
	7V/jKNrsONy/UtdYLXyTY9jNjK7ty409JqeBSPaj32opUOrRxlISm02FFJqv1tAGOzq26W3LU1X
	UPgpYk5UMYwMjZUYz0fy852gwXN0LallDsdZoSzKK/umAU7QSya4S6+ZBtpAAvBhvWHFA3p3oJP
	BgwkhCYwSGkejG30svFnaAfFP0eCysr6usbvuGy9GknklVPE+tZiCWthwB0Whez9AFmqYxzetTD
	Qb8rZKup0LiARgHQ19mgPtFRvLoRp7Xqlw7vTDuo=
X-Received: by 2002:a05:6402:3552:b0:6c6:547a:1393 with SMTP id 4fb4d7f45d1cf-6d2fed37cabmr8739129a12.14.1798273743646;
        Sat, 26 Dec 2026 00:29:03 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d3d4ab5458sm3656519a12.28.2026.12.26.00.29.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:29:02 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Sat, 26 Dec 2026 08:28:54 +0000
Subject: [PATCH v9 1/9] dt-bindings: power: samsung: add google,gs101-pd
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
Message-Id: <20261226-gs101-pd-v9-1-82aed26e3e52@linaro.org>
References: <20261226-gs101-pd-v9-0-82aed26e3e52@linaro.org>
In-Reply-To: <20261226-gs101-pd-v9-0-82aed26e3e52@linaro.org>
To: Ulf Hansson <ulfh@kernel.org>, Krzysztof Kozlowski <krzk@kernel.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, Rob Herring <robh@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>
Cc: Marek Szyprowski <m.szyprowski@samsung.com>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Alexey Klimov <alexey.klimov@linaro.org>, 
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-pm@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.15.2

Add support for the Google GS101 version of the Exynos power domains. A
new compatible is needed because register fields have changed and
because power domain operations involve interfacing with the TrustZone
protection control on newer Exynos SoCs.

Power domains can also have a power supply linked to them, so add
optional support for that as well. It is believed that all (existing)
platforms could benefit from this, so it is not limited to
google,gs101-pd.

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Reviewed-by: Peter Griffin <peter.griffin@linaro.org>
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 .../devicetree/bindings/power/pd-samsung.yaml      | 37 ++++++++++++++++++++--
 1 file changed, 34 insertions(+), 3 deletions(-)

diff --git a/Documentation/devicetree/bindings/power/pd-samsung.yaml b/Documentation/devicetree/bindings/power/pd-samsung.yaml
index 9c2c51133457..f0f018d8602d 100644
--- a/Documentation/devicetree/bindings/power/pd-samsung.yaml
+++ b/Documentation/devicetree/bindings/power/pd-samsung.yaml
@@ -13,12 +13,10 @@ description: |+
   Exynos processors include support for multiple power domains which are used
   to gate power to one or more peripherals on the processor.
 
-allOf:
-  - $ref: power-domain.yaml#
-
 properties:
   compatible:
     enum:
+      - google,gs101-pd
       - samsung,exynos4210-pd
       - samsung,exynos5433-pd
 
@@ -33,6 +31,9 @@ properties:
     deprecated: true
     maxItems: 1
 
+  domain-supply:
+    description: domain regulator supply.
+
   label:
     description:
       Human readable string with domain name. Will be visible in userspace
@@ -44,11 +45,31 @@ properties:
   power-domains:
     maxItems: 1
 
+  samsung,dtzpc:
+    $ref: /schemas/types.yaml#/definitions/phandle
+    description:
+      Phandle to the Distributed TrustZone Protection Control (DTZPC) node
+      associated with this power domain. TrustZone configuration is lost across
+      power domain off/on cycles, so EL3 firmware must be informed of the
+      associated DTZPC instance to save and restore its state.
+
 required:
   - compatible
   - "#power-domain-cells"
   - reg
 
+allOf:
+  - $ref: power-domain.yaml#
+  - if:
+      not:
+        properties:
+          compatible:
+            contains:
+              const: google,gs101-pd
+    then:
+      properties:
+        samsung,dtzpc: false
+
 unevaluatedProperties: false
 
 examples:
@@ -66,3 +87,13 @@ examples:
         #power-domain-cells = <0>;
         label = "MFC";
     };
+
+  - |
+    power-domain@2080 {
+        compatible = "google,gs101-pd";
+        reg = <0x2080 0x80>;
+        #power-domain-cells = <0>;
+        label = "hsi0";
+        domain-supply = <&ldo7m>;
+        samsung,dtzpc = <&dtzpc_hsi0>;
+    };

-- 
2.98.0.rc2.307.g244b56dba8-goog

