Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796778967;
	b=IQPJSV92xCfDrd/4UunnG/luGs/HSJhGLBhOx5JvbIfmWoz+oivCJJSrkD2BznpJDrlZ
	 3Js5kp6uxusHggyb8Pd21PjoC50Ws3PWMmrY2YfgROKslKfTZ6t9MQKbYGOmm+IBbxfZD
	 +XSlUeWUEdtyJL7CcWRofeSiU8IaC1Lz7ojCWfsIcJLSE6IWeL2TahQIZjkHQR4VDHdI6
	 I2Wtybrt2WPwH/8n1WbuEom3EfyeeiX8IrL30gs433j2bht6IhVzIKr0QgSQOQ2JlzWgh
	 4cbHl3A179NZhdkhPJa2Lc3Sow0qyPyNVd/6koeC4vS2Ad2Rxui8u+9UX0C/GNzb1Zw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796778967;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=EXNO4SuEI5DkDKqqi8UI63I2WIKWshDxa6NNKl29hgg=;
	b=pgEcoMAmDFAJlQ75qTxZkg9+WlKodsaQg5CjUABXHxlzTqmoo9lzubczujK+eZw4G1/o
	 6/dyuKh+K5TsD6OCT1jYEH6IFey0DGU/sGgclpmQp/wlJLggOxQbgQCr+Bqrj47JyqJWL
	 j8WA70g+QKZVCqIFjGL2bLgBn7RKC5UKpdZ4CUruPEhGbBc0XPx+lGX7S/1xYioRxzWXF
	 tfoPM6qIxUF586xlkVrLWPUEugVCTohgmaTaAMsE4DRHk8B674juHSfmchgxoIAt8OC1A
	 O4XbXg8kfNjImrepCKRIinohFEf+bEkXctVnv8O6a1dvNzSlLE8N70D2disZ97PrFkw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TJ0g2RGJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DD89606A6A1;
	Wed,  9 Dec 2026 01:16:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TJ0g2RGJ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796778966;
	b=WbzKGMsXB1s8SoMHGwQlIRUxPeDT+6/DU4Jhk8Xd2vkoIMzS/84KiSGBRf9UpMKaSqgo
	 TeqWXE8kaVzag634mEnHFzmjDg/3yZsYWTiQXGmisGJZ0l/FC95BO2q0xQc+TGsuxUPhq
	 suZdhKE05eEYvJc3Nns+smJHG5ZG3OK7/tbiu2CGxEmKqIhuHRmwz2CWyam+2GmUWMiqh
	 kBq9ps8yNeWMJBgGYoi0wqWk9EgfPfkgSsQ/PApQsTcQNgWgGb6F32ffF2U40aJlfbOja
	 E0MRgdKUcvz1hdSmcGuRyGJVefL3cUlfFxyzQwmPYqPTXoDVn/gGBLop38+YeCMDqqA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796778966;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=EXNO4SuEI5DkDKqqi8UI63I2WIKWshDxa6NNKl29hgg=;
	b=Y/qQYs96zY98AqqJ1ffqQEzn9tAyApwdW+sAVejv4DYY94ED+9aGBp4kk09VXEHhw8WS
	 3ysafTL+8BhlMXXX1G7EA7K2f/ihujieYgjY2T/mvRX9tB58Wl+C7KTCEuGhExqbuGeOp
	 EDmXV4y4PX3DicXKIIsMrUriSmWkSfw9YwAd9PK/wbzW/Fz7+Pspz4vqdMWXQ6oawIbfk
	 efcQtGt/XnGkVt9QPKoq/bZM1uJqFGQ1Cxs9p1lgp7bB4D5g3pSXOj9mFJvrhYKFupPuv
	 Asvt4hV80bwlrxOrgp+aVLOh7vybv5WoASBKNQ+BzsPQ8jp4e/rd+SldDw2szTZgLgg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 90D021F00A04;
	Wed,  9 Dec 2026 01:16:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796778966;
	bh=EXNO4SuEI5DkDKqqi8UI63I2WIKWshDxa6NNKl29hgg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=TJ0g2RGJTkHEwtpkIKqclW0d1GXWptXwJqhyjLywr97lBnwaH5f3mm6yUYxzN1Xjv
	 4aH7/rwm/ZU7E1oEasaMMZoy1nqUSfDyefc4FRlNqgV8F2cariLt9Qr3RylYUqxLyw
	 xbbrEoPe9EEu/NXzfzpJKXCfcMfTYlE/fMuUJ8ngGGI7obFkGd63yMEUyzhR7noB/5
	 7VJo7eBuEc1up3isvDN9AdBVZxjjeOx9iYdN8pjMi3GIwn2q51agcJpflbs0YoBa6u
	 SyY3Mq7P1a63RzhmNzHeo6UFi2HepmwI8e/L8Lco83R9N83GXCSLgviT4w/BI4sJve
	 tZAVeAxEqFelA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8F06851688;
	Wed,  9 Dec 2026 01:16:04 +0000 (UTC)
From: David Heidelberg via B4 Relay <devnull+david.ixit.cz@kernel.org>
Date: Wed, 09 Dec 2026 02:15:54 +0100
Subject: [PATCH 05/10] arm64: dts: qcom: pm660: Add fuel gauge node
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
Message-Id: <20261209-qcom-ported-fuel-gauge-v1-5-44e9c345ec53@ixit.cz>
References: <20261209-qcom-ported-fuel-gauge-v1-0-44e9c345ec53@ixit.cz>
In-Reply-To: <20261209-qcom-ported-fuel-gauge-v1-0-44e9c345ec53@ixit.cz>
To: Sebastian Reichel <sre@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: Richard Acayan <mailingradian@gmail.com>, 
 Alexey Minnekhanov <alexeymin@minlexx.ru>, linux-arm-msm@vger.kernel.org, 
 linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, mfd@lists.linux.dev, 
 phone-devel@vger.kernel.org, David Heidelberg <david@ixit.cz>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2325; i=david@ixit.cz;
 h=from:subject:message-id;
 bh=Gjdf/ahJltQSh9Rvf3VCITOToa9h8agUCfPQlfIAQzc=;
 b=owEBbQKS/ZANAwAIAWACP8TTSSByAcsmYgBrGKvSuzC+ibbt+c6sc9LbNty08TuidRyo5brGx
 TaLTOgHDV6JAjMEAAEIAB0WIQTXegnP7twrvVOnBHRgAj/E00kgcgUCaxir0gAKCRBgAj/E00kg
 chtREACHUFRVYuZ85dWWEVSEauaqAzagdXycrIpvTGswnSn/LpVIABm5Kg7MBt2JPgJZJrgNHGz
 N4JBZu3OnXPi8SYyydL/HFR9HVkGjwTtphA4TB8vMt8vXqUmVgRbDsE64Mn21RTkUVOVRUymPSp
 Y+Mukn61TI9mSp8DFgoyaXqVTLDr0TImw/ho+C12rfz6RpKtHY/g+TBZDUeQZxufUEVGE+7Bblj
 DbXEAzfwAAatO022eB7U4WcXG+2TFBa8oakB+96exZVacB2MfVCDJc2b4Mqanbn0UA8pCCQLsza
 rgTtWAh0toK6zCJMlKbYWk4WwdWRk8XUbgFfitSBWAb1efwWvPyjAX6fvlSrUobs9L/xaILRB3X
 IfX8JgK1c1dqjVV6BfMRI5eCrUoV2uWSScK32xbLWMgLJsQ+ArD54EJIjR8BcH78kn6Q8KFfR8Q
 inYqUfrNyk9FkdRTD/BgFx9rhF8jC7/MzWH1m0rwFQhA+btvEfzUsIEWloOMW4EoD+omH6pt0mr
 BUhU5NTI1l1U/irN73CJvfj+erpsmhqU8x9QfTL3gwREjO4WxvEhl8YRrp5K0c/d0VFY1oa5FWZ
 lcm90JUwXuy5OLt/2FgYv89diXgEqrTygnoKTWa9/4NGy16HAaCf3IXf9G6V51lY72hZ0NE11y9
 oqVRX35sCM6N7zQ==
X-Developer-Key: i=david@ixit.cz; a=openpgp;
 fpr=D77A09CFEEDC2BBD53A7047460023FC4D3492072
X-Endpoint-Received: by B4 Relay for david@ixit.cz/default with auth_id=355
X-Original-From: David Heidelberg <david@ixit.cz>
Reply-To: david@ixit.cz
Content-Transfer-Encoding: 7bit

From: David Heidelberg <david@ixit.cz>

Add the full Gen3 fuel gauge node (fuel-gauge@4000) to PM660 including
BATT_SOC, BATT_INFO, and MEM_IF register regions, all 16 hardware
interrupts, and the RRADC batt-id and die-temp IIO channels.

Signed-off-by: David Heidelberg <david@ixit.cz>
---
 arch/arm64/boot/dts/qcom/pm660.dtsi | 37 +++++++++++++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/pm660.dtsi b/arch/arm64/boot/dts/qcom/pm660.dtsi
index ef448a87fb26b..e132c2be367da 100644
--- a/arch/arm64/boot/dts/qcom/pm660.dtsi
+++ b/arch/arm64/boot/dts/qcom/pm660.dtsi
@@ -204,16 +204,53 @@ channel@83 {
 			channel@85 {
 				reg = <ADC5_VCOIN>;
 				qcom,decimation = <1024>;
 				qcom,pre-scaling = <1 3>;
 				label = "vcoin";
 			};
 		};
 
+		pm660_fg: fuel-gauge@4000 {
+			compatible = "qcom,pm660-fg";
+			reg = <0x4000>, <0x4100>, <0x4400>;
+			reg-names = "batt-soc", "batt-info", "mem-if";
+
+			interrupts = <0x0 0x40 0x0 IRQ_TYPE_EDGE_BOTH>,
+				     <0x0 0x40 0x1 IRQ_TYPE_EDGE_BOTH>,
+				     <0x0 0x40 0x2 IRQ_TYPE_EDGE_RISING>,
+				     <0x0 0x40 0x3 IRQ_TYPE_EDGE_RISING>,
+				     <0x0 0x40 0x4 IRQ_TYPE_EDGE_BOTH>,
+				     <0x0 0x40 0x5 IRQ_TYPE_EDGE_RISING>,
+				     <0x0 0x40 0x6 IRQ_TYPE_EDGE_BOTH>,
+				     <0x0 0x40 0x7 IRQ_TYPE_EDGE_BOTH>,
+				     <0x0 0x41 0x0 IRQ_TYPE_EDGE_BOTH>,
+				     <0x0 0x41 0x1 IRQ_TYPE_EDGE_BOTH>,
+				     <0x0 0x41 0x2 IRQ_TYPE_EDGE_BOTH>,
+				     <0x0 0x41 0x3 IRQ_TYPE_EDGE_BOTH>,
+				     <0x0 0x41 0x6 IRQ_TYPE_EDGE_BOTH>,
+				     <0x0 0x44 0x0 IRQ_TYPE_EDGE_BOTH>,
+				     <0x0 0x44 0x1 IRQ_TYPE_EDGE_BOTH>,
+				     <0x0 0x44 0x2 IRQ_TYPE_EDGE_BOTH>;
+			interrupt-names = "soc-update", "soc-ready",
+					  "bsoc-delta", "msoc-delta",
+					  "msoc-low", "msoc-empty",
+					  "msoc-high", "msoc-full",
+					  "vbatt-pred-delta", "vbatt-low",
+					  "esr-delta", "batt-missing",
+					  "batt-temp-delta",
+					  "ima-rdy", "mem-xcp", "dma-grant";
+
+			io-channels = <&pm660_rradc 0>,
+				      <&pm660_rradc 7>;
+			io-channel-names = "batt-id", "die-temp";
+
+			status = "disabled";
+		};
+
 		pm660_rradc: adc@4500 {
 			compatible = "qcom,pm660-rradc";
 			reg = <0x4500>;
 			#io-channel-cells = <1>;
 
 			status = "disabled";
 		};
 

-- 
2.55.0


