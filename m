Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797175586;
	b=jQGF5LaiQnpdcF+4oLRQ+G/FMHXN8tXsQdhUS1Dcc35bGvkG11DyfDzjNQPFQio2BwDP
	 krbEZI3X3Rp37YyMzjT/SPRx3EzDRcVkvOIBEuVQ+F5FZgpgabgzGE/ek3hgOnfdhMgKZ
	 Mzc1Cck/iGuAQThICVcKOqtnSAXqrFqaz3cV4IABAS8MbIjzm1kv8BKbdwoK/5tUJjVtr
	 SQjn77Yh7324zgxiaIQQmlKV1ZYAFKFOzBBBpZRqx2ZG9FBZgMxlcODChlxJHeswAqV/b
	 XeNtXSVL43E76YLNJ0jKnT+jspdnPtFcVN4jSQ823RVsRHX3T60+NhQzOCnBMnARZCw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797175586;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=+AsC5XMFmBoqV46FwrQIUzrrn4kKXy/S+ospt18Grec=;
	b=nILYX91U5544Ek/DXdTgn5iovLdsSZoO+Ktrge77xFTs2FQBg7lzrkp9mlW8OM3I5OIm
	 kuhANNaxEfZr1xUCxo1bY0lQ1xMyQ0A2d/un7BRND4sMFoOHBxzFaM5i5pfRnDdKqGKjV
	 uMpKJ3xu24GUEpwUt9Ht4JimEfs3EQV5HULYpFtHOY7w+0+MBQgBqrwFxDpILVXcRvqEu
	 ZhIWkgmw7ecHUNyDQzj1rjWuF2nLN7kDr/6wi19KfQS3sRuOvcg9njt+NJRkOHpfXpVLh
	 4Vyk+o39ellOCFQM9yNcSHnv016tfm5vwWY1jR2uc5WrfDI7LYubzPDf8+FPnEgMOrQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WM+qd4sF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6E9A606A327;
	Sun, 13 Dec 2026 15:26:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WM+qd4sF
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797175585;
	b=n9OCTftwOblzA3l1sHl5Cz0vy85mZcv2J0sFf4CpMAv/9KybVghVFYB/cTQxK/vC53Wn
	 jk9p/gga4RdFT2F5xO7SmWKoKjHnaGEVHE5a76hj52BFelFpI645MSsIexq3G+cDY3QE8
	 KSu2eX6LV4i2AEuzrofrOvO2diwmlaDnzXrgHvanVb90KDPOwxJVbtbx8Y1VnTpDcri37
	 HZ7teGB5Nakno2SgRC2uaDFvnHJ20tyqgcKvKphUOOn1QBHSwPMDugLXrwEqthhEeXkun
	 OhD2zq1Uk8TjOyadlkcJUDh6u9+clgjCf2thJy34rAfV+clRSJe2e57fvHC+Ggaqp4g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797175585;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=+AsC5XMFmBoqV46FwrQIUzrrn4kKXy/S+ospt18Grec=;
	b=TngdtO1ZwqYqh/2dvejhLQXtEzaiiO4q+8fwfMs28LO+A/V2qsdTvNK9hnGa6QLowGAt
	 d3bkxL/fHIZjBbfLw7vc2ivcNglA9/OKzb4rRiMnzZfmeyw3eYplvLAhZ16QGrntLL2bP
	 Zf+g/5uLOrbh7Mkjla8sRw6JaEjSWIS3/pnsIZkjjTYfLkg5gdJv/9cTWhPmAc2fJpIOk
	 upjs9fY47rX58LfabbyMjcYCOIqynRO9hgGaFa8qjbL7dqCnUYWemvb31OHtNK7mXDhEJ
	 YaSPjqPUMjvd+oGYKfzi53gzoWlWgctD1Jbok8LJmU1yE3bbu4JY6L9Pn2bkgh0MSpg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1FE521F01562;
	Sun, 13 Dec 2026 15:26:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797175585;
	bh=+AsC5XMFmBoqV46FwrQIUzrrn4kKXy/S+ospt18Grec=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=WM+qd4sF+rSy+KIUEnS7rCMgMQ0szNaix4FukVPF5yB0jGjQxgQ0KqOzI3y7Be+xo
	 oLBJl7Ha02WQhoh1CcpXtZvaBcttWTe12bp3pNia14H17G9kmL6qoXjzL9MIt0+K3/
	 3t2rxuvjhPYfoSLu4uPZvWI6YX5xFAtvDBXfJ11EIZBaIRcErv+25gHKdOMO2OuhwN
	 p38PkeYfSxMyWIcyXSi0oepe6KqW3N33GvbICmdsHzroaxikUx8UDhWMZ4orsvf1OC
	 JoQCj8hFObW9RqOJx5wqnDAx79C2MFUnXeh1XSsOHn/bdAKsyacNDp8Ea2Fb+zSFna
	 g6U4jAytzRBsg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A44395353B;
	Sun, 13 Dec 2026 15:26:24 +0000 (UTC)
From: Ben Grisdale via B4 Relay <devnull+bengris32.protonmail.ch@kernel.org>
Date: Sun, 13 Dec 2026 15:26:09 +0000
Subject: [PATCH 1/5] dt-bindings: power: Add MediaTek MT6797 power domain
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
Message-Id: <20261213-mt6797-power-domains-v1-1-2bb5854f6ed2@protonmail.ch>
References: <20261213-mt6797-power-domains-v1-0-2bb5854f6ed2@protonmail.ch>
In-Reply-To: <20261213-mt6797-power-domains-v1-0-2bb5854f6ed2@protonmail.ch>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Lee Jones <lee@kernel.org>, Ulf Hansson <ulfh@kernel.org>
Cc: Matthias Brugger <mbrugger@suse.com>, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, mfd@lists.linux.dev, 
 linux-pm@vger.kernel.org, Ben Grisdale <bengris32@protonmail.ch>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797175583; l=926;
 i=bengris32@protonmail.ch; s=20261018; h=from:subject:message-id;
 bh=oSwsQ9LKQ7cBkrXacXoSGmf8MsxxO2khGryu8IpJkQ8=;
 b=C0dxKLRdA2DUISBlbbU7cie9PIKOwCQ2sNs3qO/zyrBpN3UgGSIhRwXYari/RsA4dAfgi0bhM
 sFEMkAqBEz8DaBse+lgOgn9DvzFNVM9cW60LQazQRBmlGXUM7AjWBNg
X-Developer-Key: i=bengris32@protonmail.ch; a=ed25519;
 pk=4ewFRC2yNph/tXokHVzIDlgOA9Hxecf1AlBuD4eOnaU=
X-Endpoint-Received: by B4 Relay for bengris32@protonmail.ch/20261018 with
 auth_id=1233
X-Original-From: Ben Grisdale <bengris32@protonmail.ch>
Reply-To: bengris32@protonmail.ch
Content-Transfer-Encoding: 7bit

From: Ben Grisdale <bengris32@protonmail.ch>

Add a compatible for the power domain controller of the MediaTek MT6797
SoC.

Signed-off-by: Ben Grisdale <bengris32@protonmail.ch>
---
 Documentation/devicetree/bindings/power/mediatek,power-controller.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/power/mediatek,power-controller.yaml b/Documentation/devicetree/bindings/power/mediatek,power-controller.yaml
index d03e4a925163..5a8509b0293c 100644
--- a/Documentation/devicetree/bindings/power/mediatek,power-controller.yaml
+++ b/Documentation/devicetree/bindings/power/mediatek,power-controller.yaml
@@ -25,6 +25,7 @@ properties:
     enum:
       - mediatek,mt6735-power-controller
       - mediatek,mt6795-power-controller
+      - mediatek,mt6797-power-controller
       - mediatek,mt6858-power-controller
       - mediatek,mt6893-power-controller
       - mediatek,mt8167-power-controller

-- 
2.56.0


