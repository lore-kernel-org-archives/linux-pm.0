Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796797878;
	b=qDTcon+PsjPG2N+R19KZBj9I7pQZNcVKlq4xuE79zIMpvCfA2nPryaJ/EG8z0LQ+i7ti
	 Dpdt3CeGgvO4jhJSBaqbn7QoLk6W0uHKKaL+006z6ZDO4o2fQfYvFcZkLi8qY0Ga+SEnM
	 XSJkgEcpQAbHqRepYDG1+yA7SFRrrMNkG//zUKPZIKLMeU6ntX5P2DVWtcJiwGVrjDScQ
	 G8GPyvnXyfJ50rkPOTgO6mzW1Jp+JwX0YApE0FpSuhZrTXXYNffukWygd4KegTmiM1Ez3
	 YJz1E++s+V1V2sJrPrGJwFDau8GagQWISPBkDI+FgPKiFBY/EgzD9/YrTD0TiwggORQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796797878;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=pJXnIzQEgkuV7JH2y6H2LpeDZgpP+nXjsW/3AIW7ZlM=;
	b=ZPFydpN9acmTVHfAFkKuj/eNgnU+GmbYag8qRvSvX9bhLMyoJjp5aD7tz/m8cirwba3U
	 6HRkqpcds6MIY4uUC0FDqbm4H3CojasNa3UTcl7zbooLmPL63Cm9e4kVHCNunZiMLVslg
	 GrsGx8Aht/txmb9EijI/9syx/Z5cwEBY8+lidHpqfYcQfoRx4sA5kICr1sqnFmh/h094Q
	 cc2Zyh4YT5qGIteyZ7lRjYLHH4zN+nLwUSRM4VK5O4h8ZFG5rFs2w5tvPBbScCCJ2WlaB
	 L+RuUleD93gVX9f4cN3NbNibJEWLU9R+VQMadH587rcTocZ3JwaMEvt9FhIeldLMqdg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ftE++d24;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F012B606A681;
	Wed,  9 Dec 2026 06:31:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ftE++d24
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796797877;
	b=EKCVndLKpa3gtvzZdkvZqhVLZZH0lx26AAKQvNvsIl2d47VXdYgT9/AyXVN0hvr+4K3Y
	 fvJPQW8I7navJFIDCw9JkJGxHDuEsreVUiE13txqVUAjxkMWVxAGHJYiyBN5jjnJsXhIr
	 T4Tlt1SJ/XNmHebJsC0kZk0fzA1LLpQJI5JUlTCAFgSnN7ouCJQo5JQaiwmmJ6V92+O39
	 sWrqt8K2MQ6+CUhRTLITC+yeXFlgIvIIHlnAxn0g7BkFftehQM5ZQc3Q26Wch01vqxUd5
	 KLVnEN96NERjaBvJXAo5FNp+M6yZZTMHxgrS+i5JXGurHUmUx3sxoE0ESEWFmj/unMw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796797877;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=pJXnIzQEgkuV7JH2y6H2LpeDZgpP+nXjsW/3AIW7ZlM=;
	b=QIckCoPLBSE0rlfC/hPLtUjxX4mVHFSoyd3F/UhRM8bMTZKUte9oOZSp5VORl5Tf2JQU
	 UKryE4ilLYyGAfLwTs1o9owqWIgkvKr3zCemc7qk9iKezKsTZfHmBPk/e2dAY83rIyz5a
	 wtsGC0hGSBnjxxhyqgeIYQ+uijMqOdC8JvHlcTC8FBS/HzE3ddntzLpSvGKIoYAN13PIs
	 M937F5v/MHqMMyoBfxNQOuV3IergQ0xyTnWg9LpRKLV6HpK9OBzf7y3tRkY7xoWfYVC66
	 l0xF0NK/qvMqpsLZaQaOmND690cwEdsOnPO2Sy24BF5KYEbqAGE0w7H2bw6SA8I7Xpw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4FEA91F0092B;
	Wed,  9 Dec 2026 06:31:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796797877;
	bh=pJXnIzQEgkuV7JH2y6H2LpeDZgpP+nXjsW/3AIW7ZlM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ftE++d24DBLDnu3Vc09aPshhTrK9GvQJBudlALewp8w9lW7WwtJSbWgtq5OVw3r/r
	 EqD4AOT86jV+PKUltiOtME3GNhYBSPmO/1cgjvZ7ZmT4zQgh05h0m3We3K6GCe9jdY
	 KCAOfIam3z+fj9uDiwGkt3T2r7G33qSPHZ5m6vXjVlpek505v/iUfrfRArbVAL22h9
	 1w/rA6LolCheZEWz8nIfOtdUUktbFl28F07op9SlNuXSpFHcnlmdnpYWUR/s74fZXJ
	 xRKWdD7aYHF5QjNk/2EEZV1ZGh33hszrYgL+HUePNyHSMNEh7DF9rP+/qiDlLJPDB5
	 Yptnn27Qwiz3A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D166B5176A;
	Wed,  9 Dec 2026 06:31:15 +0000 (UTC)
From: Xianwei Zhao via B4 Relay <devnull+xianwei.zhao.amlogic.com@kernel.org>
Date: Wed, 09 Dec 2026 06:30:54 +0000
Subject: [PATCH v3 3/3] arm64: dts: amlogic: c3: Add tempsensor controller
 node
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
Message-Id: <20261209-c3-thermal-v3-3-cbf64958257c@amlogic.com>
References: <20261209-c3-thermal-v3-0-cbf64958257c@amlogic.com>
In-Reply-To: <20261209-c3-thermal-v3-0-cbf64958257c@amlogic.com>
To: Guillaume La Roque <glaroque@baylibre.com>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>
Cc: linux-pm@vger.kernel.org, linux-amlogic@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, 
 Xianwei Zhao <xianwei.zhao@amlogic.com>, 
 Liming Xue <liming.xue@amlogic.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796797873; l=1174;
 i=xianwei.zhao@amlogic.com; s=20251216; h=from:subject:message-id;
 bh=yp2RpExLv3I+j9jUmfyogz7Kc64QZ7pxtsrpixP9O+8=;
 b=PMEncmsGnu5mTDVhxbt6WU4oh79sJyaXfGaz0uB+OmOASCPmcbUO2fJvGaerl5p7Q8I/8Ls73
 HOsimdmUOzgDmz1cRgNmV5OJStSyWjbz4E8y5yisp3yvkzvmBt0euaB
X-Developer-Key: i=xianwei.zhao@amlogic.com; a=ed25519;
 pk=dWwxtWCxC6FHRurOmxEtr34SuBYU+WJowV/ZmRJ7H+k=
X-Endpoint-Received: by B4 Relay for xianwei.zhao@amlogic.com/20251216 with
 auth_id=578
X-Original-From: Xianwei Zhao <xianwei.zhao@amlogic.com>
Reply-To: xianwei.zhao@amlogic.com
Content-Transfer-Encoding: 7bit

From: Xianwei Zhao <xianwei.zhao@amlogic.com>

Add the Tempsensor controller node for C3 SoC family.

Signed-off-by: Liming Xue <liming.xue@amlogic.com>
Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>
Signed-off-by: Xianwei Zhao <xianwei.zhao@amlogic.com>
---
 arch/arm64/boot/dts/amlogic/amlogic-c3.dtsi | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/amlogic-c3.dtsi b/arch/arm64/boot/dts/amlogic/amlogic-c3.dtsi
index 4e6757a57fb9..0a57d4716e31 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-c3.dtsi
+++ b/arch/arm64/boot/dts/amlogic/amlogic-c3.dtsi
@@ -757,6 +757,17 @@ clkc_pll: clock-controller@8000 {
 					      "fix";
 			};
 
+			temperature-sensor@20000 {
+				compatible = "amlogic,c3-cpu-thermal";
+				reg = <0x0 0x20000 0x0 0x50>;
+				interrupts = <GIC_SPI 30 IRQ_TYPE_LEVEL_HIGH>;
+				clocks = <&clkc_periphs CLKID_TS>;
+				assigned-clocks = <&clkc_periphs CLKID_TS>;
+				assigned-clock-rates = <500000>;
+				amlogic,ao-secure = <&sec_ao>;
+				#thermal-sensor-cells = <0>;
+			};
+
 			eth_phy: mdio-multiplexer@28000 {
 				compatible = "amlogic,g12a-mdio-mux";
 				reg = <0x0 0x28000 0x0 0xa4>;

-- 
2.52.0


