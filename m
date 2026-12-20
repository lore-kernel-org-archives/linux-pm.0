Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797757858;
	b=WH/ZNlRccXGHdzk/w5xSMdQHkDnx0Yp+bq5qCC/iBAX7TXXZX8mNCy7VqNd80ZHDK7JR
	 qHO8bAz1y2KNH4a6Jy96SHSLiIckfWWZdlaASR4ClQgqrBdyN04yZZirNWk6xXTFL5jkJ
	 ChwGiW24bflzPwFAVPcMgmb6eaKkz61/H6guR5fnlzYewYhCMhe2oiPwwkd1iOC/mexAk
	 Ru7ri9sNokbnP8bJgW9GVeOokpwE0DMYyK9UWHQJZ0WJwpyTgevSksCuDaaLk0IhChrxM
	 iNp1o9CTVai/JHNF4YUj6s9lpx3Np0nke6QmzUEO757AeQ/+ztZt2W4xQyrtEvt/GNw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797757858;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=d3EQ7BRAgNXmW9PBrYN3Hso3R/ILpB+a3N06PJa7bnU=;
	b=rOcdFskDzVcaeTBtC8lKqm8iliGgBbswfd+aBzlEUYJqiFxbGxiOEGz8RKB6umi7YoJ4
	 WmGprcQu7R/mdt6q76V6RBMo8+Kzcg1UCN50miuVoQbQvLImYz4pGeemEA1PtBqebxeFx
	 1BAXKTNO7GIyVi8aspfEYE9dga89kRpu9/wOOPe5ZkQcXE3cURHff/Rj3lV5iquGyh4g3
	 ynHQ/zQnXRmsedKee7uKuZMEATn0benzpkYPQFHCqKeK6lCwpryhU9aUsi35EjxgkMqT7
	 2YbVUSIwfJQkLV9gYBeLtvZxuyAUlNFh817P2SvpikZcjpZeelzRd/N0N7tmER1/EmA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nzEFd567;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFB69606A6A0;
	Sun, 20 Dec 2026 09:10:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nzEFd567
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797757857;
	b=0PLajYdr+8d11LmfF1dbYerWawyedsS0iUK5Ej68Pcdc/Ab+zJ1uUKJayTX8R18lLiQz
	 xms2lg0lpkKPfVeoshCiD4qlxxm34D8pUnfbEf6Y7C1wc+5/uFLRfTenPKiQ7KsfeOwqg
	 in3vzqbtSD2NC76T5YwwwAOR1lvbhJhzHE8J8foha13D17X16ZkdM7jY66adoGHley99q
	 GPGox/+DYYaReln55Ay2HzLUizHIuKtxrmDYNZWmMkV6cialsANoHx2sx+m5i/23cRSfY
	 185iSh1+zG1ur4Bur9WQP2f2eSB4R9t0UCluxRrfIM9HkydSy9bZGvfVAG7mgV+o9vA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797757857;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=d3EQ7BRAgNXmW9PBrYN3Hso3R/ILpB+a3N06PJa7bnU=;
	b=B/M4Boj4ia8O0cMTldc8kW3g7y6jWeTTBQH95VSb+gg3EZwkDmuxgVuL8pQuquj/4YOC
	 JH0VUe9CjQ5OGbc0cTrxREY141/L+5Na5OqkDdXt/dUt1JlPpOTqJq2OEcOYs1R62PktA
	 oJpSs6t9wlzIcXcoAUe6fH8R6IiKvT66wVdIo8lWNMNkRbW419n38GAa8d18bs78OCWhz
	 rOt6PFYY3kukZ5pQ/Xe9GUeIjOzqQLBVs2DPNoW8rq4JsB7CCF6WGMzaspjxC5V5zfT7C
	 XWtcp6jRsFG3jiaGVlscjj1gYpntLP1N/43MPSiVZnhym5YxqIGFr9xxxpWpFbknNrg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3CA6A1F000E4;
	Sun, 20 Dec 2026 09:10:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797757857;
	bh=d3EQ7BRAgNXmW9PBrYN3Hso3R/ILpB+a3N06PJa7bnU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=nzEFd567ZsQ1jUiLArlIQ/o589DEdFWmSN2wNzvOndsu6Wi36Qsvnau31640L+x/T
	 mB3rmysENOGcBBQe2pbAw3VeA8tWZ1zvWDSkSOzlkWagRIVjYOkOm11PLpJFv7/1y3
	 xb0tZIsk5RyAkV7/7Ax7Yb/5Q1ENgMIftN5xOH2DpyekZlI6zCc6FJbJ8aNKaP62sM
	 jcBWBkJWHUuoYvg2GIh45x+gtnNaUBQjLo86ZlQOVLHTjHtTmjFaLJfqQoUCnWql2H
	 vaPyQ5kDUpeJy/Dhz3/hvuklW9teanBXl2K3x9nGJLxoveEmNJGrXHlSvN60Y/tWMt
	 GfBV6w6lv50Eg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id BE74C55C32;
	Sun, 20 Dec 2026 09:10:56 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Date: Sun, 20 Dec 2026 09:10:56 +0000
Subject: [PATCH 1/2] dt-bindings: mfd: maxim,max77843: Describe the charger
 child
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
Message-Id: <20261220-power-supply-max77843-charger-v1-1-693fe7c64583@gmail.com>
References: <20261220-power-supply-max77843-charger-v1-0-693fe7c64583@gmail.com>
In-Reply-To: <20261220-power-supply-max77843-charger-v1-0-693fe7c64583@gmail.com>
To: lee@kernel.org, sre@kernel.org, conor+dt@kernel.org, 
 cw00.choi@samsung.com, robh@kernel.org, krzk@kernel.org
Cc: linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-samsung-soc@vger.kernel.org, linux-kernel@vger.kernel.org, 
 mfd@lists.linux.dev
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797757855; l=1391;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=Ha00IH0mQY62h16OW8amV8NlZ2wrnk3QIs9qsLciMzs=;
 b=rLGC+pR6dzoSfmZwzdgvRU5hbCAuH2VgMASdgG+r2pqR5kYwRG3w3knPagpU9Uzp5UaNh2Fqe
 1Va29aRtRXxDmsvqqceYmUk7DttLe493MeQunMNfrYgE+YT4Il4IogL
X-Developer-Key: i=jiangtianyou189@gmail.com; a=ed25519;
 pk=4uLehdKTyYvyZDq7e33C2k5cY7Jo95krjI//yU5NOKo=
X-Endpoint-Received: by B4 Relay for jiangtianyou189@gmail.com/default with
 auth_id=1914
X-Original-From: Jiang Tianyou <jiangtianyou189@gmail.com>
Reply-To: jiangtianyou189@gmail.com
Content-Transfer-Encoding: 7bit

From: Jiang Tianyou <jiangtianyou189@gmail.com>

Document the optional wired charger node separately from the CHARGER
current regulator. Use the existing MFD cell compatible and common power
supply binding.

Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
---
 .../devicetree/bindings/mfd/maxim,max77843.yaml        | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/Documentation/devicetree/bindings/mfd/maxim,max77843.yaml b/Documentation/devicetree/bindings/mfd/maxim,max77843.yaml
index 2e2a2a8..d38a5f0 100644
--- a/Documentation/devicetree/bindings/mfd/maxim,max77843.yaml
+++ b/Documentation/devicetree/bindings/mfd/maxim,max77843.yaml
@@ -27,6 +27,20 @@ properties:
   reg:
     maxItems: 1
 
+  charger:
+    type: object
+    $ref: /schemas/power/supply/power-supply.yaml#
+    unevaluatedProperties: false
+    description:
+      Wired charger sub-device of the MAX77843 PMIC.
+
+    properties:
+      compatible:
+        const: maxim,max77843-charger
+
+    required:
+      - compatible
+
   extcon:
     $ref: /schemas/extcon/maxim,max77843.yaml
 
@@ -72,6 +86,10 @@ examples:
             interrupts = <5 IRQ_TYPE_EDGE_FALLING>;
             reg = <0x66>;
 
+            charger {
+                compatible = "maxim,max77843-charger";
+            };
+
             extcon {
                 compatible = "maxim,max77843-muic";
 

-- 
2.56.1


