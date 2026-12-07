Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796665928;
	b=izpOQj5Onxf/zH6sJaRBQZ+Htl9DKL2a/BFg94u9bQbQ47x/BoesMMlmJxGDYAjPJ4Hj
	 xh2JAVmniRC6z8bagkwB2objIR1HoNCkdekVLRklPWDUadmhDVQYZWFWGdRl5jXW20BJH
	 6aP8NQNV+ae1c8LpFGjzFoLb8NUlwAqs7W+aCDp4A4NpB65FT2CB4SOnbTHKMC1luNOfR
	 GXFZ9N0WKTJs7cbfcifAk9j1xMSxa1/454u32TpEkSQLt9JYUfVATrK/kJ57KhaM9Y2qQ
	 X6adt2fNTYcXqXG7FX/v78ZVXEFYMM/kogOHsKg8qjddGcdhEQ29jqPdf78pDuAbI/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796665928;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UpPdluRTvqYxUknlGI9bva5BQY2bQ6WugoAXefCEBu8=;
	b=0rmH6ElipjN9LfXSRb+NQpk0HWrRE1+o9pXJr9rmhKjAXirdMTnVmoec1svX5SEVtCa7
	 EnsfkUCSzohojNwXriHLGPvyriJvOzH+6rEMH3HB7KxNYLt0eEPEyAY2CL7/rnxPX9Qqb
	 Io+N29hmaB4tsWnXj5cKuIYguYNnrK9p3CTVdd9buCX5Jf7OCq3mkyUxDdN1fRQiqDjTn
	 b1T5UuzjEqKbzVvZEniQaq0bn3b1UPX+ay5jMM5NYcwiJ7OyFn54Vj2F0ix4byEUhw3up
	 H8xaxwT9PZcYoaaYIqTLsHo7hMbqj4h8NFFKcnUBLVByfbxu9wB6z1+exlJYl7foLag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="gqEc1k/h";
	arc=none smtp.remote-ip=209.85.210.41
Received: from mail-ot1-f41.google.com (mail-ot1-f41.google.com [209.85.210.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99E34606A339
	for <linux-pm@vger.kernel.org>; Mon,  7 Dec 2026 17:52:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99E34606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gqEc1k/h
Received: by mail-ot1-f41.google.com with SMTP id 46e09a7af769-862a5b64755so1933984a34.2
        for <linux-pm@vger.kernel.org>; Mon, 07 Dec 2026 09:52:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796665926; x=1797270726; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UpPdluRTvqYxUknlGI9bva5BQY2bQ6WugoAXefCEBu8=;
        b=gqEc1k/hDmy4fL5+KGM9CSGLo86cY23CCBQr65jIyXWvlEcEDiovgZqgC84sGtRKKH
         RFaxKeLQDMicwat1tB6n14YA1mrLjSUaLdO0aVVnlQLO8R1KVS+LsKEq/XgVEKVmY50+
         IDBSB+f6z7XOyzvwfQXP27ER+c1jgQ3WFOeiV9e+iaMO+Z3Jg/VvbBVW3jNDFWlLMG7o
         l08dBoQ295LlCfy09HMKfSFQRYwipkxjjKJAHliIYlJKWWMFif3Jr4VMy4KyRU7X0x6m
         PBHGailjX6yJ13KauNkL1btczwHdIRky0lBxEijz8AKM8vpj8SB2poDezbxqYcR3DTPs
         WjEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796665926; x=1797270726;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UpPdluRTvqYxUknlGI9bva5BQY2bQ6WugoAXefCEBu8=;
        b=jnPCVzh8K8QGU3wQfsJVY1la3ByNEl+6Zl0mguvm+5Dd6Xo0y+Bnr0czWTaEIKQwza
         R8kH9RTYO+OY7QVpAHYUaTr25VQMxQtdRIqrAb9MEu+3vZfeRnRZgFJ7w9IPoXvoUb02
         YmsX1L1IvCrwADQfzTrT8cSdcOru3TlVOHXV5bT79xIC7c68LzPNDeHyUDHXpr0AMl6H
         bhE6sujR5o3oItEgxodqeNDeC7rWwTWEiP8ZTE3TqVvjeMYwPdPwAty0N2CAOnulRpbA
         ZlSVlR6Hm9j4hWTaAhaGgqCiC9qRuVQ7e3LhK1LWpHAQ8msFzfOq73RC8dEGspO09Veh
         0u9g==
X-Forwarded-Encrypted: i=1; AL+hErH5lagGy/MfL0MiIC5U55C9R+mdZ4v1fgGwtgO/DOzdfRHZx1sBiJRIpgUuQxBYGI4SxqimcfXrcg==@vger.kernel.org
X-Gm-Message-State: APuU4Z+/XXP5qXl+L2I/7fT73LYE/T3FyXXqhGa5biX0fJJcHqJZP4Ge
	dHaYU2/KK5PqUnI9no0qPsPLJgdrD8yKQFhzJGOGIpmdC0/OXn7woePHsIC5yA==
X-Gm-Gg: AZFdTZex7Wf7GuqhO28fT9OD8VMv2Ru1Y5aZv+HrnDm2sz+y/gciHuE9bfcbwEcETFx
	l6Yq26hvs7YPInBU48jGl34kY5O3+QojwfoB8WqH9+d/2u34mKKw5TgYjJtBQyHI+mROx6csb5c
	xRpG2N8tgiFg318X9dzChD6Zf44LOmNxQBKKJKoafxftirp4Rx4ljMhJUI+8oquGJGJrXsCuSoo
	Xk5WTvREagOVjA4fWlDeRVSqZQ5c+eWrKLMfX6zRWFl2TnFv/4z1Sx1KPg5i77Y3Gd6TVLSkN6D
	O1gvSLQMhHYWfDPrw0fDvqNfUZX432SYQRBoyBhJWdJaI0n+yzZtJO0BaAYBbeR0cwCNacXKP6k
	0kZr7AmHXsKITwwK1GJ4hyMV24iPTB6efj1m1Ba5lO9ymeK5/Hn0FmpqlqiwMJszgx/JykgyaDk
	5LmwnNLfIde+lTGkKXjQ7fEvWACKTugMjVT5YFqdw3Il9uTFGhfZGIpoDQzFg1AfkRiE1x/HsaE
	fYyrxGT2DblRuE3h28sJ/9AE4NnBTX3ST6nDsBmqX/jL0i+2sDsic4SZMigSsXavppjMSBthrKy
	fiK8WW2i2fY9hyPD2E1NQfCVz03PPg==
X-Received: by 2002:a05:6830:270b:b0:844:4959:e840 with SMTP id 46e09a7af769-863f8a30082mr10763568a34.21.1796665926340;
        Mon, 07 Dec 2026 09:52:06 -0800 (PST)
Received: from neuromancer ([75.28.21.198])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8313e75sm11215911a34.18.2026.12.07.09.52.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:52:06 -0800 (PST)
From: Chris Morgan <macroalpha82@gmail.com>
To: linux-rockchip@lists.infradead.org
Cc: devicetree@vger.kernel.org,
	shawn.lin@rock-chips.com,
	linux-pm@vger.kernel.org,
	heiko@sntech.de,
	conor+dt@kernel.org,
	krzk+dt@kernel.org,
	robh@kernel.org,
	sre@kernel.org,
	t.schramm@manjaro.org,
	xsf@rock-chips.com,
	Chris Morgan <macromorgan@hotmail.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH V6 1/3] dt-bindings: power: cw2015: add cw2215, cw2217, and cw2218
Date: Mon,  7 Dec 2026 11:52:00 -0600
Message-ID: <20261207175202.3423121-2-macroalpha82@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207175202.3423121-1-macroalpha82@gmail.com>
References: <20261207175202.3423121-1-macroalpha82@gmail.com>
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

From: Chris Morgan <macromorgan@hotmail.com>

Add bindings for the Cellwise cw2215/cw2217/cw2218 i2C interface
battery gauge. It is similar in function to the existing cw2015 but
with a different register layout. Each of the cw2215, cw2217 and cw2218
only really differ in the minor specs and the hardware ID they display
when queried. shunt-resistor-micro-ohms is a property in use for
multiple devices so not appending a vendor prefix to it.

Update the minItems and maxItems for the battery profile so that the
cw2015 continues to have a min and max of 64, but the new hardware has
a max of 80.

Signed-off-by: Chris Morgan <macromorgan@hotmail.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 .../bindings/power/supply/cw2015_battery.yaml | 41 ++++++++++++++++---
 1 file changed, 36 insertions(+), 5 deletions(-)

diff --git a/Documentation/devicetree/bindings/power/supply/cw2015_battery.yaml b/Documentation/devicetree/bindings/power/supply/cw2015_battery.yaml
index f7bde324153d..2db80287def4 100644
--- a/Documentation/devicetree/bindings/power/supply/cw2015_battery.yaml
+++ b/Documentation/devicetree/bindings/power/supply/cw2015_battery.yaml
@@ -14,12 +14,13 @@ description: |
   phandle in monitored-battery. If specified the driver uses the
   charge-full-design-microamp-hours property of the battery.
 
-allOf:
-  - $ref: power-supply.yaml#
-
 properties:
   compatible:
-    const: cellwise,cw2015
+    enum:
+      - cellwise,cw2015
+      - cellwise,cw2215
+      - cellwise,cw2217
+      - cellwise,cw2218
 
   reg:
     maxItems: 1
@@ -32,7 +33,7 @@ properties:
       back a test report with the binary blob.
     $ref: /schemas/types.yaml#/definitions/uint8-array
     minItems: 64
-    maxItems: 64
+    maxItems: 80
 
   cellwise,monitor-interval-ms:
     description:
@@ -43,12 +44,42 @@ properties:
     minItems: 1
     maxItems: 8 # Should be enough
 
+  shunt-resistor-micro-ohms:
+    description:
+      The value, in micro-ohms, of the shunt resistor used for sampling
+      the battery current.
+    minimum: 1000
+    maximum: 50000
+    default: 1500
+
   monitored-battery: true
 
 required:
   - compatible
   - reg
 
+allOf:
+  - $ref: power-supply.yaml#
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - cellwise,cw2015
+    then:
+      properties:
+        shunt-resistor-micro-ohms: false
+
+        cellwise,battery-profile:
+          minItems: 64
+          maxItems: 64
+
+    else:
+      properties:
+        cellwise,battery-profile:
+          minItems: 80
+          maxItems: 80
+
 additionalProperties: false
 
 examples:
-- 
2.53.0

