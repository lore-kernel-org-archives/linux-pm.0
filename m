Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343955;
	b=EKtFLIWxIrexPM/L5lYkpzi6aJp21s+vTFuRWfLbxe57l8hq8Bg0K1ANe99xgUAGkDB2
	 WHmYpYFxFCjt4KNyrxLO1hXx859VQ5v3AU7iDQ+P8XAfWbPPZoVfIhpDMioSzaoT1UG4y
	 VOgx7QYBjKevlmfDJIxUeRZeC1d1K59Ey7SYU3G+ZH4w1dHJeuCpQLdyfCLN13ewMSyl8
	 d8Lf8ifiJcGXZCOsFZA01xks03U3dMCFdKKe43QUB5rHZL5EWrD9s9zm6sGkDfz4lRwQr
	 NIWhva8iktj0wUBoFJB4409H0kDcEx7HKSP8yrfSmKTCk84KMIUUSWoYf60cTEIt7Lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343955;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vmZ4bCV4LsBE7A0G0zyire8vheOkOXG6JjQXt5QbcAs=;
	b=5BqI/9dZAbJGa1zVQFiE95uS4TwIMDuQz3yUAMy58wT2QVwBRrBmdDL8826PNqEywV/+
	 1hL20onBAwghHA/AKuNHdlzms17ZsPVksetcpxfX4kXm5yAYddrwraeU2qfzkgQdQvJyM
	 GxKcTbE2bJShis4j+kFDgBkvpvUtfQLedo8Qy+ECkXbe4MwcXQUxHHa6EOUSK3i94bQYo
	 /HPmgptPRz8Hl99wDozivlCHnWQQxAzTfScw/IC3/VcLEuuk8I2OBJA1DratAmPWJl4bi
	 bEJn8lzVvaoePR5V9DyDzyiUAzTnqMl/aJZGZC948NDzlJhn0ebrvE/1+Xz7R9RmgAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FZUWvt5K;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E726606A321
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 14:12:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E726606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FZUWvt5K
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b40f4d4b5dso371257a91.1
        for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 06:12:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797343955; x=1797948755; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vmZ4bCV4LsBE7A0G0zyire8vheOkOXG6JjQXt5QbcAs=;
        b=FZUWvt5KB6zxxGUU9u95pYqtEgy/cBMFYeG+eCysJoRw4lareRyJ3RU+pNxbDSFpB2
         uW+rSppD2+/wiPbuHXlIroEkhiclapVA2PvS2N9SVaNmzZvFX2sTOZ2Z/9izZEOwHYk6
         /ONrOVruxQteKp1XpV6dzNJDQP+HiGSJqe82xV12x8Jly0W0v8Gs8NGFQevdx/2EfmSf
         GQglPte3Gf1ZZifBt78jskfyzjmCM+ROczCjuvRPySGq0Lndj8B1+PrGUCeMIZiHYoRe
         P3Lz1j9qwpKlYQC9REi7MKXSsorCtnqG+G6qLsucXE0qFimzERY4bOzz02HjtDlE2Lmp
         TKsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797343955; x=1797948755;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vmZ4bCV4LsBE7A0G0zyire8vheOkOXG6JjQXt5QbcAs=;
        b=nLM+jtxILIgUjv6n21m5oZjOaoeOV/j4giAw+8sV6dGmNCdsrBDcIs5mIGv7oN7TZU
         jU6tygXKu6mHVs/SZcgcY4aBnzjsuXqk/Tf4rZd2pvfYnfd9PrPTiJ02oLRJakSS0KWE
         ihjW8d5a4gLC91YwlenwisZg9FmnweOv3bTRG/FS19kQsrLsgtd4yV/X2sAxv8Hjnnlm
         EiNRJ++dOLUTsdyYPnNVpW8l4TPn42k9JytG37rXr6/5rKgrHpWThZfhKAORspONDsKk
         y/CZ94Qr3tS8sPVwZvZ0LlXJrDFHyyiYF9mY011/RcDFQ2dj1onabBapqniXLsc5uBUn
         eBzA==
X-Forwarded-Encrypted: i=1; AL+hErF4WmXUuz+rUER8QhqyS2PYJ4Fv/0zq599SGpV6SXfi9E4kH7MZ0g2nAjAjk8Sit7llbxhgYP+7HQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHTJUhEvSEq3DK51etkB5PKyjqX1KZe5IsKSHDiXaDYpdNwTW2z
	NkgOxG/ftI5KdBMnPbepaqRnCjtdM4x9afGc7nik6NruwyBvlSdye9N7
X-Gm-Gg: AZFdTZcLJ5jKsFlGk8gbtpYP91FwdwrnS+f5Jvopc3vTsqBnCyFwchbwSV23qJJ4K5V
	ox5+ykvM7Wf35RS5/8g3rL3QH9MYUzs2gUnQevJZMJB9/WKTf9m6WSjGmhr1S2qhUSuNvn0XD4E
	CnezR8zSPVUsppPCL/F86ZoQKInN/lpWifMD7iNfcXaAuqVNNvG2P5y3EFN6RogQ1y9UBUnhZZT
	QFkXbqCFs1YGDqgrSCSE6Tv9DUGLM6vHOq3W8A+LruTXgdC5EBWG9Txvtehu/juVhuhFrMOV0Ci
	EZ0rRVVhiLHmbdeLgnaluDkOXr2G3ZuRFwpSQItfbX40rg1N5+IxaCod1iK4I2XC71f6zHNYB31
	sSXXQD7d1IpnRJBIF12X/jIzfAU5Gq7VAfbwm3ccbW3vEGtt5gBv7cy1b2cNAGPu0x7UDHxHhsd
	fuwXNb6CEUm3xL8EKC6Yfw/aqGYJRZbqlcDecs2LBCYYX1UzfAStXrmsBSm8eDSPkK6VvRx4IPx
	i32K06u60V4/IDS4yk2snEO4+eAfSVsEE+nUnWH2E0Mgr3GxBsS3CKbElFtSGkOg7PjsPVaZuwv
	SQUDdlDZV3AVq9Loow1LhmAImfaQ0LH41k27WmnhSrxUV8vK07LBDlziNR/oVUnK6OqVYycHsc5
	Vtw==
X-Received: by 2002:a17:90b:558b:b0:3b4:1b37:ac89 with SMTP id 98e67ed59e1d1-3b8e9fd4f9emr8135917a91.34.1797343954806;
        Tue, 15 Dec 2026 06:12:34 -0800 (PST)
Received: from arch.localdomain ([107.175.82.149])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934e35153sm4522258a91.1.2026.12.15.06.12.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 06:12:34 -0800 (PST)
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
	Jun Yan <jerrysteve1101@gmail.com>
Subject: [PATCH v3 2/8] dt-bindings: mfd: bq25703a: Add Southchip SC8886/SC8886S
Date: Tue, 15 Dec 2026 22:12:03 +0800
Message-ID: <20261215141210.617139-3-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215141210.617139-1-jerrysteve1101@gmail.com>
References: <20261215141210.617139-1-jerrysteve1101@gmail.com>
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
