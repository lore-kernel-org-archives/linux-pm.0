Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797175586;
	b=h6+3z9WIEaIF5Cpw4PGssA1RVYzakWQDqxjOM2w+55cQrjQRJACH1Etn8eGHL5AK7K1E
	 L/BVXL01jXRK2Mp2X1UXK4WCbFcpRyNYEcPupYFdmK8aSjGHUpija+0CkPpY9oyJn2GyE
	 I30QGorV/6I3z45pVxZqihaDoS7zpe2MlZz+e6KJ1z1VoXB/W8W5u0u0Z07qACYok2GOP
	 GevI+JiL5goUvE7w1qwvHH5Fr1xVkzfZKMi7yKfwcSVxfDKKt+1X0DbWPtgVNQ0edsi+H
	 qhk5m+QXx3vZadTfiNVOhjOr0N1maE4X+8z6SVUBFIfA8aGYQj5sc6YwHnjS2Kldm6g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797175586;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=8KCNmWJUaQKRhDqN9gKlWaeRCpV4hwwPwKBhV8NJXCE=;
	b=0NGwzBU/XfcXD4N/I1aSOBr9nT5zoqRqB5xzngKfINl6cExc4YUsxOJTTAuO0turvRTW
	 CCly+CNEmYdatAJB2hg6834Y/5s72YIUKiJmrZPXAVXwgOzT/Y2PFwumuFAxC8YTawgj7
	 v3Qafn7N6ATj++aaS33ZQbnR6g1YAeAuq/6/INtm5nHpkpyGtTmdCM9s1EWAGJnuol0wO
	 8OJj+jM7IbRwsRhwRuH9/prg5//g+DcczqIfoNdG6OhCwgjT+xakbZtoNH0nHcLk42XC6
	 vA7lHPBIvuUHugW/lZ49JUZCIl7f8UIZ3wGgJf/1YkcZV4V6TnLzDCrhBdloM3cViuA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jCjwiclS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6E8A606A31D;
	Sun, 13 Dec 2026 15:26:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jCjwiclS
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797175585;
	b=mml2c70o0jcQ6DvplGMVxd0RIpyjwvmkXBUIm8ksXPYPSvL2Bd6c+C0a7J9erpRpe6JS
	 LR+K5Wdyty8J+52SLUsLkauhzlGD0m+0lOXS2mVRm67zFXm2hUeRK/wNWHxoncb9tT935
	 ZTW7PgZvDqvTr9JMJ3MU/D/ScPqgV3fuBaen0HR79QqozxPtqgarePuSlk4eNWwZwY/CJ
	 yHdN1bBNMOdUimUT8RROvM9BpkCjzl86HoNsXRtwipp+I8KQbyVs1JdWbOnDlAvi3P5I2
	 0e5Tzm3aNOS+09BJbQPO5Kdx9qCLA9Ke4ggJmbF7wKLxNa75SRE2Inrrg3TGASNzxOA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797175585;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=8KCNmWJUaQKRhDqN9gKlWaeRCpV4hwwPwKBhV8NJXCE=;
	b=ondMNArbR2BoTMyWJsIZX644bACYqSndGm6e4mMguunfq6BD98hCuohOJ7Ac3pZIsI4X
	 7ZJOwYcfuIq1jjgahmJCHYrRDmdohbUl8kHv7PO7vzfhiUdW0LpK9TT3tVSxTavLlCoJh
	 BHI5LyK2ryAFHSsuXqJnoFYSN6lBTf/WkQcXouF6VJiFaLEK0qBfpr6Gbn3Xx2bfedjxT
	 zLpj1sdgaOc2xjwjkcJlYQ0//6Tsed308CAVzfeXJk5O5GTRrJBvJpm+x17ETIvyuv5G3
	 sIa2tQWNvlV1htSFlRwF5y2i1Ozyp9uDgtg4JBUVLCgnjz7zminbWW013k6IKnW2dcw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D572A1F00936;
	Sun, 13 Dec 2026 15:26:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797175585;
	bh=8KCNmWJUaQKRhDqN9gKlWaeRCpV4hwwPwKBhV8NJXCE=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=jCjwiclSlZv6XRC03UYMDS4+zgACYfM3Bcbm4+EFWnMKfzl4dxWTuX8VEQ6cwcczM
	 pCez/9QW5xS43oNyLTIZ6vFBlqCp3nlP5kKwRfg4y+DxZj9NOL5ttpcWKr+P/iX6KM
	 L83tGaJ9L2HIKofxSV69nPYNoufDbkuJygeSh5WUuh/s2JxcN6Rkflcob0Z742G7qF
	 y/JFmO7fcFP1r9XRZdnRKWkydfwPdxAasIDznEbZZU8T80K4MEhNyB6K44YSrsH7es
	 fHw6y6lVXkKHq6GZLMbi1hmzpAeTMi8WQsiaOY+7gCdfsK4JQMie4yXg1esAP+QnVQ
	 7N5khtKBxbtWA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 342D45353F;
	Sun, 13 Dec 2026 15:26:24 +0000 (UTC)
From: Ben Grisdale via B4 Relay <devnull+bengris32.protonmail.ch@kernel.org>
Subject: [PATCH 0/5] pmdomain: mediatek: Move MT6797 to the new power
 domains driver
Date: Sun, 13 Dec 2026 15:26:08 +0000
Message-Id: <20261213-mt6797-power-domains-v1-0-2bb5854f6ed2@protonmail.ch>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMywrCMBBG4Vcps3bAjCWlvoq4iOlfHaFJydQLl
 L67UZff4pyVDEVhdGxWKniqaU4VbtdQvIV0BetQTbIX78QJT4vv+o7n/ELhIU9BkzHGKAit79u
 Dp5rOBaO+f9vT+W97XO6Iy/dF2/YBT0UjyXgAAAA=
X-Change-ID: 20261212-mt6797-power-domains-efc2ea469436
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797175583; l=1839;
 i=bengris32@protonmail.ch; s=20261018; h=from:subject:message-id;
 bh=t/h98J5PnPX0oeh8AMOwLFRi0KyzmAaSWJEDkRVNVxk=;
 b=Ejrka9D2YETrvC1+xQ6GKL1WxQo0SAj8v7mfefkcA4/iBqKxKv/3yB5XRHFcAh+a5Zbfk+iRj
 aa+9tfgfTJoCzIOYlwdP8Ny03OGTaebL/fQR++hO9zY79JUg5TToqwq
X-Developer-Key: i=bengris32@protonmail.ch; a=ed25519;
 pk=4ewFRC2yNph/tXokHVzIDlgOA9Hxecf1AlBuD4eOnaU=
X-Endpoint-Received: by B4 Relay for bengris32@protonmail.ch/20261018 with
 auth_id=1233
X-Original-From: Ben Grisdale <bengris32@protonmail.ch>
Reply-To: bengris32@protonmail.ch

This series moves MT6797 from the legacy mtk-scpsys driver to the
mtk-pm-domains driver, and adds the MFG and MFG_COREx power domains,
which the legacy mtk-scpsys driver did not support on this SoC.

Existing device trees will keep working as the mtk-scpsys driver
still matches the mediatek,mt6797-scpsys compatible with the older
single node definition. The binding now only documents the new syscon
and power-controller definitions, as was previously done for MT8173.

The MFG domains are kept off by default for now, as they need the
VGPU and GPU SRAM supplies, which will be added in a later series
together with their regulators.

This series has been tested on a 96boards Helio X20 development board.

Signed-off-by: Ben Grisdale <bengris32@protonmail.ch>
---
Ben Grisdale (5):
      dt-bindings: power: Add MediaTek MT6797 power domain controller
      dt-bindings: mfd: mediatek,mt8195-scpsys: Add mediatek,mt6797-scpsys
      pmdomain: mediatek: Support separate SRAM control registers
      pmdomain: mediatek: Add support for MT6797
      arm64: dts: mediatek: mt6797: Switch to the new power domain binding

 .../bindings/mfd/mediatek,mt8195-scpsys.yaml       |   1 +
 .../bindings/power/mediatek,mt2701-scpsys.yaml     |  17 ---
 .../bindings/power/mediatek,power-controller.yaml  |   1 +
 arch/arm64/boot/dts/mediatek/mt6797.dtsi           |  99 +++++++++++-
 drivers/pmdomain/mediatek/mt6797-pm-domains.h      | 170 +++++++++++++++++++++
 drivers/pmdomain/mediatek/mtk-pm-domains.c         |  21 ++-
 drivers/pmdomain/mediatek/mtk-pm-domains.h         |   6 +
 7 files changed, 284 insertions(+), 31 deletions(-)
---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20261212-mt6797-power-domains-efc2ea469436

Best regards,
--  
Ben Grisdale <bengris32@protonmail.ch>


