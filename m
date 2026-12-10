Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903834;
	b=NIbm/GqlvCxVhsYxJI84OgfAx/mzsyduOw4eJEt7Rnl/Y0ZiVI7yDNSzh74c0CPgv8Rv
	 qe2cATVGkm+JqbQvwxmnFEQ0xWcLi1gB2y3yneD1Ru/aKtDUCopP5LIMeJWRcGoEtOgLZ
	 mEG0G2lj0hTCAWgoPdKyh3nn//F3nWg7fM0b9UpjDnP5Q7XsHYao2E434Qe/EgivA9y/e
	 0m+K0wneNy2H3DLs+0DuYyjWg+OM0mkKaX678vL/ia/BCrMfNZgAsio9S/pSv6w0HT1pS
	 v+3gR6Xu7olsqHC5IVNy1CLyIQp3/3xfqLMdWAkrvHnvykzrG/ltWCaLeocKxEecSSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903834;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=jo2bj111LjdWla82VOvBIwInk9UUNksRSrku2+O8o9c=;
	b=wL6/ccxW4YOq8yLZmIh+ngwr85y9tYaflBOpYg4PH6xrWW4PoUDyUJEfmngZCN0BtLPi
	 KdBLkWS7bBMtHDGKJBdSDOugxfKCLvAqYi99ZCnEum+jGY6UDmRP+Wc8h45FOlLlmpp3K
	 WVu7V8bsXp9nP5b/Z8hdTZFKIqsBEE23Bhti4YuGXhLMSM98coUhBhekdMLlTNymTGkfE
	 3k3JgSY+FBUcvX41VaIhRbJoR1I+tgBZeXXQxHCjKcTEqYVLKjLIfXZ6lNOXs77AMw6GO
	 5OhRcaDBlcf+iSnSkLm+MTVlFZoGwuXvzhnVAinxJ6pheI3ivsGg8Nz7ay13YUYI6PQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=GcCSmGcl;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b="rSA/W9zj";
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6837606A6A9
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 11:57:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6837606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=GcCSmGcl;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=rSA/W9zj
Date: Thu, 10 Dec 2026 11:57:10 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796903832;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=jo2bj111LjdWla82VOvBIwInk9UUNksRSrku2+O8o9c=;
	b=GcCSmGclz6wTHrUIAq27eklAAdRRhtzt20lRrUrcgw/eubjsqIhkm3ecCilcGoWWyTzm4V
	1JeZmN9sO9ZRoAsek5VLjhk7tcopTmGVia6YT5JWnZRHqV68/wx19uhEBuRGB5d+sNP+lQ
	REZuOATkclmGadQDlr24Wez9LtQoWhmTc2KxJkk5tcDsJxv14i+qpsqOlEr3AmMwsQSBEZ
	fkPjJsiH2K3Psdf4syFocR8kt7gUiRCPqQ4WkXJORpTq8wa70L90lySTAneQeAqVL4KIXm
	dY1pTPFABsSrgMkGxkk3MNid00JV4PeJTVzTgcNvO0TeoPLcXhJ3oN6wsPlVmg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796903832;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=jo2bj111LjdWla82VOvBIwInk9UUNksRSrku2+O8o9c=;
	b=rSA/W9zj2G44sR5vbkgJS/uTLg4BIe4/hBWRwHWDQpXZJ6Spz9VpyyFiBq0szO+585hD98
	bNMLLe0rqEjx5GAw==
From: "thermal-bot for Ilia Snezhkov" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] thermal/drivers/mediatek/lvts: Skip
 sensors without thermal zone in IRQ handler
Cc: Ilia Snezhkov <iasnezhkov@gmail.com>,
 Daniel Lezcano <daniel.lezcano@kernel.org>
In-Reply-To: <20261203021956.43607-6-iasnezhkov@gmail.com>
References: <20261203021956.43607-6-iasnezhkov@gmail.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179690383069.2286038.2105072001765649882.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     c70ba853ad6485f27546f1485c4cb125a85b11fd
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//c70ba853ad6485f27546f1485c4cb125a85b11fd
Author:        Ilia Snezhkov <iasnezhkov@gmail.com>
AuthorDate:    Thu, 03 Dec 2026 02:20:01=20
Committer:     Daniel Lezcano <daniel.lezcano@kernel.org>
CommitterDate: Wed, 09 Dec 2026 16:39:38 +01:00

thermal/drivers/mediatek/lvts: Skip sensors without thermal zone in IRQ handl=
er

lvts_ctrl_start() skips sensors absent from valid_sensor_mask as well
as sensors whose thermal zone is not present in the device tree
(-ENODEV), leaving lvts_ctrl->sensors[i].tz as NULL.

lvts_ctrl_irq_handler(), however, loops over all four sensor slots and
passes lvts_ctrl->sensors[i].tz unconditionally to
thermal_zone_device_update(), which dereferences tz immediately if a
status bit for an unpopulated sensor slot is set in LVTS_MONINTSTS.

Check lvts_ctrl->sensors[i].tz before calling
thermal_zone_device_update() while still acknowledging the status bit
with W1C.

Fixes: f5f633b18234 ("thermal/drivers/mediatek: Add the Low Voltage Thermal S=
ensor driver")
Signed-off-by: Ilia Snezhkov <iasnezhkov@gmail.com>
Signed-off-by: Daniel Lezcano <daniel.lezcano@kernel.org>
Link: https://patch.msgid.link/20261203021956.43607-6-iasnezhkov@gmail.com
---
 drivers/thermal/mediatek/lvts_thermal.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/thermal/mediatek/lvts_thermal.c b/drivers/thermal/mediat=
ek/lvts_thermal.c
index 7b4ede8..82707be 100644
--- a/drivers/thermal/mediatek/lvts_thermal.c
+++ b/drivers/thermal/mediatek/lvts_thermal.c
@@ -642,8 +642,9 @@ static irqreturn_t lvts_ctrl_irq_handler(struct lvts_ctrl=
 *lvts_ctrl)
 		if (!(value & masks[i]))
 			continue;
=20
-		thermal_zone_device_update(lvts_ctrl->sensors[i].tz,
-					   THERMAL_TRIP_VIOLATED);
+		if (lvts_ctrl->sensors[i].tz)
+			thermal_zone_device_update(lvts_ctrl->sensors[i].tz,
+						   THERMAL_TRIP_VIOLATED);
 		iret =3D IRQ_HANDLED;
 	}
=20
