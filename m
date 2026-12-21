Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797870887;
	b=eeWfjQRGMQ2vosMLyLWdMclu7H0vIkyZ/55J1BZj/kwOzjjj5kKgysalneAMjwbzDFRk
	 lQ5mc5OETHVMo+gTZ0kMEcHKzlgjkybXlfn9paXtpGJuHmDHx4DfB+bwGWhhiU1afonfk
	 3tkKRj1Fhr/ZWPAJweqasADW9zyOR+KwmqjieqpC0tFxtPKSu4GujNKQBuqlD/IP+6+oy
	 Eryqb0idrOmRGb3Cv8kJP28hKPtnRvmpgwHsjmJ1k34/f1H+Lz0tVKV1G0hSY9IiePNPi
	 kedZ+sm1Em8taiTl2WxmkvYNigMsl3Fhf48dcHX2ZcX6/nE5HAnpgYED3S62iZ2WBYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797870887;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=YhSQFbG4Sm6DxoW70nSchiY8w+7FGcR8Y4eBZrsOBrc=;
	b=0y18yqrJXzkLKSp2OEP+7pLphceX7ewCXGJE45ODKG1gVBOpOqt/r2hDhpixLvUzTbq9
	 Iw3i3dFiRXQa4IPUzgMZHYF+7uFUD74McrtgibfDlA3T8E8BQ7JNmt2orSaEZ2nFGe6sz
	 vuMflysLpLbxphX3AeBvHrkVksz6+hkhSaY5a+4D3Snke4bx2q7RutHcdzhliDS2I8ICr
	 lO1Xs0vohBxMa3HYFj2Hazfz6y5zek1YJWSJbqOBAQQ4KTeIBt5uQ9WM4vUexQa4baZUw
	 ignhMT12bBm2DdLNUvd7fYlvm6he6tXAHWSWgSvxRLG/8RSN6aL69QW1J/RWbSs1M7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="p7zH/Nn/";
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7001F606A333
	for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 16:34:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7001F606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p7zH/Nn/
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4ef23c94113so252886f8f.1
        for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 08:34:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797870886; x=1798475686; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=YhSQFbG4Sm6DxoW70nSchiY8w+7FGcR8Y4eBZrsOBrc=;
        b=p7zH/Nn/XtDoXPRF1nviwlck6rJ+xXmHzN0z1NnppL4c6tOi76wRqQK4dJRN8dN+FP
         0pdWAXq6DZABiPqLCr9jorjtGKZ25Bb6PzDPBEv4FI/V8lEKE5alWAEl0NFmMlwvIM7i
         04688dbBbPwQiLU4ev4Otk+iNu5EFlhrCGSaxYgqt8+vEuUizjNIPUFKHiccw13e4aqk
         mrhLWg6ZCA7TXMMw8YW/+wD+uO9UDfChxtoVD/MtAmEvLEvtZ7/mi/tDiroMnSKlk3JD
         EMb2EdVH51oPgpHZJOlU5JRltzulOT8qY7EvG2IjYuw3MR+V+M1VDh5prdjn2cHDfQc6
         ZRwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797870886; x=1798475686;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YhSQFbG4Sm6DxoW70nSchiY8w+7FGcR8Y4eBZrsOBrc=;
        b=B/Ffohj3R1XMo63zZ+lsB3s8AMBhqEpaV2c87cCLvsUHjXGngYtrCgymUcaq+5s6AO
         ETRypxm9K44f9sUP87+CYXhq9XVWMxYtSly5+JlkUzhEmcWgpKCut5AgYi361zTXpr7Q
         F6nVtnp7F8UZ4E/rs9y0aFgM8joCRIrFwBPqZHs/OvxlMkEA562wOt85YRD3WQ19jtas
         YQbl68OgmhwN+B/4+Ywc6qHZEnEI78Re7NHH4yUVBL7fR8OgQ4RV5i/nQlBacxL5Kq+5
         bEnRxxsZl/zpDuz4YwoOrfZxXw1UWRcd+qe87te0VNL0X8Cqn671IMfwCiiDpfa/EK1r
         HL3g==
X-Gm-Message-State: AB4q+uHNN5MNPUYfwgwL7EAziiPoxaC/vGl6AfmZLYuSmRQTXPhAJdHS
	BXtVVa9mPN4WJSYjPfHX1ggPvgmKLxGamGmX64Hej3jmdKBnuiti6tPNRTS86QyR
X-Gm-Gg: AZFdTZcx+JcDV1JObABeCNoDYunb38ZYQnhlQeALCOrD4K+4Z5YCy2vyUcBl4oJXkgJ
	p9omsEPNHtHRux7Livc1DF3kJR7lvmqvrklR0qDjr9cz4Sl6FNPEdKZ55Aj5ay/kLEoEU36+OHe
	Bn2XSTkE6wJ9bjcRApi6HXKtCcfmcJA6hCjoRR8J8Y8tSDuV85J3Hf50WQR5pSJo2BW4Y1XlnTM
	+dT2Vfef2acCHayIT0unLLwLr56AgwY9MPhppSsUbDQLcVVAGYi24KYGSQp/XWA03rbWt/2h29L
	DBvKYo5Ryf8hGViRtuQxIjcHeuGuTKYm1TLibXXv+L1BGqN98PnGkL5b1fmJ3zLSrBGAGunm8nZ
	CXYzKqMIOr9jEmiXvJFZYXZIMzEOgS9kbI6e3sZZczHoURbd/uR1Y1fxP7UwlM6B0+DQ6CXJNAr
	BddGl1/WSRyW5I+l61bXOg46EzDe7YPRCMgBnOlfFQMgD7XoA8yQTa6MFACbHjF0yiWGQYzLZ+U
	/TxGKPYbBWHIZYvXdgLd5c6286sL+Du9NzDWWYX3JjCI5IHf1Jt28ogkIoOwDUrBTyZHm5AAsT8
	f4BXASXMjG3UTQM3MW76j9++c1i0UldzDJa4n5DJIzipi7zjOOWKO1cNxU8j6TwUtvkfgO0q83N
	uMhkQGUg934RGvsXiLaace3VUN19MUVyMtvZagxv9/NyzhE5uPh4EMTD2NReY
X-Received: by 2002:a05:600d:650f:10b0:4bd:a2c5:1baa with SMTP id 5b1f17b1804b1-4bdcce39365mr7983985e9.14.1797870885466;
        Mon, 21 Dec 2026 08:34:45 -0800 (PST)
Received: from salem.tailf58dcc.ts.net ([2a02:2f0d:d408:6400:496d:f2a2:f82:e7fc])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee19de514sm17762483f8f.35.2026.12.21.08.34.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 08:34:45 -0800 (PST)
From: Lorena Tanase <tanaselorena3@gmail.com>
To: rafael@kernel.org,
	daniel.lezcano@kernel.org,
	rui.zhang@intel.com,
	lukasz.luba@arm.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org
Cc: linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	daniel.baluta@nxp.com,
	Lorena Tanase <tanaselorena3@gmail.com>
Subject: [PATCH] dt-bindings: thermal: marvell,kirkwood-thermal: Convert to DT schema
Date: Mon, 21 Dec 2026 18:36:40 +0200
Message-ID: <20261221163640.15639-1-tanaselorena3@gmail.com>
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

Convert the Marvell Kirkwood thermal sensor binding from txt to
DT schema. Also fix the SoC's name typo (88F8262 -> 88F6282).

Signed-off-by: Lorena Tanase <tanaselorena3@gmail.com>
---
 .../bindings/thermal/kirkwood-thermal.txt     | 15 ---------
 .../thermal/marvell,kirkwood-thermal.yaml     | 33 +++++++++++++++++++
 2 files changed, 33 insertions(+), 15 deletions(-)
 delete mode 100644 Documentation/devicetree/bindings/thermal/kirkwood-thermal.txt
 create mode 100644 Documentation/devicetree/bindings/thermal/marvell,kirkwood-thermal.yaml

diff --git a/Documentation/devicetree/bindings/thermal/kirkwood-thermal.txt b/Documentation/devicetree/bindings/thermal/kirkwood-thermal.txt
deleted file mode 100644
index 8c0f5eb86da7..000000000000
--- a/Documentation/devicetree/bindings/thermal/kirkwood-thermal.txt
+++ /dev/null
@@ -1,15 +0,0 @@
-* Kirkwood Thermal
-
-This version is for Kirkwood 88F8262 & 88F6283 SoCs. Other kirkwoods
-don't contain a thermal sensor.
-
-Required properties:
-- compatible : "marvell,kirkwood-thermal"
-- reg : Address range of the thermal registers
-
-Example:
-
-	thermal@10078 {
-		compatible = "marvell,kirkwood-thermal";
-		reg = <0x10078 0x4>;
-	};
diff --git a/Documentation/devicetree/bindings/thermal/marvell,kirkwood-thermal.yaml b/Documentation/devicetree/bindings/thermal/marvell,kirkwood-thermal.yaml
new file mode 100644
index 000000000000..4e8e439f89d7
--- /dev/null
+++ b/Documentation/devicetree/bindings/thermal/marvell,kirkwood-thermal.yaml
@@ -0,0 +1,33 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/thermal/marvell,kirkwood-thermal.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Marvell Kirkwood thermal sensor
+
+maintainers:
+  - Lorena Tanase <tanaselorena3@gmail.com>
+
+description: Thermal sensor found in Kirkwood 88F8262 & 88F6283 SoCs.
+
+properties:
+  compatible:
+    const: marvell,kirkwood-thermal
+
+  reg:
+    maxItems: 1
+    description: Address range of the thermal registers
+
+required:
+  - compatible
+  - reg
+
+additionalProperties: false
+
+examples:
+  - |
+    thermal@10078 {
+      compatible = "marvell,kirkwood-thermal";
+      reg = <0x10078 0x4>;
+    };
-- 
2.43.0

