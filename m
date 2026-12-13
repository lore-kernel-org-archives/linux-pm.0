Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797148069;
	b=G9TJnvNXRhsnRH76Y+dTdvnB7fn7aHrTD48RN7cCQ6tAbxCKEwzPai967j70LdpGndaa
	 p0w7hh8hGE5A2lCcXRgjCmDuHdLH8QAooLsTAuxSLGs1Ijc6LkxKvmOg+wMAmZ65Bey2l
	 gINDRtVs5fWbVrw41CzpZIEC/OUfd40qGQgNWnra6/ldMWG3UhabifmRM3CtDTc//asYi
	 SS14wDjwCk1lJ4svnsqFHL3KRmqg6OgohwTgrK+hwt/M/uOCcqGdqQ5vs1VOkVfjEbCVw
	 HrdambfFHVaKqMQJreNq1d33UNLkg2Zka0SLoi97gVQh2lCgEkEaJK/8qi/Ahgb9tYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797148069;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=FR2hr1tjO4kMuZ77syAqZq+Xhdt/SJvb8gww4qT24xo=;
	b=dJUReLZmO5Q6ODnz92zrs7kVdg02wYDH/svWN98xxEs7oQxKRcBER9iJXih5fkwG+TBF
	 P2tEE8T/YdPfeYuLSKg2Wp3VA3TwloFFhC+cRcLTpZosVLXGrwU7vaIWZ/0aZpvcblWvr
	 IQ8Tcj2P/kkCADPQ7+JxndoNoTa/F9/ZlvlNfMiVYL/MUfFBqVIhTruvDsN88+qAy/ccZ
	 WAwRgiekL+Ch5JF6TcKGH4yq0x7rnoRNLpM5rEEgg5A8JC7A1269E5jd+JRNG79IzzVuu
	 1AS1tnPhvThSElKagzlBLpIg2Z+hhzq3w6zVJqRrzujId454PxMNcBlymgKxcIFe1kQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=omErpMrI;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5132B606A330;
	Sun, 13 Dec 2026 07:47:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5132B606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=omErpMrI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=FR
	2hr1tjO4kMuZ77syAqZq+Xhdt/SJvb8gww4qT24xo=; b=omErpMrIhpsLDkNACQ
	Q2IUF6bB2cNum2TT6n08cmR31fPtx9XHYOKst6kPiVNJMMy6SXzwgRRueQIWSu40
	ITfh8ylnj+pGRjSpstzuV+LfRiebN3cnG9W1pXV6V3ugKcV5+qLdX9nTgZY9AYGL
	Y1uJiqklpVODMixa9Ky7z+7C8=
Received: from DESKTOP-8BCJEBG.localdomain (unknown [])
	by gzga-smtp-mtada-g0-2 (Coremail) with SMTP id _____wBnRSJ0TR5rdrS3OQ--.11308S2;
	Sun, 13 Dec 2026 15:47:01 +0800 (CST)
From: Yi Lu <cod2643377464@163.com>
To: Ulf Hansson <ulfh@kernel.org>
Cc: Yi Lu <amatri@whu.edu.cn>,
	Jing Chen <chenjing@whu.edu.cn>,
	Cong Wu <cnacwu@whu.edu.cn>,
	Ruichao Liang <ruichao.liang@ntu.edu.sg>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	linux-pm@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] pmdomain: imx8m-blk-ctrl: Fix PM reference leak on power-on failure
Date: Sun, 13 Dec 2026 15:47:01 +0800
Message-ID: <20261213074701.421-1-cod2643377464@163.com>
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
X-CM-TRANSID:_____wBnRSJ0TR5rdrS3OQ--.11308S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Cw45ArWxCw18Xr47Wr4xCrg_yoW8ury8pa
	1Dtr92yayxXa1IyFWqkr12vF98G34UAFW8Jw1rK3Wavr1rJFyDK34rWrn29Fs0yr95ZFWj
	vF4fGw13CFnI9FJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jztC7UUUUU=
X-CM-SenderInfo: hfrgjlyuttllquwuqiywtou0bp/xtbC8xXSwGseTXXShQAA3u

From: Yi Lu <amatri@whu.edu.cn>

In imx8m_blk_ctrl_power_on(), after waking the bus domain, the driver
calls pm_runtime_get_sync(domain->power_dev) to power up the upstream
GPC peripheral domain.

Because pm_runtime_get_sync() increments the runtime PM usage counter
even on error, jumping to clk_disable when it fails leaves
domain->power_dev's usage count elevated by one and prevents the
peripheral domain from suspending. Commit 3d4f1d7bbd4b ("pmdomain:
imx8m-blk-ctrl: Use pm_runtime_resume_and_get()") converted the other
three pm_runtime_get_sync() sites in this driver, leaving this call
unconverted because it lacked pm_runtime_put_noidle().

Use pm_runtime_resume_and_get() for domain->power_dev as well so that
the runtime PM usage reference is dropped on failure, matching the rest
of the driver.

Found by static analysis and cross-compile tested for arm64 with
CONFIG_ARCH_MXC=y, CONFIG_SOC_IMX8M=y, CONFIG_IMX_GPCV2_PM_DOMAINS=y,
and CONFIG_IMX8M_BLK_CTRL=y.

Fixes: 2684ac05a8c4 ("soc: imx: add i.MX8M blk-ctrl driver")
Cc: stable@vger.kernel.org
Reported-by: Jing Chen <chenjing@whu.edu.cn>
Reported-by: Cong Wu <cnacwu@whu.edu.cn>
Reported-by: Ruichao Liang <ruichao.liang@ntu.edu.sg>
Signed-off-by: Yi Lu <amatri@whu.edu.cn>
---
 drivers/pmdomain/imx/imx8m-blk-ctrl.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/pmdomain/imx/imx8m-blk-ctrl.c b/drivers/pmdomain/imx/imx8m-blk-ctrl.c
index 7d67357..7d37316 100644
--- a/drivers/pmdomain/imx/imx8m-blk-ctrl.c
+++ b/drivers/pmdomain/imx/imx8m-blk-ctrl.c
@@ -132,7 +132,7 @@ static int imx8m_blk_ctrl_power_on(struct generic_pm_domain *genpd)
 		regmap_set_bits(bc->regmap, BLK_CLK_EN, data->clk_mask);
 
 	/* power up upstream GPC domain */
-	ret = pm_runtime_get_sync(domain->power_dev);
+	ret = pm_runtime_resume_and_get(domain->power_dev);
 	if (ret < 0) {
 		dev_err(bc->dev, "failed to power up peripheral domain\n");
 		goto clk_disable;
-- 
2.43.0

