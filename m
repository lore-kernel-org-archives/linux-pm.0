Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797560650;
	b=U71IsjqyaAc6tLvLdLA1NIk6Fzisj23OUjolq0aYULyEd/8q2gCKkrdH/fNufzfLsUPg
	 DrANXJNqVJNbX5qjEvQ4xk7/fOgLRIw5E06tvC6XK65BONeqbhaEUMEjHq6LDyG5b5/6o
	 /SK8AsYRzahYYZbMapcyQ0IxcSIeSCVQgCU8cxRgp+eLBd8S9oMm3zashdvQL2D7+1zVI
	 JJOGGd9meCEnDgd/yAVntubLZAgtwbyVSySBAL6VIclce/33N7jK9aFi6BP7ZMq0Y05wl
	 h7MAk6g/x+ltFOjoR1+dD6gZwqP3cv3TQhrzs+GXwkKtbvkANSbfoNlk3Uu++XsPBkw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797560650;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=JRKFOocVSfcJDKOks3ro+SNISiAjT4t6gAmVccGlit8=;
	b=OM7LuHkRGw/yFleZcLWXL2lhDBeQ9qnljgeQ23SdSyI0saV2vyrJmHrp3virbadUv+jQ
	 JIha4fPbGdbu65qNWMlVtTMy57j4yDAyEMbP+kpcVuTiIonMi7mP30HI8FMrZaTr4jlWZ
	 Yc0iHmMPtvNgLmzXj8od0aK5dm7vW3lllZP+S1l8nD5rFYO2cvM1hZvcgIortcb00bJMK
	 FxsLEkxjriLkyk/yUbUzZRiUvBK/XMN0rvsow1TPM6F+xUELn1OFr7tY+OmB+Jl/c+D5E
	 PEbHUk2xUU5CiLln6Tg6XG1Zq5XH406CcuqfLS3fqauxc6OphgWdWniXAism9gfTUUA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="aEOas/vG";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39496606A32F;
	Fri, 18 Dec 2026 02:24:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aEOas/vG
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797560649;
	b=lFLQtftTbUv19DEGM7iSIKrYeiH/T1gNlVaDYowS9UgHSuUhZLbprspjTmbxQ1nKDEvV
	 vqKE64nSmDQfN/ULG3G4l/Z5+CJLXNFQqcQ7GXlfeGR1GDNdopuor0685GP6++j+TaiEz
	 H//r26k2UWjIoC2AC3FP1bXDVMhZ1T5OoQWnv4sg9MGWR45o+oD7B2Ai7q5m5n94z1A8T
	 BGqZl7SjY+ANf7vQOFXUDaVvi6pAHx/bYPvMAxO6a1J5vuktel01ZTbQhUeAmhGtErSoQ
	 eTZGQYX8jteERW9obCSFNF5dJ/xr4zHYdUclDLoCNOkOVglSpIkA86owP3qUl6zeFcw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797560649;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=JRKFOocVSfcJDKOks3ro+SNISiAjT4t6gAmVccGlit8=;
	b=JqEDMNao7f4rQVHLw7BUL7Zb3Dc7eWRPocPJkMdCcnYu2qFlwdJ6UT3y4Q+10OFuX/6Z
	 RCQb8mfWgaM96PZ1eP3pGns+xZmJZ/Z+KaoYlucoe33GuwD8wKN0D7yB1O58OKcS/2Z7c
	 JeOLi0aF0eQwTV/7Z+gNVeIAOnvvdB5h0QUF9huVPHYNT0Yrm4bY2lUL0EZ2XkYgVIFwJ
	 aQsw7/rKEAAmA36MF2uuYObwNm1ksR0u+CXudxwO01XNlPb2tahb9nz9OAPd9hCiUVIfc
	 5NBpbDa6n3TZpb43c0u6WC6QRL95Ld5qcrPqlgNKy+saB797Ppk5qtR4wU1Lu8qEtNQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 159C81F000DB;
	Fri, 18 Dec 2026 02:24:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797560649;
	bh=JRKFOocVSfcJDKOks3ro+SNISiAjT4t6gAmVccGlit8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=aEOas/vGyLtW32yQ21EeInIhZHr/buLYBZlzHHW1j/hVTmA4vLy/+eDBDPSO7Yzo9
	 YBXSinlyfnm8f7nDDfPAT8nAmZPQN3+b3RcHpwru5P/XtCkhZei9hbdJ4VXAE4ilt2
	 0LEE7W2kJPFPAgvl6PpqN6HCJo2uDJL3oO52/JuP2hyj77I1vabjTV6v3xXAf8XVnM
	 9ZpPY7mbw+sVX3YMb4p4Vj8yJMrLXGhpm9v85hlJGJ2hn59U8hzHLzHzoonHsNRVUB
	 nOz4PvOMWzX5Txfjj6QxuBnc/n9sSZHIhd6IeYxZiuqNh5F7aC3C/LvVm3RPLZaxu7
	 ygveX+HEZG0eg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 933F44228E;
	Fri, 18 Dec 2026 02:24:08 +0000 (UTC)
From: Xianwei Zhao via B4 Relay <devnull+xianwei.zhao.amlogic.com@kernel.org>
Date: Fri, 18 Dec 2026 02:24:04 +0000
Subject: [PATCH v6 1/2] dt-bindings: thermal: amlogic: Add A9 thermal
 bindings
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
Message-Id: <20261218-a9-thermal-v6-1-7e7896eff6c7@amlogic.com>
References: <20261218-a9-thermal-v6-0-7e7896eff6c7@amlogic.com>
In-Reply-To: <20261218-a9-thermal-v6-0-7e7896eff6c7@amlogic.com>
To: Guillaume La Roque <glaroque@baylibre.com>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-pm@vger.kernel.org, linux-amlogic@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Xianwei Zhao <xianwei.zhao@amlogic.com>, 
 Conor Dooley <conor.dooley@microchip.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797560646; l=1127;
 i=xianwei.zhao@amlogic.com; s=20251216; h=from:subject:message-id;
 bh=Y8e9QwMEkNm+I8Ugx+tdktreJd/FPjVjHhzjpv82ZBc=;
 b=XtIBWUGmkqufnqzEdQOajTv7gjSsIfHeYMMIPiwTBGxlNzzIwinEYZx/pgXi52vxV3k3u+V1R
 PaSJewLwFbcA9gWKudAnHJ7JfWgFxHkRjGcIfJi83NjaCSAndD4df4z
X-Developer-Key: i=xianwei.zhao@amlogic.com; a=ed25519;
 pk=dWwxtWCxC6FHRurOmxEtr34SuBYU+WJowV/ZmRJ7H+k=
X-Endpoint-Received: by B4 Relay for xianwei.zhao@amlogic.com/20251216 with
 auth_id=578
X-Original-From: Xianwei Zhao <xianwei.zhao@amlogic.com>
Reply-To: xianwei.zhao@amlogic.com
Content-Transfer-Encoding: 7bit

From: Xianwei Zhao <xianwei.zhao@amlogic.com>

Document the thermal controller compatibles for the Amlogic A9 SoC.

Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: Xianwei Zhao <xianwei.zhao@amlogic.com>
---
 Documentation/devicetree/bindings/thermal/amlogic,thermal.yaml | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/thermal/amlogic,thermal.yaml b/Documentation/devicetree/bindings/thermal/amlogic,thermal.yaml
index e72cb39ac635..11f00c4e34fa 100644
--- a/Documentation/devicetree/bindings/thermal/amlogic,thermal.yaml
+++ b/Documentation/devicetree/bindings/thermal/amlogic,thermal.yaml
@@ -23,6 +23,7 @@ properties:
           - const: amlogic,g12a-thermal
       - enum:
           - amlogic,a1-cpu-thermal
+          - amlogic,a9-thermal
           - amlogic,t7-thermal
 
   reg:
@@ -84,7 +85,9 @@ allOf:
       properties:
         compatible:
           contains:
-            const: amlogic,t7-thermal
+            enum:
+              - amlogic,a9-thermal
+              - amlogic,t7-thermal
     then:
       properties:
         clocks:

-- 
2.52.0


