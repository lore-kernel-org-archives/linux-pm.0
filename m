Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797855226;
	b=1w2/WOb/6cqfWpiHFHVDStJY6nrshHQr4rOwroUfvA25IkkhEDNRZK/XlhKJ/WiP4gv/
	 5KRb8LglTx246cY0TqbjJQM+iToAktHgSkqmD1G97y/q/v51vmvCvAy7/90FPW5OeBdpK
	 8M+fB1Pce9ggmijWA6IQ4hzwV1LVgRRFA7BKsq6DOWiQttnD/FRO2nvRtlJ14ZWsdbzr6
	 b0uhUiYmQmej0jNbHvIjAltFF5zBowL9GVo1DVcbb6RL4t9a332MEiBLUep2dO34F6Kl9
	 nwASkTx74pJYscgjlL3jw5IiOExpc7wOiMfLVUzA1rcjKzUSd7rV5qLk6fELRGWmFAg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797855226;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=KnYVpbWVtRSCuVWXb2QfU/pWQbggSFp67u3aDRYalNo=;
	b=iQGGaBnzaa5i9uRXq0WTHr1sB5bF2Plb7MlygJLzhQIG9hLz+l5BU/zxHx4VRx68zBgc
	 /gZ+yrLuGD93uRo2bv3GDriq13HCWgHJbpibPGMfMzCYOGRatevbnOEtoFWMtDgoacM5o
	 3sHBivsos7FbJnJ4vlUpxG+QA4TwUdQzSu5RWJ4mkyOSMfXxo0Jn8UjKN5mi1rbHFDwEs
	 tjrhzcNbg6NK3ZyL2wphM1rgcKU2ivcrhR2Uuc0bgTcV4J62OkF5Jl8xxzO2DCnfjjjZL
	 3mMwVZilHacuUHsDJDFWJcQcCxfM+8L1QyUcAELedFVnBq15OFu99bE3E6fl0esjiiw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=erNid5rq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02B3A606A332;
	Mon, 21 Dec 2026 12:13:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=erNid5rq
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797855225;
	b=EysWZybnV8F0pT6IjOJhR9/sQASgYIBoBQdwaaAnHWoclIXTzZQyaYJJYFqEPfeTrlOU
	 GmQ6Cxy6zdrkTqpKDrV3SDAoMwaGyyDMnaaCtUuW/GkRPUMcSOATgMahXUlyBhrMtS9op
	 0W5NlRLeZM82ohbr8DYTCzu3hoIAWSMvmZJ+cziLmtELW/+GCWwGcw4Wydb9UUfrgR1Sn
	 q7ur2nUvSYH2z3EGEBQVUOcddp1GzyGfcgZi5LRdcz+pNV56MuJeP6NKxU1wJNnVVDhJq
	 yJKisP+WJPiq19CbvaVgVbUsg2dNtacEeR/ssWTZfHzd6WWh0cTD7kVn0ZNh0xFacEQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797855225;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=KnYVpbWVtRSCuVWXb2QfU/pWQbggSFp67u3aDRYalNo=;
	b=RUe6K3XjfUx7DKZl4jSyvvfeu3Jo5GMP/KgrTCGUI6U/f8gwafe+NyjC1yFVZGvFQdY+
	 IZF/rk704qLJt8DeRhhP+kB2XGiNSjhvYgQGEUbaroXXh/gUmvRis84EzI9UDBPHrRCDb
	 Xg9jh6jt2yOPzioFADoyyKW84kgWeomVGkBpq7ehqU0R3plTNMN4tuIS4gMx+IUkEHCy/
	 DHIEO1Av/+BMxTL3X4QyvhyZfe3JNJxs3iSHF89MpUSVGYCwk68c0af1lfl5D93NeOk2Z
	 IqcOMbEeKyeuL2gY9yqONvCCXIp13JnvOrtfvga79C+rwxyU1wzqgdmKX365C9TD+Iw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DF9751F000D9;
	Mon, 21 Dec 2026 12:13:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797855225;
	bh=KnYVpbWVtRSCuVWXb2QfU/pWQbggSFp67u3aDRYalNo=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=erNid5rqjZv6TXWX/J3qIKewfnX5/GwUNT/ysn0JRdBrOoboHgohfY/ScaVS1IK4L
	 qsJ8NO6EP4KjOnOBFH6V31Wz6N0rYcuzBwGIhXaN9PkEAIaSQ4tM/hqshkbQQLA554
	 nzRhDfZ2Bw+rgNn80uor99MW/LNd7MvDLlql5jTU2leLRasL+OXLVaaZbw5gjoQaLH
	 l4LyHgrPzxFhZIJiVsO5/IJQgJfkT/NTRjyoHI6X4JC2HYpUsZ+NmRcMJK3pzDUiU6
	 kWgp1TNbTAUQK00lJdpsgv17TO8WZlTisXqS4MYpOkiOEbja+7XaBim149KYO4d3Mr
	 mxA06AgPBk7qA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3CA7956226;
	Mon, 21 Dec 2026 12:13:44 +0000 (UTC)
From: Ben Grisdale via B4 Relay <devnull+bengris32.protonmail.ch@kernel.org>
Subject: [PATCH v2 0/5] thermal/drivers/mediatek: Sampling mode, mobile
 calibration & MT6797 support
Date: Mon, 21 Dec 2026 12:13:33 +0000
Message-Id: <20261221-mt6797-thermal-support-v2-0-3ba853f2f264@protonmail.ch>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4WNQQ6CMBBFr0K6tqatQsGV9zAsCgx2DLTNtBAN4
 e4CHsDlS95/f2ERCCGyW7YwghkjereBOmWstcY9gWO3MVNCFVKJCx9ToSvNkwUazcDjFIKnxJu
 860CXwui+ZNs4EPT4PsKP+sdxal7Qpr22GxZj8vQ5nme5e39PZskFl1Ve5T1IWcrrPZBP3o0Gh
 3NrWb2u6xejW59G0gAAAA==
X-Change-ID: 20261203-mt6797-thermal-support-b5dde780a7f8
To: "Rafael J. Wysocki" <rafael@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Sascha Hauer <s.hauer@pengutronix.de>, 
 Henry Yen <henry.yen@mediatek.com>
Cc: Roman Vivchar <rva333@protonmail.com>, linux-pm@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, devicetree@vger.kernel.org, 
 Ben Grisdale <bengris32@protonmail.ch>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797855223; l=3689;
 i=bengris32@protonmail.ch; s=20261018; h=from:subject:message-id;
 bh=+U42rWRN1cBv2saHQ7tTbFd2aRD6fmAml97z+2+ZSFA=;
 b=TiTLftqE1Lsl+SbUOMa2W8D+rBGkg9c3gkuCiaKhsh9OCKwWS5UmtJtwRnjllYgAgN3yyI0mh
 ysZWm8ICwKyDLd1Zy/YYShJx2JErQPqkBtkB4q5E1DRCUpC6PbplDhW
X-Developer-Key: i=bengris32@protonmail.ch; a=ed25519;
 pk=4ewFRC2yNph/tXokHVzIDlgOA9Hxecf1AlBuD4eOnaU=
X-Endpoint-Received: by B4 Relay for bengris32@protonmail.ch/20261018 with
 auth_id=1233
X-Original-From: Ben Grisdale <bengris32@protonmail.ch>
Reply-To: bengris32@protonmail.ch

This patch series adds support to the MediaTek auxadc thermal driver
for adjusting the sampling mode of sensors, mobile (MT67xx) efuse
calibration support and support for the auxadc thermal sensors
of the MT6797 SoC.

Currently, the auxadc thermal driver classifies "versions" of
thermal sensors as V1 - V3. For MT67xx, a new "V1.5" version is
added with the mobile specific efuse calibration handling. Aside
from the differences in efuse layout, the hardware seems closer
to V1 than V2 / V3.

Though, I myself am not at all sure if "V1.5" is a real version
that is formally defined by MediaTek. I only named it V1.5
since it is mostly V1 with a close to V2 efuse layout.

In the future it may be worth getting rid of the whole "versions"
classification altogether. Instead, move each existing version's
behaviour into an explicit field in platform data, i.e.

        if (mt->conf->version != MTK_THERMAL_V1 &&
            mt->conf->version != MTK_THERMAL_V1_5)
                mtk_thermal_release_periodic_ts(mt, auxadc_base);

Would become

        if (mt->conf->release_periodic_ts)
                mtk_thermal_release_periodic_ts(mt, auxadc_base);

And the same would be done for efuse value extraction / raw_to_mcelsius,
that way, there would be no debate over which versions actually exist
and the driver would be able to support an arbitrary combination of
thermal characteristics for any platforms which are outliers from the
rest.

The associated device tree updates (adding the thermal controller
node) will be submitted in a later series that includes many fixups
for the existing MT6797 device tree.

This series has been tested on a 96boards Helio X20 development board.

Signed-off-by: Ben Grisdale <bengris32@protonmail.ch>
---
Changes in v2:
- New patch: return THERMAL_TEMP_INVALID for raw == 0 in
  raw_to_mcelsius_v2() (identified by Shasiko) and then do
  the same for raw_to_mcelsius_v1_5().
- Avoid left-shift of negative value when negating the result in
  raw_to_mcelsius_v1_5()
- Share the first half of the V1 efuse parsing code with V1.5
  instead of duplicating it.
- Link to v1: https://patch.msgid.link/20261203-mt6797-thermal-support-v1-0-19595fe11814@protonmail.ch

To: "Rafael J. Wysocki" <rafael@kernel.org>
To: Daniel Lezcano <daniel.lezcano@kernel.org>
To: Zhang Rui <rui.zhang@intel.com>
To: Lukasz Luba <lukasz.luba@arm.com>
To: Matthias Brugger <matthias.bgg@gmail.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: Sascha Hauer <s.hauer@pengutronix.de>
To: Henry Yen <henry.yen@mediatek.com>
Cc: linux-pm@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-mediatek@lists.infradead.org
Cc: devicetree@vger.kernel.org

---
Ben Grisdale (3):
      thermal/drivers/mediatek: Return invalid temperature for raw == 0
      thermal/drivers/mediatek: Add efuse calibration support for mobile SoCs
      thermal/drivers/mediatek: Add support for setting sampling mode per SoC

Roman Vivchar (2):
      dt-bindings: thermal: mediatek,thermal: Add MT6797
      thermal/drivers/mediatek: Add MT6797 support

 .../bindings/thermal/mediatek,thermal.yaml         |   1 +
 drivers/thermal/mediatek/auxadc_thermal.c          | 192 ++++++++++++++++++++-
 2 files changed, 187 insertions(+), 6 deletions(-)
---
base-commit: 799dd936553182df5770dde7f38d94c8337df75a
change-id: 20261203-mt6797-thermal-support-b5dde780a7f8

Best regards,
--  
Ben Grisdale <bengris32@protonmail.ch>


