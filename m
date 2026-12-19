Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.122
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797672139;
	b=qt34YqmzY/c5cpG1jXWycN2ClSXTsLuj3pn3SbP5EBiQbc7H/fLIypcHX52eARyOTarj
	 TivcAJK94nNPNVkRyzV01Kdf5R8NCk+YRUIBfhijE6/njyZpjPwmB6g9TmwIBSRdMcDn2
	 tv0rUV+4qV6ID4PDvc5UdxgfgPwaFVsHHpxuJz5I5AqfwC7Nb1eHzxcihTUVFZytQd1ME
	 1SFeykTEY/Wve5zHH5GCzbXYyukzGvlhgrCnHS0eCaZBpZe3HBMOEmxdX0XASPzaLN/Sx
	 wWQ2qVe2VTSqP7rwHIjsbQulz0kQc9ASPe4+z1HM33PEummDKgrh2PEE1YAWKUULe6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797672139;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DgRzsUazZNIJYDY2/6Xc33E9vjFOY+cUWXU+BgTPim8=;
	b=i2sVxMJCEDehYe6MCJvOV7LWw+u+rjVNJXC6RX/vKhPJecjx4ySePoeRe82ofb/DwoMY
	 BZVOmNZpgAmzd1PVD77QYJxP6lKCt8cEpbwuy19jtpIDSK7f9jjKFnGt5GmoFNYl1/bY0
	 OKAz1QgpOqxVifRSWcwpZ5WlrG/dv1zHjxRqA2GTeolNOzA+a0DD0L+SHhDEP0O5LANtS
	 NdwRSlG94scPhsXjNSAYv8heDSdDGMn50r6lSi3D9JdLq4xV4JtCMvhJw7is4UO4N2O1/
	 c9BtiRHLMkPPAhJe1rbulU3HwkOVUs+JbAi4pmNhfkMLLRGQYLAJHSTKx/IkS2xKyQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=U296JWWF;
	arc=none smtp.remote-ip=115.124.28.122
Received: from out28-122.mail.aliyun.com (out28-122.mail.aliyun.com [115.124.28.122])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45D30606A32F;
	Sat, 19 Dec 2026 09:22:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45D30606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=U296JWWF
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1797672129; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=DgRzsUazZNIJYDY2/6Xc33E9vjFOY+cUWXU+BgTPim8=;
	b=U296JWWFzTWT8Uv2Nxq0anLndH0ONElj1S7DP3dxNQ7k/e9q6fuxmfqf5X0FIZrWy3/GXJRyPmvHeYObRlounxCZSBN/2/oK7rRqny/EPgSqHLP4wvVNtUWEw9n1smER2kCsQ3xMRe12rfa7BucQgAYVYt23hV/w/c7uQrUYDXM=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.07467701|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_regular_dialog|0.00475914-0.00167823-0.993563;FP=8653621460350863281|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033045038069;MF=liuc63@xiaopeng.com;NM=1;PH=DS;RN=9;RT=9;SR=0;TI=SMTPD_---.kRZbfWI_1797672127;
Received: from localhost(mailfrom:liuc63@xiaopeng.com fp:SMTPD_---.kRZbfWI_1797672127 cluster:ay29)
          by smtp.aliyun-inc.com;
          Sat, 19 Dec 2026 17:22:08 +0800
From: Liu Chao <liuc63@xiaopeng.com>
To: Linus Walleij <linusw@kernel.org>,
	Sebastian Reichel <sre@kernel.org>
Cc: Liu Chao <liuc63@xiaopeng.com>,
	Lin Qiaojie <linqj@xiaopeng.com>,
	Arun Murthy <arun.murthy@stericsson.com>,
	Anton Vorontsov <anton.vorontsov@linaro.org>,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] power: supply: ab8500_charger: read the notifier payload after checking it
Date: Sat, 19 Dec 2026 17:22:07 +0800
Message-ID: <20261219092207.2037575-1-liuc63@xiaopeng.com>
X-Mailer: git-send-email 2.50.1
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

ab8500_charger_usb_notifier_call() takes the current of the USB link from
the payload of the notification before it knows which notification it is
handling:

	unsigned mA = *((unsigned *)power);

	if (event != USB_EVENT_VBUS) {
		dev_dbg(di->dev, "not a standard host, returning\n");
		return NOTIFY_DONE;
	}

Only the VBUS notification is supposed to carry a pointer to that value.
The paired ab8500 PHY passes &ab->vbus_draw, a valid unsigned pointer,
for every event, so the dereference is safe on the standard ux500 setup.
However, each PHY has its own private notifier chain, and the charger
binds to whichever PHY usb_get_phy(USB_PHY_TYPE_USB2) returns. If that is
a different PHY, the payload is not guaranteed: phy-generic, for example,
passes otg->gadget, which may be NULL or may not point to an unsigned int
at all. Reading the payload before checking the event violates the
notifier contract and is a latent hazard in that case.

Read the value after the event has been checked, and ignore a
notification that carries no payload.

Fixes: 84edbeeab67c ("ab8500-charger: AB8500 charger driver")
Cc: stable@vger.kernel.org
Signed-off-by: Liu Chao <liuc63@xiaopeng.com>
Reviewed-by: Lin Qiaojie <linqj@xiaopeng.com>
---
 drivers/power/supply/ab8500_charger.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/power/supply/ab8500_charger.c b/drivers/power/supply/ab8500_charger.c
index ff38254d06ef..74bde17bb4e0 100644
--- a/drivers/power/supply/ab8500_charger.c
+++ b/drivers/power/supply/ab8500_charger.c
@@ -3202,13 +3202,18 @@ static int ab8500_charger_usb_notifier_call(struct notifier_block *nb,
 	 * Fix the PHY driver to properly notify the desired current.
 	 * Also broadcast microampere and not milliampere.
 	 */
-	unsigned mA = *((unsigned *)power);
+	unsigned int mA;
 
 	if (event != USB_EVENT_VBUS) {
 		dev_dbg(di->dev, "not a standard host, returning\n");
 		return NOTIFY_DONE;
 	}
 
+	if (!power)
+		return NOTIFY_DONE;
+
+	mA = *((unsigned int *)power);
+
 	/* TODO: State is fabricate  here. See if charger really needs USB
 	 * state or if mA is enough
 	 */
-- 
2.50.1

