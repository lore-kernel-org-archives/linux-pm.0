Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796737285;
	b=lRjhPZyEaLF6Rk1ZM3s9tRe84uuto7NCgKgc7elqzOp008EG/XXF4S6FLhjYqnQDmWOk
	 s5xPP1AemsEH3JJyipTW5ihgQTVKOGCosDAkIsIQeB1jC6UvBIpHGoHX7nL4mNN478e3h
	 1eYyfmk5MLfcbku8lLyEwYrD4+o23bV5tT26M7eEFMduCIC1f4z6H0O+lKelDzPSdvhow
	 ggpteWibcwzIpQCblwe+fkSHK6ZFwKg5YsZhDvHnXMNt8o2TMY54mK5rKuFyGh0oE+E/N
	 /UoXC1XKdikYwSofdurke6LDuhON1MOwbV2sge3B3MC8iercrGtSU0Qs6oi0N1NBd1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796737285;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=HcctcQ9BkcQKDk6MSPDJy0GAGI/bIxzWOEkOIrJaLiA=;
	b=2Jzq8y/fFzNKciw2rdlmkbVv9oZufKb15BM0Bls5DVPOjtHEuUpbYmEavxYbW7bSNVW4
	 LuZNFTVH3pEJ7bZwVXtEEqSn+PXlsCNPHATIVNEWIGTfuwhK9lRrn1EG1fQmwPHPfs/Xl
	 1abHdwxCIpAlxxBcvBII1XB6VF3lpCS8E6a6ZY2Z+L7jfkDTMLkX0075fbBC3eDP8Gk0+
	 x8wDnOFd5XTgYPlIq2m1voztd63B4Zv1x5wrV2oh5mICErztYex7UXTOwyrWm3OnyhYMg
	 uuustGkgIX7hyblXfVg3mZp4bQkPH/rkea1qYlTmVkwzRO/4NLLg1av2Nkl/V9gSeag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=maKoQjUO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97EEA606A32D;
	Tue,  8 Dec 2026 13:41:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=maKoQjUO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B09261F0092B;
	Tue,  8 Dec 2026 13:41:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796737285;
	bh=HcctcQ9BkcQKDk6MSPDJy0GAGI/bIxzWOEkOIrJaLiA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=maKoQjUO8pOKJwBtSw5EIj1A4EfNrz+ANkR7WRcEaDJn/PGBPhSVuDz1wr/9k3wqR
	 D0TER7itsjHeWf/ib7c072ruA+q3m0bOmYchTdM4etTfCBJh1XGTMVcnNFT12m0W3H
	 NVIiok67VxyllWKbTi2eA0HUT3DmsVLa4fv+QpvczS9OdXt7NiTYz8Qy/jZiTrUo/X
	 S4JBSzIzVnfsk/Bqt+/4zpAV6SZHImTzv93ENKWX0VeUwTUxckDsdEJumXbMe5Xk4f
	 raqClAcRDlllCV1LQBCWpXzLgkw849yIS226pmfGetpq4tQHX9e+wWD2QAfuSh+YaV
	 DRC35iRv3YHsg==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Zhang Rui <rui.zhang@intel.com>,
	Lukasz Luba <lukasz.luba@arm.com>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Peng Fan <peng.fan@nxp.com>,
	Pengfei Li <pengfei.li_1@nxp.com>,
	linux-pm@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 6/7] thermal/drivers/imx91: Use pm_runtime_resume_and_get() in imx91_tmu_change_mode()
Date: Tue,  8 Dec 2026 13:39:07 +0000
Message-ID: <20261208134006.225299-7-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261208134006.225299-1-lee@kernel.org>
References: <20261208134006.225299-1-lee@kernel.org>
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

When enabling the thermal zone, imx91_tmu_change_mode() calls
asynchronous pm_runtime_get() and immediately writes TMU control
registers before the device has resumed and enabled its clock.  On
error, it also returns without dropping the incremented runtime PM
usage count.

Use synchronous pm_runtime_resume_and_get() instead.

Fixes: c411d8bf0699 ("thermal/drivers/imx91: Add support for i.MX91 thermal monitoring unit")
Closes: https://sashiko.dev/#/bug/linux-c0418783-a24c-4ee1-a794-72b47eb4dfce
Cc: stable@vger.kernel.org
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Reviewed-by: Peng Fan <peng.fan@nxp.com>
Signed-off-by: Lee Jones <lee@kernel.org>
---

v1 => v2:
 - Collect Reviewed-by tags from Frank Li and Peng Fan

 drivers/thermal/imx91_thermal.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/thermal/imx91_thermal.c b/drivers/thermal/imx91_thermal.c
index 6d0aba992244..081e9f812886 100644
--- a/drivers/thermal/imx91_thermal.c
+++ b/drivers/thermal/imx91_thermal.c
@@ -206,7 +206,7 @@ static int imx91_tmu_change_mode(struct thermal_zone_device *tz, enum thermal_de
 	int ret;
 
 	if (mode == THERMAL_DEVICE_ENABLED) {
-		ret = pm_runtime_get(tmu->dev);
+		ret = pm_runtime_resume_and_get(tmu->dev);
 		if (ret < 0)
 			return ret;
 
-- 
2.56.1.987.g2ec0ab4260-goog

