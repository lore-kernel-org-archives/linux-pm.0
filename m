Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798082933;
	b=iPwCavTeir2v0sBfdWLW3GAlXNsezS+kclwFwUFrH6nEiAxgCsveyAUqKh4bgvwOyD/U
	 qaerWbCk/P+hOjTXJuFhuW/Zgy+TAUCqWXPbySE6AJd5Hcu2lcA8UNf5/aa4cI6jpmvi3
	 qXuWc6P4MgfikQi/jmJdeKB3YxCwKEPeECuoNSPQxjg5ICu8ewCkjUcdQoRn6u4YU5NV+
	 dK5UVYZeLlM5fj/2u8shxRMmRkGla3H8GOyGOxnWslXsoqrbP7uvpra7JS8yS5kAUrKKf
	 7droVFHlQvxaq5OF4CZpb6SouMBgoS3zYU5ZzffzEv5byRMft9rv99BRMUGJwvNMqnQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798082933;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=AWsusZQWHu9vUGfmVYLqFgHNHWGMcBojEWFTWN8jkxQ=;
	b=bjV24Cb5JYQspw50eVFDDfrzgXSTnMx7HQu/XujKNtKK9up9aCBrg3c1l7CyevaBxecK
	 ypR2l4jWCIMzMTbPGjWIDUp79GLHq7nnsSEQ+k3m+BVZshbnfTyNm7CG+iFax29R5k7W/
	 XTGBXinjK89T2qCFqdsBcc/OH6Wcsj39CJAvy7lAgex4a5R9MN0n48c8hbETyGfY8voU+
	 a1VsABjz8Q70/ujAYmDbDAAExkeTUWeG3u84MlqBcY1XtPYPVVLFs1RlfIu9pclseryrb
	 +T9WUpHeubYegtobQmEq0/M+dyES9fDMwdkZnGtsdRV5+ZRJVWBZ+d4Ft7A63NJpERQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="m/M8af1Q";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A40E606A33C;
	Thu, 24 Dec 2026 03:28:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m/M8af1Q
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798082933;
	b=EMmy8SBgDZB3hMOZ6C1x5AqasCfhdEy2BDU493ItOFKRNIIl+OfLQZAaqM5tzK347IHO
	 j4utoPSCpNnygleAwPIwwc/guhhIuhFeh+mV/TWUtPBdycSuCECCtvX9Z18/9obaKrIzd
	 lydzur2p9BhBSbiyOSOtD2+uevJZ7u73zN6D0lRCxAH94GPpGsgkAULMo9+BkBZMtWzk3
	 PUZ5fNEj3K5SkjnKND88ZmMv9GVHBGMHaBJXnhs8F0zTD+FMUiQy+ujBjo/aeeRYWejsG
	 ch3rLRW0eDjhdJB99ThZ69ACba/oVZhA5RFVPiZTUr4wYRRgT2zEof/uTgwem7iB42g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798082933;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=AWsusZQWHu9vUGfmVYLqFgHNHWGMcBojEWFTWN8jkxQ=;
	b=B0i+R9t78odnAhA6t4VxIXrga6wY5SW5PrOAtpsamuI12+jUH4P38vY6w1MnuNOkRpUC
	 9cRtV4DYLZJTa1wI3WK4AQpYfLDr8Qw6BfNXbAd98yGDo4E9vcugUGrt9N9D2LMuztOWY
	 O8sCeNYxIANresIfG5J3OfWmnEqdFoRkmdA3LPtRe8kwvUgCxfyVDAiBJ/0AC19Fu/1Dg
	 haCYoKX09zhZpfTDAqbnkt7RuoQaB4DB2jr13PcFJkiHjLMVBwfw7Emi93Zbz/x+g/Vhs
	 cAbJ6fG/0QR2iRFevyO3GH4dApNRppT2AJv3V2LS6bw3XFJUPyqEbBGNVxdJrWuNrCA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BC01A1F008B0;
	Thu, 24 Dec 2026 03:28:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798082933;
	bh=AWsusZQWHu9vUGfmVYLqFgHNHWGMcBojEWFTWN8jkxQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=m/M8af1QbLMW1k9BQTJQJYbtdcRsmLj9AkYQaLJpAj4RHm572OsZg6NNcpwxUCeAH
	 xDwBRT56H40YxVUTOYGiB5d5MNlWhXHpfpOhgKKJOmWeVZn1E93q0YkHA0UJmlxIxq
	 bNLOT8XPLrQW7jZE3HkYRWURA6+Nf1MMg0UHCAcBUrRMKVbCP23wG6nzHgd72/DLQw
	 wAGh2fmjg+SnFSLBoTXIZNbfUbMWM6xC7l7D9jIgjW6AoslhZunYGenvA9TQxgH+h8
	 KeprGJIMlbLpjvWXhXyFIymwsKPW11lUECNu4inK4sul3ekk/aqyd7gM3RIXihSdA+
	 vStt5kc9E6zvA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 49E715730B;
	Thu, 24 Dec 2026 03:28:52 +0000 (UTC)
From: Erik Peterson via B4 Relay <devnull+emcp.enser.io@kernel.org>
Date: Thu, 24 Dec 2026 03:28:52 +0000
Subject: [PATCH v2 4/6] dt-bindings: power: supply: max17042: Add a
 temperature io-channel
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
Message-Id: <20261224-b4-max17042-v2-4-56e1d576995b@enser.io>
References: <20261224-b4-max17042-v2-0-56e1d576995b@enser.io>
In-Reply-To: <20261224-b4-max17042-v2-0-56e1d576995b@enser.io>
To: Sebastian Reichel <sre@kernel.org>
Cc: Hans de Goede <hansg@kernel.org>, Krzysztof Kozlowski <krzk@kernel.org>, 
 Marek Szyprowski <m.szyprowski@samsung.com>, 
 Sebastian Krzyszkowiak <sebastian.krzyszkowiak@puri.sm>, 
 Purism Kernel Team <kernel@puri.sm>, Rob Herring <robh@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Erik Peterson <emcp@enser.io>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798082930; l=1842;
 i=emcp@enser.io; s=ultron; h=from:subject:message-id;
 bh=ImU5y26RvHMhsd4lyEd582R3fb08O51w3dyf8XWYfYo=;
 b=kHGzLjVbzycGTNHPmzszX/k5RviD0zJJegHEuNbCFAVORzZpAbC1x2maJIRzYzLIxc1/La1Xz
 h/BsCOOUKj2AUi9RGbME7iKFhueFp8vlM2LWDrlIsCQlS1OQnrfAzry
X-Developer-Key: i=emcp@enser.io; a=ed25519;
 pk=5sG48Lul+Vn7OzXu3VZrCWk5uvEFPYMXYnAV0TZR/tY=
X-Endpoint-Received: by B4 Relay for emcp@enser.io/ultron with auth_id=1598
X-Original-From: Erik Peterson <emcp@enser.io>
Reply-To: emcp@enser.io
Content-Transfer-Encoding: 7bit

From: Erik Peterson <emcp@enser.io>

Some boards wire the battery thermistor to an ADC elsewhere, not to the
gauge, and set the gauge's CONFIG.TEX bit so that it does not measure
temperature itself. The Samsung Galaxy Tab S7+ is one: the thermistor is
on AMUX_THM1 of the PM8150L PMIC, and the MAX77705 gauge's Temp register
holds only what the vendor firmware wrote to it.

Allow such a board to name the ADC channel, so the driver can report the
battery temperature from it. The driver looks the channel up by name,
so io-channel-names is required with io-channels.

Signed-off-by: Erik Peterson <emcp@enser.io>
---
 .../devicetree/bindings/power/supply/maxim,max17042.yaml     | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/Documentation/devicetree/bindings/power/supply/maxim,max17042.yaml b/Documentation/devicetree/bindings/power/supply/maxim,max17042.yaml
index 2d9bad1c658c..44ae3bc07844 100644
--- a/Documentation/devicetree/bindings/power/supply/maxim,max17042.yaml
+++ b/Documentation/devicetree/bindings/power/supply/maxim,max17042.yaml
@@ -43,6 +43,15 @@ properties:
       Resistance of rsns resistor in micro Ohms (datasheet-recommended value is 10000).
       Defining this property enables current-sense functionality.
 
+  io-channels:
+    maxItems: 1
+    description:
+      ADC channel that measures the battery's thermistor, on boards that
+      wire the thermistor to an ADC instead of the gauge.
+
+  io-channel-names:
+    const: temp
+
   maxim,cold-temp:
     $ref: /schemas/types.yaml#/definitions/int32
     description:
@@ -67,6 +76,9 @@ properties:
       Voltage threshold to report battery as over voltage (in mV).
       Default is not to report over-voltage events.
 
+dependentRequired:
+  io-channels: [ io-channel-names ]
+
 required:
   - compatible
   - reg

-- 
2.56.1


