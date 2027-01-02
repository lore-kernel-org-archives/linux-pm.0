Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798892249;
	b=j1vtFXw9JYSGtImRCGaH4As9BcCLyNSwW99aZligKhktZcNSFGDP3wDqGI3FoE7c3jeu
	 OT1J7/TbAniKNs6FVECJ0d6evLU7vlrgiswkbj+4K5ZctULiSMYyX1qt79EAOtWgQwU+k
	 UJ2KThQoDFlFfWHTey3S6KW7+7LXLmUsGctdcfgvh+Jy8tK/HrdFkL8nJ5eVjxDCbU3ni
	 6g3OitjPZQHboX9DQ2bJNLQXa0pbYPdFYMSxt0OvvcIhMXW7R//GWRkGBJhUdItABWAzx
	 kA83/OdnLp7hyXawz3Hzsp6A/uXv2IXf6DMKQj/6FtV5g/ZYA0hQnvpq2ZRwW12pJBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798892249;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=TIG/EntDlya3tCOHKgCNIUdn5nZZUo0YJUhFbcuer/U=;
	b=DyQS1U5akL0bx8AIs14dqjXiltEt6rIjWxKbNMJIE68sxyM/s04poZIej2SspZBrZ5Sd
	 S4wvCruRH8PwfbteFiCz4wy2lQCHmn6PjwJ4r+JT5bUy0t1U+q7j2vjO1FCifFMVyq2zO
	 jtMMMZ8l+yx5ySg9/IjkqAG1FLiwnRTMc9AgsXy7YBzXZkMEpgD7z+kCac7hxWx8SdbNT
	 4NgOUcoVxrgFJ1qmH7zLZ9ie721F+3SFigWbgor0YoPI4cIMJeYemDGMLRf+PwTbapnAn
	 RHIYNHTnQapTHmwBzcuELwALetKci4p3z2xn7URYYSqaFOsKeYTlZVa9IonNbjmB5IA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zpPmdLAZ;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64C4F606A687
	for <linux-pm@vger.kernel.org>; Sat,  2 Jan 2027 12:17:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64C4F606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zpPmdLAZ
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-33fb4680717so754992eec.1
        for <linux-pm@vger.kernel.org>; Sat, 02 Jan 2027 04:17:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798892248; x=1799497048; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=TIG/EntDlya3tCOHKgCNIUdn5nZZUo0YJUhFbcuer/U=;
        b=zpPmdLAZE5scVA+UfdjMijxcMA8icqRa45q3pU18fl2JVb1Ej9If8V5iDgNu+izG1/
         27ZWiMnGwE2sq9nOoAay1xT6CmJbFsyb73P1Ngmmx+a+LwSjEhStn+YrqIgT+d8VZg0y
         XpmW/WkngzyaxlMA/JhX93K+RmC/8xi4VvTYN1CDC8AFk+452fqIcKbY7SdhIFVvyvXE
         pxB4+hNipn6AEJ+WhJDftN3UTM+Y5UnX596OhBV4BtcoEjNnx+fjRV8+oTjLJIRX2Fe+
         cll/huXJ2ZHqdFKLNi1FkemzF65gLtxuZKVMBbnAq3SUV1NcBLwiwVh17nIc22r5q3W/
         3BKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798892248; x=1799497048;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TIG/EntDlya3tCOHKgCNIUdn5nZZUo0YJUhFbcuer/U=;
        b=cQg0AhsrM68D1evnO8RwLOYd3gH76f7sTk9xokoHUIJCszGGX9/VaGlU3npIDt8//V
         FYY4TJ4M/eeNX3oeW8H34ov6ay8HXEzQ7Cbc83I7mbID9MSht9rqCGiyJfmaIeu36tMi
         MiDe5JngOqa86+HNP1v/4/lVSAgTVIhChHV49z4gICnq5OPnYPn6+6WxxjxFGZD4+6ix
         KI2hKSC5TjbvGNBGWzUvZBxq+I/embI3neSPkw+E1BPdhvjbSQ0vdyngS33oByYymw8b
         G1mM2ggN2sszdQEkeEB+qbKqmMFcD4hEQRavsgL1pUuWYJxl1QHtH8DPhRJYjrLpunCN
         /k7Q==
X-Forwarded-Encrypted: i=1; AL+hErEPnLy5dyl6jdk0OAGVPs415WH0u8VwhJ43aAImfyUzw8TzKp8rk979GWdn0JSOsmDQlNwu2rS9yw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHL5c32DtMifxSChQMVZPNg1m5bRvaZJIKVu4xd+BN6SSXF8RfA
	yjVbRC2accNvFX6YMzVA1T5iddXWfiDmvS6+5n732KwJ4OPpz36HbsUK
X-Gm-Gg: AZFdTZeYQsHNm45eErQKGO1IEP4/4R0jTOBKau9baguHm/HEBRgOocX2pYro2rTGSJv
	9jN8B1Bnh/+S/+TusXx6nro+7HjQp5fqCn0Q8LZ0q5M/dSkBDgCUAE3i67s5TyMBPjKacrAiO7/
	K+mUxzVAUjm2PuBYMtvqEaqyfBBNg4oK7g2gmnoOHYauDSj/ruXGvYsse6nxRVz5730MuPNr9JO
	8yEX9tDUQPwUjNV5VlwWDdlDP+ywZA1dJqXUMe1sWLgMHutaMQXxCzfXR6T79d/YDMqlx8R0OpE
	o8l5BOhGadIk9CeoV6TmSpQ4UuWWTEbLVjF7eswi1ZqrfuYa9TH3Lpb/dpUaiSAxtq7a9oCpPZW
	ZrXYyEek5OjbK+eT0+uh5/SAQG/WFm8U8z80zMq8V9eaSoM8UdqHNOb3gZvpcEij1l2j/fwStJr
	27qEgumZJuZYznadYJzAehoRGJXubmA7jK2dLvG/aFDvOoBQIAB9ZXEmG970G/yNj0s7tvSoy4h
	6z5Y5taA5jetyq6+sfbn0Zq977IuhJnA1PkPrU1h4qOaoHRkKlDrKj4RAN/Gfnj4dEhGmhmFkmV
	hm3k/zsh0LRtGF/egIYQ/Z6we8TLGpbNbIQhCaQiJmxxeuspkrc2I+LTXsPrWC899XqzFPOrS1W
	T4e1o6I+ToQzslDLaIqnztsyzMiCGREmEmiaqrQ==
X-Received: by 2002:a05:7300:6115:b0:38a:4c47:fecc with SMTP id 5a478bee46e88-38b2790c569mr53482680eec.14.1798892248244;
        Sat, 02 Jan 2027 04:17:28 -0800 (PST)
Received: from distiller-vi0m.tail560161.ts.net ([2401:4900:8fee:ac15:5fae:ca3b:d022:dfb9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2c04302asm79944766eec.13.2027.01.02.04.17.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 04:17:27 -0800 (PST)
From: Utsav Balar <utsavbalar1231@gmail.com>
To: Ulf Hansson <ulfh@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>
Cc: Geert Uytterhoeven <geert+renesas@glider.be>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	linux-pm@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] pmdomain: rockchip: Wait for 1 us between polls of a power domain
Date: Sat,  2 Jan 2027 17:47:22 +0530
Message-ID: <20270102121714.3e60f76134b803b2@lapis-mainline>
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

The driver polls the status of a power domain with
readx_poll_timeout_atomic() and passes a timeout of 10 ms and a delay of 0.
Since commit 7349a69cf312 ("iopoll: Do not use timekeeping in
read_poll_timeout_atomic()"), that macro adds up the delays instead of
reading the clock, and counts a round without a delay as 1 ns. The 10 ms
have become 10 million register reads.

On an RK3576 a round takes about 4 us, so it takes 40 seconds until the
driver reports that a domain did not turn on. I saw this on a PamirAI Lapis
One, when the supply of the NPU domain could not be enabled during resume:

  [  766.231389] rockchip-pm-domain [...]: error -ETIMEDOUT: Failed to enable supply
  [  805.865214] rockchip-pm-domain [...]: failed to get chain status 'nputop', target_on=1, val=0
  [  845.583515] rockchip-pm-domain [...]: failed to get chain status 'npu0', target_on=1, val=0
  [  885.303478] rockchip-pm-domain [...]: failed to get chain status 'npu1', target_on=1, val=0

Pass a delay of 1 us, which limits the wait to 10000 rounds. The driver now
reports the error after about 26 ms per domain, and suspend and resume take
5 seconds together instead of 124 to 131, without the time asleep.

Fixes: 7349a69cf312 ("iopoll: Do not use timekeeping in read_poll_timeout_atomic()")
Signed-off-by: Utsav Balar <utsavbalar1231@gmail.com>
---
Tested with next-20261229 and a few patches that the board needs, in three
cycles of s2idle and three of deep sleep without this patch and with it.

The supply could not be enabled because i2c-rk3x does not work in the noirq
phase. I have a separate fix for that.

 drivers/pmdomain/rockchip/pm-domains.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/drivers/pmdomain/rockchip/pm-domains.c b/drivers/pmdomain/rockchip/pm-domains.c
index 44ad85baba05..5c601cf9d150 100644
--- a/drivers/pmdomain/rockchip/pm-domains.c
+++ b/drivers/pmdomain/rockchip/pm-domains.c
@@ -441,7 +441,7 @@ static int rockchip_pmu_set_idle_request(struct rockchip_pm_domain *pd,
 	target_ack = idle ? pd_info->ack_mask : 0;
 	ret = readx_poll_timeout_atomic(rockchip_pmu_read_ack, pmu, val,
 					(val & pd_info->ack_mask) == target_ack,
-					0, 10000);
+					1, 10000);
 	if (ret) {
 		dev_err(pmu->dev,
 			"failed to get ack on domain '%s', val=0x%x\n",
@@ -450,7 +450,7 @@ static int rockchip_pmu_set_idle_request(struct rockchip_pm_domain *pd,
 	}
 
 	ret = readx_poll_timeout_atomic(rockchip_pmu_domain_is_idle, pd,
-					is_idle, is_idle == idle, 0, 10000);
+					is_idle, is_idle == idle, 1, 10000);
 	if (ret) {
 		dev_err(pmu->dev,
 			"failed to set idle on domain '%s', val=%d\n",
@@ -563,7 +563,7 @@ static int rockchip_pmu_domain_mem_reset(struct rockchip_pm_domain *pd)
 	int ret = 0;
 
 	ret = readx_poll_timeout_atomic(rockchip_pmu_domain_is_chain_on, pd, is_on,
-					is_on == true, 0, 10000);
+					is_on == true, 1, 10000);
 	if (ret) {
 		dev_err(pmu->dev,
 			"failed to get chain status '%s', target_on=1, val=%d\n",
@@ -578,7 +578,7 @@ static int rockchip_pmu_domain_mem_reset(struct rockchip_pm_domain *pd)
 	wmb();
 
 	ret = readx_poll_timeout_atomic(rockchip_pmu_domain_is_mem_on, pd, is_on,
-					is_on == false, 0, 10000);
+					is_on == false, 1, 10000);
 	if (ret) {
 		dev_err(pmu->dev,
 			"failed to get mem status '%s', target_on=0, val=%d\n",
@@ -591,7 +591,7 @@ static int rockchip_pmu_domain_mem_reset(struct rockchip_pm_domain *pd)
 	wmb();
 
 	ret = readx_poll_timeout_atomic(rockchip_pmu_domain_is_mem_on, pd, is_on,
-					is_on == true, 0, 10000);
+					is_on == true, 1, 10000);
 	if (ret) {
 		dev_err(pmu->dev,
 			"failed to get mem status '%s', target_on=1, val=%d\n",
@@ -636,7 +636,7 @@ static int rockchip_do_pmu_set_power_domain(struct rockchip_pm_domain *pd,
 
 
 	ret = readx_poll_timeout_atomic(rockchip_pmu_domain_is_on, pd, is_on,
-					is_on == on, 0, 10000);
+					is_on == on, 1, 10000);
 	if (ret) {
 		dev_err(pmu->dev, "failed to set domain '%s' %s, val=%d\n",
 			genpd->name, on ? "on" : "off", is_on);
-- 
2.98.0

