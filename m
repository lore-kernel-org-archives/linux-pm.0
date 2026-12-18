Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.224.82.204
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797561247;
	b=3jqWuz0c1t3YAKi8hSVpX86SKid6lwCXVqSvbox23Fytkgfg78QwOclC5hyX4wX7bEd8
	 QBFpBdcgwx+WkihcXoPXM2jw5iXRHa1yHherDX9wikFx86ACkPalR9QCzae1MsNGQPzBF
	 v+kSk/brv0p/o9U3xh3LKTeN2pViaMDod0rm/fnlSIo1xwSj6CB8jnYZ8eBp17K7rSj6o
	 qUe7237BfWcrI8veJXNyHUhoSY3JMogjVDBn2Zd5ybSQlW9PBoTeNZK36Uv7Mx3qJNi/+
	 ptUmp53znSB/3V/1Mpv36aaHrImIsjoxN4nbs1YTyZuY/5Pndd9Nshjuo9lVKNo/NAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797561247;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=hQvcEFI0Xjyr+70wYuQAH311Tx5XZA+vTnctxa03wQ8=;
	b=O2SxEUTP2vedJ9Poyv5uR87pMTQksHMcDlMPWDNwImpsB24wyH0AZHSUL/9S40wnARGy
	 LAH8z8qDgNuBSZbvYMRIdWIyRxbwn6sWFSLf88at46AKYQZ2WtqcSza9i+Xosgo7u+tNw
	 eB0uDIgtvKKg/rHd9KS/YjDG4aUBmrRhrkJ62PqnB/e3qDSd+cX1Y5o79OHvYq8YHoihn
	 0SGV7wJchwL37Np087rgEXofQIGFxDUYeiWLJAAUlWc1MtHjTYbPvpO8rh0uRTpvrxcYx
	 Bi9j+8XRCSXbqh13/NEwMh54c2ur5wPi2vMd/jM54YzpCSGBImcN1Y8WnTV0FD4UMrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rock-chips.com;
	spf=pass smtp.mailfrom=rock-chips.com;
	dkim=pass header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=EEmQ49ev;
	arc=none smtp.remote-ip=156.224.82.204
Received: from mail-m82204.xmail.ntesmail.com (mail-m82204.xmail.ntesmail.com [156.224.82.204])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39E00606A31D
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 02:34:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39E00606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=EEmQ49ev
Received: from xf.. (unknown [61.154.14.86])
	by smtp.qiye.163.com (Hmail) with ESMTP id 715ee3ec9;
	Fri, 18 Dec 2026 10:33:55 +0800 (GMT+08:00)
From: Finley Xiao <finley.xiao@rock-chips.com>
To: Finley Xiao <finley.xiao@rock-chips.com>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Zhang Rui <rui.zhang@intel.com>,
	Lukasz Luba <lukasz.luba@arm.com>
Cc: Heiko Stuebner <heiko@sntech.de>,
	linux-pm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Subject: [PATCH] thermal/drivers/rockchip: Use devm_thermal_add_hwmon_sysfs()
Date: Fri, 18 Dec 2026 10:33:53 +0800
Message-ID: <20261218023353.1031599-1-finley.xiao@rock-chips.com>
X-Mailer: git-send-email 2.43.0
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
X-HM-Tid: 0aa286ffb6c303a8kunm49e4f94040b89
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDQ0gdVh5LTU8eT0IeSU5PTFYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ01ZV1kWGg8SFR0UWUFZT0tIVUpLSU
	JDQ0xVSktLVUtZBg++
DKIM-Signature: a=rsa-sha256;
	b=EEmQ49evLIS8tFfR6dAcSEd1ob01UqKpKQDpCFn+EtHIcAFx4lYkHAnOMZWq0kUhfbDStvWV3ZUnH/MxqieafwHE6LzFIhxPpCykYEEztxK0yzHuAriKFYZgfXOyaGlVmrMiDLddp3fpPcDcHTD7K+Js25ek5u11L1z2CBLl4MY=; c=relaxed/relaxed; s=default; d=rock-chips.com; v=1;
	bh=hQvcEFI0Xjyr+70wYuQAH311Tx5XZA+vTnctxa03wQ8=;
	h=date:mime-version:subject:message-id:from;

Use the device-managed devm_thermal_add_hwmon_sysfs() helper instead of
manually registering and removing the hwmon sysfs interface. This
simplifies the remove path, since devres unregisters the hwmon
attributes automatically on unbind.

No functional change intended.

Signed-off-by: Finley Xiao <finley.xiao@rock-chips.com>
---
 drivers/thermal/rockchip_thermal.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/thermal/rockchip_thermal.c b/drivers/thermal/rockchip_thermal.c
index 5e32703960ba..8bce08c4991e 100644
--- a/drivers/thermal/rockchip_thermal.c
+++ b/drivers/thermal/rockchip_thermal.c
@@ -1778,7 +1778,8 @@ static int rockchip_thermal_probe(struct platform_device *pdev)
 
 	for (i = 0; i < thermal->chip->chn_num; i++) {
 		rockchip_thermal_toggle_sensor(&thermal->sensors[i], true);
-		error = thermal_add_hwmon_sysfs(thermal->sensors[i].tzd);
+		error = devm_thermal_add_hwmon_sysfs(&pdev->dev,
+						     thermal->sensors[i].tzd);
 		if (error)
 			dev_warn(&pdev->dev,
 				 "failed to register sensor %d with hwmon: %d\n",
@@ -1798,7 +1799,6 @@ static void rockchip_thermal_remove(struct platform_device *pdev)
 	for (i = 0; i < thermal->chip->chn_num; i++) {
 		struct rockchip_thermal_sensor *sensor = &thermal->sensors[i];
 
-		thermal_remove_hwmon_sysfs(sensor->tzd);
 		rockchip_thermal_toggle_sensor(sensor, false);
 	}
 
-- 
2.43.0

