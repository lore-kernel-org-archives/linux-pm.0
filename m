Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796680977;
	b=lGbBz25Z8Dh3gwT7i9dTFdwbcjgYEU3+oWsdm32RQI1sgoqz5VuozD9HlOIOOYj+7sv7
	 /QeoIwwJIhhfcCBpcyTH7b1ryZ0D0PwSpfj04o6eBjMk9k4o+dtaKEmvj8hw68eFubLeI
	 MOPxRMKtZxmTgOP/NEo7XfhWeIYj10pHTZuMT83DkT0k9ABQdvyisDrewAaU5gwIvbT/k
	 VD7/F1SqO4iOvHtSPnDCbx634raMlsU8gWkiw0tVb7WdsZT8akuls+0qdDkcftZgj8KtW
	 c1D1yqqU2BLEQNkFup66MVWDv6b3lrwT3OYQA/eGCJfhCpW2s5XKPTK7ldq6aEdIasg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796680977;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=pbjs4V152B/zhBIAuNSLfEpnKp7rovXIV5m9gge7yZo=;
	b=5YdB5vo1CqVcS0c7cvZo56eYgfBNNfhvAwXhFIpmLsARoaF2J0+3MDW56HiSWMhO3u+u
	 ciGhoibBncCSUgVit4HpROdg5kLbKC3R7rbmIjrbembZ3rG+Pwwizp57O+bK2EiIe/NmT
	 fHu2xWNCbg6Rsto/7OBLrPGIAi3wVr9FswtAH1OjThjYK6kjgixoSxa41HgWJ92AJGc1O
	 XH+ng8uJ+7yaN9IKqSbb+0MQnaI+efRc3RFikU7fp/bFl7t3wEFB6DE6ALBd4ir7vQWU9
	 sK5UFxTbXG2aBpV+5UhFWvHrcH+eyMrjdYejzRI0GWLiKduK24TDf655Dbls3ZMONEg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eVS9iZFM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6736606A31D;
	Mon,  7 Dec 2026 22:02:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eVS9iZFM
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796680977;
	b=koYzljxmPTcHzzpX7ARo1+xyc8moLREHdT5MaTRaP+uPkoqVgC7RM+cyKVBrfEfv8+fx
	 ysjrRwAeCV2rqwyjfDf9iB7NHHFKNnLuvJxqCK7V538fYavWa0jO8ptOcexQ4ocZ7Qr40
	 w120zAC5tbyqnWwcr08z46DyHLZrY3G3bip/8x5nSEzU2ivjX/jskAY5tag2h3SBDo40c
	 UsBtnODCgPRKx6sBUL7hojjP0vf2Ye/ywyeHI3l+Nb2CuOgi3GnR51EPSgkeolPMCAX6G
	 xVMuQZIzYCusJnbwJZn7bE75J+Te2OE5rINfbfpr5Fc49dgGqT7dHwAzWYxFdDx8kdA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796680977;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=pbjs4V152B/zhBIAuNSLfEpnKp7rovXIV5m9gge7yZo=;
	b=a4is3Ty59+XKcISM+IzaPnQU8AAyMZHvrFy/FVEp2b/lcNmY5KMBtCdOgAjlCa/BDo45
	 /aHl7+W7OpfjDWP8GYHmW+o9qM2NFVXfGUILXkZhPQfpAw0+0uePbYyQu7N3UZcJK7IKh
	 ARaJrC9CKFPU4ZE4HGzUAw0pMtFxCcNl5/NQjejF4EASxG7inHaSaxMaF7qZ33G8YKrBX
	 HHZOWeWLpy3GM3RI0qSiU7huKGkzndJpUKabIkGkicx6ELJzJ7Gaz5WxTN+GtkxpUojHd
	 n66wjGQpUH5fsqC7c8dfJQxjxoyrLh0B9cfMYVK+7uAH8kPi85Z7u89KUh9ucZWlfxw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A55E41F00936;
	Mon,  7 Dec 2026 22:02:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796680977;
	bh=pbjs4V152B/zhBIAuNSLfEpnKp7rovXIV5m9gge7yZo=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=eVS9iZFMivM7d7Ig4TFnaMwlzBSzNRqHy25qZ4sPCDfw1BQVyKJ8/IDMZR/tRN6R7
	 ifJoFaLt44qgIMw+W4wuZoJ9zZHIsMPlhJRFbHRhNOkJGq0EWGR4iS0Ugu4aacVaRB
	 l2g83XSNOH5M60ehhq3nsLgeSlR7AJPwFpDzK8Qw6bKydKq8vkqbNeyUAueIhPDdA7
	 lXcfmbgSjKVif6qisWiDSFXmAbd/wsvT/ArpOqD7RiNZyvYzlVBS9Gqm5t6mWgQO+W
	 MD8ieKyfVJTGNOpsqAd9Mk/zchE8yRfg0nqn260TSemQ7P8ptQ7u09/1cMkwibZC1P
	 XYsgp42tl/Ryg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 30C2050F44;
	Mon,  7 Dec 2026 22:02:56 +0000 (UTC)
From: Igor Velkov via B4 Relay <devnull+iav.iav.lv@kernel.org>
Subject: [PATCH net-next v11 0/5] net: phy: postpone PHY interrupts during
 sleep with MAC-managed PM
Date: Mon, 07 Dec 2026 22:02:50 +0000
Message-Id: <20261207-b4-phylib-mac-pm-irq-v3-v11-0-599e85d37092@iav.lv>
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
X-B4-Tracking: v=1; b=H4sIAAotF2sC/4XQS27DIBAG4KtErEsFDA+TVe9RdQEYaqTEcW0LJ
 Yp89069sVk4RQgJRnwz+p9kimOOEzmfnmSMJU/51uOF87cTCZ3rvyPNLT4QwYTmTFjqJR26xyV
 7enWBDleaxx9agCatdCsjD1omgr+HMaZ8X+lP0seZ9vE+ky+sdHmab+Nj7Vlgrf+r42ZUWWaYV
 AkEZx/ZlfdLWcEidwjwY0T+Id4J8JCSdbJC1IbgOkYUIt6n1iuXvGmhQvQegWNEI8IQEIpB8KJ
 GzB55kYlBpG18kyTgMFpUSLNDxItJGkSiTYbpaKzmdSZ2hwA7RiwixtsAwbqAWIVwtil4HCscM
 6EiWWhaaSDxjVmW5RcrRl/MqwIAAA==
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3329; i=iav@iav.lv;
 h=from:subject:message-id;
 bh=5FLxWAhbqU84cTfkwS7vmRL8uw2Vr36i9v/HaOeh/Z0=;
 b=owGbwMvMwCVmNH1q96v4SmbG02pJDNniujztmWL7YyseTFyvm3rg5MHu5bxCZfsnOWlOnv45+
 56SSuvZjhIWBjEuBlkxRZYJhzRuZSy5+tffw/wBzBxWJpAhDFycAjCR/1YM311MntlFhxhXmmz7
 ySdVuElu5supPUuuFy9qskuZazvvPSNDf7TPqqsF9696i3Hu4/2weOH9WRLPCwLN/kZa5F6+3n6
 EFwA=
X-Developer-Key: i=iav@iav.lv; a=openpgp;
 fpr=90C228DA68A4D5FD4F4837E03297958BEA5F7903
X-Endpoint-Received: by B4 Relay for iav@iav.lv/default with auth_id=1060
X-Original-From: Igor Velkov <iav@iav.lv>
Reply-To: iav@iav.lv

When the MAC driver manages PHY PM, phylib does not postpone PHY
interrupts during a sleep transition, and the PHY driver's handler can
read the MDIO bus while the MAC has it powered down. On Helios64
(dwmac-rk, RTL8211F) s2idle without Wake-on-LAN hung or reset the board
10 of 10 times:

  watchdog: CPU0: Watchdog detected hard LOCKUP on cpu 1

Patches 1-4 fix the existing postponing: a lost flag update, three
paths that unbalance the line, a failed phy_suspend(), and a lost rerun
behind a nested threaded irqchip. They come from code inspection and
Sashiko review; none was reproduced. Patch 5 postpones the interrupts
of MAC-managed PHYs and keeps a wake line that a postponed interrupt
disabled usable in the noirq phase.

Thomas, patch 5 reads irqd_irq_disabled() and irqd_is_wakeup_armed()
from phylib. Would you rather have a helper in the irq core?

Tested with v11 on net-next d61ae230f2f0; v10 on 7.4-rc5 gave the same
results in longer series:
- Helios64: without Wake-on-LAN, 5 of 5 s2idle cycles suspended and
  resumed; with it, a magic packet woke the board 2 of 2, and under a
  flood of magic packets a postponed packet aborted the suspend 5 of 5,
  2 of them after the interface went down and up.
- ODROID-HC4 (dwmac-meson8b, RTL8211F behind mdio-mux-meson-g12a):
  under the flood a postponed packet aborted the suspend and was
  replayed after stmmac_resume() 5 of 5, 2 of them after down and up;
  without packets 2 of 2 slept until the RTC alarm. Hibernation: under
  the flood 1 of 1 aborted, without it 1 of 1 restored.
- Without the series, Helios64 hung or reset 10 of 10, and ODROID-HC4
  slept through the packets 5 of 5.
Haoning Cheng tested v5 on i.MX6 (fec).

Not covered: closing or opening the interface while the MDIO bus is
powered down; races with other users requesting or freeing a shared
line; a MAC-managed PHY behind a nested threaded irqchip cannot wake
the system after a postponed interrupt. On a level-triggered wake line,
a PHY that keeps a link interrupt asserted aborts every suspend unless
its driver masks it in its suspend callback; on an edge-triggered line,
a magic packet during the transition does not abort it.

Changes in v11:
- net-next instead of net (Maxime)
- shorter commit messages, with how each bug was found and tested
- comments on irq_pm_lock, the direct handler call and MAC-managed
  postponing (Sashiko on v10)
- Link to v10: https://lore.kernel.org/r/20261202-b4-phylib-mac-pm-irq-v3-v10-0-2f938d473f17@iav.lv

---
Igor Velkov (5):
      net: phy: move irq_suspended and irq_rerun out of the bitfield
      net: phy: fix three paths that unbalance a postponed PHY interrupt line
      net: phy: stop postponing PHY interrupts when phy_suspend() fails
      net: phy: run a postponed PHY interrupt handler directly on resume
      net: phy: postpone PHY interrupts during sleep with MAC-managed PM

 drivers/net/phy/phy.c        |  38 +++++++++--
 drivers/net/phy/phy_device.c | 150 ++++++++++++++++++++++++++++++++++++-------
 include/linux/phy.h          |  33 ++++++++--
 3 files changed, 187 insertions(+), 34 deletions(-)
---
base-commit: d61ae230f2f0abf745283676f206950e8e545bf8
change-id: 20261029-b4-phylib-mac-pm-irq-v3-f656d4e1c64f

Best regards,
-- 
Igor Velkov <iav@iav.lv>


