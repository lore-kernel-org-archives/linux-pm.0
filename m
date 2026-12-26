Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798285773;
	b=WPqKfxSlrjrJgByBMV9Z51aLSzsO2KGDR9+H8hlPF/0ssXlXqKS53hSwR6m4tQKtmipZ
	 VkcRZimfnoxl3SI0+ZJaWYS4bQBXUu5tMSMcI8cYYE1nx4nflTRxmqja54RwruAxkCsTK
	 +cNQ5VYHSdx7biEuf2uj5hcqDYT7FvyCwv1ux53nxQwdOeXZe5DVgyyZVMc6R9Bb+NiQP
	 I1tQQfjxlnGLotNVlkoZUcu/p2d3ALri2fzcvXocNAmiitMLso5tMtHesZNyUQsWvmNOE
	 IkTizpvAlKwF7inN8pqtZenYewKQ+EG63nOvfEGOYyxq7rbF1/UOf87SLQrtApk0qVg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798285773;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=CFtpW/MDQiZmbHZJ94C5O3nErmWcdqtrpoNJzUrzgFc=;
	b=nanpZyTK3aPsKPHYS0F8LPMJcA98zInGtvgOqlN73y+AxiRXtziJoTufkMuMwojJA0MU
	 78AfhpXGEI4IVEQlajnpSJef9sWy4XiKU+HS/EPin4fyYDmXii4diMogm1CGCVqkhGbNz
	 /pdEbfoZ6sxI1I02nrqNVu+5ueewD3Ly2sttPQuT75fd6NSJna2xGdJUlBuV5dk6J2awQ
	 2wmepiLH0ZATjFw84gqgZQzIudo0eprE1DX307wKQ4mOh1PVX6jtISL0CFQQjMq8Kzzfd
	 RjLul7Xzq5k/mOUe7I/2XEM+f87z4x/Vj8ZqT9LVnUdBZbYtsCj4VbbrJj+t35sxpLw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VopmE+Fm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 509FF606A6A4;
	Sat, 26 Dec 2026 11:49:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VopmE+Fm
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798285772;
	b=YXTty1n5yUqFIB/UHlfCyjrB3Xpk6o+qlovDt4+7IvG+ZVEsUWAACHE9slyvr7XUkQGD
	 kxVf6WQgRnY64yHTF1kd20p8Ib2z46QoI3+F4Lpemjy28Frv6zbIpQl3UBmnBabdW3sm1
	 CCbYr+cuqzziJ44RWKPFJs3N9FQFIaCOvP2lEhvSIpglFiuObvm+wEfwxCkRF4rlgK04P
	 CDmYjW5qzZoMxA37UDkgfH3+7iy1U4i3+1vz/JsLfIQY13YVxsEZVaqb9TToS8Fmsyc4r
	 sY1/b3AXVxinYBPzL/W8eL153ayKla9mo59JmbqXm5p0BiiiPY8QqMNle630Ulz2IpA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798285772;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=CFtpW/MDQiZmbHZJ94C5O3nErmWcdqtrpoNJzUrzgFc=;
	b=eMO0P4HPZDRzYFpDQEbaY9AjkikWlEI15h2vhRVCrTYZEqV5D9O3UoQ78Cxy5liA/MLF
	 sLhmUy/IatVuI+CbpK0h+/AXP6DiCCwv973h6L8eDWttvR3fDSFsD8LpCtwMa1JnA4baT
	 TLPZbmPfkxv9OTVLQtj386zcrdKYYbTWIhrV3+VebimNPUJVtlC58UFxB6lDhtTLkxckn
	 xByIxDe04Tddi9KEEvC5hSntEAj6p1n0v95vOrpiYkGDk7Ttxf4acNfrcjx09qA3aKIlF
	 yc8AJeMAMN5+7/Ovj+dxptv2Us25PGgGkkXdksldjzfZvZJh1GVEmF4csLfNY5O4/UA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8C61E1F000DA;
	Sat, 26 Dec 2026 11:49:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798285772;
	bh=CFtpW/MDQiZmbHZJ94C5O3nErmWcdqtrpoNJzUrzgFc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=VopmE+FmR4oIpJ8s9VLQVPupUj+5gy83/+zI1X/xRifLl+YBkNp95UC0JrUAJPh12
	 48Atfo7MyIgMTLq9zgBlWvB+LkCtgm2AFORJbf2PMWeUKAOjzJAv9HHsccLd4OVpku
	 IRpMZjOymaeOdV9UzlPvWumb4iZQ5ck6KB1CaqRncAMJvHzo/jQz7jDWZBFKgeFcsV
	 yH21RGRdN3YZ9aicWQuY7dWeItMoW+P8zrJCulbloGd64HxWxBc513lA1kjst+Gz+W
	 UiMwx0obHn957DYJL/NK7syIolp1b/wofEz3F1HKkPRTodwwpnnP6JjIkxH4amVL7M
	 LwksLGycbfBgA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 18EBD57C77;
	Sat, 26 Dec 2026 11:49:31 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Date: Sat, 26 Dec 2026 11:49:32 +0000
Subject: [PATCH v4 4/5] mfd: max77843: Match the charger and fuel gauge by
 platform name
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
Message-Id: <20261226-power-supply-max77843-charger-v4-4-3ed918e7fe64@gmail.com>
References: <20261226-power-supply-max77843-charger-v4-0-3ed918e7fe64@gmail.com>
In-Reply-To: <20261226-power-supply-max77843-charger-v4-0-3ed918e7fe64@gmail.com>
To: lee@kernel.org, sre@kernel.org, krzk@kernel.org, cw00.choi@samsung.com
Cc: linux-samsung-soc@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-pm@vger.kernel.org, mfd@lists.linux.dev
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798285768; l=1159;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=S3pFWA6bHJtUg/+gdRvNN58KEjWvEJtS4u9J/HsafMo=;
 b=jszS4DPKL/JJF2rcKu1IPpYHGYgAF57vH4ZiiQZPywiUHvigx6g5gKCTLqhj2U9icAw/cAeoG
 pcAvavrKZLUDcqcI4XJs7jTy2NvyTeMWAsM1lY8DvyZPSwEIsuvo6rm
X-Developer-Key: i=jiangtianyou189@gmail.com; a=ed25519;
 pk=4uLehdKTyYvyZDq7e33C2k5cY7Jo95krjI//yU5NOKo=
X-Endpoint-Received: by B4 Relay for jiangtianyou189@gmail.com/default with
 auth_id=1914
X-Original-From: Jiang Tianyou <jiangtianyou189@gmail.com>
Reply-To: jiangtianyou189@gmail.com
Content-Transfer-Encoding: 7bit

From: Jiang Tianyou <jiangtianyou189@gmail.com>

The MAX77843 binding describes neither a charger nor a fuel gauge
child. With of_compatible strings the MFD core warns when it cannot
find such nodes, but still registers the platform devices.

Drop both lookups. Keep the cell names for platform matching. No
in-tree DT uses either proposed compatible. The charger driver uses
the parent's shared regmap and needs no separate firmware resources.

Fixes: c7f585fe46d8 ("mfd: max77843: Add max77843 MFD driver core driver")
Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
---
 drivers/mfd/max77843.c | 2 --
 1 file changed, 2 deletions(-)

diff --git a/drivers/mfd/max77843.c b/drivers/mfd/max77843.c
index 21fcdfd..2cf3512 100644
--- a/drivers/mfd/max77843.c
+++ b/drivers/mfd/max77843.c
@@ -26,10 +26,8 @@ static const struct mfd_cell max77843_devs[] = {
 		.of_compatible = "maxim,max77843-regulator",
 	}, {
 		.name = "max77843-charger",
-		.of_compatible = "maxim,max77843-charger"
 	}, {
 		.name = "max77843-fuelgauge",
-		.of_compatible = "maxim,max77843-fuelgauge",
 	}, {
 		.name = "max77843-haptic",
 		.of_compatible = "maxim,max77843-haptic",

-- 
2.98.0


