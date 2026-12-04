Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381017;
	b=HwFCJYI3ZvsGVevkCdrakFGTdAGoYrXQHBX+y0tvd9a4E67q5F+cpIA8VXXt3kochi2+
	 hqgz8F6yDURiFbqFHccENDAu7MjLUiFYoAojiitc60i3xKe9AcSgm/wZ9bvmv+iJtY5+e
	 M+JTz9sxI3STzKLUf4Zx2KfF5hjMlBiePb6zSRPn8FPkaEVCCZIcj0fqpiLC4wqU7jk8J
	 UgF5DCLO2siVZgeXrCcCCFB3iAig41c0ljA8C9qfP9NzzKlCwHa8Dly72cuMC9qtsrCA9
	 CgA4/2YAC4wKLT4TC4Gqxl4tqdj5CXnnqt+4GtBaT0TmoUKWuKOXh1qoKqLGvKt17mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381017;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=m7W0eIIPljak/EtTZzjqJwyhzSWtrV4oUPK30v6sxy4=;
	b=YA6BoVSaEYIPr29EcmjsH7mKVxLJvEoVSh25tXk4gjAjtpLqyF52hxugmMayE9jKWJuv
	 hawCAlCEzPVEaVui50vQuF44CMj3/FF5o+5Va+cR46frbiOmFgL4jKOUUsCLTtJQIrfoO
	 oCijXeoW56dKObc6xAZU3Wyoaf01/iPnAQUYilViQp8A6NQUjxGiK1DtZ0AZkXjMXkskl
	 aM6SS5yZNF1t+iTdEFK7Ixo2nQtDAjo0vqUlcSPs9fMK01U/WIusKz4SEkYD5VAEMb/D7
	 T8WkrgDvcqxlWWbS/jaRomk9ul5wAvAeFo4kWN9WXaPTQmzwDEvWBoueAnsF630qLrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LQt5g+0R;
	arc=none smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 490D6606A338
	for <linux-pm@vger.kernel.org>; Fri,  4 Dec 2026 10:43:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 490D6606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LQt5g+0R
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-cc758830601so653796a12.2
        for <linux-pm@vger.kernel.org>; Fri, 04 Dec 2026 02:43:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796381016; x=1796985816; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m7W0eIIPljak/EtTZzjqJwyhzSWtrV4oUPK30v6sxy4=;
        b=LQt5g+0Rpoerws9/1MkExHQxeuFoxRAT810NWqCKdiNy2eYqjohOJQKjmhiMDIOLY6
         jrzx2vA4eGRPBclQf5RXQ/2ErzCE8gzvm3CLo+vvXzpEg/XnfE7QnWwlXFAXzxsjR4vu
         LxzO/CYAtqXzfgTS4Vom9mo6Z4lzqiKkZQvOfQSBYkbKyWD5aTKERh/PFT3cWZEc33Y1
         IMuiTlMiBpJ1J5hwLvDsqkh3OfNsiVm9kcp3Z5vX1bc+GiCWWNAqgxeWOG/g5K9O4tYJ
         kuCUUgcUk4G3N43xRlR/1k8Uv4uzjVC32ldVd83bef9JsYlOyG7OTML4Lg7spyd69Ui1
         E35w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796381016; x=1796985816;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=m7W0eIIPljak/EtTZzjqJwyhzSWtrV4oUPK30v6sxy4=;
        b=e122XzcNwa6+y7TjMWpjWt19iQHpWVlLe+fAbsvh5aoZn01FZR1JKSKzkoUWM9zcFc
         Wmjpr8u85AZA8B6FeQyClRanivDs448zBGcBuV/rfBDrh69RNpiD4yWMov2XrHSVf//U
         aAZyZgoTCGs41Mnm46E3Nc4bdnNKzbbcZZsk96t/e1SvOm8f/aZoLQBIheCOXTPHphc4
         qm6Pk3Aie/AHJgursL8YEAGrGWiJ44/PPpS7Tm5xg5jeDbtAGzEFu0v/B1B8MENv9npc
         qLs7SOJ/e60XKUWBzHLPwlO0lEY97lPqzsu0OH62Jae4CATgKjKf+zJAtdqkD9fIRxX8
         +WBg==
X-Gm-Message-State: APuU4Z8dQ3tKFPXJg1w+ZoHTmCak7gPzs3TFdqge8X3vmveGSwfkbb/z
	NCVg4cKAelaVbgkAt0PyYsV1F1wyPLbVtE4Y4x+g6A+IWas+8J7w77reyeLltBGn
X-Gm-Gg: AZFdTZctZbyWjUOmQuH+qey/jD0V31RhhvZqIHfzzDkQbi+YrqTOWaTpLDRCpb3OBWj
	QirD4HqBp5s7LHz3d6HzQ7t2sOtTnmKEUdc+I+EEYiMghXOkMVF065axJZOdo4l9TibXxzzTSHm
	FECZRvYMeew+lW4xMazRn+xgYnsXErTXkunC0KugSnsI3W2EIdxqdQEnWgdz3jIidrKqE/hpwC7
	KzzbdYJ18kSN64zK08GvJ8yllT3q7I//9qYbbv1dqrJ9KMKW7/Ux1as8zPkuIT6lpUusY+HRA5s
	pw5h2NX48QDq3Q/D85bDBrzRjw3VFpYunL/eSaOeXtiMH7mGwyqK6ZMYgZJquevzipZlD+WNT4M
	DDpzoi5roLX8PefWHiMN51ipX083dY+FyfQz19p3jXMzfFz63xJsTZ9QblAvS9g1BisJateK50x
	EpWQuK9q4mTd0Qh2Sz/jULqG151bfHsiQxR3AxO0t6qaUrsw92oZ4N4bqJjvuwMjAAYd6HzoWss
	b7dxCoS3QFl/uTaDBxzt3tmvoyDebxYbr9w0dBKMzm5IO3zY7ZlbWZ5auBhQO049vHgRcq1
X-Received: by 2002:a05:6a21:888e:b0:3dd:a197:ede6 with SMTP id adf61e73a8af0-41562918c07mr1538128637.53.1796381016407;
        Fri, 04 Dec 2026 02:43:36 -0800 (PST)
Received: from archlinux ([2605:e440:15::152])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce12a8d1edfsm399280a12.29.2026.12.04.02.43.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:43:35 -0800 (PST)
From: Mikhail Kalashnikov <iuncuim@gmail.com>
To: Vasily Khoruzhick <anarsoul@gmail.com>,
	Yangtao Li <tiny.windzz@gmail.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Zhang Rui <rui.zhang@intel.com>,
	Lukasz Luba <lukasz.luba@arm.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Philipp Zabel <p.zabel@pengutronix.de>,
	=?UTF-8?q?Juan=20Manuel=20L=C3=B3pez=20Carrillo?= <juanmanuellopezcarrillo@gmail.com>,
	Andre Przywara <andre.przywara@arm.com>
Subject: [PATCH v7 1/5] dt-bindings: thermal: sun8i: Add A523 THS0/1 controllers
Date: Fri,  4 Dec 2026 18:43:02 +0800
Message-ID: <05f62012c04954682f3090459e680de14e6eea37.1796378254.git.iuncuim@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796378254.git.iuncuim@gmail.com>
References: <cover.1796378254.git.iuncuim@gmail.com>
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

The A523 has two thermal controllers built from the same register block,
but they are wired differently and are not interchangeable in the device
tree, so they need separate compatibles:

  * THS0 has a single sensor (DRAM) and is addressed without a sensor
    index, i.e. #thermal-sensor-cells = <0>. It uses CLK_GPADC0 and its
    own interrupt.
  * THS1 has four sensors (big CPU cluster, little CPU cluster, GPU and
    NPU) that are addressed by index, i.e. #thermal-sensor-cells = <1>.
    It uses CLK_GPADC1 and its own interrupt.

A single compatible cannot describe both: #thermal-sensor-cells differs
between them, and the driver also needs the sensor count to tell which
calibration fields in the eFuse belong to which controller.

Both controllers share the bus clock and the reset line, and both take
their calibration data from the same two nvmem cells.

The calibration data for both thermal controllers (THS0, THS1) is split
across two nvmem cells at different offsets, requiring the two cells
to be read and merged. To maintain backward compatibility, the name of
the old cell remains "calibration" and the new cell is named
"calibration-second-part".

Signed-off-by: Mikhail Kalashnikov <iuncuim@gmail.com>
Reviewed-by: Chen-Yu Tsai <wens@kernel.org>
---
 .../thermal/allwinner,sun8i-a83t-ths.yaml     | 34 +++++++++++++++++--
 1 file changed, 31 insertions(+), 3 deletions(-)

diff --git a/Documentation/devicetree/bindings/thermal/allwinner,sun8i-a83t-ths.yaml b/Documentation/devicetree/bindings/thermal/allwinner,sun8i-a83t-ths.yaml
index 3e61689f6..792081af5 100644
--- a/Documentation/devicetree/bindings/thermal/allwinner,sun8i-a83t-ths.yaml
+++ b/Documentation/devicetree/bindings/thermal/allwinner,sun8i-a83t-ths.yaml
@@ -24,6 +24,8 @@ properties:
       - allwinner,sun50i-h5-ths
       - allwinner,sun50i-h6-ths
       - allwinner,sun50i-h616-ths
+      - allwinner,sun55i-a523-ths0
+      - allwinner,sun55i-a523-ths1
 
   clocks:
     minItems: 1
@@ -47,11 +49,16 @@ properties:
     maxItems: 1
 
   nvmem-cells:
-    maxItems: 1
-    description: Calibration data for thermal sensors
+    minItems: 1
+    items:
+      - description: Calibration data for thermal sensors
+      - description: Additional cell in case of separate calibration data
 
   nvmem-cell-names:
-    const: calibration
+    minItems: 1
+    items:
+      - const: calibration
+      - const: calibration-second-part
 
   allwinner,sram:
     maxItems: 1
@@ -107,6 +114,7 @@ allOf:
             enum:
               - allwinner,sun8i-h3-ths
               - allwinner,sun20i-d1-ths
+              - allwinner,sun55i-a523-ths0
 
     then:
       properties:
@@ -132,6 +140,26 @@ allOf:
         - clock-names
         - resets
 
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - allwinner,sun55i-a523-ths0
+              - allwinner,sun55i-a523-ths1
+    then:
+      properties:
+        nvmem-cells:
+          minItems: 2
+        nvmem-cell-names:
+          minItems: 2
+    else:
+      properties:
+        nvmem-cells:
+          maxItems: 1
+        nvmem-cell-names:
+          maxItems: 1
+
 required:
   - compatible
   - reg
-- 
2.56.1

