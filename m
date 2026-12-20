Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=119.15.109.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797805817;
	b=4TXwKWdz+wkwj1csNw7JDx0QxqHeYPeEKlCMfUQ3ikwGjj1PSzGtHiqL+9Hk4wZYnx5F
	 cfvPVs6NVu3BxYVbPoQnEW4gEkcSwHVArfj4rEVMfvN5oG/CtJBxDPzEUK1OQ7OPn94zt
	 Ipxpid5wmSj80waNSl3Aj7x9U422J2qQI85iJvSxx2wuFuLkX7u5pypKS5V1jxVRg25KP
	 UDbaCgqL3Y4QPFFXlxUp5HfiRI/BxhoTu9pq6MshXHwmNVzKX11vH1HjCW5w++iuCqQNe
	 ezWYi9xwAws+cmTQ4WpZEtP2Hf/q+BqDJcRSp1oQiKvWhEtdmsc/Y8f6Nw5LBoyv6IA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797805817;
	h=DMARC-Filter:Received:DKIM-Signature:X-GPT-Reason:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wDcpTiEpJmL1AtVaepajzb6Jp7edSLR9ZepzLv8VtA8=;
	b=dlu8TTPlr4RrOtNKcfqW1qAot7bYa2jy+a+uKRRbczoyzlOcBtfKvdOdl11BNA4R+Xtl
	 T9voLIcG20ypfXhesNVV907WUt+J1v47hMz1VNBuBNNg8tmOwxgsulIo+tga5sk1g4nCw
	 wI37YrNobO2yJAzdBBbF00QdbvM+wxsi8wfg/N2MnlQNOkbDRvWZHONZsD8/Zl/1hh262
	 K2R1+xxGViHoMiSXPQqVq6wE95IO5hcD0xVYzP7KuUkGc94vnyVVNaW9ef6UQqB8zY2YB
	 YjfvuBYgSEH7kbLPlWBpvZIATjptlv6Rva08tbigsQBrkk35tXl/Ry/0qz1onrWQmGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=d-silva.org;
	spf=pass smtp.mailfrom=d-silva.org;
	dkim=pass header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=ZDaH8m8W;
	arc=none smtp.remote-ip=119.15.109.137
Received: from www.nmnhosting.com (watt.d-silva.org [119.15.109.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78F42606A332;
	Sun, 20 Dec 2026 22:30:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78F42606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=d-silva.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=d-silva.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=ZDaH8m8W
Received: from Hawking.lan (hawking.lan [10.0.1.4])
	by www.nmnhosting.com (Postfix) with ESMTP id 89DFA40105;
	Mon, 21 Dec 2026 09:30:07 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1797805807;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=wDcpTiEpJmL1AtVaepajzb6Jp7edSLR9ZepzLv8VtA8=;
	b=ZDaH8m8Wpg/DUq5FPxVaN+1Zq/ZaGUyqArI00Lgb7tViqYOyjiHPpB+s4rMV3xDxMMvfJP
	i4MxyZP25TOi3gGy5ARAUDoCH5ke1fnnkgwh//+uSbVhQ8iLk4wiQvJjX15hWRtKZBffx+
	nA1353PwpIlvhMim2iv/YMiW0UDzLZxs/fZU0XiHz7QUArDLUUtegE463nccBXZzDVxuIK
	FnfOcwm/h0WrslUGB/wrRUFBjElOgnjhLXABljCEnfToB8giu/zmSDR2Axa8WEtAhcBu4c
	Ew2LqdGszQS7yeLHsivQHLBlTM3rpa1ZTgOKrDX81ai31SiJ9zldHNihhaGwvA==
X-GPT-Reason: Legitimate technical/development email (kernel patch
	submission), not marketing or phishing: the subject "[PATCH 4/4] arm64: dts: allwinner: sun60i-a733: Add MSI-Lite power domain nodes" and
	body describing MSI-Lite MBUS bridge power domain nodes for the
	Allwinner A733 SoC are consistent developer content with no commercial
	pitch; the From address alastair@d-silva.org matches the d-silva.org
	personal mailbox family and the Signed-off-by line uses the same
	identity, so sender/From/Return-Path alignment shows no brand impersonation;
	no URLs at all were found, eliminating link-domain mismatch or
	shortener red flags; there is no urgency, countdown, credential/payment
	request, or scareware call-to-action; authentication results (SPF/DKIM/DMARC)
	are not shown in the provided headers, which neither supports nor
	undermines the verdict.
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
Subject: [PATCH 4/4] arm64: dts: allwinner: sun60i-a733: Add MSI-Lite power domain nodes
Date: Mon, 21 Dec 2026 09:29:37 +1100
Message-ID: <20261220222937.3460442-5-alastair@d-silva.org>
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

Add the MSI-Lite0, MSI-Lite1, and MSI-Lite2 MBUS bridge power domain
controller nodes to the Allwinner A733 SoC devicetree so peripheral
nodes such as USB 2.0 and GMAC0 can reference them via power-domains.

Existing mmc0/mmc1/mmc2 nodes currently rely on CLK_IS_CRITICAL on
mbus-store and will be wired to msi_lite1 separately.

Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
---
 .../arm64/boot/dts/allwinner/sun60i-a733.dtsi | 36 +++++++++++++++++++
 1 file changed, 36 insertions(+)

diff --git a/arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi b/arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi
index e2222379765c..b1d231f1a347 100644
--- a/arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi
+++ b/arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi
@@ -546,6 +546,42 @@ mmc2: mmc@4022000 {
 			status = "disabled";
 		};
 
+		msi_lite1: power-controller@4026000 {
+			compatible = "allwinner,sun60i-a733-msi-lite";
+			reg = <0x04026000 0x1000>;
+			clocks = <&ccu CLK_BUS_MSI_LITE1>,
+				 <&ccu CLK_MBUS_STORE>;
+			clock-names = "ahb", "mbus";
+			resets = <&ccu RST_BUS_MSI_LITE1_AHB>,
+				 <&ccu RST_BUS_MSI_LITE1_MBUS>;
+			reset-names = "ahb", "mbus";
+			#power-domain-cells = <0>;
+		};
+
+		msi_lite2: power-controller@4400000 {
+			compatible = "allwinner,sun60i-a733-msi-lite";
+			reg = <0x04400000 0x1000>;
+			clocks = <&ccu CLK_BUS_MSI_LITE2>,
+				 <&ccu CLK_MBUS_MSI_LITE2>;
+			clock-names = "ahb", "mbus";
+			resets = <&ccu RST_BUS_MSI_LITE2_AHB>,
+				 <&ccu RST_BUS_MSI_LITE2_MBUS>;
+			reset-names = "ahb", "mbus";
+			#power-domain-cells = <0>;
+		};
+
+		msi_lite0: power-controller@4600000 {
+			compatible = "allwinner,sun60i-a733-msi-lite";
+			reg = <0x04600000 0x1000>;
+			clocks = <&ccu CLK_BUS_MSI_LITE0>,
+				 <&ccu CLK_MBUS_MSI_LITE0>;
+			clock-names = "ahb", "mbus";
+			resets = <&ccu RST_BUS_MSI_LITE0_AHB>,
+				 <&ccu RST_BUS_MSI_LITE0_MBUS>;
+			reset-names = "ahb", "mbus";
+			#power-domain-cells = <0>;
+		};
+
 		r_ccu: clock-controller@7010000 {
 			compatible = "allwinner,sun60i-a733-r-ccu";
 			reg = <0x07010000 0x250>;
-- 
2.53.0

