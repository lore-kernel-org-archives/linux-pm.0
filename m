Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797584703;
	b=WY7gEiMc6erceXY+iUHgNecU9laUzUdQZpwvRkxrWuXRywklxfMRlrUk7ny5vdoe9yHN
	 ruOGbLvVsyGDmmEnxF0WRk63sVa3IiHFlSCbo5bI0DaPheXeil9HiQ/IFcDbIP/EqMBK7
	 9KHrPhOKpjBFlZG726kMy4wkunFfc97cp4b1rlgxl7YUGRVfJpvfdPKtm0FkgAnPAqRzt
	 u7eBouPxqxJi/wix8d+3sbWDqf7v4fvQ9a4zSGbVcYOTqDEqndxzrqjcVvMc5WCe3e4qK
	 HqTdpp7AFppooC4a+atCI9m8SWOrsgffAf4eTsYDtXuzilqAC4pRPi2uTlnnSBT/F5A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797584703;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=8Bfeh0+1GgUYB7rZ55bu27j/93mGTrgD7JDIX5mp0NY=;
	b=YT09VntI5CT0ANll0+OQZRKm2ppio0eAAwtbH9nWNJ/mXLlwIn5SLfLO+8o6hZC1qqb4
	 qep2jpJ80exBiVI/sDNCUhTpVaaS7RG6z9v/BqnIPnubaHsMU7GpVHT978GzBH4fOsxOe
	 IQkM9G3LyE7z+9nUR2//Lxt5VjQVtOWAxaDNefSVgRV7lW5uhdQ8frUB+ZFi86THDzROt
	 ZMO2CJvBAjmm4/rKlN9UHXne6cSwxgrljZomd7Fij40WBHAxQOIoyy+L3nS3GK8nhNtOj
	 874YCtfdT8FYETL17Qfu97b8+QkpVhTgpPbqTF4hV6mRaGFi+fwscEYdfXlpYilsT8g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cUqMWMq+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B46F2606A684;
	Fri, 18 Dec 2026 09:05:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cUqMWMq+
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797584703;
	b=hj0F5dguDgAssaXuVcxkkxABdVLs3/90vZmI4GoaJmZICIcGj0uy5j3tuDJ8jtJ+30nr
	 uLW/mwqZrm2FliopcYnxkjkFBXuRnFSrShqYB0NopWqdqwvKQrbiu/x02QG8jeodMAmpv
	 rz3/cZCmZfHAoaGeC3GWJzUZxrvjS5dafZ0G2oiWsi4jROaCRtfoQvpuN8SsuWzjQ0rQj
	 FJjPHcsDflZtoDH8ThOuf80juD11cMNcqb7wTxkBQm4xUulTD2VnfQMc2P7nj79rM4Wud
	 D97ZkhQO1/UbzQfhP2p4/LtMT4oQdxMQzJB2PqudYicHNcCcPKtx590hyCcqCQ5+OQA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797584703;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=8Bfeh0+1GgUYB7rZ55bu27j/93mGTrgD7JDIX5mp0NY=;
	b=CLS1uWkemaSQOQk3zH5ZzgSc2astwZhY5GwKcV8hZT0hVe9TZ0GD8qzhLOpsgKAfEpjh
	 zPTOcDjNUEa+2YNDtimRe/gXzjtWzil2i+shQAvOQntknNpct/r1PrZwQOaqdJWxuA5eg
	 x/dZNS9T3bmOaHRTMEw1yzyoRNcsfACxXnj3lIj9KWniQMHtHdS6irowTpogqfgAccO7o
	 R3NsjB1zwUq57VCs4n7GD6gmXK2Ck69P2kNoAPodeNcNiKomf7FeFo1RAtpzaddoZJ0Z3
	 ooICUKXTTz+E290ekb1eHYG25AMGpj4kX4WB0QX+qNPVP6VbvlZScfH0yGc3ArPMkbA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id F34E61F000DE;
	Fri, 18 Dec 2026 09:05:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797584703;
	bh=8Bfeh0+1GgUYB7rZ55bu27j/93mGTrgD7JDIX5mp0NY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=cUqMWMq+xywDwuF9yJS6V3R8vV55CyscUcoZptgPyPSXMF0VC7AMoNUOjhA2aGAlP
	 PJ5y8Z+x2tvQutlN+yVjQE0L6S/OSF0xhXNSFIvuDoAw4cbUpNTH4HjUlEJt0yshdY
	 JtkQpftF4pM4TlhZP9AJVV9sam/K+2tu8i8VN+KVpDnaCH+h7Bbh12ymSwYkTUXKaU
	 QC8OzUE6FQ4LdqT5xg7FH7EffKNgBIk4tul0pbgKqQol7faPTddsXl1LWtFs+p/Z6O
	 4WJgCS/FVfikmD8SsWC/agodGM54XMBPut0WLImLnHQM1FKMtMf3TsvDtLCeuRAmBm
	 LDu7L7xLSdlCQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6BDE2528BD;
	Fri, 18 Dec 2026 09:05:02 +0000 (UTC)
From: Cunhao Lu via B4 Relay <devnull+1579567540.qq.com@kernel.org>
Date: Fri, 18 Dec 2026 09:04:35 +0000
Subject: [PATCH v7 6/7] pmdomain: rockchip: Handle pm_genpd_init() failures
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
Message-Id: <20261218-add-board-ok3572-c-pmdomain-v7-6-716d4a7448d3@qq.com>
References: <20261218-add-board-ok3572-c-pmdomain-v7-0-716d4a7448d3@qq.com>
In-Reply-To: <20261218-add-board-ok3572-c-pmdomain-v7-0-716d4a7448d3@qq.com>
To: Ulf Hansson <ulfh@kernel.org>, Heiko Stuebner <heiko@sntech.de>, 
 Elaine Zhang <zhangqing@rock-chips.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Lina Iyer <lina.iyer@linaro.org>, Kevin Hilman <khilman@baylibre.com>, 
 "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, linux-pm@vger.kernel.org, 
 linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Cunhao Lu <1579567540@qq.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797584699; l=1751;
 i=1579567540@qq.com; s=20261015; h=from:subject:message-id;
 bh=T1XL+x78oK/AVN5xcmBRcAYRRTTFGojBK8DorwIUlX8=;
 b=jlj4xHBCdDOe2jZ+WrqtRL+1vjEk8cS6DEN+2Dp3Vv+qu+3Dt6rVXvBN6USKUk2EPjDPGGoVH
 5Gb0E4XlKBBA7qW9s8IJ5s7mJtDLABiakhD4Yod8H7he4Ez5yCd1YSC
X-Developer-Key: i=1579567540@qq.com; a=ed25519;
 pk=sUTWrzlIwT4C7ctjNfVZAzzg0G7QUn2XxRGpYsw4RtM=
X-Endpoint-Received: by B4 Relay for 1579567540@qq.com/20261015 with
 auth_id=1177
X-Original-From: Cunhao Lu <1579567540@qq.com>
Reply-To: 1579567540@qq.com
Content-Transfer-Encoding: 7bit

From: Cunhao Lu <1579567540@qq.com>

pm_genpd_init() can fail to allocate the default power state. The
Rockchip driver ignores this error and adds the partially initialized
domain to the provider's domain table.

Return the error through the existing clock cleanup path before adding
the domain to the table.

Fixes: 59d65b73a23c ("PM / Domains: Make genpd state allocation dynamic")
Signed-off-by: Cunhao Lu <1579567540@qq.com>
---
 drivers/pmdomain/rockchip/pm-domains.c | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/drivers/pmdomain/rockchip/pm-domains.c b/drivers/pmdomain/rockchip/pm-domains.c
index 75d639bff153..e7d4bb8d3136 100644
--- a/drivers/pmdomain/rockchip/pm-domains.c
+++ b/drivers/pmdomain/rockchip/pm-domains.c
@@ -850,6 +850,7 @@ static int rockchip_pm_add_one_domain(struct rockchip_pmu *pmu,
 	const struct rockchip_domain_info *pd_info;
 	struct rockchip_pm_domain *pd;
 	struct device_node *qos_node;
+	bool is_off;
 	int i, j;
 	u32 id;
 	int error;
@@ -976,11 +977,16 @@ static int rockchip_pm_add_one_domain(struct rockchip_pmu *pmu,
 	pd->genpd.flags = GENPD_FLAG_PM_CLK | GENPD_FLAG_NO_STAY_ON;
 	if (pd_info->active_wakeup)
 		pd->genpd.flags |= GENPD_FLAG_ACTIVE_WAKEUP;
-	pm_genpd_init(&pd->genpd, NULL,
-		      pd->off_at_probe || !rockchip_pmu_domain_is_on(pd) ||
-		      (pd->info->mem_status_mask && !rockchip_pmu_domain_is_mem_on(pd)));
+
+	is_off = pd->off_at_probe || !rockchip_pmu_domain_is_on(pd) ||
+		 (pd_info->mem_status_mask && !rockchip_pmu_domain_is_mem_on(pd));
+
+	error = pm_genpd_init(&pd->genpd, NULL, is_off);
+	if (error)
+		goto err_unprepare_clocks;
 
 	pmu->genpd_data.domains[id] = &pd->genpd;
+
 	return 0;
 
 err_unprepare_clocks:

-- 
2.53.0


