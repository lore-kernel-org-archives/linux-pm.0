Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797954941;
	b=uxc9Xq2BcLdP2hCiE+921w28vcS6dumn0Cm62iLrqcSCWrPzT9LrduiuQJnAkhntZu+T
	 DRGG7NJ63H+bJqryyCt1ke2WQ7YDvEp4GWsyygOzLzpLci/SWOSZCK5D4kFZyuY8nQE2O
	 +DbSrKl66GGE3yfmOuM+H6BHiaTqUohb1PRiYKokev2hxD1C+9ZDXMQfJbUD075lO83rR
	 2me2oUm+hH6EDEaGtHWsgDxsOL7o9j/xDG7Nwc6S9RpHpdpfVNk8ZTIYxICCbROgnF4Nh
	 W6eTmXgl7UaAIkkkwvDzvIYcKcnrwqN22fgXGxBSvz+S0htk8vTAY34Jk1nL38bjU/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797954941;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=/fP78aflyyImgF4JF6HRwIvDwb57OkZdOsQRzDz4KOE=;
	b=rGBaei231Ndn+A/wMbqn54dae01L94dXN+r6k3levrEu8FLOgAyxtecujZFS8GGC9Xiu
	 lQLPc7O3rpwPY2B6jm0cHWkM81hoaWMvhU8Bp2Tai0GqpLglYnf7J+XZ6vPm6R8dJIs/U
	 Cswb8KZvgC7D4/li71YQXWd+UXkz6Vr+DoWQTCTclHK9mC1pL/Eh7z4O9Fj2j4OARByxl
	 kkVMdr+B0/qMg8VKr4/Fr1eAHXvZfygp5XjfKyi8bpLF3RSkcTnPTMeI4cmqSnSpEnqHt
	 oIBLgUsZFCyLwh1p1ghSpWyOCIPKOW0455W6z6oTzxBlszrQ5DjbGKP4wusCTud3ukg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ubKHogpB;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA145606A334
	for <linux-pm@vger.kernel.org>; Tue, 22 Dec 2026 15:55:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA145606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ubKHogpB
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4ef97ca265dso533315f8f.3
        for <linux-pm@vger.kernel.org>; Tue, 22 Dec 2026 07:55:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797954939; x=1798559739; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/fP78aflyyImgF4JF6HRwIvDwb57OkZdOsQRzDz4KOE=;
        b=ubKHogpBLVSW6MlR+DgVww3bUAacHQF/RF1rHGF5bRPKnXVWVWB9Ij1TP3bKWz31Lo
         +n2sfTH2QIrkJMri3NNX9DA5yH0zcfitOHtdRNvUGgMM09woya6eTceFID7b4/o6dgtY
         +q7CLgqSuPBDu2FirtlgxgCbymNP53rtCxpzCeJZgVoHZxsKHvSxWhjcLd57O2GyqZ1Q
         BBQrhYxB6CoaEOc0sf6e2OU81E0fJLjbINJM3moHbpB7X8J40n6nMTkPNJRqCaUgbY0m
         Aajzzsgt5o1uOPMTIjjl0G10t4ZKEX0r899HDqB5NKGaACn+ThGG2EVZQ+3d0lvtkSnX
         xfGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797954939; x=1798559739;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/fP78aflyyImgF4JF6HRwIvDwb57OkZdOsQRzDz4KOE=;
        b=BlE/eiqHUe5S9R6FMFnduUTVQ23ZT8PmqUkXArL+nYn5Wj94QYuFKtVUuyPWnzVRGv
         1QLYahsIgc41kM4/08q6rtdgx8+M5rOiiGsS9hUMKNt6mtUFT54Idw51ii2ICCQc/Pn2
         L9uV0cqjD7bXguy1R5sg0cv9veBMHODQkcKkyI7s9pM6EBzoGKK5Dbxgds1U+diqaW3x
         QwziF+i0FswoIJDVFmRsZ2GNiq/+1cjlkjrIhqvSiYGTMRXVasx/ebkcWOAsgwNyYzy9
         GKS4oWk6Vyn0voRBxPg+CqBS4DIwxeLWreRHzrUHMvrmpNmOXW3wkj4H5jcdR7I9J8LQ
         nypQ==
X-Gm-Message-State: AB4q+uEhNFNGUWuAja+SJT9Bo7dUnUBqVGfTziNO0YSFk/0WBnRKWOaw
	a/wKNaoF5nbeotfnQULnqIIVv+zcZDqQk7t+kOxNfHlgGRygY7mq2QwD
X-Gm-Gg: AZFdTZd9P5idHs8+ZMHpppQFdGrju9Onvz4lo8P6kyAwYxoVY0HySdophAlo/VRt/22
	WQPFRu/c5bzr928xXCmSJwIsPXzJl/PZ/hTg8H7gXmTLdZ5eZykMiGSHTwP320zCWcijb+JWdb8
	Gw/umsdQnSuI8wayxyYi2gGtYqWPDjSkwun6fBcTiRoXbCt8qUmkvw/HbxL8YYvPYA0a9HhdCrd
	6KdEo8mJAQ/VEf9FwlsDUx0LH6QL3v0b9XFph803hgc/UVGPm6XXGS3pj9MIjvWOtaQSxg8oNkr
	5SDapJIRq0LBwHmF8ouHr/1yzn+Yu3sPcM532+tEtJ0tYWTOCpZ7gobu3M1kSvzL6qMkNXFXVOZ
	hhNhnvemESQVJbzSk1QNYjyHFiXMlISpZozbYRCPp12RyiNk5jMZgS+9Zb7e9LEVhuzswhpyJWZ
	+hkEy5evYnj8JbTPsp6k+Mt7R/URcOqN053yGCdbF8Mp0b+yMoIFKYyGLxrXVdeZcYp9NaxFM57
	YJsJnOdt9REQuTS6yotmIX0KYzqU0kSUJ1GyVa3PDwPf4hsWnFrGV/Uh0vHLreKFmNEd2LlcatZ
	ASxEVIqCXg2FC+B6TOrRE9kZ633ZzcT2AR4GiXrDKyZs3MTbd8NVcBMcobqgsP0v2bjBPKIlQ1a
	/1DkFDBV2lOCGFMZ6fzi6L1oVnWT4bVc5Gsi+dq55ijJdiYGCbvmwiS3vO5sw
X-Received: by 2002:a05:6000:471c:b0:4a7:b365:19df with SMTP id ffacd0b85a97d-4f00e0e021bmr5612280f8f.35.1797954938920;
        Tue, 22 Dec 2026 07:55:38 -0800 (PST)
Received: from salem.tailf58dcc.ts.net ([2a02:2f0d:d408:6400:2cfe:4331:e987:f2e4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee19de514sm24022684f8f.35.2026.12.22.07.55.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 07:55:38 -0800 (PST)
From: Lorena Tanase <tanaselorena3@gmail.com>
To: sre@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org
Cc: linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	daniel.baluta@nxp.com,
	Lorena Tanase <tanaselorena3@gmail.com>
Subject: [PATCH] dt-bindings: power: reset: Convert Axxia reset to DT schema
Date: Tue, 22 Dec 2026 17:57:56 +0200
Message-ID: <20261222155756.17593-1-tanaselorena3@gmail.com>
X-Mailer: git-send-email 2.43.0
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

Convert the LSI Axxia AXM55xx reset binding from txt to
DT schema.

Signed-off-by: Lorena Tanase <tanaselorena3@gmail.com>
---
 .../bindings/power/reset/axxia-reset.txt      | 20 -----------
 .../power/reset/lsi,axm55xx-reset.yaml        | 33 +++++++++++++++++++
 2 files changed, 33 insertions(+), 20 deletions(-)
 delete mode 100644 Documentation/devicetree/bindings/power/reset/axxia-reset.txt
 create mode 100644 Documentation/devicetree/bindings/power/reset/lsi,axm55xx-reset.yaml

diff --git a/Documentation/devicetree/bindings/power/reset/axxia-reset.txt b/Documentation/devicetree/bindings/power/reset/axxia-reset.txt
deleted file mode 100644
index 47e720d249d2..000000000000
--- a/Documentation/devicetree/bindings/power/reset/axxia-reset.txt
+++ /dev/null
@@ -1,20 +0,0 @@
-Axxia Restart Driver
-
-This driver can do reset of the Axxia SoC. It uses the registers in the syscon
-block to initiate a chip reset.
-
-Required Properties:
-  -compatible: "lsi,axm55xx-reset"
-  -syscon: phandle to the syscon node.
-
-Example:
-
-	syscon: syscon@2010030000 {
-		compatible = "lsi,axxia-syscon", "syscon";
-		reg = <0x20 0x10030000 0 0x2000>;
-	};
-
-	reset: reset@2010031000 {
-		compatible = "lsi,axm55xx-reset";
-		syscon = <&syscon>;
-	};
diff --git a/Documentation/devicetree/bindings/power/reset/lsi,axm55xx-reset.yaml b/Documentation/devicetree/bindings/power/reset/lsi,axm55xx-reset.yaml
new file mode 100644
index 000000000000..93851b6bd313
--- /dev/null
+++ b/Documentation/devicetree/bindings/power/reset/lsi,axm55xx-reset.yaml
@@ -0,0 +1,33 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/power/reset/lsi,axm55xx-reset.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: LSI Axxia AXM55xx SoC Reset
+
+description: Reset controller for the Axxia SoC.
+
+maintainers:
+  - Lorena Tanase <tanaselorena3@gmail.com>
+
+properties:
+  compatible:
+    const: lsi,axm55xx-reset
+
+  syscon:
+    $ref: /schemas/types.yaml#/definitions/phandle
+    description: Phandle to the syscon node.
+
+required:
+  - compatible
+  - syscon
+
+additionalProperties: false
+
+examples:
+  - |
+    reset {
+        compatible = "lsi,axm55xx-reset";
+        syscon = <&syscon>;
+    };
-- 
2.43.0

