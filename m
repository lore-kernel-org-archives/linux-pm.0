Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914829;
	b=BYk41nLpSlhIySTZQyf/tlyVcrqYW/lcOjQz9LoAEtV3H8v1+Jw4LSPSwy6DP1TMIKab
	 7lD5Ogd/5r4GOXPgsttVC76SpF4c33DalsfQp/Hnh7L62oaWLwoqEUKE+1nOIwAo94XRK
	 zkFuv38Zt28sfkdB3r0Oj/myNt7/WWKnadWkDW8gLCgg0fkCQtgG272OKxpp2gDmArvCQ
	 PHLk8wCqJwV+4d2iJ2tNWPFHrwHDnXZuHj3R23aA1s5fgmB+slsCjtk0t95jVhySCdg9l
	 SGYDI6arE1xR2CgTNyDChnU2pzi/PihrcudW3Hs5yGKwgDKgIfw7hlESvzTde4q//6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914829;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MiPCtCNM/PGvIa6xqGP3aPC4MvTVDfsefyF5BmjcKFc=;
	b=IKTJ9tHpZJzeyevTyo5vA58xGoy8ICOyzL01ui2vsCRXIqDYD0952oL8E4l3iFjRTfP1
	 ybETHjyEYj5Q8ADeOcO1QWts/pCkhl0N4NGJOBUfqNXJoe+vuuIp189/xSZqiFygIDAGh
	 Bl+zEzmdOdQd4YOwHbOE1KpH7pgOy/SkQmn8Odx4Z0DyhzzZSfqYlvD0CkVaV8JYt1tYK
	 LllyBCz7bSk7vx4h7e5ZPrCjTstljNgtPOPhTSMIE5Z1ehTQRreEoJGos3/UXMKezsmpn
	 goO7LRIpmy5lgTU5qK9cntjkCbhW1glGrZedzKb8/LhNM4jGtwExpLQ0WV4MYxlenPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tGlWMtak;
	arc=none smtp.remote-ip=209.85.215.173
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24B91606A6AA
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 15:00:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24B91606A6AA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tGlWMtak
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-ce18a820a28so315644a12.3
        for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 07:00:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796914828; x=1797519628; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MiPCtCNM/PGvIa6xqGP3aPC4MvTVDfsefyF5BmjcKFc=;
        b=tGlWMtakdUA+RVjwQgEHIQT/mjdWzTFfrB5VaaUOddTbOz7FV75DKMVDTWolgDYS6q
         YfOoAr8g8mWTy0hUx9ycPGW8xHg5d5M0jBwZop8DFo9I0qukOaR6Yn5GtyKFwjARXz54
         rpI6QtrTVSB9Lf5nIliiKI/wBK223Z3YdoH7MJzYzF2R1j4ZL8GuZ7nlW8Au4CV0cshJ
         jqe6pwgpwM2jz5z5F8PNRueR0jL7SPKwZsDBwYIfz93CpvXQEEXi/YfH7f9o77J6DMxJ
         O8DO/IoPavJCTCmzAPfB2aEwx+NLd4M95yL3+RsjT63BppMsmmzLU7QWQYPz7KH0SaR4
         rsRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796914828; x=1797519628;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MiPCtCNM/PGvIa6xqGP3aPC4MvTVDfsefyF5BmjcKFc=;
        b=al8deYvcLvmE9VovqwpC7TfwVhXANJF5l2KCo15iWnm4hie07LYJ96B13myLWAO6ti
         y2rL/bz18BpXBlQd/GcnIquZw/imxl9b5MKJCtNrJFY0WW2pqrqPtf3skfZWDeOyVzzH
         6B7RI82bsdAUGVehjF8FJxdYkW5mSh91LzIIXYttimkWeXonqq78NX/VLkFzH/nw4ub6
         1+arqoSd1BL6i6+VMCHcsLoDcJ+MaAa7HITGB42CQbSB8/f8w6D+svwh7TTvmFuoQ+pX
         0ir7ptYsU0pvtkoZCp1UX8sDdZb5eqwKao/joHoiGVzE4kIokWoPySE5+TcaY2VQgxA+
         N1Zg==
X-Forwarded-Encrypted: i=1; AL+hErG4lInpdM/qCFAHTgSH1sR/rYJxK8OU5m8VnXqE7Zoz7MchbflBdRdFkEBasjQ3Yw7u7n0qR2lYFQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGQhm9RfSgdSk5Ek1qw6FEKsTQsSI5IDTSLjhLBveYXZfIZ2HSh
	juLUvC7BXALD4EYD6GVsy9VN0kjrsgANKw1DhihgdoBoX63Pj/5mzuvE
X-Gm-Gg: AZFdTZf+hbAxP1zaY8ynhxyfU6TBZSNxYhTnO6WxTZRsUWOTvacs6VIXa2FKSrjxSNb
	UQxy46Cgy+6XQzsKp7kG/pUuuRJetW3+1k9GkSWh3Op3U4x+lQ2cKjuvUEQFY1dklZbA67KPsIg
	hvDgDnucFAzO+xiE/LKaEWEeFfH4y1i10y4qt7FswHh0erASKx5kkETF4k9r2zOVPZibkX210ig
	bB99p7czW+Vb3Q6RdrrRWO3pn+qQvFwupQU+Vh1AKUCFvljRFjv7Pf0JmfIBtaIUkcSKzdEAA5N
	57faollYgnI6DfebSx7k/EFTc8qsg6tAKYa67jJ5AGn6EE9+yqY+0RQsQ5O37b/nWadY2dMDkbj
	w1jmpwltJZhBL3npt4o339dmjBlPgEj835zkGDYSg/LIMbwhEElFe5cb+84Bm0Ehwk21klOu1Im
	ix5nS3/BaoWPXOEprhakLXoN9IrNfBjuzGA3c91QaQK0i1waFMeBSU8RoqSddG/1/qg8UpDz3Ll
	q+743Nj6o14CiF/mPh82BZO48h49j2fKIB1diIiDTbYZysYV7KhuflWdE9zqglaIpzb8y4Gl0bB
	Cl6Ff8XBIw==
X-Received: by 2002:a17:90b:2e84:b0:3b0:c11a:9026 with SMTP id 98e67ed59e1d1-3b86f36a62cmr6382994a91.55.1796914827095;
        Thu, 10 Dec 2026 07:00:27 -0800 (PST)
Received: from arch.localdomain (ec2-18-162-110-22.ap-east-1.compute.amazonaws.com. [18.162.110.22])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8a05273b4sm3782502a91.6.2026.12.10.07.00.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 07:00:26 -0800 (PST)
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
	Jun Yan <jerrysteve1101@gmail.com>,
	Conor Dooley <conor.dooley@microchip.com>
Subject: [PATCH v2 2/8] dt-bindings: mfd: bq25703a: Add Southchip SC8886S
Date: Thu, 10 Dec 2026 22:59:57 +0800
Message-ID: <20261210150003.853955-3-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210150003.853955-1-jerrysteve1101@gmail.com>
References: <20261210150003.853955-1-jerrysteve1101@gmail.com>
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

The generic maximum is raised to cover the wider SC8886S range. This
does not affect the other devices: every supported compatible defines
its own range explicitly in one of the conditions below.

Link: https://www.southchip.com/next/tool-file/0b4d6e2e-4867-4dde-bba7-4eb980a4929f?filename=SC8886S_datasheet_v1.2.0_en.pdf
Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
Acked-by: Conor Dooley <conor.dooley@microchip.com>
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
