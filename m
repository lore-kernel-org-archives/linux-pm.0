Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797150839;
	b=eTe/7KOlk0TWFfbS9/IWhMKJyc2oNwoU5NGiQFwK9qjISE8TzmQLmeNEpQzBbVpKAaXO
	 7kIKp+YIMSF59B02Zc/CofbO1+vbm22terIU5IYnig9OA73NxK9TocBkWJevHH1jpr5Wh
	 0cK07vPVqzKhkph/LIY3o4qeI9H0bjVfOamUGgV7N6mmMDo/wogUVEXgERXCcWSE0+Pmy
	 KYeBQwlXwBQYhYdskt9EHtl0tLvLmLJbc1K8wqLZn2l23CxzHdp9XenrYUoLr0RyMvwEQ
	 sKIYvnnh6rKZfLJcgMubW0EnKdK7ftrcZqLxo+J5n2ep4X8OSS9X7LtNDkUQQ5qtZig==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797150839;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=lu7/B0XaA8372aQm35aDOo0IrK4uYQOQFiv8TbCrkkM=;
	b=gXQzh8bVHkGgxyPc3NaCr+ZAzdDtfUtvC4VkI1lhC9Pd2zw7N1EImhgiCG5jSsbRYBRl
	 zgziQz8VkT2JVCHpBj3u2EmuncHmY1sc5PIoFm1q2di9CyzgWE0ZnGC36LT11unRZIczt
	 Kk9nn01lZ0qAL9qDovs7qjTYnaKB1ENkeT53bbj4tcwHfG6gH39ApBDheI6xJyBYRwdW8
	 0o6I+arn1kopMQrPUjGbGsKsJ4QcMt2QcAzG/yxi+P4UyTN6Iwsxvz3mHWrmIDBYknEow
	 AAJM3iCkiL7vle5Le9JkhZ3CG84E8UlFmppEDv7LioI7kAjJNrEBirbSJc9q5eXys0w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gCN4qe66;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 842A160A6F4B;
	Sun, 13 Dec 2026 08:33:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gCN4qe66
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797150839;
	b=25FP8rWLrXNil2ffIzq1k7FMgl+exVQRm7WX+Qu8w4XtgqTOR25bV2aeifToWh68GZXz
	 TNkQ2W26Yfg7Dcs+WWANem9CLLyHbcs8GLQaPe2wsTUUddEAzG363OFXvThXd7IYCNkiL
	 s6BBeRsGtZgOHz6ng0Vo7mVGlnVm8cfFKFjjy9zVAPMKHAIen0XPMDF55cYYIhMdKt4Wi
	 DODLrxNz4SxvmzwmSUabw++b4Qn47xn0yYSxHdqSUziDnGGAoPGrxccwv71GBfx1G+waO
	 bwJWnEV8LeKIIX58CDpDH6SAeYpL2UtK5OcHr19DZjT1w1xlJV1Z05DPapSVX1HjYGQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797150839;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=lu7/B0XaA8372aQm35aDOo0IrK4uYQOQFiv8TbCrkkM=;
	b=E4HWIx9hU1EyFjJjOUsDFGyxYlKiTRWm8w7RsCDkJ6K4uyDe2BrnJRcelHW86igpu7Oo
	 Z0/g56a16GLPvGkcOT35hotJczpo+xlWwXgNaObQqNUiXTAHVXMFfF/s5rC39zaEJiTIA
	 Ro3lBoMpB3H4+dRyarFx3no1pWaNrXR0cMcFkNX3U0i4Oz+7waLDHBKbkP8vOgSIFa+60
	 v+9wsGW0t1N+pgrtxr7a5T/GOuXCjhgeES2FZmTVwFZHpagC+9FmFbiAoE/1tHfS+V93z
	 t2Uo4ykuzEEUkE3n0GntSblQBRjX8O0eCx/xa+xVF6Eia/PvpqzoYG0ofGwYSzwc/og==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D3A4B1F01563;
	Sun, 13 Dec 2026 08:33:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797150839;
	bh=lu7/B0XaA8372aQm35aDOo0IrK4uYQOQFiv8TbCrkkM=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=gCN4qe66UxpYog38oLnmlC7RXJh+2FAgKnWBCtjP+xtOpSzonzYMHFuojBkpsReJV
	 oqD5ykdnOIquw8Ldu0hgrz1cG4y9liSZP2zWFzcTIFPxvtXX/wsXBnbUsfUQ6l2AD4
	 95eJO5+nszMvy/9HIOzmiGrLocGYmadoDN3dQpRz67zVYipZOnlHAF5B1zP6+6Ib3F
	 pTCSu3gBJIEBX1/y+FQER8dai/QRafsMtofq81ZFyFarFO8Es+yPQu1+lPVt0CapMU
	 CFSHimP7vOss/l9S4q8z9kh5PLDYjPlZ7FtIjEQeyWkn4qvaQzVv3bM5cHU0ZJhfWK
	 SUQqiFGCYFohA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 60644532DA;
	Sun, 13 Dec 2026 08:33:58 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Subject: [PATCH 0/5] thermal: mediatek: lvts: Add MT6983
Date: Sun, 13 Dec 2026 14:03:56 +0530
Message-Id: <20261213-aries-thermal-v1-0-0629a8ab2e4b@yahoo.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXM3QpAMBjG8VvRe2xloym3IgfDg1e+2pBa7t1w+
 Kvn+XtysAxHReTJ4mTH6xIg44iawSw9BLfBpBKlpZKpMO9c7APsbCYBk7fIVZpB1xQ+m0XH19c
 rq9/uqEc0+xuh+34AQ6CConEAAAA=
X-Change-ID: 20261213-aries-thermal-ea7de7234e6b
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797150837; l=1398;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=rxMN3q9tHhNZABW96GGPQ9dC9KsdjezVGb+g4ERpgdI=;
 b=lBUqyGIJ+IWbmCnV8HmwbzOFXSXcPWFKvBM4oDBay9xLGZv4t6wPe1ztkZtY9WKs+QJjwnE/l
 UVLGQbghje0DdKaU1cZdTzi/oZHEqE2v0Dqq71Pj7daD0MtK7Ttn/V3
X-Developer-Key: i=venkat.yadlapati@yahoo.com; a=ed25519;
 pk=e8KStCtEMvUP1Se/riB/KVnDAQFEVR2Dw2PcuA8/eME=
X-Endpoint-Received: by B4 Relay for venkat.yadlapati@yahoo.com/20261023
 with auth_id=1303
X-Original-From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Reply-To: venkat.yadlapati@yahoo.com

Add the LVTS thermal sensors of the MediaTek MT6983 (Dimensity 9000).
Its sensors use different temperature factors and its controllers
have their own RC calibration data, so make both per sensor and per
controller first.

The generic ADC thermal binding also gets #io-channel-cells, for the
board NTCs read through the PMIC AUXADC.

I used an LLM-based coding assistant to help write and split these
patches. I reviewed every change and tested them on the OnePlus Pad.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
Venkat Yadlapati (5):
      dt-bindings: thermal: mediatek: lvts: Add MT6983
      dt-bindings: thermal: generic-adc-thermal: Allow #io-channel-cells
      thermal: mediatek: lvts: Make the temperature factor per sensor
      thermal: mediatek: lvts: Support per controller RC calibration data
      thermal: mediatek: lvts: Add MT6983 support

 .../bindings/thermal/generic-adc-thermal.yaml      |   3 +
 .../bindings/thermal/mediatek,lvts-thermal.yaml    |   4 +
 drivers/thermal/mediatek/lvts_thermal.c            | 281 ++++++++++++++++++++-
 .../dt-bindings/thermal/mediatek,lvts-thermal.h    |  29 +++
 4 files changed, 308 insertions(+), 9 deletions(-)
---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20261213-aries-thermal-ea7de7234e6b

Best regards,
--  
Venkat Yadlapati <venkat.yadlapati@yahoo.com>


