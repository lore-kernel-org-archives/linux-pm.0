Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798175233;
	b=gdcYdKeFfG+noblthNrr/xwJDTEZJPaIfEKtK4UP33ak4vZzCMYgPBiNc5lbBwJ2sEuU
	 8nx+95LR/BbIrIMsK4FOqf/gLyhfgE3r30zfl7NgULsKI5osDi4isRPdVHTZEZIwquyQC
	 VYLIAcfiy6VVFYcy757GfStIdBzPqvaANK4KbIix0he4z8eeFQLjGGudWlUyn3OsFnAAr
	 o3LSATczZISUbkns44IiwVKRbvf5VOC3BMI6GXNXcTXfnMq4hkHkv9g/tjV1gGy8c7uw+
	 KEOmFPZxQmtrBP5w3XfrMHg5xn7qXeiV2ziJFb4T6sLHvbEyDF55QoJc0/djt5UFOug==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798175233;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=BsBRok8T+Lwv+tt7E1xXCfLsDb3vSeTwc/W9pHcLYCE=;
	b=vsiZg6lXWybZCzL6XS7t+DwYYtpbySjrV68MZrUPurG5XXl2mQDekEYg5687IbNUbQ6e
	 CxPSCT/AM2FALsHLgxGxtPfk5qtUWSxCR36DHnlNeJ48klQVPf8jn2Y3y2QXCAmHBA6B6
	 bxSrlu61RuDyV3IpfeCJwHGEujJTqsUhOTlcrKhBFd9JGj1RlTWi483hje8hDFq4Nh/6t
	 MHNe09+OtqNlqtur35cm6TF1CI1jOMFuCUZi8yx6TRYFUcXk5ssXqNfQ3a189zlyKcc7s
	 FpEdAWemE8olv1++9fbuNo0IASdrtycQvvszFpVSz3p2kMkiHCGPa5ZrWbrroiN7/Vg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lA4vD5MP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DA5B606A31F;
	Fri, 25 Dec 2026 05:07:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lA4vD5MP
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798175232;
	b=SSLfm2gZqWVh8/TVdsPTZ7fkQLm9t734zwypW/1dr+astiypL405MQPe5AcEawKy9ljd
	 DJxGvlU3nwnJjraXDwMiax+kaF0185rNBt4oKNfDDwVrhKsOq0R11bXhCr4SqTJ3wSAh/
	 HDHpXeYab6CcNCUZJkK5VWpcdNr/TD9yNuBctIe4ZsNbywgNlb5psrol5vbDswBESLJ+F
	 6p4zX/cLoAQF6vFW/LNXZHUoIgBCUxmvvDsbOsf4WWxCm1CIIOX1F4ocOZI2HwsdtkYcf
	 JWIIBI5Bhts98NU/72wnrLdYKzqGv18ZyW5PWoJrVt/OJK7zkots8O3+9UfJW1inUmA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798175232;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=BsBRok8T+Lwv+tt7E1xXCfLsDb3vSeTwc/W9pHcLYCE=;
	b=jLBq/gh7lXStB10K/piQE/bnNX4hzbi/gnEvDbz27WWCQYm8rBZtzezgSKYqJLu91We2
	 41d4Sz28vIhbWTVDLFVZuRTFTXg7EgTwW3SQBK8xIjMn1T/8t/eWjx2LtQqhOsS440dng
	 YCpA8tZZJv+Xilz1Pz2+dPxxihVj+mpo8RMQ6wuwaFFjFOWUnqW9Hg4yfduNHgPJYKYVQ
	 k8JvDcsvP/OtJsvD8N3Yp4dFM1EBOYx6C0CFoD7u7FPJgafABEQG/g44Uu/5GuINL0wuy
	 Qhm+9TuDDdIQMVv9/QS55+SMCtaTN7Yi878Lcjaot5UlR7u7DvARazBySSrml4N1xZg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 619F81F000DB;
	Fri, 25 Dec 2026 05:07:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798175232;
	bh=BsBRok8T+Lwv+tt7E1xXCfLsDb3vSeTwc/W9pHcLYCE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=lA4vD5MPwfFo30R0FzLJxmRPlVLvphi/j4wm6O335AK5EDfm+26d8xotqqL/uv3+Y
	 +diTvw6NDee0q921/SucEpUEwH8hL/xs1SOQpL3TTMqWQbLtwJv/KK6f0tXFWurHWD
	 OrtW+xmoVLBcRz1UL+ftGdGU0vDaXcQRjjpW1OegsivBLPFxYcE4Tx22bisxtmdkxa
	 Y2YHlJt4mtuM0IYqYMqfLiKeho+1s7/uP0Zz9SRXVggfXzunywAy6TmpJ2VQuSdKJw
	 HzjtETl4U770mBxlWwjZWB61jW3d+qsuZbOMANVyuhwN9ckuAqzaIjW7aKBijLI0B2
	 JuIxk7jgDpZgQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D995157840;
	Fri, 25 Dec 2026 05:07:11 +0000 (UTC)
From: David Heidelberg via B4 Relay <devnull+david.ixit.cz@kernel.org>
Date: Fri, 25 Dec 2026 06:07:08 +0100
Subject: [PATCH 1/3] dt-bindings: power: supply: qcom,pmi8998-charger: Add
 DCIN plugin interrupt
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
Message-Id: <20261225-smbx-dcin-v1-1-c20bc0c253cd@ixit.cz>
References: <20261225-smbx-dcin-v1-0-c20bc0c253cd@ixit.cz>
In-Reply-To: <20261225-smbx-dcin-v1-0-c20bc0c253cd@ixit.cz>
To: Casey Connolly <casey.connolly@linaro.org>, 
 Sebastian Reichel <sre@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org, 
 devicetree@vger.kernel.org, phone-devel@vger.kernel.org, 
 David Heidelberg <david@ixit.cz>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1318; i=david@ixit.cz;
 h=from:subject:message-id;
 bh=YKHDpOtDD1HzMkv0T3kkbG3W5kivG37qyK8g/D8fos8=;
 b=owEBbQKS/ZANAwAIAWACP8TTSSByAcsmYgBrLfn+DccR4l55wmMSzl+1HUY7e9v6+ivSYJvpt
 yVq5MvdYDmJAjMEAAEIAB0WIQTXegnP7twrvVOnBHRgAj/E00kgcgUCay35/gAKCRBgAj/E00kg
 cg2kD/0RYedWsy3hx0SXLn+m6w+ECQsjU1kZH0fuHzCtC0vlWoR6hI4qpKCtH0+5Gk+I7RAUN+D
 TKLy3HBNUGO2lQCKfEu/OpY/+kkjylo10qY3WYZdW4+IFyUqYC/bFK6SEtjPnOfyhTV1cA6HmN9
 9d2wcQl2SKwjUZNCMIiIy1uH80ecHfr8nFGZPIDTqtus4/D43t4uZQO43bvjE9AsacRts0F98VH
 E0vE95ZVicKfLJVbPkSHwnB3y1tm9nVOzxI8oIwP0ArbUYHuoL5x/CLjsZn1U3TlhSa14PrXzXW
 uM1D385PsxQHbKwtq2hTPQKKN7JTKeCQ47ImLd3qTw2AIG+9uw8M5J95hOpWzBALijp8c1SuZiy
 9YkOF+c/N1OZU7rC3fdYO4KSUlp85WTyUmMIAqTvaowObIcQ60dGdv2340O9YfJ4vJjyeNoS5iQ
 y2Z4lvGF7aOlyU1SnEVjheV7zMD2CYgnQxHUm+sfk7RRJEzRAVEISC0QHQea8kelk7Cnh0yUrAV
 bml17YI6Al9AsTYCEMv9DxbLRbYUk331Tndh3XAUZMD92JKxqQ4Iwfa9BCm6YlQOhw3fsFiVE72
 OK4eqlK0K+fQuHFI6Wtd3U0w1Ca2s64GvD6Z2HW62r8ke8Tu6UVnxmWva4zg0SMsT2ekiTBj25A
 BjrQ6LL0Y7wc1gg==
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


