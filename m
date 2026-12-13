Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797150884;
	b=umaUUoNyRLbxqZZ8usbMAnl/YWg9O2O7RTEEUpT5NPA48LdmdX91Y7Ysv0NIDEDAjCZA
	 mrf//9jv7dOsD5SQVT3i1ht8LIMsfRg3vfUdUoB65qQxfAffiIBEUid3QvJD35Y58DFTr
	 7fOQ1o4Jkei+S8zFrXgR7+UF8u+aUc7uWwB7/uNMmG3ADWj2wyD0/U6MFRoQMwespKl+1
	 v7snU2V1J3coBfZK5CWfyqRya3u7AZTOA5x9owvUM9yL8sNqs0BOlRqVf5XgoBXoGJdOH
	 fwiq83gU15sPLTBc28PihU427My+NVdV1VCh+fI8HlcldYXYAkab+R4Zlh/NOgdEqJw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797150884;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=l9uRo06nRI7ymUDy+/V/rih0WUW+kjXtxfEVtsoOSxk=;
	b=0U+uPlDHYN43fTp5IhpSY398DCdZeadQtwHoEqZyZnA60rKsCMQ7tnVUoEVYiYWfoQs4
	 fO05OtZWq9JxZ5/s/7vKY+LGB+nbTSWr9fHL2U+jUMJClcU2Fu4tZBdXR1bSTN/MPS+W3
	 AdTfZRBLnzNi0QUYH71soaZy8unbskrSQtQoaJztPRsHW3+u9qEv8lRmn/zrwqvZeaqF7
	 AcjWmhk+zmf7DolbQbunI31viyge/3/7yURNk9ZFO+5mz9SOfHnd0c0Gz+X99VJwlgFAo
	 /ve4Nm90m91cmQLQN2K0ukVf5axPe4CIM/6yNNGCYl3reClfmj7UEXrDwfY2BkoM5Nw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oBJb9BZX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AA6A606BBF8;
	Sun, 13 Dec 2026 08:34:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oBJb9BZX
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797150884;
	b=fZ39BnCmXLv9vAEru26E3kPmQe2ghdQi9sReDadw01fYF50uquobvE6zecyhNkPf1eob
	 Z/mx2qK4ecu44qlkzV7FgNFg6ZJGTp9RHx5LB4XaBq9gCnk1dNbwXQpxqhlA5bfWYSem+
	 2wstETCMUAvvuDnW4NabEUeJbml6TWQZqMpd6Lwy1GoD/Qo7MwlqyH1//x+3VRkRJGfxq
	 u6Hlbf2Ap87KNLPhWT3Xk8AavpkEwlBdF84appEU3XAYydxsfCx6kxoh8niDnlaqmVpE+
	 Qanw46boScmp5c6le+fHhih76JoIzinhBgW55oQ/+Udjk/EDm81KsX9TEy8+1+5DxKg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797150884;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=l9uRo06nRI7ymUDy+/V/rih0WUW+kjXtxfEVtsoOSxk=;
	b=id2xWhhYN+u8N7PqguhsecXAlVmWCOSBpjgj1KgkIgXH0WiciA1TjKS0d/jL2W5CXdAN
	 VsXnO5qWRx2AEdyERhdKomK2bf/SBv3oH3FC26qRuqSPZSs2UUAbjGA8h1Dq9+lLbGt2z
	 4Y2Q+QB0EB5Ykx7IJWu0yWGIV0JnEUzLB3o7MGX9BDTF9xjKQxKPG9kiaQg847HzflFP4
	 aoNGYtz4LLImlIarIxl0Xk/CITT6sbo0mrYLOym30RmX2tymDcymSMO1CwuNqVt9vkTUx
	 BCE/Qbndz2Q8uazpEhYchbwBktLcByH7pGvUF8axNo/BEbqgeGuK9gtYzrZGEcn6jyw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 78E241F01571;
	Sun, 13 Dec 2026 08:34:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797150884;
	bh=l9uRo06nRI7ymUDy+/V/rih0WUW+kjXtxfEVtsoOSxk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=oBJb9BZX31wFwccAk1tioYCA56XkPv1IpBDFui3pfyKVaVlJFy85BzmUudiiyMGYg
	 AwWHzsAz625s8sIL9LMQSjBJywDfh5HQELAZkrcjGkE+mwhMnwZWHRFnwhZl5vVjB4
	 tGYEv5vHORRC7nO2gBDXFkvfpvj+1iNbQaONKmJ1R4uQ8DSv9pzS/HP/FLID5HygPT
	 Bp+9CrsSYPmv3FOoZNNK7QCpfjMBPzVCBnyYkgGErtrHE9tzx9iJJZ5PheZbbRLokC
	 Wd1gM7IW+nxFog0jqxCNn3LCVJ73tLb0aLrghtXHJGXQLTLMqNWzmBzqcaA86hpQKp
	 RQZhmAbm91qJA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D6FE95338A;
	Sun, 13 Dec 2026 08:34:39 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Sun, 13 Dec 2026 14:04:38 +0530
Subject: [PATCH 1/6] dt-bindings: gpu: mali-valhall-csf: Add MT6983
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
Message-Id: <20261213-aries-gpu-v1-1-dce6149d3a96@yahoo.com>
References: <20261213-aries-gpu-v1-0-dce6149d3a96@yahoo.com>
In-Reply-To: <20261213-aries-gpu-v1-0-dce6149d3a96@yahoo.com>
To: Daniel Almeida <daniel.almeida@collabora.com>, 
 Alice Ryhl <aliceryhl@google.com>, 
 Boris Brezillon <boris.brezillon@collabora.com>, 
 Steven Price <steven.price@arm.com>, Liviu Dudau <liviu.dudau@arm.com>, 
 Akash Goel <akash.goel@arm.com>, Karunika Choo <karunika.choo@arm.com>, 
 Lukas Zapolskas <lukas.zapolskas@arm.com>, 
 Chris Diamand <chris.diamand@arm.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Jassi Brar <jassisinghbrar@gmail.com>, 
 Nicolas Frattaroli <nicolas.frattaroli@collabora.com>, 
 Ulf Hansson <ulfh@kernel.org>
Cc: dri-devel@lists.freedesktop.org, rust-for-linux@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 linux-pm@vger.kernel.org, phone-devel@vger.kernel.org, 
 Venkat Yadlapati <venkat.yadlapati@yahoo.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797150878; l=1217;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=q+JOWlhT9oDDWNRfL264QDxigX2J+YEJ4ITgv+8ZLjo=;
 b=P3Wm0ZVADCMnAsEYvi0/47WTpj++A52Edx+8OZdamIPs2Pg8HQhCFEmaepd1kzQhT1XG8hfxz
 dArVNVxMKJoBj283hxg79wWjuk/h5OK5eT/9k0N3ENUdN0dCAVx031P
X-Developer-Key: i=venkat.yadlapati@yahoo.com; a=ed25519;
 pk=e8KStCtEMvUP1Se/riB/KVnDAQFEVR2Dw2PcuA8/eME=
X-Endpoint-Received: by B4 Relay for venkat.yadlapati@yahoo.com/20261023
 with auth_id=1303
X-Original-From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Reply-To: venkat.yadlapati@yahoo.com
Content-Transfer-Encoding: 7bit

From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

Add the Mali-G710 of the MediaTek MT6983 (Dimensity 9000), whose power
and frequency are managed by the GPUEB firmware like on MT8196.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
 Documentation/devicetree/bindings/gpu/arm,mali-valhall-csf.yaml | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/gpu/arm,mali-valhall-csf.yaml b/Documentation/devicetree/bindings/gpu/arm,mali-valhall-csf.yaml
index 8eccd4338a2b..be2512873c0d 100644
--- a/Documentation/devicetree/bindings/gpu/arm,mali-valhall-csf.yaml
+++ b/Documentation/devicetree/bindings/gpu/arm,mali-valhall-csf.yaml
@@ -18,6 +18,7 @@ properties:
     oneOf:
       - items:
           - enum:
+              - mediatek,mt6983-mali
               - mediatek,mt8196-mali
               - nxp,imx95-mali            # G310
               - rockchip,rk3588-mali
@@ -127,7 +128,9 @@ allOf:
       properties:
         compatible:
           contains:
-            const: mediatek,mt8196-mali
+            enum:
+              - mediatek,mt6983-mali
+              - mediatek,mt8196-mali
     then:
       properties:
         mali-supply: false

-- 
2.56.1


