Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797150825;
	b=EuqDW+i5i9WKImGG5SjEkecKV3S/zX7TnO5fV3bBlClZlm3EFmpNaFSiyfv4w6plJ6el
	 LL/iEo+1kS09Z0hVtjZDgbMd7MCwsfXN8qwTnBJv9Yd0WAxEXfN4ryhAx3F3f0XCxbHVu
	 KeW5Jt244IQoJZWnnYMFyfEoO7CavChRz2w+2yndBl9O+pbffPBHqi/oJ/2M5H+LCz6oV
	 g4rG7DfYMKr9WBmIWcQIRfVt5yxxvg9FrfUWVtMRlwf9q6vklRvxQzgqW7Si8wY0JPOAb
	 7y/CyJE1Ob4BCYqtbhyVexZpN/iXH4jmGC3wuz9AMPf6h3UjPRy/zBMMCaRR6KXrWnA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797150825;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=TubIs8RJYMOQ0kJzYwGY8zqJqFFpnQ7vbzq+4dl79o8=;
	b=sQFlFWyAycvN4ZXWzTFJvVEwR6XBm1E6FLf8ix9pdOPA1/gaMgStwFZ4WSzwIrB2TZwS
	 aHKI+QaONYV+/MXESpQjpy85/i6XtuNvgJ6Q8SYxSHEBjYKbEbug+ozu7pwibsn514bdu
	 GuxDKLGo+w5OkKxybHAbqFN1pZjAqZIR+lhO1q70cU6IVg0W0yg5jo2evCByhryIsTjMu
	 AFD/BKKNGUuSDLbM6fTs7dUObkbBh1EjVKfsjAxJXEWvTfq9iq4K7kZvyv4JWBB7elxzK
	 fjiB3clblFHRHj49Bx7bjDqHWZpGPe+iR/N98l3pLPTZvgIfoJsVtQpoLRp2R+x9GKw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hBNYz32z;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9C38606B571;
	Sun, 13 Dec 2026 08:33:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hBNYz32z
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797150825;
	b=O+9Fe/knEJq3GVSEvj7LRzFPjvX3FfaN4odxCXq8NjFkmXRX4CvczX4aNoaONZFmzQv4
	 OXiXARjC2gLNQGHGFt7gpI25BSnDEhPr6l+KyHZr3B41nGQHn5xHuSZMokm8+kQQ4xn8W
	 +eKBWjoKG+RHt93kKNZCPngoHbiBZhqMbTqHE7tVED/6j/KvE/tCRq+am/7HDjwpY7ng5
	 qvvB5zxrDDo8Vm3VfSZxwR7hX9WhttNUHJ2CCGT5e9sEt+kFBU117VkUOQmGY3nCQEcEY
	 xwHKBNuqKVR8scskk6LR4Da08lG4ABK+x4xORcIL48ElliQDamxuPFaM0rAlRRDW6fQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797150825;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=TubIs8RJYMOQ0kJzYwGY8zqJqFFpnQ7vbzq+4dl79o8=;
	b=hK4XgtY71Kz/HW3a1gjShEAKNk7mm2Q8PHqSRDA8jCTOB0LPTX9Ie+Bo6CPfKtq0r5Ct
	 NrZMMdpOiim5O+cApU7RIXCQXuI7qVOFqx+1IsYlzK2OTfRotv5D6AJ51Plq9wUt+u7Zt
	 0xweBDmJt7eXxz1ND6GKMER0Cuq60LSOlBOd+nVQx+hlb2eFA0AyCVHHV0hiTYISl9H9E
	 DlLredIByp5Do63TETKLnUKoEFZHY+X+mfAB0OinztJlxhUWtB4YFd3D+MaDKEQqahZ9Y
	 lvVQ3U4e0DB2drxL34FyaQgZw/xknirACLZiGNsFL0hJLwdtOr7ZG79x0JjoM/DwNQg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DF08F1F01572;
	Sun, 13 Dec 2026 08:33:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797150825;
	bh=TubIs8RJYMOQ0kJzYwGY8zqJqFFpnQ7vbzq+4dl79o8=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=hBNYz32zOb7ZrqyPLT5FJJMvueNRAnclQetFX7lyMD9Ga5bLy5si93x2SdJ4uFKjR
	 Q5CyNfk8JhV753p4yXak03qaPqG6Ck/OEccH248CAzGPkTaEekddZ0Ue7oLtO710Yk
	 1+gwcPS1dHMemnOftb6F2inp3SaTUcadGqDbiwW/IFG+2GR3ZVkgn06fBkciKcCSu/
	 plQ27z7S/+PzByfs93ioNbd6Cx/RTQiQXVktFd5pUDwjk//8nDzgMSZaupSdy5VEyx
	 e5s04unyHLwGd/wisAzoOHCI3Jq43pBDaY+f/ACHUOQSr7UGXRdiOIeVOzqXK2HPjG
	 N+xbk5ZCNCMfw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6CDEA532BF;
	Sun, 13 Dec 2026 08:33:44 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Subject: [PATCH 0/6] pmdomain: mediatek: Add MT6983
Date: Sun, 13 Dec 2026 14:03:42 +0530
Message-Id: <20261213-aries-pmdomain-v1-0-325880e0685d@yahoo.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMyw5AMBCF4VeRWWui07i+iliUDkaipEUk4t0Vy
 y8557/Ak2PyUEUXODrY82IDZBxBN2o7kGATDJhgJlEqod+5WGezzJqtyFUqMStKNKggnFZHPZ9
 fsG5++72dqNveCtz3A0ndWRdyAAAA
X-Change-ID: 20261213-aries-pmdomain-735126892d23
To: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Ulf Hansson <ulfh@kernel.org>
Cc: mfd@lists.linux.dev, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, linux-pm@vger.kernel.org, 
 phone-devel@vger.kernel.org, Venkat Yadlapati <venkat.yadlapati@yahoo.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797150822; l=2418;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=FLIY/rKDjETsIbMJszSH29HEe8muXRLJHo+Sb4h5P58=;
 b=7k+MdbdcvlsyIZsyNaXj8GJA3RgBjCwhkZ2jEJXxjGszV1zioUGxG24+qhjHBjLWlN1FujquE
 pfCPFtiz/F7AULrmxqMD4x2Nik4clzIxR+1nIoE3DB9UQy0IdO4AUTm
X-Developer-Key: i=venkat.yadlapati@yahoo.com; a=ed25519;
 pk=e8KStCtEMvUP1Se/riB/KVnDAQFEVR2Dw2PcuA8/eME=
X-Endpoint-Received: by B4 Relay for venkat.yadlapati@yahoo.com/20261023
 with auth_id=1303
X-Original-From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Reply-To: venkat.yadlapati@yahoo.com

Add the power domains of the MediaTek MT6983 (Dimensity 9000), as found
on the OnePlus Pad: modem, connectivity, the multimedia infrastructure,
the two display domains, the audio DSP infrastructure and audio, the VCP
multimedia processor, camera, and the video decoder and encoder domains.

The common driver needs three things for it: an extra SRAM bank enable
bit on some domains, bus protection blocks that are optional per domain
(the VLPCFG ones are only used by a few domains), and room for the ten
bus protection steps of the multimedia infrastructure domain.

Patch 3 is a fix: when a bus protection step fails during power off, the
steps already enabled were left on, isolating part of the bus of a
domain that stays on. This happened with the VDE1 video decoder domain.

The multimedia infrastructure and display domains are kept on for now:
the SMI, IOMMU and display routing state isn't restored after a power
cycle yet. With the display domain turned off in s2idle, the CRTC timed
out waiting for a vblank on resume.

Tested on the OnePlus Pad: s2idle, the video decoder and encoder,
cameras, and the audio domains turning off when idle.

I used an LLM-based coding assistant to help write and split these
patches. I reviewed every change and tested them on the OnePlus Pad.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
Venkat Yadlapati (6):
      dt-bindings: power: mediatek: Add MT6983 power controller
      pmdomain: mediatek: Support extra SRAM bank enable bits
      pmdomain: mediatek: Undo the bus protection of a failed power off
      pmdomain: mediatek: Allow optional bus protection blocks
      pmdomain: mediatek: Allow ten bus protection steps per domain
      pmdomain: mediatek: Add MT6983 power domains

 .../bindings/mfd/mediatek,mt8195-scpsys.yaml       |   1 +
 .../bindings/power/mediatek,power-controller.yaml  |  22 ++
 drivers/pmdomain/mediatek/mt6983-pm-domains.h      | 346 +++++++++++++++++++++
 drivers/pmdomain/mediatek/mtk-pm-domains.c         |  85 ++++-
 drivers/pmdomain/mediatek/mtk-pm-domains.h         |   7 +-
 include/dt-bindings/power/mediatek,mt6983-power.h  |  22 ++
 6 files changed, 466 insertions(+), 17 deletions(-)
---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20261213-aries-pmdomain-735126892d23

Best regards,
--  
Venkat Yadlapati <venkat.yadlapati@yahoo.com>


