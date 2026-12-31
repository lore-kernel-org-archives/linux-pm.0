Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798683359;
	b=Zaxb5PuoL80xtR+D2k0gBAeRpu6kqycGya60tBE+M4yO1G+2Tpqtc8+wi6EuJTdAYzne
	 MT96s12/2ROgT4JFOO269SSvqRoka7N/hzvIlNc7EdUQYU46YSBa4MNOD/s9l2WqHx+8T
	 Zv83nUQRU6Y2FzsOwYpEvmQzoyIJVSl2vThaVoQ4TMGkf6A7lH9wryF+cwXvTwaW+CKth
	 krjgfpGbHUc0qGcXQGSNa8nDo+NfiUqguBfYhBakPYJdk0eekJ/Nv9Oi8fQBiMWWLWz1V
	 nUlUNwgfnnAVzARb6TDTHb82/F1WTaAfsyn7u61Uisu489P2vfxSfpfzokzAebAlyZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798683359;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=o6fC23j9nu3jYiz/uQiY8a6Mqa6PC0hPozQLdOiRcxk=;
	b=S6J/xVdtI6+WTBdFMGAcdebli1wP3yXEBp1lUoQLXQJEEJwTnHroxXcQ0SknXFAksCXJ
	 AAyc8IkVfI00sX5JalLKZLSVHTp//ZmZ0UTFPdv9QlwYCmH3ICz0a+Ec9aRCZ6VABNbQa
	 WgvIC4wMem1+VXdt152FNU37lB4/StkAxqLZpY6k5WFDXyLOj498KDauCj85aS6gqejwn
	 i5Tm7mKvJhzowry1PdtJrrNosyyndK79Aqvox1p3QmuL+wozcHM3/x4w9J6IEK0lHzNcU
	 QfcqoF/fNkyBK+AhgYsvO5x43FCBgrr5wkojYEu70qrwqO5PCwxLnwRa9C3HAlx0VZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="SOXsOI/L";
	arc=none smtp.remote-ip=209.85.160.171
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DEE8606A686
	for <linux-pm@vger.kernel.org>; Thu, 31 Dec 2026 02:15:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DEE8606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SOXsOI/L
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-5608ce4f308so81112131cf.3
        for <linux-pm@vger.kernel.org>; Wed, 30 Dec 2026 18:15:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798683358; x=1799288158; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=o6fC23j9nu3jYiz/uQiY8a6Mqa6PC0hPozQLdOiRcxk=;
        b=SOXsOI/Ly4TODDQ4YZRaBaAWd3qi7uYFn3uNimGtU0ZE8cfW/Hm9Lsty2tgsoX/7WR
         azKsUpqs2sRsNmCrjteaV8i601ccfKXrrXyxfJF8+sm7TtAZ8qn14Hc1wAIFsr7uVIg3
         RMZPgOCj9V8WtnYo/PRdvaKWb8ayUOPc2+5qvgnOsZGW5hDo3cCGggGbzzmFNxCPIpYJ
         Rc+iosxKqm4uLEIz/BIz/MlZq+eD3kuCMlgKJe6Q+jADaJjq/MaHrs97N8qDneV/KkYY
         Ja8wdHV5lz+0Se28pdPuczzojVZ99pPjEbgCXbvYndLzaUQgjaUlzZ9t3ceqKpgmbtkZ
         RNJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798683358; x=1799288158;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=o6fC23j9nu3jYiz/uQiY8a6Mqa6PC0hPozQLdOiRcxk=;
        b=ZG8yclId4zMaDQt59HaNMl1rjnGS1dvZGDhc34RS3u18VSieLO2U3Sj71TG3xJF2nE
         THYjhJYQ0ZyFVaNIaWedV10C4On2CqNqT6lkyLS7ISk7/9uKRNJT1CoE2pkSFGQ7eCtn
         aEA4bFofchW8wt7STYFpjnmKXXVFucFQn4SgSfgeuaI7YQJ/VyZYNWwr+6Ak8yaXc7wq
         dQdhwuPt6RbVcyb3h3hWJkjvyOL2yxmymWj/qmv/hLKzvK4wqrxRKjz4BFrRUZJpsK4W
         3VTs96clF8QO+6mzDu0uQc/2nzAV2moEouO6toOP34U7ux1sXSZcgyAir0PAfAlhCTZX
         oxpw==
X-Forwarded-Encrypted: i=1; AL+hErESkW/gBCG4sV/GaHfqd8OBnl8ujjN3NZwGfCl+7kx1PM692eGUAy3kDQWERQkbXYIC1I57/6LA1Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uGYPu40Dm2qUqjDHSbaKD0vD01r6K1mxu5N4BdvCVtXfxXogGE4
	OfWakZ6I4wizBqNWHJM3wPvhXPYYxhR3NAfQQzF3VPkbq2h87RadEyJ7
X-Gm-Gg: AZFdTZetjZO4CF35WFRn4VObBbfBdUBPSsMiXEKl07W0R0RfxqogbLcDGcZ3WJx/wbL
	8JzDpvO5MbHsqd3yGsFE5fa5nnLY69LWmbZa8RNxmw+ihKsNDwGtkGNjfZQIoyHnC68etUIqTOb
	Yhvuxad8hwDLhMJVbkgJYwHXgKXaZFUtWPM3QZj0zL4MdT8nzoQZ0G41dnZlcpkGCJlVnIR8044
	o0p4Uhkm8Y0uPYeQtnjuyMEO8YdNWX2xUFr6FhP8oHAVmI+BBgKqN5vDt+nPc4X/OPD8LU1jlAZ
	OpuwnPq5oIVuX/fKDk2pfsK9utw8iDwl46KBViTYKajpjWwFtYPY5dfbDWAH1vZmiGFa/lmJNID
	IE8uFsIfQWEbsj9RPCZZnkrC0hcigTkzR5o1zX2hrQJ2DYMSfA2UYzoguSco7LffWyYanzTksSn
	702RX3Xqb1/sDVnmkrR2QYuDecjrqOzDRRfPKhaU16KPobFvyMnEwSAS6u/G4v/zScQRqgFmEUM
	99/d9aJ4sOVknNCgLeQRDjWbCXoKTReQ1XFsBSGVdHPpwvLx8srSEaGd1DL+H/ZV0i1+kzD4A0o
	j8/V9wXYJQtu+oxzMBho4XSd7F3FBjJacIqVV7PEEL3zPGqYpjCOoHUtjCdJ47x6tkpoW6MAsdH
	U/b/P9gUyc9FJHfDLaFURltwuWed8L0G3LLBm1mML6KOJsJS3egaLYE1YsEKj
X-Received: by 2002:ac8:5d09:0:b0:560:7d48:a58b with SMTP id d75a77b69052e-5608f3d4bd3mr508545851cf.4.1798683358191;
        Wed, 30 Dec 2026 18:15:58 -0800 (PST)
Received: from cachyos-mpg-x870e ([142.188.21.115])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5609110ba1esm208872751cf.26.2026.12.30.18.15.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 18:15:57 -0800 (PST)
From: Trijal Saha <trijalsaha2012@gmail.com>
To: brgl@kernel.org
Cc: krzk@kernel.org,
	s.nawrocki@samsung.com,
	cw00.choi@samsung.com,
	peter.griffin@linaro.org,
	alim.akhtar@samsung.com,
	sboyd@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	robh@kernel.org,
	conor+dt@kernel.org,
	p.zabel@pengutronix.de,
	luka.gejak@linux.dev,
	linux-pm@vger.kernel.org,
	linux-samsung-soc@vger.kernel.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/4] dt-bindings: clock: Describe the Samsung S5910 clock buffer
Date: Wed, 30 Dec 2026 21:15:47 -0500
Message-ID: <20261231021553.365721-2-trijalsaha2012@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231021553.365721-1-trijalsaha2012@gmail.com>
References: <20261231021553.365721-1-trijalsaha2012@gmail.com>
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

The S5910 buffers the reference clock of the Exynos modem, and draws
power from the battery even when the modem is off. Describe it, so that
the host can put it into low power mode at shutdown and take it out of
this mode before the modem starts.

Co-developed-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Trijal Saha <trijalsaha2012@gmail.com>
---
 .../bindings/clock/samsung,s5910.yaml         | 45 +++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/clock/samsung,s5910.yaml

diff --git a/Documentation/devicetree/bindings/clock/samsung,s5910.yaml b/Documentation/devicetree/bindings/clock/samsung,s5910.yaml
new file mode 100644
index 000000000000..48ecea5c54eb
--- /dev/null
+++ b/Documentation/devicetree/bindings/clock/samsung,s5910.yaml
@@ -0,0 +1,45 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/clock/samsung,s5910.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Samsung S5910 clock buffer
+
+maintainers:
+  - Luka Gejak <luka.gejak@linux.dev>
+  - Trijal Saha <trijalsaha2012@gmail.com>
+
+description:
+  The S5910 is an SPMI device that buffers the reference clock of a Samsung
+  Exynos modem. The host configures the buffer while the modem is in reset. It
+  puts the buffer of a modem 5300 or 5400 into a low power mode at shutdown, and
+  that of a modem 5400 has to leave this mode before the resets of the modem
+  are released.
+
+properties:
+  compatible:
+    const: samsung,s5910
+
+  reg:
+    maxItems: 1
+
+required:
+  - compatible
+  - reg
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/spmi/spmi.h>
+
+    spmi {
+        #address-cells = <2>;
+        #size-cells = <0>;
+
+        clock-buffer@5 {
+            compatible = "samsung,s5910";
+            reg = <5 SPMI_USID>;
+        };
+    };
-- 
2.98.0

