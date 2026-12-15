Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797302010;
	b=4zf+1xV+kQMW26xe+l8X2XleQyMh3XBojzO9aeaA5rsNr8dgQcl+rnwhYWC9CHW3qCNL
	 ynll7vRrzqa3SZAH2EN3Ux8zfcYBQxn8FfTjZcEEco3bPrY9hIZHdqt5aZDtaM4R5noh0
	 l9l5AzaQUaGTb21oFq+kYxucpSJ4oLU8LXPXwM9EwOTFH3Btf3RYjp6apEX1zZLGtsgin
	 DpPQ4Ahmb1+hd4KRhcRFCZ/RIiL9Pw0cSDtYigWFP8Q2+ImwVnihqE5Q9hd6fYnBjXXme
	 2rZq37hNAPMjRG6zM05TLXqAxbEe/yCubbUZCINfuyaddDKQ7hkqVMI/B1Fje1++xgw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797302010;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=8JMUEjM3bTtvHPqHWois6O0YaM8eEvFNDx/t1jTEI6I=;
	b=XqGdhJ6aSQR3Mt0gDKzgzguzujSYOTWDF4q7gjQ/OlNOHX9Pw4fozMSHTcx31xSWRaDO
	 Q6mliFwEQeOFneU6ZE5nRPYqP0Mn+oXLWSEFV/yIibnkZXaw+whLGxeQ4iOExJBvebf87
	 niFUicJScjxN3siHScXDuvJIJdWGYKQ/blAetoW1Liq/gsLyv3gB1iXRuTe9+j/fu6y2U
	 TMOCzoaynUNsH7mOFrCvbFB1+0Q5Li3cCG9YF9QZNSXfQlOxfd6jUustMh881hQxQL35l
	 /3QEQx0JjPVIB+Do0zBKCgaP7+a5td/M7Y6jGbBLtFRJjM5rPzUaR6sBCgI/gm2nDPQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S0Fz6p+9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC9EC606A327;
	Tue, 15 Dec 2026 02:33:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S0Fz6p+9
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797302010;
	b=wXsiC0K7fnL8GqMDhyn7efVI+qcj3TF8dUqTQC2jhjsHkmGKpEMp1No6AfFl6uRyHTIf
	 GlnbR93OqGzNrTg30+G5ECSi/vkjPOD0Utf+6Tv0jIMGQNDF28lZ/sVGp0xwmHua/pUO1
	 bX8iz+Sb2TUCaecKbMgbSfHIjA2oNNfoM6/QH1pYAxtAqy7zzo+r7Ds16GJW1MXWrquJt
	 zdmtMcOP0Do+onyjjLsRMegLzUX/XFYrFUBQkzCvjoZnKys610ZkFvBZyEcITy3xgTCWu
	 dqxisxjbUmTX+DeghwxFlPsTdbLa9ql2CdaOjIh5kRNxkd1mW0DNS0d+NOOl6tcAyQg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797302010;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=8JMUEjM3bTtvHPqHWois6O0YaM8eEvFNDx/t1jTEI6I=;
	b=Rh8OlDzseNYVT36jVySmideq7HhYB9Qc0f9KczxaFUOTl/WHz59sWK3fu4YmFIv0/k+W
	 34Q8gEe3O3BL2odYDm/oQefEBO50Rbrwu5eNL9MFtlomxCxGqI9z5/eY8GrPE3baCIyPD
	 nC4UcqgJkUcdZT0Y2V4avdCNVCtx0EUZAAqKeEyQ6mP8ZR14tkKm/onmKp2Uxzk7D5128
	 mlQOYS+GjwCKM/6e8+xjC7khZefJGBi4nfc8KkF0m+QjrIFD9ccMweScdNQfHiD4WBtGZ
	 ySANFIhWMG/TRJSIvNmZRUSTK+flL7WJSD26wHxT9ZGyK2+LKR+T/BOI1Xuw+ET2+Cg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id EFB851F01566;
	Tue, 15 Dec 2026 02:33:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797302010;
	bh=8JMUEjM3bTtvHPqHWois6O0YaM8eEvFNDx/t1jTEI6I=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=S0Fz6p+956nMLH5lvY6xQIJc+QmJpiD0MX+J0VB5yVbsat5kvdIzVY0PsrRfgLN0N
	 mpzVQDi1vh++Q/BwBEvzlCWHAEGZ1zi8eGZszTOW5porkShJBRadZcH9cbAdlWJyWf
	 vUPezbr0KbRXLSbiSenQi2/nc1LasDj2fDuRDZ7XyjORUd305Ge1hAFhvxfhk4/D5b
	 +z4feZzyq7o3YUuh0WW7LKM9Mhyn1iaEWlrLTJEvNjEivxOuUnX7JIjZYOhzYlCPaH
	 DCBHsBs7mKmY2mxCb3chjGIIDzVyYD+QjTuq+s65IkIRwPW/3lF9ZqHjppfB8pw33m
	 onF0Stqr4DP8Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7737353F14;
	Tue, 15 Dec 2026 02:33:29 +0000 (UTC)
From: Xianwei Zhao via B4 Relay <devnull+xianwei.zhao.amlogic.com@kernel.org>
Date: Tue, 15 Dec 2026 02:33:23 +0000
Subject: [PATCH v5 1/2] dt-bindings: thermal: amlogic: Add C3 CPU thermal
 compatible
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
Message-Id: <20261215-c3-thermal-v5-1-6f240546e666@amlogic.com>
References: <20261215-c3-thermal-v5-0-6f240546e666@amlogic.com>
In-Reply-To: <20261215-c3-thermal-v5-0-6f240546e666@amlogic.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797302006; l=1218;
 i=xianwei.zhao@amlogic.com; s=20251216; h=from:subject:message-id;
 bh=vqarCNHOHLCJAxY0KzZdYR+Uhs3hX/E1ji8640NdEI4=;
 b=pchp5GomuyFCZMud4IE8wBy5qXYkSNOTNAMUhdI4n1+gIERnNeLf3hLmAVdNTzuwQoxvcqkVF
 h8N0Tcw6LmBCYVhRjZaApzz3N6RY1efU06/30iEAOUcqL4DD1kcxTol
X-Developer-Key: i=xianwei.zhao@amlogic.com; a=ed25519;
 pk=dWwxtWCxC6FHRurOmxEtr34SuBYU+WJowV/ZmRJ7H+k=
X-Endpoint-Received: by B4 Relay for xianwei.zhao@amlogic.com/20251216 with
 auth_id=578
X-Original-From: Xianwei Zhao <xianwei.zhao@amlogic.com>
Reply-To: xianwei.zhao@amlogic.com
Content-Transfer-Encoding: 7bit

From: Xianwei Zhao <xianwei.zhao@amlogic.com>

Add amlogic,c3-cpu-thermal as a variant of amlogic,t7-thermal in the
thermal binding.

C3 follows the same thermal data access method as T7, allowing it to reuse
the existing driver implementation without additional driver changes.

Co-developed-by: Liming Xue <liming.xue@amlogic.com>
Signed-off-by: Liming Xue <liming.xue@amlogic.com>
Signed-off-by: Xianwei Zhao <xianwei.zhao@amlogic.com>
---
 Documentation/devicetree/bindings/thermal/amlogic,thermal.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/thermal/amlogic,thermal.yaml b/Documentation/devicetree/bindings/thermal/amlogic,thermal.yaml
index e72cb39ac635..d125e92742a0 100644
--- a/Documentation/devicetree/bindings/thermal/amlogic,thermal.yaml
+++ b/Documentation/devicetree/bindings/thermal/amlogic,thermal.yaml
@@ -21,6 +21,10 @@ properties:
               - amlogic,g12a-cpu-thermal
               - amlogic,g12a-ddr-thermal
           - const: amlogic,g12a-thermal
+      - items:
+          - enum:
+              - amlogic,c3-cpu-thermal
+          - const: amlogic,t7-thermal
       - enum:
           - amlogic,a1-cpu-thermal
           - amlogic,t7-thermal

-- 
2.52.0


