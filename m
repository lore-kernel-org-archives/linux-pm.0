Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798340724;
	b=eSplJpvAfd3JGlM4ze+Cio9EfnT9W4JDHZsIsQsooTYYmUhUfe7TajZ8SbGUSzoKix6k
	 6cK/dKbLWz6ym8UK46ziVQ5k0UEbDikDASR1nNSNb251QJ6+bSJHf1nHLizZpRZd+2DDy
	 c5Lq/imu6N7VbdQaBQ7g598ChWoPECHSh8blP4fob3PDvUVh9+6jsfLwTEhhtf4XUjpdK
	 K+7L/VSp0jwPxMSnfOauzkV6uvtU2pEIwSFzjuyh2njHm4r8MkQVU14ixr8ueNows9EtF
	 lUtt121V7zuUsvL0YAQhLXZFaT6szfdpsTNyTiKDTt3hNT7k+PXyEUWS7tkad/X/cxw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798340724;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=RGDFdwFofuVb94pHBAEnuUlhlB3EZ6M2RXsdBDIKX+w=;
	b=JjZGKCUZTm8ZKZgSjguqVt9ycqI3TDLXCXFrmUsE7zV/OaLfm6WRsKC4Dlgi+1Nc1x/I
	 Kpz49iCGl+t7qjCIDBZj07pCL/jHo908D8yILhDU8Iw+XVKQEK18LBI4iskpif/AolaMX
	 miHhpsLQNo2brlDy8hl9Ja6BrFe1iCY34+eTBpAZl73Tp7rLc/kcnAG0sX+gptU5e1XTr
	 83Kq/UOHcKyh3LuZQjwQ7B8Go1qlM5IgCihdlHJWtbw/MqWijZrl8CRA01kcIaO9cBlov
	 V99C743NJPcbKoh8xBlOCTLiEedlpUIvtomlq/a+nhrC844rUaAaGXK34v102RWLwKw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ePi26IAc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B48F8606A31A;
	Sun, 27 Dec 2026 03:05:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ePi26IAc
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798340724;
	b=ErAcKUNAXmWbRwU+kwn2lTd4JTS4buuFIwZ0xPXKoNYK4L62oTNuvaQH3QAACXQZvy5j
	 8bBT1JPkXBWq3OvlYAizFfkz4NGNzxLASJlMsr9RI1TTpR6y0qYQYEYWzRBdUlygfAYTL
	 eif+b74sPIwxwM8COSXOIgqKOx16esf425qibLtm106+l1LZXxK230F3932LsKZFNkqAa
	 Obk3lqbup0fW5ubDRmWPP8b8jJIkEabIpNTHvjkJ8ntuKcCgLYDCd2fMkobMiwKvv7V2H
	 scepf2SBd0a1nCFcf4DZIwutpqNLpmTi662lSuXTay/iQoPNFEpKst/o0eACV9FS46Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798340724;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=RGDFdwFofuVb94pHBAEnuUlhlB3EZ6M2RXsdBDIKX+w=;
	b=B4Qtn9DmeoN8iYDUL/6MG5dcsWkcJ4/eDJ1XcUILncJ29tUL9aMf3FN61d9s7c73iDfd
	 2a2YAasF7Tqde+b6SNMLGYZU8wKImEEUeWiat6KrwqtsubJ6ccGzbfVoJjp0sMjbxfArc
	 k9WTqtqzS54cvgnYZpCuZXf/JPBEFRTQcTV8UZsZiowG+vL6ZeYH9AyNOxHTxajW1aShk
	 MJJkfi8s/1mlTZYr7MjogYU/fXMHnvv0BPOs3JZ1rjoMJBafoVvGAYhin71ILHrzXCtWf
	 5TFcLyd/g46PdBTqAUTU6S7yf/6O0P2Pm52T1PzgNWgVLG45QvfWovULvG+q8yZ8OoQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D063F1F000DC;
	Sun, 27 Dec 2026 03:05:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798340724;
	bh=RGDFdwFofuVb94pHBAEnuUlhlB3EZ6M2RXsdBDIKX+w=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ePi26IAcmHgyZesKqNUP4WkBq2Jkz/yKQvpseDJwxPFjzPmb6zjZvJmpwKy4Y/9t9
	 qB1MpsC28lCm1JMQ95X16p+NLICztE2MLp+JMN+NDtCmQpGogrr2LzaKQXRsLSZDje
	 cPYI+HUmIDjxextPXCU7vAf/dZ6CUpWqE9mhddii0UgOLBqzlXyBlI6eLk6fuc/1CS
	 ch+ifCmi1Rpjdz/fokqtJJ7fTe7JbhrIpwWE/k0QAWPWyZiZpvF3wxp2WZ3UX1LcKx
	 ztLuYhlEfvwZQyR2tAa/oN1VOShzSwNAsTPsk1e8MLJ5sL0nGrt9fE85Ul0Q/doiCt
	 gbv1XrkVw/Qzg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 60A3457EE8;
	Sun, 27 Dec 2026 03:05:23 +0000 (UTC)
From: Aaron Kling via B4 Relay <devnull+webgeek1234.gmail.com@kernel.org>
Date: Sat, 26 Dec 2026 21:05:22 -0600
Subject: [PATCH v2 1/2] thermal: tegra: Account for missing sensor types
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
Message-Id: <20261226-t210b01-thermal-v2-1-83203ec6dd89@gmail.com>
References: <20261226-t210b01-thermal-v2-0-83203ec6dd89@gmail.com>
In-Reply-To: <20261226-t210b01-thermal-v2-0-83203ec6dd89@gmail.com>
To: "Rafael J. Wysocki" <rafael@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, 
 Thierry Reding <thierry.reding@kernel.org>, 
 Jonathan Hunter <jonathanh@nvidia.com>
Cc: linux-pm@vger.kernel.org, linux-tegra@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Mikko Perttunen <mperttunen@nvidia.com>, 
 Aaron Kling <webgeek1234@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798340722; l=1144;
 i=webgeek1234@gmail.com; s=20250217; h=from:subject:message-id;
 bh=cpUfWq/GiXmVxejaox+cSi7rhLvKhKdjVnskcMIvCDY=;
 b=fzScQYKXTzUDyGcCRl91CTHO498jbgd0CMU4uu1oScMPGDC7457dIbhzeY27FEZEI8OKTxw45
 Ej+iIdQFqeUDOMt0ARSMFj7TSogJ+tBROp/fJ0O52xBPtv974Bzqata
X-Developer-Key: i=webgeek1234@gmail.com; a=ed25519;
 pk=TQwd6q26txw7bkK7B8qtI/kcAohZc7bHHGSD7domdrU=
X-Endpoint-Received: by B4 Relay for webgeek1234@gmail.com/20250217 with
 auth_id=342
X-Original-From: Aaron Kling <webgeek1234@gmail.com>
Reply-To: webgeek1234@gmail.com
Content-Transfer-Encoding: 7bit

From: Aaron Kling <webgeek1234@gmail.com>

For all supported variants, the supported sensor ids are contiguous. For
the upcoming Tegra210B01 support, there is no mem sensor while gpu and
pllx do exist, causing a gap. This causes a problem in an internal zones
array that sizes the array based on the sensor count, then indexes based
on sensor id. Fix this by sizing the array for all sensor types instead
of limiting per variant.

Suggested-by: Mikko Perttunen <mperttunen@nvidia.com>
Signed-off-by: Aaron Kling <webgeek1234@gmail.com>
---
 drivers/thermal/tegra/soctherm.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/thermal/tegra/soctherm.c b/drivers/thermal/tegra/soctherm.c
index 851fd287a2be3..a67312f826fac 100644
--- a/drivers/thermal/tegra/soctherm.c
+++ b/drivers/thermal/tegra/soctherm.c
@@ -2171,7 +2171,7 @@ static int tegra_soctherm_probe(struct platform_device *pdev)
 			return err;
 	}
 
-	tegra->thermctl_tzs = devm_kzalloc_objs(&pdev->dev, z, soc->num_ttgs);
+	tegra->thermctl_tzs = devm_kzalloc_objs(&pdev->dev, z, TEGRA124_SOCTHERM_SENSOR_NUM);
 	if (!tegra->thermctl_tzs)
 		return -ENOMEM;
 

-- 
2.56.1


