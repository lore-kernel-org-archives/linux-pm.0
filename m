Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797607254;
	b=0DTal1SlkiwhY4RFTtRpvxQJUpUrdnCCCMCE8c4w3LiiK7S8WMJQqzeL5U1h3k/62D1x
	 RWf/Fs/bwA5Aw2tl0ie85ugXPAlWJuigeD2/mod4i4MqS13Lb8FNHddkDRRpFKPVzQK75
	 eWAFBCZuGBVpOXjoQpNpNjA92eW1pmI/0G3tmmkeXO1delzMqBxxiCLDMPR/D9T7yeYYN
	 N5uWsgbEdGHbfqWD6k3WlffsvhcVSP3HIeQ7rRzyUq5w/fhxYGRDsQv8QTWwHW3+YU1Eb
	 2/CL49A4xNfx9UIqKcO0X57K4hW09pkfeG5BImGHIR4MN60EQDmkbY7Fs3y3M/6nsRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607254;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=X8bwmSuk+nAEODK0KtpML16rvnocoZ0ZBjGxD8bys9E=;
	b=Q9e8hyvc7h3WlvdwT5xbF+kS2x/Pa4DKEODszZS5bB29NVwxD30SjZYfx7DAHNb5GYh0
	 pQwOuZPuiX+yei4GXpwpPEVQHGtkROKZIO2ndGwqTkn+K8p3puUiPsH3RCmaOtPU4EqIE
	 7p40a661Apg0aXMY9F3AwYBg391a7CYr0PORkcxCdeifwpydP22+Vmpz5PaIElCYi79UD
	 5iE8eFxXeIWg4GRBhxdMNr/ppSisMGniS5947orONxyD76IopftkweyGSzMjKYKTF640K
	 YtGiSFNfU5m+r4o0MaWU+QMFneZEF3nlH5R55QRbynaWtb0H+rtqXWiDhh7ylJp6c5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GGZjXdEn;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78F4D606A697
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 15:20:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78F4D606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GGZjXdEn
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f49f3fe7fbso11504415ad.2
        for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 07:20:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797607249; x=1798212049; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X8bwmSuk+nAEODK0KtpML16rvnocoZ0ZBjGxD8bys9E=;
        b=GGZjXdEnwqcUU0vOFHGXj7dR8wSEjx37/8UygoCFAAleeWdaYN69m2Wn5tQDH34KXS
         w+ypuyRswZqhBewdPgEQwg0i6XfXfpWEdzdfdf/NSppwsCxFqLHhp9o7pW92t5zq9vnC
         tMhooq/JvjzB4X6WtBAuOe8VeAyiAgPfat/l5eP3up/p/qXLLZC6hkhntuwQzajIe3Qh
         7ZxkSXeP+5d8CrujpFJYRNeVr7leWqWSWLsjPvPbl3EiyK/ustsQ52+osH9zhDBCmdhW
         z8ytZD/Leaf5Rqafoc/ZbF5gLEpHNy/sS4tqwCSugGPElAVC/Sdbjjs0K3FVXM6Q0Uzf
         W81A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797607249; x=1798212049;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=X8bwmSuk+nAEODK0KtpML16rvnocoZ0ZBjGxD8bys9E=;
        b=Kf8Ns0LmT7xKruSY2TUjM3pVl3Ylh4MeEJ62QfRzsSmjFN29NJQ60j+zZmGldE11IA
         B26/RYEu1Tf7ULhR2g/1P8hLXQQGWM1ZmPcTDMfC1hQsVNWa/RYF/8LO7i5pUA7VIsu9
         g4gENCiPTe4bXSrL/LNU1f3Q66tr7UhA7IC1DpNesMctk0HnSgeTh5NsO1Dv3jevuax6
         a30DAZJcQp2tEmZ4eNopzqYYzP7iM11wWqN15Ln36KrjT9wwKirvGcGs1XGfnHlarbFV
         1JdCsgjl/I985Cn8a8M7msrn4XcpJMfxs7EV+2GlEc0ge/obqjZPaif4lzqu0p+KghMh
         XI/g==
X-Forwarded-Encrypted: i=1; AL+hErF2CgFrH8Mi9StU0jxBKoFvq7TvkaE3sIVdcTUBVfedHIOODlnk/bwnx/paCSi+9rAbH1aq7xi54g==@vger.kernel.org
X-Gm-Message-State: AB4q+uHINvmtvx/fnnekX7EVj82Vad2mqf1lc2DnXe7nlgw57yJKIkvJ
	mcl2wNvVYmC8g5yve0bI0uNJhmESV+m/BeTYfFh6JKrXksPFFLGjBVqB
X-Gm-Gg: AZFdTZf8igFpcSzEwl67Tpfk12lceag9jvrT5x/yZXEDJOLre6zzxKkPHCrynYMv8ql
	5U5b7we0w+lzrhhwlAjfJ1zTWHjaCr7zO7E+/RDzT25wNLV4/U6QqczoDNeWzHRF4LYRZw9xkun
	lEtV88ABde5tSotj/9ZlUNY7z0j0Kz8Ituno75s3Dl29Z3+LK7yXocimDqYxt3gBa3VyDsRNCq7
	n7DC51tssdZ/9AKLj9U2c3jqYOdgygCIA4C1GcivZsxsRZiKN6w6APRK3Keu1bUsqufkjnXsxKs
	0Cho+PExJlq09dKvaJZlp5OAQ9GrifI/GwmxXA5UfIy0Np7U7RbjvBGvvNglaWTFtymEcpQtOyt
	xu3/HRrS2KtfjEccVSXMGeropJQ4P5ngdt15ZWp3kwaGwu6FE0QLrSp9nIeFGch6L2jGwayb/mq
	ELnUkHV+oAAKLSVzZvZ58ePkE163GZBJ/wSp+7SsaUudZb0f0RdxKaqTiOFqTWmG2Fhzmdxep3W
	OL5Y5h+iS9T+jgApO2mYxIqF1L8oQMez0hwlGIM0HeVGe57FkxQAAD0+8eS8OQXvkxUN3pAqJin
	c/YSotOOvQ4xjYcN7028HAipXY8c49RXv+6m1h3vCvbyeVRfpTGwc1UsrZozg1ARmtB+ZakTRcW
	ImV19sl+96s3NE4f6l2ZRiFL8Gw3HTK8vkqaeaqGin42PbvpXCEbtWzCZ8yQ7xNwFO1BNlEsJCe
	M=
X-Received: by 2002:a17:903:3805:b0:2e9:6b5b:3db6 with SMTP id d9443c01a7336-2f548a2ed46mr52526315ad.30.1797607248837;
        Fri, 18 Dec 2026 07:20:48 -0800 (PST)
Received: from arch.localdomain (ec2-44-229-123-55.us-west-2.compute.amazonaws.com. [44.229.123.55])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a66903sm99931605ad.39.2026.12.18.07.20.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:20:48 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Weihong Guan <weihong.guan@gmail.com>,
	mfd@lists.linux.dev,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>,
	Conor Dooley <conor.dooley@microchip.com>
Subject: [PATCH v4 2/8] dt-bindings: mfd: bq25703a: Add Southchip SC8886/SC8886S
Date: Fri, 18 Dec 2026 23:20:16 +0800
Message-ID: <20261218152022.13561-3-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218152022.13561-1-jerrysteve1101@gmail.com>
References: <20261218152022.13561-1-jerrysteve1101@gmail.com>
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

The SC8886 and SC8886S share the TI BQ25703A register map. Add their
southchip,sc8886 and southchip,sc8886s compatibles and document their
OTG voltage ranges, 3.00-20.80 V and 3.00-24.00 V respectively, which
are wider than the BQ25703A's, with separate const conditions so each
part constrains its own properties.

The generic maximum is raised to cover the wider SC8886S range. This
does not affect the other devices: every supported compatible defines
its own range explicitly in one of the conditions below.

Link: https://www.southchip.com/next/tool-file/0b4d6e2e-4867-4dde-bba7-4eb980a4929f?filename=SC8886S_datasheet_v1.2.0_en.pdf
Link: https://archive.org/details/sc-8886-s-datasheet-v-1.2.0-en/SC8886/
Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
Acked-by: Conor Dooley <conor.dooley@microchip.com>
---
 .../devicetree/bindings/mfd/ti,bq25703a.yaml  | 58 ++++++++++++++++++-
 1 file changed, 56 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/mfd/ti,bq25703a.yaml b/Documentation/devicetree/bindings/mfd/ti,bq25703a.yaml
index 607873e270b4..fe24d72b0687 100644
--- a/Documentation/devicetree/bindings/mfd/ti,bq25703a.yaml
+++ b/Documentation/devicetree/bindings/mfd/ti,bq25703a.yaml
@@ -13,6 +13,8 @@ properties:
   compatible:
     oneOf:
       - enum:
+          - southchip,sc8886
+          - southchip,sc8886s
           - ti,bq25703a
           - ti,bq25792
       - items:
@@ -61,10 +63,10 @@ properties:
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
@@ -79,6 +81,58 @@ properties:
 
 allOf:
   - $ref: /schemas/power/supply/power-supply.yaml#
+  - if:
+      properties:
+        compatible:
+          const: southchip,sc8886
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
+                  maximum: 20800000
+                regulator-max-microvolt:
+                  minimum: 3000000
+                  maximum: 20800000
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
