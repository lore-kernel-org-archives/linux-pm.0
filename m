Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797992395;
	b=YcUU4ac0W9CSayoaS5dhHr+8EsNW+WEdDkv6ccogTuhr00TXEKXN2Y7Xr6TJe0HJd+sm
	 wz+HsrdKv5zVH0/96uMSWqeswzwwxkYVZroagiXIkxPPw803JnBcsRISsV/SousP3+hDZ
	 6bPtQnPXZK10NzAdrXWBb8ZGyxH9n9B06DtEJi7Yet4V1OXSr8Nh2megd/5FLH+wfeirE
	 AfAgEZmCHYfu057CJLZPHJBX5yAD2erAeNHuSIALV8jdQYKR5IwGZAxxtHr7EC2JOC1nH
	 w96Nni/Tazap9Ce9JB+uyB87X3eFlZJ0FsNZNriMuklz+mY+FSyWaivP78dIgXU4Xsw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797992395;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=UYZ7DWG22uSvUZD4soQau+tkHy5WI2TDITSnCiI+jCo=;
	b=OUM9mE6HWOZ+IHnKjw7JMbLvpjO3kF8Ysq7ZmI+nvU80nyBnkMVnxlKFeb1WsmsLss8H
	 jLPSNXTvlvKjiKDSCWEjk+lQc8FWOYpQAmVeKemGcJaWBc4AtzmcuiFvOD4zNfAQCm6fS
	 2HLCEEvwn1q2zrjHgA9VdVTe9voI9/bc6qeh7dYackCavQH9VWgPpbkeSJ6lokf0XDpEy
	 86eyArJvXP44tjik4XUGdnfyJqHdwQvf4ZKA0wye4/tkBlaMUMutnWtrXxVD17LfZCcQA
	 FmkxKzG3NE4W9Rjq47yev+OVPz7QD+eERV9hcWH0n4KDq9iTnlZI1QObcltGNHFZgDw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ovwYZIQS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD40A606A33D;
	Wed, 23 Dec 2026 02:19:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ovwYZIQS
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797992395;
	b=wPn4MJoI5cboUFbQJ5cvDE9UWZnGvCbTEu7rSaUkNqnS+Qilp5N3l8tWEIR8gWX62Q/m
	 JaTA+pOhOrbqbj/3//j08mllEuMZbCw3C4QmwMbazJrnrILZX6bMA3vbMR/dTtVaM9k00
	 UvIRqOHMULLQEXZT0yhyy+pFBRvQHlMhw37Ljc7Kc5dxq3dCIo0C/mdVzYS1X7Z5T8ZxA
	 D8dFlicUbk5HWyO/j+TR0oTFOg9zR0gDqmDw1kGEat2gcPRgQc2ZNoUp1GjGMAx5oKzwq
	 IhGggVRYS6WzXPm95ohRu6BRhRJcc+ZX4PTa1IJ3sj9oPwWtWxiVuMlzkhi/84wBhBA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797992395;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=UYZ7DWG22uSvUZD4soQau+tkHy5WI2TDITSnCiI+jCo=;
	b=ZXtFzmTokaAv6ltfaOTzRdiw+duFRnSorMhtMhHhkYafzcJNVuU7w9oLJPu7riGv6ciO
	 SsK9axPajvSrerHkLX9LM8mORiI/bSEmBRWCKEUELYgcEk0ERf2cGaThUMKHo9WgTNdfp
	 h/BiK3dIXHdKvs1pTU5NeftPsfaNQEKtL7cuD9vbJtZaz/V7qwuNvitRu3yp2BIsfD/KP
	 6CtZK2If6BiH69TFsTyfg7KN/oqb6aDYB2WOfJGKp/LNl7JPhTmi0QVW+qgB2J0G11iBL
	 WyWzfNzenev3nTAkCVB41+efFW0rCH5vccbEZE+tdjLMQ1M+0vBO3sHwAO2x/jVPkFQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 854701F000DA;
	Wed, 23 Dec 2026 02:19:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797992395;
	bh=UYZ7DWG22uSvUZD4soQau+tkHy5WI2TDITSnCiI+jCo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ovwYZIQSHrhKidVRMPKxVl0S7OpcFFYPBG4lHEvd+4XOzACyCUnjtqBs7POTTWHV3
	 JOzHIdgDGLzImivcZTIWOh7r8Hr2slP8rASWxsSkjjQdbi+Y1zkO3K/xmor+XgUVes
	 nmbsQ3k11N0Y8D3LKWJX68YWXZQLOq7urp1Df5xVuzxUHrbikwf0WqCOhHvy4jYBGh
	 Wz/SyTWaCWGDG+ZmvxhN5VKYIWVlTzOyLNOwgGa7LcXK4ZCz1qzZv9h4oULHjqlYo0
	 I+XzU3V+hfStotAbXo8pywEb6vNlemN2Ob+DPhMpcf7vWULQOW1SSP/ScATAVBtrul
	 sZA2xmy0bunFQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0FBEC56D33;
	Wed, 23 Dec 2026 02:19:54 +0000 (UTC)
From: Xianwei Zhao via B4 Relay <devnull+xianwei.zhao.amlogic.com@kernel.org>
Date: Wed, 23 Dec 2026 02:19:51 +0000
Subject: [PATCH v7 1/2] dt-bindings: thermal: amlogic: Add A9 thermal
 controller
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
Message-Id: <20261223-a9-thermal-v7-1-c0caca5835c9@amlogic.com>
References: <20261223-a9-thermal-v7-0-c0caca5835c9@amlogic.com>
In-Reply-To: <20261223-a9-thermal-v7-0-c0caca5835c9@amlogic.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797992392; l=1125;
 i=xianwei.zhao@amlogic.com; s=20251216; h=from:subject:message-id;
 bh=GjrKob31FA8QVoReKyvXs6DrTJSlzRoquIYpPrA3DFs=;
 b=AVhGGqZssAKPXLINJZSkXjqGdI02SWfRGDurZTuT2/3+YWTx7iIzGWE2NTngo/O1qYPmJ7HHe
 xM1riIpPk9mAAsX8FKFxlKi8DBDkF3D6QWoL+W/GY4yn4YvytOppWYJ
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
index d125e92742a0..5d443e5ce6dd 100644
--- a/Documentation/devicetree/bindings/thermal/amlogic,thermal.yaml
+++ b/Documentation/devicetree/bindings/thermal/amlogic,thermal.yaml
@@ -27,6 +27,7 @@ properties:
           - const: amlogic,t7-thermal
       - enum:
           - amlogic,a1-cpu-thermal
+          - amlogic,a9-thermal
           - amlogic,t7-thermal
 
   reg:
@@ -88,7 +89,9 @@ allOf:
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


