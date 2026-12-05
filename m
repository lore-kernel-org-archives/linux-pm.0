Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796485066;
	b=OnuSloiJ9XT3H7aw4J0tz2uJyMrn1VTJsf+tATQMMtXcRj9w722aeQrplcTOFeyeJrlD
	 No3EVMXh3Rp52nsV/Gb5LF6oXYFjCUZoCS61Sh1V7L6ZTssxawPDeCYNRqERPqriha83N
	 a5CKhzpRZgn7I7B9bFWiDOHW1sSKCD6sZJGl8dERRSxlr5Drn/6qzKdITD2L24/cnK8zH
	 8oIcT0ztVl9R1wf8iwA92SWm6bmbpbNvWZbMxRs1lIfqjIDP4dv/FeWig2A0FFn9HNwS/
	 oqJwEHqIDVAgTYSNa/MY1+IQLAhmskKrkS4FzDVHS1nS5bhX8Qe4yQHlhQreTPPn9SQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796485066;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fuvtIt4mVzYIYFNq5c1iUdZp71XRzUpej+OLaJrFa/A=;
	b=WrEmj6g6NUc5Tu68m6NCfezvjHqMhaYuobCbDhmXFryWrhXr6VVA+JqVQZjpMgaBkcIW
	 3GK1+WdgYpAsJI9/J03S1rGKlWTBB62QMrECw/LLR9IhTUFqD68rDZMFcowxAg70cAnJt
	 xXm5YBU2L3NHFfzRPgDb5qG+UE7s3L00wb7NGHOUd6dTJQ/XHJuDQky+tvUUPlmboK9NG
	 vkJRwBD1EPVqASFriQjYnqSUPNgAv0A08ony4vDvFpRy9GMa4Gna0ypMMpp1DMdEkDCod
	 N93+xhGbIdNoBhYxMv7BXGbc5VEgACAuViSt/IRRrz6LyGRw4dKFdiGUSk3qVfl4OEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mgcrea.io;
	spf=pass smtp.mailfrom=mg-crea.com;
	dkim=pass header.d=mgcrea.io header.i=@mgcrea.io header.a=rsa-sha256 header.s=google header.b=tVhy4aef;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F31A6606A699
	for <linux-pm@vger.kernel.org>; Sat,  5 Dec 2026 15:37:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F31A6606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mgcrea.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mg-crea.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mgcrea.io header.i=@mgcrea.io header.a=rsa-sha256 header.s=google header.b=tVhy4aef
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4a357b1c649so1086227f8f.3
        for <linux-pm@vger.kernel.org>; Sat, 05 Dec 2026 07:37:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mgcrea.io; s=google; t=1796485064; x=1797089864; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fuvtIt4mVzYIYFNq5c1iUdZp71XRzUpej+OLaJrFa/A=;
        b=tVhy4aefhlxo6CQu7Bhy2BnBnJy312+jlyHKzSXV5gbzFg5oTpClfcqkdjmBt+eH7I
         FIKcGwR9lqX7PKpsuebhCJzHCDLcVjHj9Im6EfXFZuqokJfZPGdY4DNGJ9bdQPwCji6R
         zECGXcekdcDRtxd4bW051gZp+r+Vfbie6f62O0XcC7QtAsYOpM2A5CJHLXtOGGGyrV4M
         vXY48i6+1UwSJ+Xv03mHnQpJWWW/14Gga+vdTkC2ON+Dk1optKGbDns63eL6DFL1xSUZ
         aIcb0BKZFxGT8ykgKHjJeNHQNvuPVXuMjhSOJORGShC9XRetaV2NTr03Zx2LYFJpS0D9
         P6lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796485064; x=1797089864;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fuvtIt4mVzYIYFNq5c1iUdZp71XRzUpej+OLaJrFa/A=;
        b=fpi05lD5o2KDw6b1CpfOrcJ5ZcRUA1iYB5adyFnp5idcwaJwFP/F/qU5ZrEefQytAp
         5gfoiKq1u7iO4FLk0Yqwc7Z6M0wCtvw+EzKqih7cSGYgPAsLVDEyjdau5t7X+YjPjMXg
         UcVKPznKnvLEk8cOoXQhuuNaDmlmY/jLO1yDIQkTqd3V+MAuBypKvAcMj2dvPwVcmK6q
         i/UyZS98afJvTvF/DSEClvXFIk8grKXB5brGuy6N915w/NeYXjmFAET3H/J4ix1JCrj1
         AQmnCq2/fnOamw6LucGcLEjFK20qDdZCnkxInGawwYBhK6w2GmzUPK9adZICkzjyKc9P
         3o7w==
X-Forwarded-Encrypted: i=1; AL+hErEG695PHVTBASqfYTC8TtOE8arHNUkb86inoIdbzC9qXhD7NcjBxBWxIjjNteFeo1EV7JEPSGVgCw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHMVE8zyKNMJ6rD+NpSmn0zryE7d6UYA8Ak/spOqjawLwjqa1Re
	rCHDSbMizJVF1UuJAOW2wgNhaia+Fn/8C8m+yALXX/CkAtyjiYOgQhxBIBkYbxuSdcOX0WjNnBT
	X7LEO+yQ=
X-Gm-Gg: AZFdTZc1CRHdo5cYliveEyPRu/9eOoIR7SeiwL9bVSzGdKML5jhBe5bGeadXH9aYybz
	dWErQtwKgN2U4JTfDMxNAYKNFz32HtQHeRHsZO58Tg6igKap9kBDbDCyAde05w/+ie0j2K+l4QJ
	ceWJw+9f4zuJMmBNrONUKSRkbLo077FYVK13FfDCLG3/YevEg5Us9OZAxV+f4lDL1NRX//bJhu0
	ltEUGNQjI+D08AtrqL7OCax7ViZIIE1gXZeBKQHZmJAxAbpCtbxeoNyhdQ9ZZi6oiF01QwSOTWV
	CMBI0zMAy49WqYCnzxgaFhD38CliPkLdEU9iYl7nFvdxmMQlNZ9a/xKHBXTd7Wr1b1oArNm3rRv
	i233S4AgC1r5zgjK7RwCi627Zjk7c3IqfLWs4Rg554M2G8QB0tM1MpJGZ4ngNJWyaw+iUYrpsTT
	LvBTtSpzjnTBWxV0AG3QX+OW/wE34/B8dGTxnV65g7CgapmP1/xg9mQijzf5OzO7HTy0Imdwpi6
	O541KKeitOGO4/0k5NXOzd+TV8Z4GTJjo40oIX5Z3+tLx6HX27/zsYhmRxt8i5ktsdJmz0YxzGN
	pZsWwJf/I1WCFo//jJhscjygktA26TFTENEPNpOT64W8Y7vv8hh9TUV6bXgyXa4=
X-Received: by 2002:a05:6000:2907:b0:491:fd47:5df3 with SMTP id ffacd0b85a97d-4d1e291c0ebmr10517996f8f.7.1796485064500;
        Sat, 05 Dec 2026 07:37:44 -0800 (PST)
Received: from localhost.localdomain ([2a01:e0a:9d2:5a71:51b0:ac1f:5c10:21da])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174ef2372sm12196506f8f.59.2026.12.05.07.37.43
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 05 Dec 2026 07:37:44 -0800 (PST)
From: Olivier Louvignes <olivier@mgcrea.io>
To: Lee Jones <lee@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>
Cc: Olivier Louvignes <olivier@mgcrea.io>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	Sebastian Reichel <sre@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 4/7] dt-bindings: power: supply: axp20x-usb-power: Add the AXP2101
Date: Sat,  5 Dec 2026 16:36:21 +0100
Message-ID: <20261205153625.21329-5-olivier@mgcrea.io>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261205153625.21329-1-olivier@mgcrea.io>
References: <20261205153625.21329-1-olivier@mgcrea.io>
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

The AXP2101's USB power supply reports whether VBUS is present and the
input current limit, like the AXP717's; its registers differ, so it gets
its own compatible.

Signed-off-by: Olivier Louvignes <olivier@mgcrea.io>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Acked-by: Sebastian Reichel <sebastian.reichel@collabora.com>
---
 .../supply/x-powers,axp20x-usb-power-supply.yaml     | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/Documentation/devicetree/bindings/power/supply/x-powers,axp20x-usb-power-supply.yaml b/Documentation/devicetree/bindings/power/supply/x-powers,axp20x-usb-power-supply.yaml
index 2ec036405..439b3ea6a 100644
--- a/Documentation/devicetree/bindings/power/supply/x-powers,axp20x-usb-power-supply.yaml
+++ b/Documentation/devicetree/bindings/power/supply/x-powers,axp20x-usb-power-supply.yaml
@@ -25,6 +25,7 @@ properties:
           - x-powers,axp223-usb-power-supply
           - x-powers,axp717-usb-power-supply
           - x-powers,axp813-usb-power-supply
+          - x-powers,axp2101-usb-power-supply
       - items:
           - const: x-powers,axp803-usb-power-supply
           - const: x-powers,axp813-usb-power-supply
@@ -101,4 +102,15 @@ allOf:
           enum: [100000, 500000, 900000, 1500000, 2000000, 2500000,
                  3000000, 3500000, 4000000]
 
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - x-powers,axp2101-usb-power-supply
+    then:
+      properties:
+        input-current-limit-microamp:
+          enum: [100000, 500000, 900000, 1000000, 1500000, 2000000]
+
 additionalProperties: false
-- 
2.39.5

