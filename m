Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797584704;
	b=4Ck8jAAD5ThPTSK2RSw4kSQ3p7iS2h6CMQlch2OBhdvi2atDphExOvjsK0VmsXPkZQqy
	 RfvrN712UBQLlKnErvt6ZjGx+dVRCW2t0mMVVpMc6m3kJtohQAjPA3Fcgh2WglmcrbfYj
	 OtiQNdH51w4+dKSXeI56ybst7yndM7qWJR8txE+7L/n9e6n3b1kzJb13P7TB/eVMgQQso
	 Ji555pcWSvWA2RZpRm8wi3IZ9Zgz+Zl04CS6mcJ4SrKA+bdHXiPsCaqlvF8TMwrw6N6wy
	 I60QDjo/g5Xss51YTcDzsJaTD4eibp5d/LVkCgA4okwEM4redFlnzhU+ktXl9yIIMLQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797584704;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=CDDYAY4/U9IuiEdD4mCoj0Q9abKYAuWmMZW9cHKcLP8=;
	b=0qg0OgskP7ro+mi/QY0maIzgPdKHiDsY5qh2xNjjx/OP6ZROCy79Z/bWDwrjxmb3T84U
	 HxBzafMdN9/W1FUl6zLls6/reSxYl4FhcH6VpDBaI4zLbNh9aEHD28L610N2ceKrF7/Fn
	 vSwiO5pLWpuQdODnTPFkkOaGh/3iE29EQNaoOiWnTT6Dclirutu53CAuXUgJ2UxytRI3q
	 G42f7XZzPR0o+vnepJZoQhNOXzcMZjNo5ssQI80aZkA8GZY9FpDZFed7I7MXBFgimCdIK
	 8GJc2Tfe2jPahX3yVywJ+RYKJDGM5xB6zpfn7qA6IUoXbSkmgT43LhMLiyyUTrg4GtQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G3dozKhQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 642FD606A33C;
	Fri, 18 Dec 2026 09:05:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G3dozKhQ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797584704;
	b=PLu+UqHkVvIT9bmoFAaobakpSUOtuN92CQUTMPoboWo5aNGXU2cpTxzlNCeFT6JAMbSn
	 BW3xJLa8vsq+mitJmVGbre2wAiqWU9dJiVoUXTd654yez8QGPjl91kbu4ixqpFcElPGaM
	 Lngb0GwQy+9Gtu9rDklkkxGv7lfDvUi0BAlsZqsFRHvRXM7ToxPUm3LJfCXlG1K91K1+/
	 lsQYrprDtCP81wsmWkpPZZPgKB6+pvx6Y8SfZKeAG0jLzyGSAdc9LrFocgQqOcEhDdW12
	 cjoPrZimAQkZwDGOhsyJjyWOMCwlfjcyDqxg4uijf7fqEv61+nN+gAnsuuJ99AHKLyA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797584704;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=CDDYAY4/U9IuiEdD4mCoj0Q9abKYAuWmMZW9cHKcLP8=;
	b=fohyYaNv6Zhqzq6N7cZtYfFs/C20BIjhddO1k1Mes1DVza6RP5w1ES2Pv/yUfcDXulqw
	 neHe2uiZMwniYgrdsw6IlDxfIsAdraENXLjBENUxlS1zrlrWed4GYXTiu+mz821Y+SQ1O
	 iOYUGzH0axvVv9uP/dvgKjG8eJ6117cHJtlThea3zR5he3kDMhwjkV9nI3CCPW4rO/3i2
	 rdLK2d/bxcI3jt0doAFKUFMGLLblM4xafEQAdcTnwRgAeRH1RiMqFbyl/S44pyHRyI+/G
	 yl9s9E44sR1E72mQRQWpF8uILTVQ03dgB5EMu+lA6YDxoauKKvOJzzqmkVUldLSi9eg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 481421F000DC;
	Fri, 18 Dec 2026 09:05:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797584704;
	bh=CDDYAY4/U9IuiEdD4mCoj0Q9abKYAuWmMZW9cHKcLP8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=G3dozKhQlO6gN8vOrWlQsTXcON5XiM0f6X4YTQ1Kcfa/rFwTObI7m8WEz0X5l6eHd
	 01TgUMoz7A/IsLnTcEE/7qhewYRX8x72rhU3hYi3qRoU9n4eycnDRYVtx9oqnv2gZ5
	 xJxM84Vz9j5VjbSxS3p5zMJ+ndqpFd7sqBCkt3v94Fa02juVbmA1CuXptsRIRDnz+o
	 hig+LCR/Fwyo/ArjkiKF/B9BwJuORFMdHQQyfkJRxU1EZGMaqVXfNv47B9WhcHghLG
	 osIc1f9osrOyh8AnA91T9npN2zV/Rs7gQnu4es8BaP+bY/Oh0BiUJ1Cwamkf2D8sB9
	 wAZ5w+rN1wLXw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C4CDA528B1;
	Fri, 18 Dec 2026 09:05:01 +0000 (UTC)
From: Cunhao Lu via B4 Relay <devnull+1579567540.qq.com@kernel.org>
Date: Fri, 18 Dec 2026 09:04:32 +0000
Subject: [PATCH v7 3/7] pmdomain: rockchip: Allow per-domain idle and ACK
 status offsets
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
Message-Id: <20261218-add-board-ok3572-c-pmdomain-v7-3-716d4a7448d3@qq.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797584699; l=1944;
 i=1579567540@qq.com; s=20261015; h=from:subject:message-id;
 bh=BB/bRMuxa38Xkwui59/KKOflsC5L4AH0f7G7EIwlJgY=;
 b=CT1f4hmEiN18pCEQZzT4S9RBYAkSbfazboS+pqpoQM613Mzqg/LaBAXpjmyPowU6Kb2QjErpn
 fxiMQS2HBMkC7R/ebyD7Uk6L0n3EhMuvoP6xHGGjPtUb+Pf6+UEyVcx
X-Developer-Key: i=1579567540@qq.com; a=ed25519;
 pk=sUTWrzlIwT4C7ctjNfVZAzzg0G7QUn2XxRGpYsw4RtM=
X-Endpoint-Received: by B4 Relay for 1579567540@qq.com/20261015 with
 auth_id=1177
X-Original-From: Cunhao Lu <1579567540@qq.com>
Reply-To: 1579567540@qq.com
Content-Transfer-Encoding: 7bit

From: Cunhao Lu <1579567540@qq.com>

On RK3572 the NVM0, NPU and GPU idle ACK bits are in the
second register bank. Poll the idle status and ACK registers
selected by each domain. The zero offset selects the first bank on
existing SoCs.

Signed-off-by: Cunhao Lu <1579567540@qq.com>
---
 drivers/pmdomain/rockchip/pm-domains.c | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/drivers/pmdomain/rockchip/pm-domains.c b/drivers/pmdomain/rockchip/pm-domains.c
index 730c15cd77d3..a5c7f4d6a06a 100644
--- a/drivers/pmdomain/rockchip/pm-domains.c
+++ b/drivers/pmdomain/rockchip/pm-domains.c
@@ -60,6 +60,7 @@ struct rockchip_domain_info {
 	u32 pwr_offset;
 	u32 mem_offset;
 	u32 req_offset;
+	u32 status_offset;
 	u32 delay_us;
 };
 
@@ -381,15 +382,18 @@ static bool rockchip_pmu_domain_is_idle(struct rockchip_pm_domain *pd)
 	const struct rockchip_domain_info *pd_info = pd->info;
 	unsigned int val;
 
-	regmap_read(pmu->regmap, pmu->info->idle_offset, &val);
+	regmap_read(pmu->regmap,
+		    pmu->info->idle_offset + pd_info->status_offset, &val);
 	return (val & pd_info->idle_mask) == pd_info->idle_mask;
 }
 
-static unsigned int rockchip_pmu_read_ack(struct rockchip_pmu *pmu)
+static unsigned int rockchip_pmu_read_ack(struct rockchip_pm_domain *pd)
 {
+	struct rockchip_pmu *pmu = pd->pmu;
 	unsigned int val;
 
-	regmap_read(pmu->regmap, pmu->info->ack_offset, &val);
+	regmap_read(pmu->regmap,
+		    pmu->info->ack_offset + pd->info->status_offset, &val);
 	return val;
 }
 
@@ -437,9 +441,8 @@ static int rockchip_pmu_set_idle_request(struct rockchip_pm_domain *pd,
 
 	wmb();
 
-	/* Wait util idle_ack = 1 */
 	target_ack = idle ? pd_info->ack_mask : 0;
-	ret = readx_poll_timeout_atomic(rockchip_pmu_read_ack, pmu, val,
+	ret = readx_poll_timeout_atomic(rockchip_pmu_read_ack, pd, val,
 					(val & pd_info->ack_mask) == target_ack,
 					0, 10000);
 	if (ret) {

-- 
2.53.0


