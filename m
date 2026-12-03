Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796281920;
	b=tiPodaLeLIvskTuXpmeVSlEOmGShzS9P3DhQialroHXVZUTKKdJek2Pp6pK9mTnBgMUj
	 MV+3yP33m0KDcMKPa9X6A0hGerqauhtaBAI9vC6bEOVQHtqHizks21jd0e55v4ZQGBjds
	 NKqWX44r91dvCwTjsS0nbeZwOlezICWtmAB11MYL4P8AaUdg4qrXN4jTZX58fD3yFtaN8
	 zVR4dK2sU3n2syBAvMHMHtuGd3DCaNNdOvfH2/wxSwY5jHVfIgfBSyjRq/r4NJlxLlKqb
	 Fy8d+tpauaTNFHLwAGzU0NrxVO6EvpcLbRthtkTCi6TLSzj/bdqtOWgjnR8YiL5rpAw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796281920;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=gM/sNKzG6Y1MaoCea46slXgqW8U7KC4UKp2GX6bEsX0=;
	b=zQ+kBpUU2yYwjJO6MwCFTlryxTZ+LIRpDZujaVYYtvQbSmy/+3KZVgVC4laJUW9axJ9T
	 53Dwv7f5b6H1Pr3MBPhWkOJbUkzH0PGWO8B8PnekcL5aQTLOGbuzRvsGxghHot3m9oKX9
	 ql2zbo/Ne/pB2FjCHipztXFu3yp0DaH8V9Y09PTNNedJ8jK2PthTTW/LsJUoqVdSjhjcz
	 sLkXWZJf/vgJEAtC/lxqfIVQVsGbDsOrfKwqkgPL0GyBIgx+zpj2TILVivK6IRvndH3m7
	 cxNV221rVOwGjI/DmFxeF6aqHrhUeAn78B/2iGH9ZimbUNuotGnmcYn/9pqJUPLIOqg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jaeVntDI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82FC0606A335;
	Thu,  3 Dec 2026 07:12:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jaeVntDI
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796281920;
	b=t5T8VoB6xgZDnX8Fge9san+KpUp7JFFY3sZpkIOQWdP6calu0NE8oFLezjYhTX/gnPIC
	 Hu+Fx3onZ18v0tZAko4xRdQ+CsAVGXKBmqx3VUQCWD6vj14ER5E6/+2kCLIXZK2nxf85N
	 ngaD2JH0Tdl2Gh3D9Zha+CsHRTCehXxL0X+sr1KbcnbcgiuI0b21akxWycxI66GpA6WOE
	 UxYen8JZOoCmLjvOvtq3Ibf9fZicMuOvA5KLEGc4wSAbahh1F0Z/k9hnF5OKtEKcbD+t2
	 +3xwr41IdTxa9xgBXarnnFw3MbB2qU/MGGGju6QzqAKtR8r9IH26Aww+5Oe8aLLV1ug==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796281920;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=gM/sNKzG6Y1MaoCea46slXgqW8U7KC4UKp2GX6bEsX0=;
	b=RUKaNFCNG8ibqBLQX9AGja6JorkOPUoDZWjx+ocAffvNZKpArpShVPS19qlv/DrWIx9c
	 tU/grgCwL6eBp9KDNOHadPjtmd7S1eYQEvbRjodopf+7PuEHiXY080uxeHxFbqEttjA6M
	 uGkraKW4b5ks8HDqFJXLAW4gJF3nAPzVOlUaBWGsW7zGTJqbZ+9cysnt59jDBXLh5baC2
	 nmwwBvufls6m4g7RiZRA0z7Pb25T26zwmzhUATZJGvWv0J1JvWXmaeTUJmkPKFo+NsIOE
	 Ynyp4WLGjEJmSsabKOp2kvEFJCvy2P+zIdee4X4/Ou555Ir7l1d6AkOYc8qYt14QUuQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 88E8B1F000C1;
	Thu,  3 Dec 2026 07:11:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796281920;
	bh=gM/sNKzG6Y1MaoCea46slXgqW8U7KC4UKp2GX6bEsX0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=jaeVntDIrdOHK4Dozkt10FC1FUDSfC3FGw523FtV6H5IKU09HFB2uDG+ang/WEH/M
	 ri8Jjabg0muZVFOv6knPGIp94vIjHaOYmP3plQEuT4g1ebZi6OSQyW/Rx9kZyqNDPW
	 /sr2fKk/s5z/J776Uhky/jpAhU525H/hC/8/jh+Wf/KaZw95anJ7NvhOGA6gKPkbg6
	 JbCnxWJ7t1IqfDJtasabZU6KSGEr6NQh6j6jem4VfX9j8GuMwIPwTFqUC1Kxrlki5e
	 5FhWzVuI7u+an1CeQZX/sg//mw4RQvscWTUyu3+2zWlCCRUokqQfeVSrS42pObOw0V
	 afPNbm7B9IEfg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1541B4F813;
	Thu,  3 Dec 2026 07:11:59 +0000 (UTC)
From: Cunhao Lu via B4 Relay <devnull+1579567540.qq.com@kernel.org>
Date: Thu, 03 Dec 2026 15:10:26 +0800
Subject: [PATCH v2 1/2] dt-bindings: thermal: rockchip: Add RK3572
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
Message-Id: <20261203-add-board-ok3572-c-thermal-v2-1-2f1032e09890@qq.com>
References: <20261203-add-board-ok3572-c-thermal-v2-0-2f1032e09890@qq.com>
In-Reply-To: <20261203-add-board-ok3572-c-thermal-v2-0-2f1032e09890@qq.com>
To: "Rafael J. Wysocki" <rafael@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>
Cc: linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
 Cunhao Lu <1579567540@qq.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796281917; l=1172;
 i=1579567540@qq.com; s=20261015; h=from:subject:message-id;
 bh=j58KGIDo+OJpnDS3I132a0e7KCTsbUZtqTR5KU5jJ1o=;
 b=xQVngqYdKUliSME1UZuIXw73j0w41rJcRKukGibISAap8rOHV2Pes0HH1ky5sHwlrvVtUszL9
 s2Mvr4NQWB7C18C21HF2e5r8HeU8e7RCISQot6Fhdu/h2lwdznQGDVT
X-Developer-Key: i=1579567540@qq.com; a=ed25519;
 pk=sUTWrzlIwT4C7ctjNfVZAzzg0G7QUn2XxRGpYsw4RtM=
X-Endpoint-Received: by B4 Relay for 1579567540@qq.com/20261015 with
 auth_id=1177
X-Original-From: Cunhao Lu <1579567540@qq.com>
Reply-To: 1579567540@qq.com
Content-Transfer-Encoding: 7bit

From: Cunhao Lu <1579567540@qq.com>

Document the rockchip,rk3572-tsadc compatible and include RK3572 among
the TSADC variants that allow per-sensor child nodes.

Signed-off-by: Cunhao Lu <1579567540@qq.com>
Acked-by: Rob Herring (Arm) <robh@kernel.org>
---
 Documentation/devicetree/bindings/thermal/rockchip-thermal.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/thermal/rockchip-thermal.yaml b/Documentation/devicetree/bindings/thermal/rockchip-thermal.yaml
index 9fa5c4c49d76..7102a581ef72 100644
--- a/Documentation/devicetree/bindings/thermal/rockchip-thermal.yaml
+++ b/Documentation/devicetree/bindings/thermal/rockchip-thermal.yaml
@@ -21,6 +21,7 @@ properties:
       - rockchip,rk3368-tsadc
       - rockchip,rk3399-tsadc
       - rockchip,rk3568-tsadc
+      - rockchip,rk3572-tsadc
       - rockchip,rk3576-tsadc
       - rockchip,rk3588-tsadc
       - rockchip,rv1108-tsadc
@@ -151,6 +152,7 @@ allOf:
             contains:
               enum:
                 - rockchip,rk3568-tsadc
+                - rockchip,rk3572-tsadc
                 - rockchip,rk3576-tsadc
     then:
       patternProperties:

-- 
2.34.1


