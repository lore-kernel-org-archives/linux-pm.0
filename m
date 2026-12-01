Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796156037;
	b=CLYFm9QRlJSpUr7Pdgd5vv4SIAeJXXWVZdBByVVNPWQrHJ6W+ErOd27oJ+Fgokj/tCYu
	 jhmsPISJ1gGQJdta3NpKr8wwg86E//dng0wt8mooG1R0kAkb/2qRi/CPB+OuACwTDHC14
	 DFQ4oqO0Pb9Bnom9Smw4/kGzJc45FSM5i4ro/qUaRTOvire07gAsXd0Ab+Oj1cG4RTTsS
	 Jz+v1SMaziDIEIXKS9Jo2UvgttfQNx03dD01vfJ2ppbxGt9fM+m+6MSjOqRjx5uHaYY0R
	 QQYvxxmy28PsoJgByPdAKGeXtBUMsCfOIiJWNRunblo5HWQ6QnZzTmypAuPeEhfcUMQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796156037;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=y8B3yYureNWw/gPn5TmCorzbaVWuAnwa7i0qf1DFZYY=;
	b=WqHWtLbFD91QVogSCaTlFcH33HPu16udMihhVnc3WibgYBC4gM9FjRGltg4sxUyPbMCG
	 ZQuIlP1CQwAo4kVbgVT9EzanfHiqTCQOEUU6vdNbDUQyIESnDg500IO4RIpUw3rMs6AqY
	 r2kHmSk3q3UVJdEh+kktUPkorEK3wS6LaHGrqylNnDkC99c7v4sBSPDrd6OXmoEBoa7IC
	 Hx+O3TIDtAsw71r85ZFL8pPELiN6CuYSCukJ4Prjqd/WbPDT15++ruRwcDnobbmhDSSAl
	 Vk03fRYTkIpduDaLG4/+aOz1HqFaAn2IIwGWBJWb6MAjUE8d1+WTMEAuy43W234Pi0A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fUofdeXa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2A73606A6AC;
	Tue,  1 Dec 2026 20:13:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fUofdeXa
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796156037;
	b=gLv0vkc7THaHteXvCBPg3/geerjR6cmnRh3VDbQWOe/FuBxeI7/7/N2xb7xCwxLOtK83
	 LVLvzc7QTlm7muXV8659r4LS8t+FvCngC89HgiYulT6c18rqKAFNSahQS1DN51Sgzqg5x
	 VnvyoeK0J8wjMzdAyOv+NShxXgSM/Vi4sm8x/ECdEWGi4B7KuFY7pOQCW/b0Gsx1vzIql
	 8sPx5XKUXgrkP6L3gLDpjFF+TkYAPwLfSBEYZBBnyBN8LulyTgr7GiBmVWEL6OtL4DRs5
	 sncyUif/WSPPzHZaxzk4FDHal+ra1fntHYWfInXkFqXxZ+1IfXn5bvSEwYhlYQmFyHQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796156037;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=y8B3yYureNWw/gPn5TmCorzbaVWuAnwa7i0qf1DFZYY=;
	b=y34jTzJzjR2LK1IDiQk9xFhWZli3t+8rH6Y3d2HLj6FmieJVZ2Cq0APJCZazHtMFA7Zt
	 QeocK2NfvWCBuTbV3UcUk6qzV8zvuc/Llj6XY2VeOv18aie1WYPdgIt/wE3Z5c9hnqoYW
	 MB59EqPw3SoOmZbOPAHFACKXfPFCO6H9m4JHxLzHOHS40iMGDp7rD4Lib9IzPmPmmNieA
	 Yr+bGDpsuXxFcGGTKzLqDph9zUUWIF3FQl4XUk9TL7RsPZpHphndFTNab1rFefxmWTPQE
	 N+Dc+HHwmQkiyWCcvV95Cip2FgQzNPUlToQOTWduTiJwTvmnmtYaQi9kO2fQJ6jGCsw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A46531F0089C;
	Tue,  1 Dec 2026 20:13:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796156037;
	bh=y8B3yYureNWw/gPn5TmCorzbaVWuAnwa7i0qf1DFZYY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=fUofdeXawgHmbjAiZtlTYu/vwHOv6IGkj20ExkVGywNU7jif7qsFDuDz+xRigULxm
	 6DqbTC/HEcQj3IZ+OJwP93q4vzrggHRwYwMbVZfwYSDClGfEld7ej5IWSoNVgx1yn6
	 /s1tS6DWBtOUu8abJ0y0ArahnndH0MkqApfyW1CeOfmnOS/y1Nt1sm1iSBbPhhR8E7
	 /OPAOjRUwKyFu9ksXAWlNLj3X2mPgeO+X802u32K3U0X5SY+cbvJEl4FCKF8f0rzY7
	 qvfAxnzq9pAeXMdeMP3Yy6eVpn1G4pOFpXB2CH01jKAVkmhJqq676c2ESSzbWGZmW5
	 st/69yl3x8Keg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1663B4F080;
	Tue,  1 Dec 2026 20:13:42 +0000 (UTC)
From: Ronald Claveau via B4 Relay <devnull+linux-kernel-dev.aliel.fr@kernel.org>
Date: Tue, 01 Dec 2026 21:12:54 +0100
Subject: [PATCH v6 06/13] dt-bindings: display: amlogic,meson-dw-hdmi: Add
 phys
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
Message-Id: <20261201-meson-drm-create-hdmitx-phy-v6-6-5ccdf57a6cf5@aliel.fr>
References: <20261201-meson-drm-create-hdmitx-phy-v6-0-5ccdf57a6cf5@aliel.fr>
In-Reply-To: <20261201-meson-drm-create-hdmitx-phy-v6-0-5ccdf57a6cf5@aliel.fr>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Vinod Koul <vkoul@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Ulf Hansson <ulfh@kernel.org>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-amlogic@lists.infradead.org, linux-kernel@vger.kernel.org, 
 linux-phy@lists.infradead.org, dri-devel@lists.freedesktop.org, 
 Ronald Claveau <linux-kernel-dev@aliel.fr>, linux-pm@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1278;
 i=linux-kernel-dev@aliel.fr; h=from:subject:message-id;
 bh=gEM9bIkhQe1Q+n5KKc7w/RzPzlM5UABBv5gf7bLSb8c=;
 b=owGbwMvMwCWm1SvKXP3cUInxtFoSQza/VvKB7XwCQfyHzSZ7LGIUWnlDQ+dnb0/aS+e5akc+y
 uW3rJLqKGVhEONikBVTZOmfa3ni3eWjZ77uUU+BmcPKBDKEgYtTACZif4mR4cvpyIYS2wC+dxX1
 711/1Pwwi/15/5CjlsDsum1KttbXfzH8rzAJu/14v0vixWPK7/9zf3jLwrvniF0Qx4zJV42Vr2/
 T5AIA
X-Developer-Key: i=linux-kernel-dev@aliel.fr; a=openpgp;
 fpr=DFD863F61375BF917F0012173953305EF1D0EC3E
X-Endpoint-Received: by B4 Relay for linux-kernel-dev@aliel.fr/default with
 auth_id=744
X-Original-From: Ronald Claveau <linux-kernel-dev@aliel.fr>
Reply-To: linux-kernel-dev@aliel.fr
Content-Transfer-Encoding: 7bit

From: Ronald Claveau <linux-kernel-dev@aliel.fr>

The HDMI TX PHY now has its own binding and driver. Describe the link
between the HDMI TX controller and its PHY with a "phys" property
holding a single phandle, and update the example accordingly.

The property is optional so that existing DT, which do not describe
the PHY, keep validating; the driver falls back to creating the PHY
itself in that case.

Signed-off-by: Ronald Claveau <linux-kernel-dev@aliel.fr>
---
 Documentation/devicetree/bindings/display/amlogic,meson-dw-hdmi.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/display/amlogic,meson-dw-hdmi.yaml b/Documentation/devicetree/bindings/display/amlogic,meson-dw-hdmi.yaml
index 416fe263ac92..7ece4ea262bd 100644
--- a/Documentation/devicetree/bindings/display/amlogic,meson-dw-hdmi.yaml
+++ b/Documentation/devicetree/bindings/display/amlogic,meson-dw-hdmi.yaml
@@ -108,6 +108,9 @@ properties:
 
   sound-name-prefix: true
 
+  phys:
+    maxItems: 1
+
 required:
   - compatible
   - reg
@@ -136,6 +139,7 @@ examples:
         power-domains = <&pd_vpu>;
         #address-cells = <1>;
         #size-cells = <0>;
+        phys = <&hdmi_tx_phy>;
 
         /* VPU VENC Input */
         hdmi_tx_venc_port: port@0 {

-- 
2.56.1


