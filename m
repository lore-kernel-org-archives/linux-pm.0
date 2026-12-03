Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796327825;
	b=RLTfwCw7LD124Lg/yp/8rGicJHi2U8j9VqrMk4OYQL0C5QP6yloJlPymc/5qH+EaW9sv
	 moXsbFIAUIptNGD+vBpnqDRihpxMBNEz7iE8S63l6d65KZ3HL4+eu4xh9D6eszs+wKbFt
	 /PJli2uxqWc+6pGF8pilKtp152YLUiyPK1LGt4dNDUDxRwVXqDuoW4zHPcZOuNMtFvSa/
	 I4VsqGt3xVb+qxeXjl7whXV6FJT0tvVwjOQi6ss0SABv/guAkno2yoaVZvChRq9RiK6Gf
	 s9Dx08M9MUUDmafpbPnlZfu4AlYOKMtP2RVIsj8jObFGUYmuNUy2TMEB6NGka09ozng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796327825;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=DZlL57h3PQhcDvJe6qQ/rFFnagMJXfQfLp+1fbipnrQ=;
	b=S3z5rFm/JUGbDlIAJv2l/i+p+NWmzKx6bWWH3G89gmR81s76qRIs8IK/82aMaobQt0/t
	 BLzxXyQyY9K3IqhnFMXMLW4VxtKIEZu1bjAdxC4WJa5yHKn8lN9K8pT9QxnPKeAH6KNBj
	 FpQpBCgwL3omdmddwSanHM9bEEd/BTwu+LnuxR+bYTXVxkbpMP5woszd999YigRkmButf
	 oDKmNhKhfNMd0+Kk1CE+GVJEUh0Ira7Rrepz3RsdX5fmmh8aMW1M2XJ4gblyFIhbBzVoB
	 cWhHmvtcWGg/YjF9zKkqm5LPQ1/73NktafaVaIvsHNL9TVt+9QAZk0MdU9ryviPZNqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z9w4SZT8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 754D6606A32D;
	Thu,  3 Dec 2026 19:57:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z9w4SZT8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE2371F00936;
	Thu,  3 Dec 2026 19:57:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796327825;
	bh=DZlL57h3PQhcDvJe6qQ/rFFnagMJXfQfLp+1fbipnrQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Z9w4SZT8JZrgFAishlmBpJDhztfTXY+bUmVYSLOENuruo4a24CpJmhSOEt9plxPBK
	 U/f1WCtm3W2air3FWBls61JurEObuZa7aI9renjyHMquRGXtEOX/Ybt2d0+5r1G7tV
	 luxWl8Ci45XcrzClKBGz7rPoiW/ODZ9xxM8Fm/PMfk7q3L3Q1KwzQU33zhgLqcYNoL
	 i7OGiozsTYc4GMSZB1j8G0KaAhPB8u4Yd1C6fzRTWkZTMWM42Md5b2XMUM76KLoWPd
	 XavjUX6r02wyIbbTlMAKRcd/mgWKgi1KNCSzlQG6rEu46Um91QQH5bdBygOS1qnMIv
	 JVFSTt5r0xFng==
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
Subject: [PATCH 10/10] thermal/drivers/imx91: Use pm_runtime_resume_and_get() in imx91_tmu_change_mode()
Date: Thu,  3 Dec 2026 19:54:21 +0000
Message-ID: <20261203195529.3063246-11-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
In-Reply-To: <20261203195529.3063246-1-lee@kernel.org>
References: <20261203195529.3063246-1-lee@kernel.org>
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
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/thermal/imx91_thermal.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/thermal/imx91_thermal.c b/drivers/thermal/imx91_thermal.c
index c3a72df665a8..dbd45a1910f5 100644
--- a/drivers/thermal/imx91_thermal.c
+++ b/drivers/thermal/imx91_thermal.c
@@ -213,7 +213,7 @@ static int imx91_tmu_change_mode(struct thermal_zone_device *tz, enum thermal_de
 	int ret;
 
 	if (mode == THERMAL_DEVICE_ENABLED) {
-		ret = pm_runtime_get(tmu->dev);
+		ret = pm_runtime_resume_and_get(tmu->dev);
 		if (ret < 0)
 			return ret;
 
-- 
2.56.1.911.g883d8bcb20-goog

