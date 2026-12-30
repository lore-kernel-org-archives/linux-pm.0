Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798627570;
	b=5YereTgfgeHCEh6CFMXzyMYz8gaCIUAyasvXWDEUUgMhHPhErfi4uOn4K/60mCFvbmIu
	 iqp6VFoliSJuezFDAUey3TmlR8TP4xMLW+eZL4BULxTG3iTpG3tKQaLLl/asoNUrk3VQs
	 Sj86ZknoxOjBlTQh2rWTr0D/6CDcZwR8u6x2jC6z0zk9CrjLHlretcGUjH8s6xUI7gCiM
	 Z0A1jZARO/FTRujh0SjVC8j5PppAar4WSFI7+6KZGuX+mYNAI8rqWNt9P62+byqIqKnkw
	 bI24svZ/jDcXLpRDnqMO4KXgDPvjaIK7GfOxqz4E3s4zD9y2YYtvSGa9l7sXXLSkyLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798627570;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=QW7fsBNDXwURmNyqr8Or/0qq/IwA8z54jX7xY9tONAk=;
	b=scNJ12/Gp5wvFwl9xLaw9AwmH86/kuDVu1u2hX1EYLL9OdxYRbvap/JRmRhROCIEjLvi
	 2Ks90DGkYGoYtfJjfNmZV8DnUv6fmXN2lYmT/9UEIikZbAiseFwTl4bn6EDBesza4sNKT
	 uzlxP1pht2CdJfmRTYEKvBJmogh0M/7D5Uw+Y6En+qzTinEJSbfh0z4o/cmNZOrSSqQ1l
	 WP+zARLnej5rceEEMMknq4Qr63rzB6RIVuhxZa4zo0yocteJVu0Evwat963fXk4DdNERp
	 M1ytJ1M/FbbGni95FLg8cOqlZBIGSqod20RgfGX9jW2MNF/3j1d4q2o8+2Pxhr/ps8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=etueLRgA;
	arc=none smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE156606A685
	for <linux-pm@vger.kernel.org>; Wed, 30 Dec 2026 10:46:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE156606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=etueLRgA
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6b4bd3d98bfso7355871a12.1
        for <linux-pm@vger.kernel.org>; Wed, 30 Dec 2026 02:46:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798627568; x=1799232368; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QW7fsBNDXwURmNyqr8Or/0qq/IwA8z54jX7xY9tONAk=;
        b=etueLRgAZO0jYRc5m+84XnOW7KnZm7LGsrptBBTQWSxQmJnzOiujcSMMAr8CCXFbsQ
         XbUiPA37+czJa2vI8eIS6k5l/RB+wdJNExiCW3eO5EISReMF1f0DuIXHdUtPjsNFkmmp
         siF2Bzp0YoLBB+Vuz6uwjk5gfJN58MLXSAZb1qT5lrWcOufA/FwPZ8MTOFVcEwWdkek9
         Jqzo24uS6xMC3Xf8JFjNVZcYvYsDCjjxp9TKjhoHCLSiQXAtw0hYo5F9QSFhViVE9KPX
         LOE9i3XJkO63ewACXKdgykOSnaPe36qpWjiSffe65BTcokLryyOEwEDK0Z5plNt0Qk8Q
         /esA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798627568; x=1799232368;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QW7fsBNDXwURmNyqr8Or/0qq/IwA8z54jX7xY9tONAk=;
        b=jdZ5upj7Rw9tsgyjmYs3+sNxJLD6sxGeKrdCCwnZWUpr8YJBJ2fehn8jreZjkoaHsO
         5AxU7gPU8TzVvQ7Ho7BbdCgOlwDjuxPdGByzEbr9OhxYwrSOZ3ORdDBc8LRuie81QczB
         +vfATpGn9BP4yYRuyb9F3tM0JhIhGxwDnhnFHbFgfk0ODOIXhSM1kXvCYZEH6kgwb4iH
         gXEle/CPLxrDYeohWNlYGNV1bH8KCVa5vwcYenpkPkjar33Xy2PMQUsGR3YmCtSM+tGZ
         iziIQhHVtCWW6SPq+Sq/Z+v2OxsjnLomHG/UwYwzKkwRgMFyT9LkrjWpwxi4xwvSegAy
         k56A==
X-Forwarded-Encrypted: i=1; AL+hErEpUnYCDtZiJZ58u/9CGKfqBzCci2E3tmVR7KceTWulSidFz1VBiiVmkDXbgfkADowYBbrMm3vXjA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEbkReDacBsTNAA8zqk+yVKSC5jf6E2cDUrhf1paohLoVLIIZgj
	Qe58ErMcylMOuDAYKuObrxRlTTwgadA7apD7/JiGey9J1p0S29soSjHqzO2jOvRMQJ8=
X-Gm-Gg: AZFdTZeicKUiLj+9sND7XqGewbcAjuL9YGKgPFK5Ddw49Z+sYbMpNTKRphjZH7Zj0JT
	8HRooX0uEfBtjnOP6S+PEgFbobMLv4SK0Dhl3xl2wPiMq3UZR5GuJ4IsAkOGgzZ6Iu3YexmL1og
	Pts0gBjlUwKxH989HXiQRC2qro3iXT9x44dEeb1QtMKOK1xfj8k9JXnWxxCetdOrwLInwedGkLu
	SVi12gP82nlzAwK4yoH8BM2YI4ybDGBsBfxv44HuDjn4OgoL7CYu0jiJc1s/WwZd8d6lrFW6977
	fi88HB7qU8yzMrtH7w0+6tRv9HWa2KybX8DYtQhl4VmHww3HgaM0iYZCuvzq5je//zP0+t0Xhjz
	pR3n9rU+ASN2rtYW8SBSosEIEWom39RYHhcKOkvVATc+qWsywgAr27CLl5dYBB7QppcfqgP1shV
	NdvN8Twq2/v/0OSwEeSK0eiaWwesle8ZiRYyZ4IqyXf2rr00gUUM3BHJtEFRpgjYsfnPsf0dMNU
	ak2rHA2L6oPdpa1klC8OiJKAmOXxKO8JxP956LvapPQ5P6dwFpA6E/GDK43HHqHwjpgVP2qG03t
	0y79taEDN/YnxoinFIQl78YQhAQuJ/5oG52D6GZOUmKLirZXhCIO9HSr5ox8Fw6AneIt6iYpepk
	tiPJd8VvY7Q6KuX72x7DaOUDbhVjMsg8eX0MipHQ=
X-Received: by 2002:a05:6402:1f87:b0:6c9:e94:a9e8 with SMTP id 4fb4d7f45d1cf-6d2ff4efaa0mr13603664a12.10.1798627568295;
        Wed, 30 Dec 2026 02:46:08 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d124ad6e32sm8043189a12.7.2026.12.30.02.46.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:46:08 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Wed, 30 Dec 2026 10:46:02 +0000
Subject: [PATCH v10 1/9] dt-bindings: power: samsung: add google,gs101-pd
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
Message-Id: <20261230-gs101-pd-v10-1-634993bf6c3e@linaro.org>
References: <20261230-gs101-pd-v10-0-634993bf6c3e@linaro.org>
In-Reply-To: <20261230-gs101-pd-v10-0-634993bf6c3e@linaro.org>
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
 devicetree@vger.kernel.org, linux-pm@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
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
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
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

