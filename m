Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797453092;
	b=tmJ3kHAWQuNTA+gQHYOtw8rnozzsj3Fu59n2eCnbuAjSmujJRcwZtEyKo6vkI0TWdHuz
	 0LWvS/QX1t+AY+rHAs2BjUintzqH6J2SXqpowK2xgrn1i88TVsPtvp/Ib82zMGQpeBhQr
	 7SHQyRfPW0iEAF8c4M1ICuPs6tkKRi2JXJfRwu9WpYSxW41UWIvc91esIBVdXt5nybisr
	 PaR5rMwvFWJ04Je1O+/IKkvdA77FoYQ8gAaB5srWjpaLpliYBHWAJ6EN++Q0yW15m/tQP
	 0F3PXZAC5u1ikMX9u2Ea6paQH9k7e/8bFkUoJRFn94BC74UvqONGd6YW5DQ4pyEYKmw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797453092;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=9VyQs6lIyKatBhtTefz/ZVspAW1PmpszjcAk9rg0VqE=;
	b=KHqh8POEefBB5QRlld185U51dBWMJqdQpoS1Jq/MAxXQKPUHVcNzEW90fTKqB0902qpW
	 KUpOevz/fp00DI3BVAMfwGy+mQYBI5tOMFDWNt/oVi4t1+YH9q/h8Wmc9utMFHMVNDceu
	 wahZ9kBMKP+fCGeJ8MINQr1ubTkhI1kgdC1l7luOD3o2wNYoQwC4V1Zz4Ml1IWxexsqxw
	 3IvFoBExzwxPaHf51zBnP6ZzQ2mRFAVuu47Q4tHOai06924+VWMVRvD+JIVTwBgkL2LCk
	 58+k2lQZWKEqr/O7JSLbwAEixkzW8cISauiq0AWeBx2u0r3SPw4tpLQAppEkMIGNNFg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S7zjeT38;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3FB4606A32C;
	Wed, 16 Dec 2026 20:31:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S7zjeT38
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797453092;
	b=I6TEE0M7vA00iYTeytJT0YryvrcisXc9Wa/idG0/2VQwqOHgExPBdf0Ec3UtLgou2MCk
	 8JhW9vzJPeVzMK2aFBGI7eHaxdvgwVPsvO188CbLjTnYs14GCYNc3ozd/tQjTc3ui0Sij
	 oAbOsSQxTfV36P2sfT6BrsaJsjB0yabCKRu9kfZWQ4ZbbaX8lEfhadUBXyO0zM6Vp7UqJ
	 gaMRi3cf8VkJfwzQG1j+yqjovSuCu5sGebafjJkMvAL6Gh0CJaUc/aFWwEcr5JlRkw+Xj
	 qqs1Q+DQKZmIXoWnmU+JMaLnv7IgRiuPmXExIVjzsvsyx4hP70bwGuottfU+tWL+bzg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797453092;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=9VyQs6lIyKatBhtTefz/ZVspAW1PmpszjcAk9rg0VqE=;
	b=l552yo7rhCQxKCHE1lOsLlBlaQaGPSM35m1dlFKUTD0ykgYXEIBcShtEroErcE0b9eZi
	 zz9ZFbetMxfb5a3+cx7wpX8vMY376J+FrTOdnRHCXeweMxPGR9UWHeiqKHuOQIcdiL4O1
	 4p+ISRjYzxQTtr9zg7ZRpZQsCtQIgYO4KxkJZ7cmLsHClu8bs7MjhuS3M/RxN97onB1Hp
	 uq8fPe1NFVQb60W1hDk56AGiEc1FpxNY+Wf32nIVojRUj7ho2uboJtVkTsGRMrYudZsCg
	 lWcxxFjAhUh7GyUV1fpHws97dXqRSXCJXoXQ70Gu/kdIprpLHmx0w9XHcOVusN12JHg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 109791F01566;
	Wed, 16 Dec 2026 20:31:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797453092;
	bh=9VyQs6lIyKatBhtTefz/ZVspAW1PmpszjcAk9rg0VqE=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=S7zjeT38elVm4V5kp3/A4C8DiLPh/kQaK/sSxEUzNdzOJyriah71wj1URlhSRqeIN
	 IHDTtVqiHMby0BPYogCirHE01owm9KuF0VTLgWfa445kOcwY6tKlHSOQozE391D9j4
	 MqFTafC+oYe8DhqmmGJLV8t7itNPFRVmC1pcReO1D8+LEWVtf3o60dxMGEGqKKrdfI
	 Xh6I4WshUoRX5veOj1jyEauFK6ybxgisXmNanAqqA6X8YwMrlRhS33yLSPQE7bUz10
	 0Q22FtL03TcIflsmDQyX8nvIYC5cZv5sbSjR6ZVAWBXsjvCAteUfxZNXrXfIYeCtfw
	 rcIMTGTdEBmHw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 642AD548D4;
	Wed, 16 Dec 2026 20:31:31 +0000 (UTC)
From: Roman Vivchar via B4 Relay <devnull+rva333.protonmail.com@kernel.org>
Subject: [PATCH 0/3] pmdomain: mediatek: add mt6768 support
Date: Wed, 16 Dec 2026 22:31:11 +0200
Message-Id: <20261216-6768-pd-v1-0-290fc3556bfb@protonmail.com>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ5AMBCF4as0s9akrWjLVcSCGowFTYtIxN0Vy
 y/537sgYiCMULELAh4UaV0SZMbATe0yIqc+GZRQWiqpuTbact9zUwjMS4nOGgWp9gEHOr+nuvk
 d925Gt71zuO8HCeSza2sAAAA=
X-Change-ID: 20261216-6768-pd-750e391ec872
To: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Ulf Hansson <ulfh@kernel.org>
Cc: mfd@lists.linux.dev, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, Matthias Brugger <mbrugger@suse.com>, 
 linux-pm@vger.kernel.org, Roman Vivchar <rva333@protonmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797453089; l=999;
 i=rva333@protonmail.com; s=20260510; h=from:subject:message-id;
 bh=cVs97XQmZKmhelwlZnpAWK4/NyXi2B2Ox7QPrdxF6fo=;
 b=ueH9PYeH+jK2X0bynRFfOJJgtY32QY9jkIIG4ANeHPUw1t0t/j3wIG27CH4S3fleEwBhqt1Pj
 tNrqBLhV4o8Dt9aaspXOMqKlAVjPFWM+vEUp71Hh3O+9U9Oc5b8L+l1
X-Developer-Key: i=rva333@protonmail.com; a=ed25519;
 pk=zww/nWjBGoQ4POXCG0BV6fx2iuXK6jx77rsKPA5YK5Y=
X-Endpoint-Received: by B4 Relay for rva333@protonmail.com/20260510 with
 auth_id=777
X-Original-From: Roman Vivchar <rva333@protonmail.com>
Reply-To: rva333@protonmail.com

This series adds support for MediaTek mt6768 SoC power domains. It was
tested on Xiaomi Redmi Note 9 and Realme C3 with at least CONN, MM, ISP,
MFG, MFG_CORE0, MFG_CORE1 and MFG_ASYNC power domains.

Signed-off-by: Roman Vivchar <rva333@protonmail.com>
---
Roman Vivchar (3):
      dt-bindings: mfd: mediatek,mt8195-scpsys: add mt6768
      dt-bindings: power: mediatek,power-controller: add mt6768
      pmdomain: mediatek: add mt6768 support

 .../bindings/mfd/mediatek,mt8195-scpsys.yaml       |   1 +
 .../bindings/power/mediatek,power-controller.yaml  |  16 +-
 drivers/pmdomain/mediatek/mt6768-pm-domains.h      | 265 +++++++++++++++++++++
 drivers/pmdomain/mediatek/mtk-pm-domains.c         |   5 +
 .../power/mediatek,mt6768-power-controller.h       |  18 ++
 5 files changed, 304 insertions(+), 1 deletion(-)
---
base-commit: 25e3826fd0e2526f64bf8b664a2da5ea970c2ef0
change-id: 20261216-6768-pd-750e391ec872

Best regards,
--  
Roman Vivchar <rva333@protonmail.com>


