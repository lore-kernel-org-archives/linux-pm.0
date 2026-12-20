Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=119.15.109.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797805800;
	b=YxHARIcgDRuu7K21f9FJ7KquAtD9yU2i6ETEtS0z9c70+xctY60/AE734bn23eGxk9Bp
	 x9mmfFD2UEIb2m1fhMwjvnypJkzdmgOCp4U+Wq7I3XUM8gVjeFISc1GR120LON8b+X942
	 7tLiNOLlDLkmHHzmcWrCCc07E1s3MblQcmOs/Ijq3NBS6BFfabRjPT9ZHun5wthUWAvad
	 9f0JlGM5rmzMVe43LXkkULnufgzYLqBFmrLehKMusnJUfYNo9L276dWhcgPK28sZ336lq
	 1POLSVKUdRotqviPOYGrYy+ZjpI02cEmVuh/ID0VTCQATlys5Kt5lGlHgWVMN7diicA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797805800;
	h=DMARC-Filter:Received:DKIM-Signature:X-GPT-Reason:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PvOLn5ejf3RpDnLifCuHOyJrPCzAQWI0vG8wxls8j8o=;
	b=f8s0n6WsEwsOB+IKrS/3DUr8UeRE9IaTdK7P4HZaX0jq0oHjsRRT77BheF0jT4BQnhyu
	 pAFMH9BauFcyFBntdJm9QyD0K+a2UiK3nby/MK1wb5NtYib6xU+qnDkSerGAKXFuBcBvA
	 +Y8OXztzcBkZYsSNrbrklO2wY0aA3TwrTblVEmS9kssSbdu+WlMh7G2FXPIQszgKdVcT/
	 HPw85qKuGnLRfcqGVmwLDnYD9YriZgqVE8KMrHrEPgYEZpy0i/3jjgCV0fbpoxR3fteyK
	 Ys2MLSLyXI/27pUGyGQEvw/+NhO6MAnGhdxlLZKdK4FZUvYThnGvIj072ExWKpH78tA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=d-silva.org;
	spf=pass smtp.mailfrom=d-silva.org;
	dkim=pass header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=VZTFKt5o;
	arc=none smtp.remote-ip=119.15.109.137
Received: from www.nmnhosting.com (watt.d-silva.org [119.15.109.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F5B4606A335;
	Sun, 20 Dec 2026 22:30:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F5B4606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=d-silva.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=d-silva.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=VZTFKt5o
Received: from Hawking.lan (hawking.lan [10.0.1.4])
	by www.nmnhosting.com (Postfix) with ESMTP id 60ED844678;
	Mon, 21 Dec 2026 09:29:51 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1797805791;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=PvOLn5ejf3RpDnLifCuHOyJrPCzAQWI0vG8wxls8j8o=;
	b=VZTFKt5oEidffGubrVU7zT4VY2wyJUye0v1heKyU+faG7Zr/P6MR1CswwQQCIPolUfrFML
	E98HFOEVEEotLHpLCtXZ6pU988QjrlveB1JrJ74YRnszjnw8dyupCe/2gc6MCVmYoNDG71
	jQGSiQjnIqFO2lwJ7SCNb9ucA67he66lgah8HmvOvL9JTuAcbYl7pfnDhtgmcgAov6nwlo
	w3NuZboVuXIpp0LYt9Ethda3QENsKcUomTIKIjjLLQmj2EG1Ghs/p/1F1XJUyaRnwFx7ii
	qIDqKYDUhAvG5KcHTmK+ru/mDvHOAuA7zevFJvvp7PPa/iIUorj3+9IYjnz7zQ==
X-GPT-Reason: Legitimate technical/personal mail: this is a Linux
	kernel patch submission ("[PATCH 2/4] dt-bindings: power: Add Allwinner A733 MSI-Lite MBUS bridge")
	sent from Alastair D'Silva <alastair@d-silva.org>, which is one
	of the designated personal addresses, and the body contains a normal
	patch rationale plus a "Signed-off-by" trailer rather than any
	marketing or call-to-action copy. The single referenced URL domain,
	devicetree.org, is exactly the expected upstream domain for devicetree
	binding patches, so the link target matches the claimed topic.
	No urgency/fear tactics, no credential or payment requests, no brand
	impersonation, and no Reply-To/From mismatch is shown; authentication
	results (SPF/DKIM/DMARC) are not shown but nothing in the content
	suggests a spoofed or bulk-marketing campaign.
From: Alastair D'Silva <alastair@d-silva.org>
To: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Ulf Hansson <ulfh@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Junhui Liu <junhui.liu@pigmoral.tech>,
	Andre Przywara <andre.przywara@arm.com>,
	linux-sunxi@lists.linux.dev,
	linux-clk@vger.kernel.org,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Alastair D'Silva <alastair@d-silva.org>
Subject: [PATCH 2/4] dt-bindings: power: Add Allwinner A733 MSI-Lite MBUS bridge
Date: Mon, 21 Dec 2026 09:29:35 +1100
Message-ID: <20261220222937.3460442-3-alastair@d-silva.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261220222937.3460442-1-alastair@d-silva.org>
References: <20261220222937.3460442-1-alastair@d-silva.org>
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

Add the devicetree binding for the Allwinner A733 MSI-Lite MBUS bridge
power domain controllers. Peripheral nodes reference these domains so
shared MBUS bridge clocks stay enabled during DMA.

Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
---
 .../power/allwinner,sun60i-a733-msi-lite.yaml | 75 +++++++++++++++++++
 1 file changed, 75 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/power/allwinner,sun60i-a733-msi-lite.yaml

diff --git a/Documentation/devicetree/bindings/power/allwinner,sun60i-a733-msi-lite.yaml b/Documentation/devicetree/bindings/power/allwinner,sun60i-a733-msi-lite.yaml
new file mode 100644
index 000000000000..e65b3ff4e404
--- /dev/null
+++ b/Documentation/devicetree/bindings/power/allwinner,sun60i-a733-msi-lite.yaml
@@ -0,0 +1,75 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/power/allwinner,sun60i-a733-msi-lite.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Allwinner A733 MSI-Lite MBUS bridge power domain controller
+
+maintainers:
+  - Alastair D'Silva <alastair@d-silva.org>
+
+description:
+  The Allwinner A733 SoC routes DMA traffic from peripheral subsystems to DRAM
+  through three MSI-Lite MBUS bridges (MSI-Lite0 for GMAC0/DMAC0/CE, MSI-Lite1
+  for storage controllers, and MSI-Lite2 for USB 2.0). Each bridge exposes a
+  4 KiB MMIO register region and has dedicated AHB and MBUS clocks and reset
+  lines.
+
+properties:
+  compatible:
+    const: allwinner,sun60i-a733-msi-lite
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    items:
+      - description: AHB register interface clock
+      - description: MBUS master gate clock
+
+  clock-names:
+    items:
+      - const: ahb
+      - const: mbus
+
+  resets:
+    items:
+      - description: AHB register interface reset
+      - description: MBUS bridge reset
+
+  reset-names:
+    items:
+      - const: ahb
+      - const: mbus
+
+  '#power-domain-cells':
+    const: 0
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - clock-names
+  - resets
+  - reset-names
+  - '#power-domain-cells'
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/allwinner,sun60i-a733-ccu.h>
+    #include <dt-bindings/reset/allwinner,sun60i-a733-ccu.h>
+
+    msi_lite0: power-controller@4600000 {
+        compatible = "allwinner,sun60i-a733-msi-lite";
+        reg = <0x04600000 0x1000>;
+        clocks = <&ccu CLK_BUS_MSI_LITE0>,
+                 <&ccu CLK_MBUS_MSI_LITE0>;
+        clock-names = "ahb", "mbus";
+        resets = <&ccu RST_BUS_MSI_LITE0_AHB>,
+                 <&ccu RST_BUS_MSI_LITE0_MBUS>;
+        reset-names = "ahb", "mbus";
+        #power-domain-cells = <0>;
+    };
-- 
2.53.0

