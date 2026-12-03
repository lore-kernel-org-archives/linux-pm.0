Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796327791;
	b=J9OiSv0637Jaw3il7CSqLx8vtRzwszZ3lIsIvsTGe/Efzn//2mIZCdGV7LXg5U57HzxT
	 Qt/WFPMreILIbxbWkneVeNHNyoNORkAPfD4almeI9WEuR58m+xh3CFdWqZanmdbSIt6IE
	 7o+PjJVl5+q0/KBjgSyywmMJaDuq2hAypqnMRO8SY9usG/oZv3WFRY0b3Jp97mGqFoirs
	 YnnGKYoHEFpnA8rqYR/V0JCZfyv8kV49dWSad77nF+GsDwlI820/L0ZD3+9cqcZF4U7hb
	 O9+H9DVHsI/ibV/biomydd6TmcPzLfa66o+qv3uMVOS/CMSG92CW/TWymFoxODCdkFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796327791;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=+2jxU/susRha6D02Jue2RywiPxywMzAve1gF9E7lXgs=;
	b=vfNErxCqla/qX5q69M7UEdEZoWfaVTprZJ6fdT4hvNd8FII89lKb0Rn2w1deTlthWTvo
	 nyCwhsp4k5lW/3VSYhvcb7KzQD780kL8u1CV1Zoq/76kl5wXKOrvDIY+d1dghYm2OR6RA
	 QPrauIHZLJUJOXbCT+89eBczSC2JU/YvorFCoFukrblM9C30obRPgP4EtozqhvjZI+a5X
	 Z/16zP2Yzrf1JyPQbOug8743/boa0teKQtjPAcnQoVQb0B2VsPGzwJpOmzvmRqhLApVEM
	 GzVqyAWYEadm97UjR/iYY75xE5tP1RMswYNuKrF9AG0hKTtPL/P1KeCI6XKnreqCSkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ghpP824O;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 910C8606A322;
	Thu,  3 Dec 2026 19:56:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ghpP824O
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E0BAE1F0092C;
	Thu,  3 Dec 2026 19:56:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796327791;
	bh=+2jxU/susRha6D02Jue2RywiPxywMzAve1gF9E7lXgs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ghpP824OCmxGVOlwQ6blAOjU+FrN3fL7qKtZEMatc9K1affqakHAujxoNYsldPg6l
	 Ad/TSSTklydOhY4ZY6xDnIsrFU9wwSUu7yRlIhtIV4uwV0nwEKceKeLf+85eFQ7JeU
	 Az8uloGejH/L8CaDySmlYfzATJT803w9SkbbKtuUKvtM2N0iOKpI5kedyp5iQgr29w
	 pjPugUj7rJsy7wNZvgKrQ5a15weYhxgRbuan+SwyBtbxbX1xS/fR6Gxo19+ZjQyCKe
	 3gs8tZyj4uqk6LqU6aYlmiRZOWrck2C/pCMa2kFBVH+/hmDGshd4YMXeCCUEi0ctvn
	 S7aYlub0NbE8A==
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
Subject: [PATCH 07/10] thermal/drivers/imx91: Acquire runtime PM reference in imx91_tmu_get_temp()
Date: Thu,  3 Dec 2026 19:54:18 +0000
Message-ID: <20261203195529.3063246-8-lee@kernel.org>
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

The thermal core allows get_temp() to be called via sysfs even when the
thermal zone has been disabled and imx91_tmu_change_mode() has dropped
the runtime PM reference, gating the TMU clock.  Reading IMX91_TMU_DATA0
in imx91_tmu_get_temp() while the clock is disabled causes an unclocked
register access.

Wrap the register read in imx91_tmu_get_temp() with
pm_runtime_resume_and_get() and pm_runtime_put().

Fixes: c411d8bf0699 ("thermal/drivers/imx91: Add support for i.MX91 thermal monitoring unit")
Closes: https://sashiko.dev/#/bug/linux-366503cb-0dfd-43b0-9c97-f75af5382e66
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/thermal/imx91_thermal.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/thermal/imx91_thermal.c b/drivers/thermal/imx91_thermal.c
index 6d0aba992244..c3a72df665a8 100644
--- a/drivers/thermal/imx91_thermal.c
+++ b/drivers/thermal/imx91_thermal.c
@@ -110,11 +110,18 @@ static int imx91_tmu_get_temp(struct thermal_zone_device *tz, int *temp)
 {
 	struct imx91_tmu *tmu = thermal_zone_device_priv(tz);
 	s16 data;
+	int ret;
+
+	ret = pm_runtime_resume_and_get(tmu->dev);
+	if (ret < 0)
+		return ret;
 
 	/* DATA0 is 16bit signed number */
 	data = readw_relaxed(tmu->base + IMX91_TMU_DATA0);
 	*temp = imx91_tmu_to_mcelsius(data);
 
+	pm_runtime_put(tmu->dev);
+
 	return 0;
 }
 
-- 
2.56.1.911.g883d8bcb20-goog

