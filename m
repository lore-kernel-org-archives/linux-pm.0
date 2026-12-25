Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798226939;
	b=vd85vIqndqlzzUk3vsmjKmk1vLluSR4F0viVRQ0DK432WS5ff8oeMzFIZgZVZidQMzIN
	 fHTkaTaiicwNdBE34LfP4iRLf26WJ6l2vbHg2LkuKeuM7bFnQf76b2PkpvwsJ6CInwW3a
	 YrpQINDSyvoZMY6BL7D9Ng6KmzHOcOSGGwDgkbokmwGGzGl3lEYyFHE2N6ZGAuHa7ASTu
	 KJg3zsZ87S0GuYy+Cz4Db0OcTPVyeYreQ/2qKECC5xYuxuT/dmZdnZWVi3mFuAZ3Wi4du
	 4Cur4w9o9dzGgjL3LvvDFaSJrSPjPq+MyQucU0hMcRgCOQhoGVfpNu0JLeTT8IJDm3Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798226939;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=gYJw3w1UVfUrGQZflmHa6CeSLPxHLJe11/7AkEjkn04=;
	b=oSIxOEiphq02ZlqCUljI7qP1HJggPagD/uOwX36jycJPi5MCMoSQxacnzD07j8ro7rnh
	 elRIp3r50dcKUrHhz9iV6WxRqstymoJxabVH44GYNIiSPTPB4+U17SZvB2oQNNDz1jHJ6
	 SHkJ08K6DOlKuNFYZtGDFt3RejOK/YegDDOWR7kFJpa6+qIu0QGo398jqnltgNdtkxghF
	 +B5sMrZtiS8uo/0l0hVwGhj+BQ6YCmMx0BVvYRViVOdCRibS1qIr/0XsW19pPgx4k9ti6
	 EQuv9G1MNKel3gKLp7M7cPhVBQP00Sh6EFmYBlJs3g93hOgjOD4H6+sZjCfK3knCuRA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZtcuoCT6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AC9F606A31F;
	Fri, 25 Dec 2026 19:28:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZtcuoCT6
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798226939;
	b=orbBDXNhDbK1dEgdi8Ecq8A2xhbzn7YNO+U8F4RFtNNaNWEo7sKpktz7DYFY0FEiPDIY
	 6gjSE09ySR4inOzYVZDgWg0LkAPl3mdsq2q9bs9wgjjSDzORjW4bNiIxxQnwIG+x0TLEf
	 vk8Ecl4ocqUa1mm9usF2OWcicMLg+GLfKoITYADE0mZfFoTnTnKFpBRnbpatfE4MQ7Yih
	 2I2iN5DWQEjvophguX1I5k8BHUXWNaATGxHOf1M9BXkzlIuYarW+pwV6x9eIM2UGL/brd
	 JwC+8Nt/GwITjjjZMRDB5g2YIYHXFaiOvjS9Pps2ldAL+wIrHqLBzAfqbL1BJwT2KEA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798226939;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=gYJw3w1UVfUrGQZflmHa6CeSLPxHLJe11/7AkEjkn04=;
	b=mGMSEgwuBt+b+Ps/aIlMzcZb9NBAKLcTlBhON5q2QF0on9xpmi6GEVkcdSFn0AcmkpAa
	 ac3hbPUdiK0tIQsqk0GC1AOhxZ8spyfq2lV35OaV1BCt51I18s+lXqrRXdZLqTPzs5yD/
	 L+YFDCY6oP4GF1upi3CklyanprO2fA3IGWdQ0++8mCEsfSCU5qSr2wWV1GL3k9zwlHGGK
	 E94LA4IgbQNx3mssFb+722o0G5nLXSbsVhyCOAJsKdGa6QrJdnDrHAF1zG4ZFyIbzRjNg
	 fJaNZixrZ+ylhQtX9Hgjz4PMy/xpAKLcTHdi7pG3NH3PzmfscPBdAp+RZBQOTJxidZg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 88A291F000DA;
	Fri, 25 Dec 2026 19:28:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798226939;
	bh=gYJw3w1UVfUrGQZflmHa6CeSLPxHLJe11/7AkEjkn04=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ZtcuoCT6uApWb06sZGcG+O5bgbb7j9ManUUBe6SyxS35NZLHprDORWkfOsgkhioWB
	 HG9q+6egFWeMG0pHcfeRedThn1NdEWSXG1gr5B/XlPG0USf0wYAzAD+6+z6p38vsKB
	 H5PTTiicV6iVjzYEsL8UDQemZ8HXgsuGwaG7aSnKtHlOz0Qaq5iVcH4qxKvpJTu39O
	 ClBktgFezN5/eTe56c+G6j2BlgaGB9H2dDk40wdTDNWXuRNwMpLYN6DMJfRwg2yhhH
	 +AkQVw0y3C7THlUpJVZlilswweGfhijbAqp+A61Esco+iNrufVsbw2cG+uQQm5xY7a
	 XgkK7+eh8nxew==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 13EC457A31;
	Fri, 25 Dec 2026 19:28:58 +0000 (UTC)
From: David Heidelberg via B4 Relay <devnull+david.ixit.cz@kernel.org>
Date: Fri, 25 Dec 2026 20:28:53 +0100
Subject: [PATCH v2 1/4] dt-bindings: power: supply: qcom,pmi8998-charger:
 Add DCIN plugin interrupt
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
Message-Id: <20261225-smbx-dcin-v2-1-fc07f2c9d1ab@ixit.cz>
References: <20261225-smbx-dcin-v2-0-fc07f2c9d1ab@ixit.cz>
In-Reply-To: <20261225-smbx-dcin-v2-0-fc07f2c9d1ab@ixit.cz>
To: Casey Connolly <casey.connolly@linaro.org>, 
 Sebastian Reichel <sre@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org, 
 devicetree@vger.kernel.org, phone-devel@vger.kernel.org, 
 David Heidelberg <david@ixit.cz>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1391; i=david@ixit.cz;
 h=from:subject:message-id;
 bh=FEqewDOaNvZJbbR4j/1cfI9axsDj/53PqpWIcf59rUs=;
 b=owEBbQKS/ZANAwAIAWACP8TTSSByAcsmYgBrLsP375jhZObnpgk8vdIUqv6n+YJRtPx8eHH4C
 od089ZY8HiJAjMEAAEIAB0WIQTXegnP7twrvVOnBHRgAj/E00kgcgUCay7D9wAKCRBgAj/E00kg
 cjLXD/4lyuy4PGrWeidUqIKkEm/5xepEvBnKGIBOrfBkTAUjKesD/fLf5Bo/Ce2mXozXS8YrPG3
 svuxqNG5dcoJMU5UpI9XQqZXMDm7489t63MEb+NGIQ0+tEvVz+QwBtujH96SRo85BtRRsP7/Pd/
 OXuJbhz5UA6lWP8gajDCQOaZ+byYR0ZYDxHrZuUNL4JJglY/3FLUMG3T0jmBYXA78vI5crM3VTR
 pmLnv2vVrz/u+Pu74js1eY2oBOO61eP0u0iD0FNOBEkUZHbL26DKQHg+xfu/kv9UgbouWDqLzYK
 FhcuflICWIWvKBD8oGQCTM7ostdrOzLk7O7Uo55dN4K4UZV75aZbXJsMpeH4ub7yhp3obKdLEOV
 o9TFKsVuzAqBzBdJuktaVy2Ao/vxXSuuvafYaPkRjgMiCnuKKnq1DiKvARc/D9enLN8fOGAwGob
 FeUjSJptMGVdoeQX3vcC5wYAKZ7g1rgkdTM+fCIqzBKc9BAGe7XQhuHoc+FXD/2C2IF+k/eD2z7
 rOaENafijJ0z6Yk1eP3heVknfT9IhRMTuYya9JRRMg6hGpu3uEKeQH6yoOn3ERD+ggWr4ki02rE
 0mPW+T/e5SNvYyT/d+KB2dmpXEO3nPANrQ2aCUBkQK1vI9ZrGjnzCXNLUUMa79Kdq+KA11rZFKU
 M5mM81XSVP+PZbg==
X-Developer-Key: i=david@ixit.cz; a=openpgp;
 fpr=D77A09CFEEDC2BBD53A7047460023FC4D3492072
X-Endpoint-Received: by B4 Relay for david@ixit.cz/default with auth_id=355
X-Original-From: David Heidelberg <david@ixit.cz>
Reply-To: david@ixit.cz
Content-Transfer-Encoding: 7bit

From: David Heidelberg <david@ixit.cz>

The SMB2 charger has a second DCIN input, which boards with a wireless
power receiver use. Allow describing its plug-in interrupt so the
driver can react to it.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: David Heidelberg <david@ixit.cz>
---
 .../devicetree/bindings/power/supply/qcom,pmi8998-charger.yaml         | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/power/supply/qcom,pmi8998-charger.yaml b/Documentation/devicetree/bindings/power/supply/qcom,pmi8998-charger.yaml
index 7dfb0823ccbb3..8823117dc2ec4 100644
--- a/Documentation/devicetree/bindings/power/supply/qcom,pmi8998-charger.yaml
+++ b/Documentation/devicetree/bindings/power/supply/qcom,pmi8998-charger.yaml
@@ -15,26 +15,27 @@ properties:
       - qcom,pmi8998-charger
       - qcom,pm660-charger
 
   reg:
     maxItems: 1
 
   interrupts:
     minItems: 4
-    maxItems: 5
+    maxItems: 6
 
   interrupt-names:
     minItems: 4
     items:
       - const: usb-plugin
       - const: bat-ov
       - const: wdog-bark
       - const: usbin-icl-change
       - const: chg-state-change
+      - const: dcin-plugin
 
   io-channels:
     items:
       - description: USB in current in uA
       - description: USB in voltage in uV
 
   io-channel-names:
     items:

-- 
2.55.0


