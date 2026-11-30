Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796022298;
	b=CKe15r6mfUEFNO5ucS1Dwr4qT/oZiWHxGE+07c4J2qq658aEP8fyqaas+Wc8AanYCSUB
	 lD0fh3GUaO6LZSekTtkur7yWmQiveDEeAaIVrS1rnGjAtF7KHiFsM7Hwc/SLBkjYXLA0G
	 AWORxoO4QqiYcuEitqFpqbj3bMkFBLtKNNzDTA2JxogI80jvDuN5oOFYLwjDjSBzODGFn
	 y6kMb3GY+Q7y/o63uFknz5egUWN6VLXFKxO3XiRBYQMQ6EqNnCz37dShOIoV3zHCENvK0
	 9blShQCSH+sUqcyiIGzv4ZMPBuLmITDlL97CoCb7HYskEtoJcvY4GmZ0HqeIEqzXz+w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796022298;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=FN3Bbbst5D0sGRM0932dqc0PNYvsp0yyVthhcry7hX4=;
	b=A96yABARUvhK7YElrrMbl6hzt5Uc8mSoscW+ea39nXI48rORWsOUcmtMnZ0XxZQTJy6x
	 OUWQUdBI37VT7OHGMVDmXqsP+xjdfY8J0BvFVMx5e0Y0tnexfRXcveNGlXofW3aYPZZL/
	 tCbaWYAwA/iFahyyHSv+HXYZTTdTJTaDGV+C7C5eGO2egXYXbTZCMU0ELDskmitT3JguJ
	 DoUBrKrlFoTNXL0BjhG8g1gU38F/XXZewn8E8MdHqCxP5AalmvGztR1rbZgB8OUqrU+hg
	 YRVThr+s/FnW/R2BaSyGHlu6ap2L7At+CoMhs6G3SSm3i9LKASd4XWz7A4ldAh27CPg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WLk6eQga;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 317D1606A325;
	Mon, 30 Nov 2026 07:04:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WLk6eQga
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796022297;
	b=RN6/Zen4FxRTIl46XI/gqc+48jYsnujELJ74c/faeVDgznQFGLva4A0PCEf+SpYLP24h
	 tlHCHBWyTFDyPxPKMDnFRachs5I3JOddxRASKf3hFf60PS+ITIFZRjm3svtc1jZGov8Xw
	 akiX3p9CceJWKB/A3vlhDwA1rQMvAKtPi9bCcGqGl9k8d4EpAGO34ZjGAtrxk95YAwkjr
	 sHMUWeW4qn/IRevQHbdnUfOIrRKYJWYwfJi5klu3Ks+sZBIZQrSox7P+qYF+Mix/7r/CH
	 k/mmyraeNWgwAiDbT99owTz4cTo3qios0zBw3VW5gkRsFz6XPdqJUcpZGlKN/xxpvYA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796022297;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=FN3Bbbst5D0sGRM0932dqc0PNYvsp0yyVthhcry7hX4=;
	b=bT3wDQ6P5JQbHewqs6tqF5vFkTmK9k6DGiTE+c0gyR6JYkiJ5K12pTOlLF8p8T+94N5W
	 Erh0WoXoYJwu1vxIMiiwjcTKqkuKOy1Md3YGS+fHg5LACYp9vBmEvntmDzCphd3Vcv/At
	 wwqvJdc1UTiqKJ6zd5j64NOO8Iwajt/oc/MEnqIrDhybue2Xi0mSpb4lLIWWDvl3bxBUM
	 s8boOLsKqcr6m0JKyd+njD9CVQhkJC+hA6RlsFHQf3Ns6MCWia5jYeeC4e4Ufn2EdF9jW
	 wqUqqVgCUIsUma7dJjUqag48iB+xfrZ5lGXN7P5dD8btDutzq3ouZUNzQaGxwIE1Mpg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7D8651F00899;
	Mon, 30 Nov 2026 07:04:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796022297;
	bh=FN3Bbbst5D0sGRM0932dqc0PNYvsp0yyVthhcry7hX4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=WLk6eQgaZODtcpM8Oskag6/Xh9uvNFJQblHs1Y4tqMC3ZqCghexK2MczLSskpiMA5
	 26HSd4fYpPgmf632TI79lNl3f+V5aVEDJqEr5j0xYnn5smcu2y0aOpD2uTG9QRwaB4
	 URbpiXOcPpTJi2fRKgTCgxtOn5DuKmrLqqJL1UYcuE0JcMCQMG6/KG6gr32FcH/Ncp
	 eGvN74yCiuS3z5r0QMoUnLgApjPAOngrrzKiv0yKJ3jx0qMDGNjjVJg1CJD0J0cuWb
	 He2es9pa6diWtrgayWH86wTYI8b+zy1GZX2ppnIFSiGY6c4pDvF2jfdscOhJPTSb5i
	 Tr44OJvPlGg+g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0A3094E73D;
	Mon, 30 Nov 2026 07:04:45 +0000 (UTC)
From: Igor Velkov via B4 Relay <devnull+iav.iav.lv@kernel.org>
Date: Mon, 30 Nov 2026 07:04:37 +0000
Subject: [PATCH net v9 3/5] net: phy: stop postponing PHY interrupts when
 phy_suspend() fails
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
Message-Id: <20261130-b4-phylib-mac-pm-irq-v3-v9-3-7b9c3c9ac9f7@iav.lv>
References: <20261130-b4-phylib-mac-pm-irq-v3-v9-0-7b9c3c9ac9f7@iav.lv>
In-Reply-To: <20261130-b4-phylib-mac-pm-irq-v3-v9-0-7b9c3c9ac9f7@iav.lv>
To: Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>, 
 Russell King <linux@armlinux.org.uk>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: Thomas Gleixner <tglx@kernel.org>, linux-pm@vger.kernel.org, 
 Maxime Chevallier <maxime.chevallier@bootlin.com>, 
 Lukas Wunner <lukas@wunner.de>, 
 "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, 
 Wei Fang <wei.fang@nxp.com>, 
 =?utf-8?q?Niklas_S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>, 
 Paul Barker <paul@pbarker.dev>, 
 Florian Fainelli <florian.fainelli@broadcom.com>, 
 Doug Berger <opendmb@gmail.com>, 
 Thangaraj Samynathan <Thangaraj.S@microchip.com>, 
 Shenwei Wang <shenwei.wang@nxp.com>, 
 Haoning Cheng <Haoning.CHENG@cn.bosch.com>, 
 Willem de Bruijn <willemb@google.com>, netdev@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Igor Velkov <iav@iav.lv>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2342; i=iav@iav.lv;
 h=from:subject:message-id;
 bh=uRMMA0Q2puJNX3mPj5NSRgKeAYrUSBenrydqXPVYlvM=;
 b=owGbwMvMwCVmNH1q96v4SmbG02pJDNm8Clxlh7ZqbSnmPK0b4G6fOemr7mN+Pu7FejOmB0ucq
 ZfXtf7YUcrCIMbFICumyDLhkMatjCVX//p7mD+AmcPKBDKEgYtTACaS1cjw38dA0D4+Uf7Wjp35
 0xm3xdZU/DSecL921vlTnsUFy+48WcnI8HrXugsnLs+OfpKV9XXF+g/3X3FrCKmmq3G23p6SrXX
 yIQ8A
X-Developer-Key: i=iav@iav.lv; a=openpgp;
 fpr=90C228DA68A4D5FD4F4837E03297958BEA5F7903
X-Endpoint-Received: by B4 Relay for iav@iav.lv/default with auth_id=1060
X-Original-From: Igor Velkov <iav@iav.lv>
Reply-To: iav@iav.lv
Content-Transfer-Encoding: 7bit

From: Igor Velkov <iav@iav.lv>

When phy_suspend() fails in mdio_bus_phy_suspend(), irq_suspended
stays set and the state machine stays stopped: the PM core does not
resume a device whose suspend callback failed, and the next PHY
interrupt disables the line until the next resume.

Undo the postponing and restart the state machine when phy_suspend()
fails. Set suspended_by_mdio_bus only after phy_suspend() succeeds.
Set before it, the flag outlived a failed suspend, and in a later cycle
where mdio_bus_phy_may_suspend() returns false, mdio_bus_phy_resume()
ran phy_init_hw() and phy_resume() on a PHY that the MDIO bus had not
suspended.

The error returns of mdio_bus_phy_resume(), after phy_init_hw() or
phy_resume() failed, stay as they are: the postponing goes on, and a
line that a postponed interrupt disabled stays disabled. Undoing the
postponing there would run the handler, from the next interrupt on, on
a PHY that did not resume.

Fixes: 1758bde2e4aa ("net: phy: Don't trigger state machine while in suspend")
Signed-off-by: Igor Velkov <iav@iav.lv>
---
Haoning Cheng's Tested-by on v5 is not carried: this patch no longer
changes the resume error path.
---
 drivers/net/phy/phy_device.c | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/drivers/net/phy/phy_device.c b/drivers/net/phy/phy_device.c
index f2e2370b4be7..2d2058c29f30 100644
--- a/drivers/net/phy/phy_device.c
+++ b/drivers/net/phy/phy_device.c
@@ -368,6 +368,7 @@ static __maybe_unused void mdio_bus_phy_resume_irq(struct phy_device *phydev)
 static __maybe_unused int mdio_bus_phy_suspend(struct device *dev)
 {
 	struct phy_device *phydev = to_phy_device(dev);
+	int ret;
 
 	if (phydev->mac_managed_pm)
 		return 0;
@@ -385,9 +386,20 @@ static __maybe_unused int mdio_bus_phy_suspend(struct device *dev)
 	if (!mdio_bus_phy_may_suspend(phydev))
 		return 0;
 
+	ret = phy_suspend(phydev);
+	if (ret) {
+		/* The PM core skips the resume callback of a device whose
+		 * suspend callback failed.
+		 */
+		mdio_bus_phy_resume_irq(phydev);
+		if (phy_uses_state_machine(phydev))
+			phy_start_machine(phydev);
+		return ret;
+	}
+
 	phydev->suspended_by_mdio_bus = 1;
 
-	return phy_suspend(phydev);
+	return 0;
 }
 
 static __maybe_unused int mdio_bus_phy_resume(struct device *dev)

-- 
2.43.0


