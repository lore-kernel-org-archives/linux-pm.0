Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796299419;
	b=UQzBUQWtrSxC1lMLLJtGbX1Us9hkhXmyJ+tdOwkhOHvsilPVdEtKHS0e1plHpdGfczx2
	 HOaINSMM0sH9EMVJcQCiqTsNbkZyTJDN2WfxV+Yp4aUo0fe0J2WT4ofGFqNR5OgqjQkRA
	 DhGss0ik9vZ7qhAEZcgL6OjEcJNzGCw/Bjl+1IjU6hez6vOMXlgC5zXH1h7q3c7MSV9Rg
	 p1UfQU6jx1lgZP4A/9rfAmMY7phgYrmWFw1+ahCUfFlIoOmAJTDbQaJP4wRoLGxNtb+1m
	 9UYcS+oLGWc3MQVI6dNdHj3aUHrV24FIB9oXkadfsYFRRXIQx9vDraiP8kVguWC27/Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796299419;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=23zvRXYRPqnIOwpelp8OwF66OsY0+NiMEIhuw6WpPTk=;
	b=syFpKRd/jMmlN5CbQvhI6MDH3GFBExB60SL9xfHJ3xUTJASZVIOkv0IvbqPilvw7ksZu
	 E6pnC5kRtawJJFC1kf6jM+JQ5+f01CbxNkOVWkzzCYQFFtH5qmtyjOe+3BKCPiK6XShqS
	 Zu+G6fQq/ZlRXsMST3dThYCpFc+3qgAcveLFErT7RonpJ9+jwdQEDDyZILphIB1ZWl25Y
	 97gJljnkZ3KEOJexQNlXIeuWfcrnzd8vdaZ/bzZY25XffyphInUYf6OS7o5pHGT7s7vwM
	 f6hXHVPe3VjpBornjKN9StZTyYKmuqUWVV4AAThd5wR90ttTtv9+LJz1+Rt0bUuLWRg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YEkrxhf+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CABC606A322;
	Thu,  3 Dec 2026 12:03:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YEkrxhf+
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796299419;
	b=GlbndQnP4korWTGxTmXYE2u+nv/w6qKH804BFseIzmOyjdRQnaVTya+J7tCeVN8NBSoq
	 wIxkyzCd0rJuFoCrGwG8Q8Af50G9JnrHErJEEbQQGDrLNjkjmtutejTR/WmNt5JHuvOhd
	 LAD1Vh+VanqQFvQR51wa4KT2bR1/MCf/5MAXLuzQxzAHhIzMqW9+kJg7rusK6AolKBW8N
	 v2NiC9akbNOUHyb6SMnJPjw19UpcArWK6M9jFiRBhjHJv/5ModEhM/gkMb5RmyRspAm6z
	 TJbYGnBJYd2pXQb0mgUKYV+ESn69qfLD0pby4iPbynKNl3JyYbiVH3HQeR3R+9fJd6w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796299419;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=23zvRXYRPqnIOwpelp8OwF66OsY0+NiMEIhuw6WpPTk=;
	b=toeUbX6m8gmn9mTjHjscL2chAF+amW3rfz1QVPqo5F7B/J4fLyl6eHlSVInb119l6oqg
	 H2W3K3NV5Rq9fR0OLnYyetU8zqomKd6a1/evEv0Nn11Mie451qhe2bZY/FQ0RPbLytWvZ
	 AGHV40ydNSdr4zzKWzDTZcAthhwbhA5p9qGdNZ9S9IkBveInzCUGyxJA6cZctJUq9NN8q
	 +TAGpYemDy16GF0IZetEcMR/6UQmc7AoZb2lupSLpr+bCItGi/3Ip+uNZuOtDYxnEzBLz
	 iTR9pSlJImKeUouVGkzszPPn2+DfGfIc9ekFpqStP+4NZtZyrKG+B+2rWp6JIHRuwEA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9C2341F00893;
	Thu,  3 Dec 2026 12:03:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796299419;
	bh=23zvRXYRPqnIOwpelp8OwF66OsY0+NiMEIhuw6WpPTk=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=YEkrxhf+oX0/c5wFO670Y2qvPub4SRCJYIy7SKN1HON/etGTHz3Vw6ZV+OEUO0XPY
	 2rOl7y7rBxvCmiLbtSTwz+5KFROSjOkr/g7GIFtVED3CFEUEhabcUjm84UoLTYVYrg
	 bI7gAWuSt9zP1TdofvIx9Lfr7YrFS3pIcGynYjJRc4r3V0xJofNOo6dCnkkgmTC/Li
	 gDqiWAcx3tJ57KB1rImx3qR+M1zdzUT5cV9pH1HoioUDYqZtvrVLWpXyL95RiHZbmv
	 aJgZtS6w8u9LhBoNEQMEKv1P6uKFxbYcsKGYzMMmVLovetyisvPa0PewpbR4jCdfCK
	 oYwYeFV1YOOgg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id F30C94F95C;
	Thu,  3 Dec 2026 12:03:37 +0000 (UTC)
From: Ben Grisdale via B4 Relay <devnull+bengris32.protonmail.ch@kernel.org>
Subject: [PATCH 0/4] thermal/drivers/mediatek: Sampling mode, mobile
 calibration & MT6797 support
Date: Thu, 03 Dec 2026 12:03:23 +0000
Message-Id: <20261203-mt6797-thermal-support-v1-0-19595fe11814@protonmail.ch>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMTQ6CMBBA4auQWTtJqZGiVzEuCh1gCD/NTDEmh
 LtbZfkt3ttBSZgUHsUOQm9WXpeM8lJAO/ilJ+SQDdbYqrTminOq3N1hGkhmP6FuMa6SsLmFQK4
 23nU15DgKdfz5j5+v07o1I7Xpd4Pj+AJIDxjoegAAAA==
X-Change-ID: 20261203-mt6797-thermal-support-b5dde780a7f8
To: "Rafael J. Wysocki" <rafael@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Sascha Hauer <s.hauer@pengutronix.de>
Cc: Roman Vivchar <rva333@protonmail.com>, linux-pm@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, devicetree@vger.kernel.org, 
 Ben Grisdale <bengris32@protonmail.ch>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796299417; l=2472;
 i=bengris32@protonmail.ch; s=20261018; h=from:subject:message-id;
 bh=RBUMpoK6O9NjQ2DfIq8kTlN97w/gGDmdhDzTFedQ9Ks=;
 b=1lhxUfkstc6ojS3HFesuVkDVyTw7ikQ9c5LqVFADaqk+AbcGx3ttf1rsOFKyGss5mXbgnaIE9
 O3vuO+ShldWDBdivCzJF6J4i9h9btwbJ9WR0H5ha+cvY06xp+JwJHCM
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
Ben Grisdale (2):
      thermal/drivers/mediatek: Add efuse calibration support for mobile SoCs
      thermal/drivers/mediatek: Add support for setting sampling mode per SoC

Roman Vivchar (2):
      dt-bindings: thermal: mediatek,thermal: Add MT6797
      thermal/drivers/mediatek: Add MT6797 support

 .../bindings/thermal/mediatek,thermal.yaml         |   1 +
 drivers/thermal/mediatek/auxadc_thermal.c          | 205 ++++++++++++++++++++-
 2 files changed, 202 insertions(+), 4 deletions(-)
---
base-commit: 799dd936553182df5770dde7f38d94c8337df75a
change-id: 20261203-mt6797-thermal-support-b5dde780a7f8

Best regards,
--  
Ben Grisdale <bengris32@protonmail.ch>


