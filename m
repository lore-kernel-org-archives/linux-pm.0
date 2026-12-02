Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796242585;
	b=G2dNOGlhjQtfYli62xj88Z2cfzqwaNyg9RvHWMkUjUHCxx58P/wKb4+X2qlDCFr76xyN
	 6kmFqaGPc3fRrBcqjrSKrNh819OfWRYP/ozlR0L0Oej8c3yeSYjivQSANn2/0UPCYC1hI
	 F/4AUBWU0UQ75P2KaWMWqb/KfmDdSj2IrJ333wKaUtbq942NMQAMiVluytkTzjjFBbd8A
	 mNf24aR/4Sr0fIFxfSKp8UoI3QmXHePTxAq7O/A9HOWxoJnSKqgYBjfnlcEsfhrTTGxMF
	 V8gdVSSji1spdvhGxUepKE3F3pIt3aN12NGrj/8GGPCNTei2mCaOJpQ41Kz8dE5UfXQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796242585;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=FN3Bbbst5D0sGRM0932dqc0PNYvsp0yyVthhcry7hX4=;
	b=Sg3VCpQstmvJF9jXGX4q64b55+HnvmjOMKxezRtoevbvaaVk/gEDAnqfmPgo6+f7Jf61
	 8Ida63nGMkY+mX0mlKq5EyiwLasSnIyTin4GYEqwSorGNiqaT4xSsZH6vMJmkmsOM5fD7
	 /Ru4lGACaAdp9uw+fM43q/ddowXAz17v2zPR7sWCr4thqNIX96xucNx7a8T7s07HY/2WB
	 VGgDdhVsMuHww9EYgwYc6oSy2BrfESXT9AwCx5Tdtx5uFFvN6ImalgleKfWSW2ch/QkMy
	 lcS2D3Omie6cXb/+UCAmTSaJvxCVyqOoCpTEa0G4Kce/RUZkUZF4bTtDaGK1WbHI0gg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="V/vfLqld";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53B20606A688;
	Wed,  2 Dec 2026 20:16:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V/vfLqld
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796242584;
	b=F9zRiEBTm10KCgmSH7e9lF35q66roHjtv5qQp0QJxNRNUJNnCPTJ23j5rKiytNPhr4xg
	 hIKQhtHbOLnmC5JLyLpBanWdwcLKALKKa+8CtYWBj40ZTADNstTefsekpzeOoG7AYO5uC
	 GDvVFZxFJlk/uL1jfITts+VdaHs/KTIMEeAAQ4Fb73p4oxQrzrUpd0GAk/96sLiCn2K4T
	 r/0sCZwcRS3Qk2DpvSiWe0UoT2RSEqBs6y3DX3nHQpsEWOFFOuLYH72YAZ134EfZFuGPE
	 ceLJb6aj9FnARuPcAZWaTn13qlXtlFWXZCSMc3yQawKglUlsrxw4MBWCOBBXNxZ6cAA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796242584;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=FN3Bbbst5D0sGRM0932dqc0PNYvsp0yyVthhcry7hX4=;
	b=JBMSnfzHzPx3Zz8H6c6lNRwzflqD4oY9S139aze8UxYx4jW+9en9zyliOAhrVqZ6iqqV
	 jhVL6Nhyq0fmZtWGZvtAxDAystKbU4hE+j75UvFZS6v1UrvuXEsPZPsmkVWq6fGAc/LlN
	 HluzgZM/uwifwtgIE/4hg0Wn2uLgjOGm9bFuwxFaE2PAqpa2m1yYBy/A3ovMNW1w1Okvj
	 emcmbJ9SXi5vxDmfXjdBN5oIV497oK7EVSQ76AA8NNUm+73VFbN2FX/YE4f2817jKI6nC
	 819hvg1og5oEYr9sanvN3AlO6H7QlzuE70Tm22VCjQ3zSSVB+KpiKTFDJeUkb4nQijQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 776471F008A0;
	Wed,  2 Dec 2026 20:16:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796242584;
	bh=FN3Bbbst5D0sGRM0932dqc0PNYvsp0yyVthhcry7hX4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=V/vfLqldgyKsODXHUbUAhKVq+a7jrwWp0NK9Bk6wawUtAn5mwKobCVQ+KnD091+I6
	 8Nn8udmul29QYpnWOEXtgXkOnItgzHZKUvEQBfu4BE/WJRYSfZ6lbEmL5kJshvtfpt
	 SASdgVK9wkNPE/x70XBcRgQSUnhuWd/j0ys1e2ikQ+f7ZtjQg0OF31V/mMr0VXQvU+
	 qcMLIHYOEV6/CT4Q5onFkqjNZWvePqAMdVyB0seCAno5rsKLjGA6XX3YntGXQVSIp+
	 t5QK0Zg7LNT+2iHLgt3DQEIM+W6i9l5roUJdOB6yuBWLM81oCqtL/Lz0+P3mSzOdaa
	 CnITRsVsmsgZw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 066844F64C;
	Wed,  2 Dec 2026 20:16:23 +0000 (UTC)
From: Igor Velkov via B4 Relay <devnull+iav.iav.lv@kernel.org>
Date: Wed, 02 Dec 2026 20:16:13 +0000
Subject: [PATCH net v10 3/5] net: phy: stop postponing PHY interrupts when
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
Message-Id: <20261202-b4-phylib-mac-pm-irq-v3-v10-3-2f938d473f17@iav.lv>
References: <20261202-b4-phylib-mac-pm-irq-v3-v10-0-2f938d473f17@iav.lv>
In-Reply-To: <20261202-b4-phylib-mac-pm-irq-v3-v10-0-2f938d473f17@iav.lv>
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
 b=owGbwMvMwCVmNH1q96v4SmbG02pJDNkCNZPPBz/o0NhjGNB6c/3BRQ2NrZyJmyJVOlssgy73/
 l/h0ubbUcrCIMbFICumyDLhkMatjCVX//p7mD+AmcPKBDKEgYtTACYi58DIsE7r+uWd+WaBEZwz
 mfwWss/YeKvBvsEz5utLaw5bwWmmzxgZVkpleThc8355++zJpNbqLLPWqL8bMrw6tqmqLLl2/FE
 1AwA=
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


