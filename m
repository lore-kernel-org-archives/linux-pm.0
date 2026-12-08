Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796742123;
	b=wHilIyUV5Aa/bJhXrQfCXMFAnHGaoenBr0SWESpRIb4pdip5stvmTA/6J2sgYCnqBRCK
	 GdQ34cTfu4MhphNjrODuWPRDfAKbxKLvDr5TNq3gmkxTDfLPCV13cqpBpzMCSLjNv1A+z
	 50nY/rK096h5HTM/thaFKYK6wMCELddnGw+dCFKVDx3jhr7l/hMeMOGgr5+248c+9wHiP
	 iGK8pHgnp6JAzQgMqrw0S4Nw6KUCVP6vNI+zXoVE3K7yIkFeJ/JfRJ9Gbe7MAAuSf8Yo+
	 EvkmssMSC1kXoVBgh3PpCdG7qHM64bNmFtlNTMtOEzRt93A8g7Rs4cw3t6qVSzUX3VA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796742123;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HhvsUqNaMIHQCyqdXTIjdMBdVvxVZ1AVYtpiV1/OJoE=;
	b=ULrpMd6KgTI2IqRr8/rj5+bwKVX/RNJ3X2vWf90p9S7KeSQ7VymE0ssnJtdchMdf3Fmv
	 /vpNrxC+ZrzB9koLWz61LwJnFeekOv/G4VyWsM0mzVF/FEq0QljrYq4HEqu9iRvWEXp8G
	 OD4lkRKALAkxYwX5QeyonBgi46ftOuGpbSf4yTCsNC8PmqgOU8bwyTc7xnghAG0Li/gQ8
	 QupQHIOiGVO87oVsWp+9uWHzVOAO6japhMLWin3gqHrDvbjGDTyBstM5QqO4Z/cu6Rh9o
	 H0Q3LaBalA+5TKvhdjvjf5Xiu32trAbAgwR+EjFAu2Q4+INspbrOsSREXjbyfKQAG2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wnIrENeo;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D7FD606A33F
	for <linux-pm@vger.kernel.org>; Tue,  8 Dec 2026 15:02:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D7FD606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wnIrENeo
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8c5ebbc5150so2824816b3a.3
        for <linux-pm@vger.kernel.org>; Tue, 08 Dec 2026 07:02:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796742123; x=1797346923; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HhvsUqNaMIHQCyqdXTIjdMBdVvxVZ1AVYtpiV1/OJoE=;
        b=wnIrENeocjP+M+xcCMDWseaDzHXAc1LeEIV3BdqtTIXfrGZWsJpt6wTRmmmOJ6XQBf
         P/5oxK6KlACJn+b0bmTgF7mOWpT1kMZUjB7CP1osWCGJfG9FNVkSaceBbrd9ZywlHFCY
         73QehGPsX/H1uZqQsbIIuSm8W8qC353YhL9MeHjPjIG4uv/I+WBnEAhrB1nkXQLqr2Jj
         A0Y2oR7ZJViuHLq06kX+S9R/LVAEJqnGb0LfZX6AJQNYg/eTJvRcJnyX7hd4clecGsqf
         KyFOpGrdO9KpUzEFhw6r1fnnSHoVw/26j1FU4kQFmoRkXBHMePvKaOzaOn1q3YSOFPZ6
         hctA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796742123; x=1797346923;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HhvsUqNaMIHQCyqdXTIjdMBdVvxVZ1AVYtpiV1/OJoE=;
        b=gbhfetytsp9jf9riZWTICVLQK6K+AvyWUoHThTNk9q3kO2NbOw0vFLSrpP0ocUU9wc
         /3oPkzHmcn9ChmVAxxD4Toh6wbUtzwJmg7l6hHPEMriAcwKJzkOyKrj1gbBIAy1FTwHO
         to1UBCKeMrYcbiXp4D1LDXbyZrltIPcAY93ieYEeDh38LP0He17AcSuXndY1Put3NSOc
         15PvAwsOF6XQQplxqS6T9+DNvnMyqdLtBBzzDlJQd5bKeLBCBEAD8HHq9isqfTB9sMYi
         WtOz4yXFkMH03BFs7h8ri0Menfmx9LluT+SfbC4RBLyy/oDadgEM+U+oVtg2Ib185dcS
         ZhLw==
X-Forwarded-Encrypted: i=1; AL+hErEPJO1fTcreuzq3O2NTmf3ZQEFMCfPEv0Qp/KOX8/tY/1DXnPJgbzC5Wl8jGNiyJT9iQZkiWdb5Cw==@vger.kernel.org
X-Gm-Message-State: APuU4Z8RtRUMUOpsVSlVgaCiNqFJz6v9wcxcxlzjNDT1I3/Kts+DiLhe
	rH4VU+KmpcHE6gN4Xz3jq1CGOLvTlp/LdkFovqkclkdNzY3fyJmjX4li
X-Gm-Gg: AZFdTZdtrKWPd8ojM9NVj0Rhhbv4fz/KNb9/GN+aLlAb6+bvx0z62k5PRSxyr+rfTgy
	hTe95Uc4aSclozvVFb5yv9Ij15Js200TV+cSQqEdhN4ycO+zyWtP1PoUFz3gtvSAkauXSv7ZeVW
	/T4NeXzgGvl3a6JXder4QAqczJBOdnoZ31CG++AUOlm/TLNvSQ0XGM93wvkk5n9zOUVV5Cukrei
	PUBDMXJSbuRKcGeDUcItqH/1gSuv6qszAXNven4K72EbTf+dJaaURz9jenqe2/r12rfYdM54QiJ
	SJky3ta17bWZEhRIHHuqvyYbha0oXUGn9XMB1bzw2M85800FpaJjEDDHKqJcgYfrmmOSHcajX4V
	IwI4w2Erh4pMLERKSabq62Qb8+jfpwuoYgcfh2C7iWIMx2pD0t4EEcOfAbMJ9iZuw9mb6ew6EZB
	WOL/gTFDGGiE0H3S6BUJ1A1+LZchARCUZFoB67WcSpeMxMPPGkc/ygtJLooay5iMrseKl2M8B6V
	PtYOzulhCXb/wh7lW0Q0ERuo6Q1HtfxqhhnTLd30cJ27FNBQMbM4vt0SPm9jCjw6Jelhqj/53ta
	MF8CCiV+hsUACJCimo81bx+/loMndDKywaTSnAoiH6svGVccYObnxkKNpP3V9H82yWu/9/9SCB0
	TvOJpfxcunUq42KpO8Q08kfsidmwldx/KdJj1EEc=
X-Received: by 2002:a05:6a00:44ce:b0:8bb:b7c1:aaf6 with SMTP id d2e1a72fcca58-8de2cb4c036mr14161382b3a.12.1796742122933;
        Tue, 08 Dec 2026 07:02:02 -0800 (PST)
Received: from arch.localdomain (ec2-18-167-237-78.ap-east-1.compute.amazonaws.com. [18.167.237.78])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de0f10994asm8117784b3a.7.2026.12.08.07.01.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:02:02 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: mfd@lists.linux.dev,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>
Subject: [PATCH 2/8] dt-bindings: mfd: bq25703a: Add Southchip SC8886S
Date: Tue,  8 Dec 2026 23:01:40 +0800
Message-ID: <20261208150146.591931-3-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208150146.591931-1-jerrysteve1101@gmail.com>
References: <20261208150146.591931-1-jerrysteve1101@gmail.com>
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

The SC8886S shares the TI BQ25703A register map. Add its
southchip,sc8886s compatible and document its 3.00-24.00 V OTG voltage
range, which is wider than the BQ25703A's, with a separate const
condition so each part constrains its own properties.

Link: https://www.southchip.com/next/tool-file/0b4d6e2e-4867-4dde-bba7-4eb980a4929f?filename=SC8886S_datasheet_v1.2.0_en.pdf
Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
---
 .../devicetree/bindings/mfd/ti,bq25703a.yaml  | 31 +++++++++++++++++--
 1 file changed, 29 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/mfd/ti,bq25703a.yaml b/Documentation/devicetree/bindings/mfd/ti,bq25703a.yaml
index 607873e270b4..2324cbe81040 100644
--- a/Documentation/devicetree/bindings/mfd/ti,bq25703a.yaml
+++ b/Documentation/devicetree/bindings/mfd/ti,bq25703a.yaml
@@ -13,6 +13,7 @@ properties:
   compatible:
     oneOf:
       - enum:
+          - southchip,sc8886s
           - ti,bq25703a
           - ti,bq25792
       - items:
@@ -61,10 +62,10 @@ properties:
             maximum: 6350000
           regulator-min-microvolt:
             minimum: 2800000
-            maximum: 22000000
+            maximum: 24000000
           regulator-max-microvolt:
             minimum: 2800000
-            maximum: 22000000
+            maximum: 24000000
           enable-gpios:
             description:
               The BQ25703 may require both a register write and a GPIO
@@ -79,6 +80,32 @@ properties:
 
 allOf:
   - $ref: /schemas/power/supply/power-supply.yaml#
+  - if:
+      properties:
+        compatible:
+          const: southchip,sc8886s
+    then:
+      properties:
+        input-current-limit-microamp:
+          minimum: 50000
+          maximum: 6400000
+          default: 3300000
+        regulators:
+          properties:
+            vbus:
+              properties:
+                regulator-min-microamp:
+                  minimum: 0
+                  maximum: 6350000
+                regulator-max-microamp:
+                  minimum: 0
+                  maximum: 6350000
+                regulator-min-microvolt:
+                  minimum: 3000000
+                  maximum: 24000000
+                regulator-max-microvolt:
+                  minimum: 3000000
+                  maximum: 24000000
   - if:
       properties:
         compatible:
