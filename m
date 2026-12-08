Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796737293;
	b=HzFyEBi3a0QToBLugvtZCu1Kpbb008lGBnaV4tfx1qxlesKIXDpQPQJ6HYY2bJdbvnuM
	 +x2Yag0TKKaxSYj/LrO0506czs/Uxz6LAr729LWwVL9VmHCV+rMDevGbwMPq4F5SEjbfF
	 M98raDXAZgDe/mKzwNAvDq2ph1it20AYpGLnp+pqlNjgjHlhHdK5CFZsB8kJ49Wq9oi1l
	 ywBZudm0iWvRYnBYluPuiWqpoRC5XZuspwDGVer4e1oe46RILNg6mmD2h6QrusTvLlwsC
	 qiyyDqod6LmZL0aBNTT8fzjNo+EGagqobpJ3lQwEn/QkmGuypA7+QOAcfOzZcZKgvtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796737293;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=y3Pbi09M6fDhXOtTWwojfKjJBAVbC92hgCBiPVwNOWE=;
	b=hnmwjxfrcvfPqqd9hWdNf56AVBURYdh47+JkFvU/9rOxUjJ7au1sdgjyPYGlwmh6RWFA
	 0DCgBK7FxpZQ2I1CjsJ6WuqETTNKmbeTjrpr143/TaIlug3RE7IrcQn08It6YbxHaBoT2
	 jfbz8XB+dlJPWAfR74meiwVwl0JqPx4N8kQ9y7l5lAM8HDmLB1GWdz6UCGJfdmA5rT+XA
	 YN3lbEpJIM8YoPltIDTO0IQMLqrXzISyUkUFdzLz1MnawzNv5wqCQc77GVGa7aYOJ3Zkz
	 PQlrmFs3KKU/n0rSdcdi37WozPA9XNPU2NXH047x+0DIV05/KWVfOY4ecwacngijhHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JXxXYXFj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A14B606A33E;
	Tue,  8 Dec 2026 13:41:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JXxXYXFj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E313A1F00936;
	Tue,  8 Dec 2026 13:41:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796737293;
	bh=y3Pbi09M6fDhXOtTWwojfKjJBAVbC92hgCBiPVwNOWE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JXxXYXFjZI9ckkPJUDyMSqVkulFhdqc/f7bt+26copD+whkUn/7JsfdyksJb7mN/P
	 lbPe/KgjqmV8fCreePojfkV10EDVCoJmqLyR7lf49aPA8g073HGQ2zD2F4mxjGTTf4
	 5QprWvxBT9JlH6Y9aKmIuOc7PJl8w7CTzFDfhVoTfgTKk/LLz9SOW6S7Tdbm6fVSGF
	 SrT1SYTk4x4C7++dh7hkHA+8wgSHPBaUwZZGcD+vwRjMLjeS252GwDOBOFSCiaK+J9
	 4npDQ7g4w0WAeGPOYBuE/SywkIo+I8hvKKnczOw5EUoM2x9+0Ldbk+hzbxdQjt3UcS
	 o1xUFokc/RHxQ==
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
Subject: [PATCH v2 7/7] thermal/drivers/imx91: Return -EAGAIN when disabled and hold runtime PM in imx91_tmu_get_temp()
Date: Tue,  8 Dec 2026 13:39:08 +0000
Message-ID: <20261208134006.225299-8-lee@kernel.org>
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

When the thermal zone is disabled via imx91_tmu_change_mode(), the TMU
stops measurements and drops its runtime PM reference, gating the clock.
A subsequent imx91_tmu_get_temp() call from sysfs or hwmon then reads
IMX91_TMU_DATA0 while unclocked, causing a bus fault, or returns stale
data if the device is resumed without active measurements.

Track the active thermal zone mode in struct imx91_tmu, return -EAGAIN
from imx91_tmu_get_temp() when the zone is not enabled, and acquire a
runtime PM reference across the IMX91_TMU_DATA0 read.

Fixes: c411d8bf0699 ("thermal/drivers/imx91: Add support for i.MX91 thermal monitoring unit")
Closes: https://sashiko.dev/#/bug/linux-366503cb-0dfd-43b0-9c97-f75af5382e66
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v1 => v2:
 - Track tmu->mode and return -EAGAIN from imx91_tmu_get_temp() when the thermal zone is disabled

 drivers/thermal/imx91_thermal.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/drivers/thermal/imx91_thermal.c b/drivers/thermal/imx91_thermal.c
index 081e9f812886..872955198f07 100644
--- a/drivers/thermal/imx91_thermal.c
+++ b/drivers/thermal/imx91_thermal.c
@@ -78,6 +78,7 @@ struct imx91_tmu {
 	struct clk *clk;
 	struct device *dev;
 	struct thermal_zone_device *tzd;
+	enum thermal_device_mode mode;
 };
 
 static void imx91_tmu_start(struct imx91_tmu *tmu, bool start)
@@ -110,11 +111,21 @@ static int imx91_tmu_get_temp(struct thermal_zone_device *tz, int *temp)
 {
 	struct imx91_tmu *tmu = thermal_zone_device_priv(tz);
 	s16 data;
+	int ret;
+
+	if (tmu->mode != THERMAL_DEVICE_ENABLED)
+		return -EAGAIN;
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
 
@@ -222,6 +233,8 @@ static int imx91_tmu_change_mode(struct thermal_zone_device *tz, enum thermal_de
 		pm_runtime_put(tmu->dev);
 	}
 
+	tmu->mode = mode;
+
 	return 0;
 }
 
@@ -244,6 +257,7 @@ static int imx91_tmu_probe(struct platform_device *pdev)
 		return -ENOMEM;
 
 	tmu->dev = dev;
+	tmu->mode = THERMAL_DEVICE_DISABLED;
 
 	tmu->base = devm_platform_ioremap_resource(pdev, 0);
 	if (IS_ERR(tmu->base))
-- 
2.56.1.987.g2ec0ab4260-goog

