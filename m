Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797282416;
	b=UMS0jfOY6DFFwdFXhUe1MrJ0UTkyw+kjZLB+XYeZLwyyd57gW6SNq9mdtMM4jOVcwKHR
	 bkieFktIgsXYHyQDQ9EahOZy9xptuc/NR9XFM8TOt03bCY44WIdT4vL8lUKTGdsegfmga
	 6HuL6RW0RPprWxwfqN2x3mwLe8Rxlw1q/9V8s+biQvaibAYHX3X3IFKMgRhYvw50+QyIx
	 JN4r/M5nrDe/KdSWPSxbAqyxYASQtq+OlIUQlm5nb1lOej/gRQmvQhY6gf9dlhMu+4Q1h
	 5M/VcDWwq93w8biTffT6W39Igw6M+jqybLa5kWzEnAFuIcwkpZ8Pt3q73PNUAZZnIXQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797282416;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=GikLbXhTz7aKrLRZVhV03KmRWk4bg3hZQ+GhOdRmr98=;
	b=zgTRuOUT7Iie3FyMPOIQ6Tsme+J091ZspD4AGJOwTlUPRO2PsV+o38cvfq5OhqX9cWlS
	 m6orZIxfYdh2qBAzjua7vIkU3F7C+++tG1A/vA71/UhGIonKl2/g67mexe3azFU4aaCrw
	 CTVMOLAOAHUfzIOQv2xp7dmy1N0H0a0gjprVLWhwSKuT9d7BWQRGAVmCcR7dT4RjrEwVR
	 borlSJdZVpTfnbmL/uQKVUpJSbHBXFDXpdcOvf6vWTA51V9XcPUY1omHZoxkpUG46LE4n
	 dxazjCPmEMUK7ELrSyffIfr+x7TZFL/gBwGspP7GQN27155MYd3CHPhgVF8l/lV1fYw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U6U2lcCo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 446E6606A33E;
	Mon, 14 Dec 2026 21:06:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U6U2lcCo
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797282416;
	b=jbbMuEFcnFuuOnbFd0t/yxOxKVqzGAgZSFsop9V/Cd5LyLxl42huV25Nk3YRuOvx+xfr
	 euMwlFrcfgS0xO9zeQAx6x1tupkxNrYE0Ik3UzLaCPFYw5D9n6U5H2K6QIuGNYKRaIk13
	 oOAAEQRq3rP29/P5wQEebnRBJBx9pmzBhHz7GPm9FLvXVlxeMjJ3KaHRl6XEoA+nhFOjW
	 ROMzKwEk1QPB+Os4XAvwdxAyWFhpR9L56S6ZZjh8geMCLOqU5t8Yvwxmh16+BbPptE7Mk
	 3Q/0ail4cLtoYPWM9txjkeJpnZ5So1vLFEtPLO4lqCqb+fH3qdzXxrojGc/LiRqkxpQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797282416;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=GikLbXhTz7aKrLRZVhV03KmRWk4bg3hZQ+GhOdRmr98=;
	b=0Qgq5gSR8ADXBeWaRaIGyi7P7wPcUp2jxGfq8kF/uAovUESOo+TnAKwnWucx9DA5rALw
	 p1/bXvz2fFK1Tvm2MidZaETFHeAgZREt5oP9Yu2YbCUz2aJ2n10TfNna1gFgPAiH77Cbi
	 DsVpJkJNTl5ia8AExrIHsTnYFQw2lQTBS27IH7zU+umoX+FRUgu16+5I65zRi67wW7RyN
	 iACg5paeLj3LTyYTP7DqnWM50eSnKbggSvbgtSpX2CY+IB3SJ277SUmdmjtG4+PcEp/ON
	 XdoVEZxjBNsmgjivh6lqrpvKrT6B+JCRBAPFCVluLYaMBEQAHPCGn5brTd/yl/aSJGg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7611D1F01566;
	Mon, 14 Dec 2026 21:06:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797282416;
	bh=GikLbXhTz7aKrLRZVhV03KmRWk4bg3hZQ+GhOdRmr98=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=U6U2lcConnjvsCfiLUaqmWkK4qgKeufrdAwi4oig/eccGLrEi/IPXUzE8SHgleqJL
	 +Dc93T254ml8NCHox0VX1e0U3PjaIRNrKnkYq8pUjzQ6qOVDOqU4fze5uFpQ5xEfTw
	 J4Zz8bxOqdV17IHfc0z6joiIRDJ14y4vli9t6OtVnEC251V9ais7ykKtSNcnre1M03
	 8+ETQPIy+vtAKMsGfFQsnpdDBGp424RsbXTkWimrb6qWIo2JTNQftlGmFvnQXWIZ9W
	 D7F0OqsyGx1AtK/mcH6M9Jw5bqp6vDn1cEK1vtXPRbxT4GsfuAYcab9jymISzccHtF
	 uoIIRDzHoOIcg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0312853D34;
	Mon, 14 Dec 2026 21:06:55 +0000 (UTC)
From: Igor Velkov via B4 Relay <devnull+iav.iav.lv@kernel.org>
Date: Mon, 14 Dec 2026 21:06:49 +0000
Subject: [PATCH net-next v12 3/5] net: phy: stop postponing PHY interrupts
 when phy_suspend() fails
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
Message-Id: <20261214-b4-phylib-mac-pm-irq-v3-v12-3-8fef3c4163a2@iav.lv>
References: <20261214-b4-phylib-mac-pm-irq-v3-v12-0-8fef3c4163a2@iav.lv>
In-Reply-To: <20261214-b4-phylib-mac-pm-irq-v3-v12-0-8fef3c4163a2@iav.lv>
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
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=1881; i=iav@iav.lv;
 h=from:subject:message-id;
 bh=gkVhlvhMum7n4+KFBTEdGQjjwVwBnmNqvwWJGJHjnrU=;
 b=owGbwMvMwCVmNH1q96v4SmbG02pJDNkKUTnSB47eiXuqemv78sqEqrbiPiOf93NOvuw4LL1m5
 9eMzrhZHaUsDGJcDLJiiiwTDmncylhy9a+/h/kDmDmsTCBDGLg4BWAix58wMnSKvzybYXj90I5r
 LGfaCm9n8E+edMzh6XuPtau2Zp5Tt+dg+B+uHWZeenyiuIhcfukCb4nwnJoJjvf9P7e2GS54vuD
 kDk4A
X-Developer-Key: i=iav@iav.lv; a=openpgp;
 fpr=90C228DA68A4D5FD4F4837E03297958BEA5F7903
X-Endpoint-Received: by B4 Relay for iav@iav.lv/default with auth_id=1060
X-Original-From: Igor Velkov <iav@iav.lv>
Reply-To: iav@iav.lv
Content-Transfer-Encoding: 7bit

From: Igor Velkov <iav@iav.lv>

When phy_suspend() fails in mdio_bus_phy_suspend(), the PM core does
not resume the PHY. irq_suspended stays set, the state machine stays
stopped, and the next PHY interrupt disables its line.

Undo the postponing and restart the state machine on failure. Set
suspended_by_mdio_bus only after phy_suspend() succeeds, so that a
later resume does not reinitialize a PHY the bus did not suspend. The
error returns of mdio_bus_phy_resume() keep postponing: the handler
must not run on a PHY that did not resume.

Found by code inspection and an AI review agent, not reproduced.
Tested with the series on Helios64 and ODROID-HC4.

Fixes: 1758bde2e4aa ("net: phy: Don't trigger state machine while in suspend")
Signed-off-by: Igor Velkov <iav@iav.lv>
---
 drivers/net/phy/phy_device.c | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/drivers/net/phy/phy_device.c b/drivers/net/phy/phy_device.c
index c95de8053409..f6aa84e4facc 100644
--- a/drivers/net/phy/phy_device.c
+++ b/drivers/net/phy/phy_device.c
@@ -368,6 +368,7 @@ static void mdio_bus_phy_resume_irq(struct phy_device *phydev)
 static int mdio_bus_phy_suspend(struct device *dev)
 {
 	struct phy_device *phydev = to_phy_device(dev);
+	int ret;
 
 	if (phydev->mac_managed_pm)
 		return 0;
@@ -385,9 +386,20 @@ static int mdio_bus_phy_suspend(struct device *dev)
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
 
 static int mdio_bus_phy_resume(struct device *dev)

-- 
2.53.0


