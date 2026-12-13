Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797150840;
	b=0VNfn5ARlp/AOCyegL9+NWPyZJP2WNOJqSRSo6yhQc7bd9KvP4dbH4os5BkXUXXPbVFn
	 sc7vgeAswPsZhP5z3ROR9xrdwB9r8gTrJWxK3Juq9pK8C788p5q45AQxFfKd30KPwgtZM
	 eiC7E+glRruxfjhM8Bk0cwwGxRs76gA76uj5AB/mGRHXrgJ7PTMD2nIOINvxwMCsxY+My
	 MP+XtjJFM/qd/ZOcYo+cnwAn0vKEi6BFHsW31zCjaLRUUy+0OFB2+ENPv9ol3E5fDak3m
	 RKaj5w7nyEvd1gVI0vu7HO8jfLUl/vym1xzdo/pBOZNTyVDlELyBXYvnH6HSJhT8ygA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797150840;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=T4afghdeb4oGkn/j6ZBoA79lm1r+Cz89z+4fvQK3AnM=;
	b=0nDrBpuk1eTPP5/CtGw+/4oTndDJmQuVflrfGdgJktO3NnyprBfJehgyH6NAzJ53q3AY
	 jEzhw8ELs6WyKU11EV1dFUKgcSJ3nUai1RDrprOt5NVDGCLyEagko1eSE/Va4j9nBgv7e
	 lKV+vgwz+cvW40xvIXsIXLYbZRcvAY1taZgixyVxP4rv0ye7pjKC0ZrjymUz0Ha39Zlo3
	 PHwjNR1KoQCe2zC6CnlrZPNWtSVWjaDoFx1zQDkghoqENQnOE997s2Oe624l0O+yFwunX
	 dnU+auHNJuDYpL4TFpMiuxtOKNptHaSrTRUL31jkUGZpyt7Vdfx8LHCSysn5JHsODZA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f0cckJTJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6748360722C1;
	Sun, 13 Dec 2026 08:34:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f0cckJTJ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797150839;
	b=pupLPYY5kUKFbTVJjRfOYz6cust18596c15qj42vfPiL7JdrhCPsvKpziHrYY6uVnPJt
	 eLQslfNoxcE3CfdzGDAbPv6rM+tkS5pi8GtjKXNtE+59Tq2QzKfUKSGHgO7epPEKESvKn
	 SG0ne8SHCMNFRlsX0hAVNaYIJWsrU7eSo7pSdZsSnY81vs77XOMkEuNfuM+WIKpmcI1ns
	 9jfYMJEnvbPnlh4UUUtEoi466zxwY5R3cuIzqTb6pTcBPsF1RMRSsW7qCLc1ffW5zWi5S
	 XaobAleXe7ek+qoRt2sqERVhMyvx+nxGZJ8RsnP9Mf0wSeC/w3OS1Eb0lvfvhrRoCZA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797150839;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=T4afghdeb4oGkn/j6ZBoA79lm1r+Cz89z+4fvQK3AnM=;
	b=0D9Hs0i+bt6JWJ254lXD09XUcLGfYk8TpUhQ6I1VUUM0XycGs1Y1tSnK8eJRg5ATM2IZ
	 mA2l/pnkoD0Sk8f4jJfuLNaBBbmaYERpMWuvdE2jJm6E05uBn4WwVye0EDmgdxz1f5rry
	 qOWbQFWu4RwvfFy+C6shs3Ykaxe1jgqnpXp/5aUgK7QnVujr2YOihYogsWg+Tuc+/4ku9
	 F1t5M3SPnvrvJZolLibCy5DSPi3EtBfpDXVmVeEuiruFlTtKha2egjsD7aduy1cBCADjM
	 MSgIfZFws/lqNiPGaRxXEDYm5BUauprtBUkuQxebpn8ZnOhRiQaVV7Vc6w8HUZD+0iA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 41A651F01562;
	Sun, 13 Dec 2026 08:33:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797150839;
	bh=T4afghdeb4oGkn/j6ZBoA79lm1r+Cz89z+4fvQK3AnM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=f0cckJTJCTkh2OYDdVS1uP+K9paIF22tDYYtmHo1KTcWwEqivCouTa/VD3NzuwlxX
	 G8LFc1JTN4La2/ArEr2St3kXyD9u426emC21KfTbZ5JMIVWYSg4Trm8h7pTUzvGIZr
	 TOFliRyib7epjyXMUezzHh8xWSzAQXme1bUSVfuJ8hlEGbBmLWIX2jbWIYTiMMHrrx
	 I201rvOJkg24ou7w9uUTgJqLksdlO5X3BIKCx7PqdEXj/GBooYLJ5gvgTUutQswHwU
	 GlVy3ZGXC9aU1O/HT6dWF1byk7p50HqTv0ViZjdykqXvPguUlgxpVCT1BmJ7tIQG6U
	 7NjpINc63SPcw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C45895330B;
	Sun, 13 Dec 2026 08:33:58 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Sun, 13 Dec 2026 14:03:58 +0530
Subject: [PATCH 2/5] dt-bindings: thermal: generic-adc-thermal: Allow
 #io-channel-cells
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
Message-Id: <20261213-aries-thermal-v1-2-0629a8ab2e4b@yahoo.com>
References: <20261213-aries-thermal-v1-0-0629a8ab2e4b@yahoo.com>
In-Reply-To: <20261213-aries-thermal-v1-0-0629a8ab2e4b@yahoo.com>
To: "Rafael J. Wysocki" <rafael@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Balsam CHIHI <bchihi@baylibre.com>, Laxman Dewangan <ldewangan@nvidia.com>
Cc: linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, phone-devel@vger.kernel.org, 
 Venkat Yadlapati <venkat.yadlapati@yahoo.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797150837; l=1063;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=Tou4ixmMgAxmjhtVi5Gu1MVNlc0O1iQT/5CK5J7Ab+w=;
 b=u4fxQcWixQRZnIDti4XBuoFA2Rif0RO+cGJ6WfNWyxUGevVb73FddPGVoRLG4YLCK3/cKIg1k
 TkCknCCHOfMCFuNv1p0aHpinZu34j+ATCMdP9QAqe4euTkiUNlNsvXM
X-Developer-Key: i=venkat.yadlapati@yahoo.com; a=ed25519;
 pk=e8KStCtEMvUP1Se/riB/KVnDAQFEVR2Dw2PcuA8/eME=
X-Endpoint-Received: by B4 Relay for venkat.yadlapati@yahoo.com/20261023
 with auth_id=1303
X-Original-From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Reply-To: venkat.yadlapati@yahoo.com
Content-Transfer-Encoding: 7bit

From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

The generic ADC thermal driver registers an IIO device exposing the
temperature it computes, so other devices can consume it through
io-channels. Its nodes then need #io-channel-cells, which the binding
doesn't allow yet.

On the OnePlus Pad, this is how a charger can read the temperature of
the USB connector NTCs, to stop fast charging when it gets too hot.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
 Documentation/devicetree/bindings/thermal/generic-adc-thermal.yaml | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/Documentation/devicetree/bindings/thermal/generic-adc-thermal.yaml b/Documentation/devicetree/bindings/thermal/generic-adc-thermal.yaml
index 12e6418dc24d..f93efb773f59 100644
--- a/Documentation/devicetree/bindings/thermal/generic-adc-thermal.yaml
+++ b/Documentation/devicetree/bindings/thermal/generic-adc-thermal.yaml
@@ -24,6 +24,9 @@ properties:
   '#thermal-sensor-cells':
     const: 0
 
+  '#io-channel-cells':
+    const: 0
+
   io-channels:
     maxItems: 1
 

-- 
2.56.1


