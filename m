Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903883;
	b=KLi9dCgRbWx5b+U1H0KlNOHy1bTScnvKq0wCealOi43QkcGuoqZJUf9JohbIXrDS04Ax
	 z9wfxLTs4OzI5dSOdK3unJxXjDfsOYttaANGPHqZfT3EtnROlG7Gwr+R2qDjnW6M8u7HK
	 1q69iqUS+CfOiMHoCxe9QnEBaEKtTyrBK9jO2CYXIBtqhrszd4aL4qASklaCVLZpUCY4S
	 M4zkjFlnvb7QsfJDbY0TGDKsZC0m7RwTyYZmPc5hkRAgMF2kUMp2amEOi50EdGrg1X6sM
	 zY+sH7vgk9nsjGBxrPUq5HXNQfvEC+1c0O9Fji6i1p2OlGb3Hg1tADI57F2Qp+mOhwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903883;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=zzDsgqDDljXvCKxyQO3/HdSKYcUlKkVU9LOK7/MSfYE=;
	b=FKZLLo6URevVPKpojfs9KtAaRdZbwOWG7/+5yDKNrcP0K4MUsyyWsPcQr+pjqAfRx09n
	 zOulP5feJ6ZdGxbSq8Sx74vNcZCmW3jqRUgrmk/rMWeekClTyMzvgZGCw8cMKtSzam9KB
	 42zHigMXwjYnSM9P+L08uiXIK9+vUeVXtRjOSGflrcpbr9z0uQCvhyCvKqxNiA0a2GJ3f
	 cGW6sGlwGaz6dI6y7ewaiz1fIWl+SVwSQXnRcOc9orRmrRdLkWEZgfuqOLgqza971Ghm9
	 in8B6ENfJNVym7AUs9xvw8AplhLui/Ooe4GlLoUclGLY5CuKk2flUKXgtQK1TLQVNxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=d76o9eS2;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b="a/mP8eic";
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0F04606A32F
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 11:58:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0F04606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=d76o9eS2;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=a/mP8eic
Date: Thu, 10 Dec 2026 11:57:58 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796903880;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=zzDsgqDDljXvCKxyQO3/HdSKYcUlKkVU9LOK7/MSfYE=;
	b=d76o9eS2QdSnXG4lJvtemrJxp2fTDcl+TTBycVdmqMfhik+iMPsisQGy2pczUQu8SREeHU
	FO4b6ARu48Z/3/F3zzXiFZbWJ99aSzrMoWy3LyU6OhPqCw24Juqg1XjQhmxz2I8Ol+T8Bk
	RnzMn0OnN59KgMKMzu8vGjK0WcfuYLZpY43aGhE1Q5DW3As0hiU6kfU96Wg6btzcKWon5b
	lD7Msio9y2KeanvBGJoy8Ok9zBxY7l9gCBzJZSHa4BFghsPeGWRDWiXeeNSJwNH6VYJvoO
	LwHnmz7v2zeu8TFNeXPMeHOiNswB4i8ocEtSqitH8aCSwO4JuaobpqdWHy9bXA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796903880;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=zzDsgqDDljXvCKxyQO3/HdSKYcUlKkVU9LOK7/MSfYE=;
	b=a/mP8eicLh8Tp/RiqCeADkWnqPp94oE9apBEd29yJfZ+Lrhd+tIEYI4hOGmQ3gsLNJ7KGg
	Nxvk8rQRHvoAB9Dg==
From: "thermal-bot for laixiangwu" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] thermal/drivers/airoha: Fix device_node
 leak in en7581_thermal_probe()
Cc: laixiangwu <laixiangwu@cmss.chinamobile.com>,
 Daniel Lezcano <daniel.lezcano@kernel.org>
In-Reply-To: <20261030040732.1333-1-laixiangwu@cmss.chinamobile.com>
References: <20261030040732.1333-1-laixiangwu@cmss.chinamobile.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179690387868.2286038.15885476937351481006.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     7469c6c466e5552cc73915cff4d6f816b793d9fd
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//7469c6c466e5552cc73915cff4d6f816b793d9fd
Author:        laixiangwu <laixiangwu@cmss.chinamobile.com>
AuthorDate:    Fri, 30 Oct 2026 12:07:32 +08:00
Committer:     Daniel Lezcano <daniel.lezcano@kernel.org>
CommitterDate: Wed, 09 Dec 2026 15:18:05 +01:00

thermal/drivers/airoha: Fix device_node leak in en7581_thermal_probe()

en7581_thermal_probe() obtains the "airoha,chip-scu" device node with
of_parse_phandle(), which takes a reference on the node. If the
subsequent syscon_node_to_regmap() call fails, probe() returns the
error without dropping the reference, leaking the device node.

All the other paths in the function already release the node with
of_node_put(chip_scu_np). Do the same on the failing regmap lookup.

Fixes: 42de37f40e1b ("thermal/drivers: Add support for Airoha EN7581 thermal =
sensor")
Signed-off-by: laixiangwu <laixiangwu@cmss.chinamobile.com>
Signed-off-by: Daniel Lezcano <daniel.lezcano@kernel.org>
Link: https://patch.msgid.link/20261030040732.1333-1-laixiangwu@cmss.chinamob=
ile.com
---
 drivers/thermal/airoha_thermal.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/thermal/airoha_thermal.c b/drivers/thermal/airoha_therma=
l.c
index e328b6a..f41a29d 100644
--- a/drivers/thermal/airoha_thermal.c
+++ b/drivers/thermal/airoha_thermal.c
@@ -572,8 +572,10 @@ static int en7581_thermal_probe(struct platform_device *=
pdev,
 		return -EINVAL;
=20
 	priv->chip_scu =3D syscon_node_to_regmap(chip_scu_np);
-	if (IS_ERR(priv->chip_scu))
+	if (IS_ERR(priv->chip_scu)) {
+		of_node_put(chip_scu_np);
 		return PTR_ERR(priv->chip_scu);
+	}
=20
 	for (i =3D 0; i < AIROHA_THERMAL_FIELD_MAX; i++) {
 		struct regmap_field *field;
