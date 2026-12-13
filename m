Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797150875;
	b=Xz/Aun1B0n2e3QC66KdtuON1jQnkCGOjWih5NZiUYk+r1TCPM7MJRZxcJXXCaDMUJbZ6
	 8qu0EGxdKXRRdDC4Kp+wTeLEKdR5x+vc8mTcczVUE8XsifTcyYwPz28cQGB1fAAFq8Hwk
	 z2e9n4LQcyRUMm+iicjDGCN/EC4yINMzobAuZqArpZUjJ6GENflJIobOl3Hl0/M7E2eDB
	 TYDM0WSB9FBsQo+1X97mEdDph3Ee7i+hs6wHtuvgPwh6ekRPaIpd7woTC0nnRAM3p4X8n
	 uNUIp+0sdOInZCwgnHlGEvEYD8UyuyTyDX4dfMd/sO+8+RDVQPxUcoup6MGTWamblqA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797150875;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=DuWJ20Dln5g0oKsYVa/oy2niSLu/UPJE3weRUDVgx74=;
	b=AZQYzSkvGCyaSfM6EaCmvV+hOCUPRev1KgiS3l7lZCJc0knxWlmMbMJrzdhE4n8NssW6
	 YoHsc50podTRsOrmExiGpvHWUhUQHmZNwtI5CI/QJ1BasXEEzueJ9tDo8mWTsh0lk1cdR
	 rSG3GMCfK8C0O9yXo/xbRFgLAasC26c+n3JifC725dBzlQZEoqgTIwwX4vOYce4DKk5j2
	 DXT7VuE88XCws57UK9X79a+yJMW8nkLjKX7eXjMIAM5AzC3J+IaZzX+4ZwZlc5tMueZfq
	 GZ+XZx1/fBduWsiPI72Gh9h9NprAGvggEurnxs43ohvCi1syWUw30UjkkU053NCE0SQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d6gfBqMF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DF8A607852C;
	Sun, 13 Dec 2026 08:34:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d6gfBqMF
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797150875;
	b=2+qHl+0knxTlxBA1o4FjlLAQoNk/QARh4VgqRKMoYmaZ6P4c6Mkjim+Og+/kRp9RGMgM
	 KoBRBID17blO5thbwEulNFZkEAlg5zOyuaQHo90aheb71YTN2KAcq0oBospyIZEESRtXv
	 hNJNtsY2x1DCfHu9J8w8x8JoP4je1y8VXST72f/FXdcIMAlz7/jDnF6s+z0GoqjFGNlxf
	 2iwNbnZohzV+p3GsGXuRo5g1/rcCcsCo+ohkYa3G2YiwBp+sRjwmBAcGq6k4593oxJvxF
	 wSgcj2BeG/mbXu3Xye0ZmWlfRGD5Poqm2cme/uFTbS2A+A7D5dPCji5JyZqMa3nlgbg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797150875;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=DuWJ20Dln5g0oKsYVa/oy2niSLu/UPJE3weRUDVgx74=;
	b=KOnz3HIwYOQJ+miPtVIGiIHMEdyfkdrC+PYLapCzsSGQllS6jSE50TyjOTgF49XVnp8S
	 mM8ntNwRqkN7Br8iMSq84rOayZTkR8VwaIv4lggyyJPXUA8Ii85wzTJ488ukyXtXY4PCP
	 Fe9DpNO7BHLHW6Q91u6Uiqn9anwl5noiqi45L+01y5IsFLRyCoQElqDt6BWn+g1xCiKUe
	 AVkuQpOfW5WxK1DmX1Jn3HqbKKRPNgU4qH9XN0ThBkV8Tei5fQugJ+Yyd7kw21gV1Z7db
	 y5IZao+6ogu1Q1wWqKihYHBaZI6T0cmvsCa0kmaszs80cM9kc/wIgWMduztZ+SMKjTg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A033B1F0156D;
	Sun, 13 Dec 2026 08:34:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797150875;
	bh=DuWJ20Dln5g0oKsYVa/oy2niSLu/UPJE3weRUDVgx74=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=d6gfBqMFQfkoOAn+VVkV9SWO5LXaMddx/LzsSQM5EQmojHtTW60WOos3sB2aT1eDE
	 bweQ9AtLU7NUpsrmfMbgjQKfgDq8gcTTj8qzTjeU6WzLdSdBcNQCJrRjI+I7yEf6Oc
	 Q8JjyPdQWLc74zzvuqkMo1hr1rP6D2HaJWDvGTUDlNrU8eVincL5HpV+nXu8eerz3q
	 8Q1WPsKOOK3vb2lo/bUDIp9La+TYEP6EAgCykUiQDEUY5Jl0t65SUz+3KMgswyLD27
	 HB7bAIANmu+L/hGmjiA6w3ow3rAMsxntdRtJyv0jR0y5ijNusuwrCpBdYCM0sN2bPd
	 pnzN5vEPkVlXA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2D21C53317;
	Sun, 13 Dec 2026 08:34:32 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Subject: [PATCH 00/11] Add the MediaTek MT6375 subPMIC
Date: Sun, 13 Dec 2026 14:04:23 +0530
Message-Id: <20261213-aries-mt6375-v1-0-ec9d2d66f980@yahoo.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMywqAIBCF4VeJWSc0Vga9SrQwnWqCLmhFIL17V
 ssPzvkDeHJMHuokgKOTPa9LBKYJmFEvAwm20SAzqVBiLvQ7F/Ou8qoUplJYoLSGeoR42Rz1fH2
 5pv3tj24is78NuO8Hd48SPHAAAAA=
X-Change-ID: 20261213-aries-mt6375-c761412dcef1
To: Sebastian Reichel <sre@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Chunfeng Yun <chunfeng.yun@mediatek.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Lee Jones <lee@kernel.org>, 
 Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, 
 Badhri Jagan Sridharan <badhri@google.com>, 
 Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>
Cc: linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, linux-usb@vger.kernel.org, 
 mfd@lists.linux.dev, linux-iio@vger.kernel.org, phone-devel@vger.kernel.org, 
 Venkat Yadlapati <venkat.yadlapati@yahoo.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797150863; l=3125;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=hxzhcqh7+7k1jO698GMZ9sOY3AsixWDwWU0r48bQhFM=;
 b=5ybvixGCmc6LWvRYkF6vtOmirUElfmMlqdWl6elx5yLoBFacfiOn0L/6z4j34keS6Fu0hR9Gc
 llbOPvzhb2ZBK4Q3/xB5FBK0p2shOSgYC/yVvRe7veWDESIIjfGzv/H
X-Developer-Key: i=venkat.yadlapati@yahoo.com; a=ed25519;
 pk=e8KStCtEMvUP1Se/riB/KVnDAQFEVR2Dw2PcuA8/eME=
X-Endpoint-Received: by B4 Relay for venkat.yadlapati@yahoo.com/20261023
 with auth_id=1303
X-Original-From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Reply-To: venkat.yadlapati@yahoo.com

The MT6375 is the charger and USB Type-C companion PMIC of MediaTek
MT6983 boards such as the OnePlus Pad: buck charger, fuel gauge, ADC and
TCPC with BC1.2 detection. Add bindings and drivers for them, and let
TCPM run BC1.2 detection through the port controller.

The Type-C driver (last patch) uses PHY_USB_DEVICE_BC12, added by
"phy: mediatek: xsphy: Add a BC1.2 detection submode" in the MT6983 USB
series sent at the same time. The other patches don't depend on it.

Tested on the OnePlus Pad: charging, the battery level and the Type-C
port in gadget mode.

I used an LLM-based coding assistant to help write and split these
patches. I reviewed every change and tested them on the OnePlus Pad.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
Venkat Yadlapati (11):
      dt-bindings: power: supply: Add MediaTek MT6375 charger
      dt-bindings: power: supply: Add MediaTek MT6375 fuel gauge
      dt-bindings: usb: Add MediaTek MT6375 Type-C port controller
      dt-bindings: mfd: Add MediaTek MT6375 SubPMIC
      mfd: Add MediaTek MT6375 SubPMIC
      iio: adc: Add MediaTek MT6375 ADC
      power: supply: Add MediaTek MT6375 charger
      power: supply: Add MediaTek MT6375 fuel gauge
      usb: typec: tcpm: Support BC1.2 charger detection
      usb: typec: tcpci: Pass the BC1.2 operations through
      usb: typec: tcpci: Add MediaTek MT6375 driver

 .../devicetree/bindings/mfd/mediatek,mt6375.yaml   | 152 ++++++
 .../power/supply/mediatek,mt6375-charger.yaml      |  47 ++
 .../power/supply/mediatek,mt6375-gauge.yaml        |  93 ++++
 .../bindings/usb/mediatek,mt6375-tcpc.yaml         |  58 ++
 MAINTAINERS                                        |  13 +
 drivers/iio/adc/Kconfig                            |   9 +
 drivers/iio/adc/Makefile                           |   1 +
 drivers/iio/adc/mt6375-adc.c                       | 272 ++++++++++
 drivers/mfd/Kconfig                                |  12 +
 drivers/mfd/Makefile                               |   1 +
 drivers/mfd/mt6375.c                               | 259 +++++++++
 drivers/power/supply/Kconfig                       |  18 +
 drivers/power/supply/Makefile                      |   2 +
 drivers/power/supply/mt6375-charger.c              | 466 ++++++++++++++++
 drivers/power/supply/mt6375-gauge.c                | 604 +++++++++++++++++++++
 drivers/usb/typec/tcpm/Kconfig                     |   9 +
 drivers/usb/typec/tcpm/Makefile                    |   1 +
 drivers/usb/typec/tcpm/tcpci.c                     |  19 +
 drivers/usb/typec/tcpm/tcpci_mt6375.c              | 356 ++++++++++++
 drivers/usb/typec/tcpm/tcpm.c                      | 104 +++-
 include/dt-bindings/iio/adc/mediatek,mt6375-adc.h  |  26 +
 include/linux/usb/tcpci.h                          |   6 +
 include/linux/usb/tcpm.h                           |  10 +
 23 files changed, 2535 insertions(+), 3 deletions(-)
---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20261213-aries-mt6375-c761412dcef1

Best regards,
--  
Venkat Yadlapati <venkat.yadlapati@yahoo.com>


