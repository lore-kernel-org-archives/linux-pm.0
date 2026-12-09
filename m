Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796778968;
	b=sHbz+T5DACMfunrSN7rGke/Ef8owJwSar38XnzRHh040eHrAb+lfEoEmzjbk1E2DYgaH
	 Zn8Dz3whIsAJ/yp6Pk08+iYve3Z2aV+FQFbK29sb7AJ2at+3FMVRODBfcPM9kzmWkP3GP
	 QqGtTzfkqX+fy5msrAXaY83UPfQffKI7t3Lgkaw8LKsNOZXZ+pGPe+E8XfW/BijKjncxD
	 K2K2iUlfgQQzilwX+nb1F2VwSkEgvSkMmyqo0Iu229pTJKBySLCl7U02neJ/CFRZjcz/T
	 enrW8xLRQv2coQtxViWMmX9C8FNnBONwOnKhShOXMdFeZtlKqLIuzyMGbNssmqYf4Ug==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796778968;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=NecZ/cDecA7EDwYLOOKRcy4P0QJW/BZapTquxDkj/LQ=;
	b=WWAlnkiIb9lr4v9VfD7HIuZhXpMZTMS4CE/4mae85NBsMznFFiqT5yrgKDe99UjALS9V
	 kbekABLyLHzEJ7eaQuFiBaBw/ryiH6jw7TY28J8BGn8Gz18SulZr4vwTQ4aTkNvknQGsN
	 53bu4ojkNoZSedC+KrF7dmvS7Wvuv3fePiJVEed4fST9oMRHMyV++DN2OeOPcvBgTrU88
	 ecUyol4hjkDQDaVccEpWxj+FnMgfnbfH/YLY1dN8+dlIwRbmYHXkHv57DD4K9T4a/AesK
	 X10+ZPuShdM7oL6/g5JP0HquHRBxcib2UL+4M4jR+SaMPNVV3WDnLy/ptl5KNqPjEPA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dLFa0+5v;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43F45606A6B8;
	Wed,  9 Dec 2026 01:16:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dLFa0+5v
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796778967;
	b=grZ5HGXS6MnTiQg3ZK2ugJ8SDIrbVL6FiRzTtxDgVjmU6OWAthzZ07v4Q8i+PVUAzmu7
	 HTuR+g8OczNE4Nl3T8LebQuF7IKRFb/p84UzRYpUOqxff1+NXTUsAObOzJGwzlCvG4YJQ
	 jWI3MxNVYZEe4tPi6JZjOS/2acmdNsvLO63TXlpY4TJeOnB0W4tInWN5f7P0TkSNdGmZa
	 zxl6zXjBBT8SGrZmsLIDspeAErvac9grXBGqk+ts1hBvPeyYe5jv2fB734SFp2SnXVwsm
	 y2cuZl+L8AtYYS9CUhc67f8JGoUjG+I+2t9RxmNTGrCpX+go9wbycMQDa0d/jpbUNIg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796778967;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=NecZ/cDecA7EDwYLOOKRcy4P0QJW/BZapTquxDkj/LQ=;
	b=OG/N5PT1Lsh1G5I8MX6OLHEHO5zeKbM7dFuLYmTNCMV7pkRj5mbrnV0vkhXsZTSHROcH
	 f/Bz4YaUcvrS8Y5T4PYLLoDqXi0GcEh5LxmWEajPevtsqJGWfpXdi2YPB56RmJjbkb6TV
	 B3fmCPh1O7ucNJWA495JGmjMNUBYghRohMOGFBjN2x3mgpnxB8gmZ7eySTlbr/GP7qg6k
	 FQJvpH7Fa/CHpET+rhaKzhIMzIAzYe64eA2bz+gUNDZcIFGrWBz9aAqIYr+zA03DYYYL5
	 nE78Zm5WT56EKQTAudp0cjn49cZm6FyhJu0bv1x9rYvIUxcLRmtPcMDrhICiiLU7haQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 93D2D1F00A10;
	Wed,  9 Dec 2026 01:16:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796778967;
	bh=NecZ/cDecA7EDwYLOOKRcy4P0QJW/BZapTquxDkj/LQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=dLFa0+5v7+9AjU/ko0key8EnRgFyv8RIpKhBHx4pJ+yVFfiVxEFY0kfnCM3w5DBJQ
	 5slmx+wvNnqhCWWjLSIwhZ0Zh+hMuoEopTHFvyYwdbl8ar2OtF0iuWzHTZuGqo2HWA
	 J6fviTR5Q7Jf4DaxAu8nSiDFYFkVag2Mt257fImXBXI7fNlM9eUEC6yKAF+zShmwfB
	 xquRq2/dlx/GBelzC1wna5vmyMqn5KUusuDhLII4LPtw/6SRrafDKpzw5xENfyPpsb
	 C/CLyTeIL3NoEdxZSo4qDr9ER/Bk1ysymHTgyq/2Bq2IzOAkgaRevGycJmDjkevLFn
	 vF8XUFInQR15g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B732E5168C;
	Wed,  9 Dec 2026 01:16:04 +0000 (UTC)
From: David Heidelberg via B4 Relay <devnull+david.ixit.cz@kernel.org>
Date: Wed, 09 Dec 2026 02:15:55 +0100
Subject: [PATCH 06/10] arm64: dts: qcom: sdm845-xiaomi-beryllium: Enable
 fuel gauge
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
Message-Id: <20261209-qcom-ported-fuel-gauge-v1-6-44e9c345ec53@ixit.cz>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1814; i=david@ixit.cz;
 h=from:subject:message-id;
 bh=Gpo6X10SXxPnH4wdDj0tYE1rMtxy7kxpZe0SMx+Z3cQ=;
 b=owEBbQKS/ZANAwAIAWACP8TTSSByAcsmYgBrGKvSmnkoW1ISu6P1qm0LBqmuXlDwxx2CPqGp4
 hE9qhsKOwWJAjMEAAEIAB0WIQTXegnP7twrvVOnBHRgAj/E00kgcgUCaxir0gAKCRBgAj/E00kg
 cta1D/9KSryDTROy6rJhZBT9O/dOWjLsxo9sh0skXgL2hHvguODqR/Kn45eQMOAl6yf5h//MxH/
 Zxi9KBI8ZrmItVwemwOVNCyf3YSIDvfuu6Fd7t5iSWgMD8aX7GkRAsxbskHv6T6xvkIqgY6J0I2
 tIlrE8tbW0/PCj1eAipQ+qM8ZUYO+cWzQ2mKCVe55LYsPVGaVOYalAXRzKUTeo9+y/+3q8j7CKa
 9R2GDp7bI6myHrrupOXZ5v+nnoJ3pI5d3gWXQ8ofoVwQGCYvkJ1KwnkhJxZ4NYjPA83v5KptL8c
 jlQD2Vbkcd28OBlzRlGnc1Om6nvGAMDmwjCy13FMqGJ7H+SKxHqr6apk15Og5jXQDdPvSk9fZi7
 AG7BTD/d4H/nvcFr7tgDpfioy3KOFS7qsUtG542M9V1RcNlbUZCinLB8fenB+FnN6DJe0ZdY/sE
 aR7OhKXq/a7X8oaFY4SL005cSDMQxgv93g30vZGkUjinxdDnxEDhH/4a/D7Ukk36GuQDXiPGAIo
 ivEXr6gVg2o7NiUsNqmFEkUKyiemQXqRSfPCW9q4efU+AwSTKLC+sNrOPKh4+oISLBOScxBWN9k
 oNF9VvQ6Qh/kQnJadwUV4RCpAyn9w39vzO26q0bkK2WqQj4hsndAJBWLb3MzQRb/6zLSQzOgSm0
 1MA2NMERV2hZhXA==
X-Developer-Key: i=david@ixit.cz; a=openpgp;
 fpr=D77A09CFEEDC2BBD53A7047460023FC4D3492072
X-Endpoint-Received: by B4 Relay for david@ixit.cz/default with auth_id=355
X-Original-From: David Heidelberg <david@ixit.cz>
Reply-To: david@ixit.cz
Content-Transfer-Encoding: 7bit

From: David Heidelberg <david@ixit.cz>

Enable the PMI8998 fuel gauge on Xiaomi Pocophone F1 (beryllium),
configure parallel SMB current sensing, and populate charge termination
current and JEITA temperature ranges in the simple-battery node.

Signed-off-by: David Heidelberg <david@ixit.cz>
---
 arch/arm64/boot/dts/qcom/sdm845-xiaomi-beryllium-common.dtsi | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sdm845-xiaomi-beryllium-common.dtsi b/arch/arm64/boot/dts/qcom/sdm845-xiaomi-beryllium-common.dtsi
index 98763608d5310..eb9d5b92bea53 100644
--- a/arch/arm64/boot/dts/qcom/sdm845-xiaomi-beryllium-common.dtsi
+++ b/arch/arm64/boot/dts/qcom/sdm845-xiaomi-beryllium-common.dtsi
@@ -137,18 +137,21 @@ rmtfs_mem: memory@f6301000 {
 			qcom,vmid = <QCOM_SCM_VMID_MSS_MSA>;
 		};
 	};
 
 	battery: battery {
 		compatible = "simple-battery";
 
 		charge-full-design-microamp-hours = <4000000>;
+		charge-term-current-microamp = <200000>;
 		voltage-min-design-microvolt = <3400000>;
 		voltage-max-design-microvolt = <4400000>;
+		operating-range-celsius = <0 60>;
+		alert-celsius = <15 45>;
 	};
 
 	vreg_s4a_1p8: vreg-s4a-1p8 {
 		compatible = "regulator-fixed";
 		regulator-name = "vreg_s4a_1p8";
 
 		regulator-min-microvolt = <1800000>;
 		regulator-max-microvolt = <1800000>;
@@ -391,16 +394,24 @@ &pmi8998_wled {
 };
 
 &pmi8998_charger {
 	monitored-battery = <&battery>;
 
 	status = "okay";
 };
 
+&pmi8998_fg {
+	monitored-battery = <&battery>;
+	power-supplies = <&pmi8998_charger>;
+	qcom,ibatt-sensing-source = "batfet-smb";
+
+	status = "okay";
+};
+
 &pmi8998_flash {
 	status = "okay";
 
 	led-0 {
 		function = LED_FUNCTION_FLASH;
 		color = <LED_COLOR_ID_WHITE>;
 		led-sources = <1>;
 		led-max-microamp = <500000>;

-- 
2.55.0


