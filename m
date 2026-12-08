Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796726823;
	b=CtHgj60yRSsLhWx01LHL5D3cXWNSSdXGy9EmZYAiKHe8OpU9jHcJcjdcAaQkTgF6DREP
	 H8BG7K795QMHXg4JgilGz2AlHdyUj9Js0Vud/TkeISXgHnn2F669ry77zAM+HtJtde0n9
	 XnS9usvxPnrvUQWMiP3YjlpI3YW7zDN9B5ibNP8jFumRxzbAry3NSS6Ltm9mVgIDOutFj
	 k+ngwhlplIGTV63UZ6nut92H8khB/HJ2D7Obt22iYQ8xW600EpsfUqarS4TK4FtHTOqHY
	 DOrYGJboHge7BNELRoMFBhZY8pRNkw9JjaWtEjrc4xeHKA8oexeILYKp9Xuh9nI9u1Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796726823;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=cN93ob60mYw2TgY9uU05HPD1YQ62XvcaUzQ8SPN7GEI=;
	b=sJHeNcp+q9kvyZ+DsjIfBatUUF4BuaRqHHXsej8mXKU4BQJlAdnhXj1qypBk66W4AZTT
	 Pm72CqySp3O2EFt5vbx9JsKdwHgVLWujvmQq+8yooHQ0f6ohvt2bMxVyqpvAqSXxUAAlY
	 1DTyOBFR32KFh5/gYM0AB9Qz3gPSm/RpqlJUmShF0HXT+4fSyD48pkZemYclkvaIs2W9O
	 NbDy7AyT75g3PfVPBzn9zyPZ/tRu5HykgG/rqxLEqOckQjQ4uAwsVM+HOPqmyEQEZ+DEV
	 JUcND7ctU9eo3W0mYBaRLMXxT+km+nFQnQHOZRrwkrjMgYedaoY1yJHxZGGBvgTyEHA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hcYtPuG6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9753606A685;
	Tue,  8 Dec 2026 10:47:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hcYtPuG6
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796726822;
	b=jVVPABsxSvUr1bEzOUsW11pp4PBsrjxeGT/ZnqXhy73C1QfIJAnwCFN/IuTL4icMolJ2
	 q31oA/aObzn087WWn5CkUcH7vt2knVUbtEKIL1Hfbv90il115MbmjpsYBUHhHAtBT8Vmv
	 /pJpLWFaxJYds/kSRX1fO5ubaTTbf9UxvEN/qr8l8psXk0Ah3E9Y93Rn6h+noSaNeq5Bk
	 R+L8MkMEzIObDAhb+ebahtHc7W9Rsh4NvcUd5eW4Ua7VKB8KHzwo+e37ZuSToAj1EwXUJ
	 46QVZWxm/olnJ9fkP9SCYXlSKsTryDgI/VuuXeRFa50phf27wpJ2IUg4+bcbRrpYEQg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796726822;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=cN93ob60mYw2TgY9uU05HPD1YQ62XvcaUzQ8SPN7GEI=;
	b=qA4fUt5PE2VmmZgZqfOEgeDmZJcylgqKup0xew/xmaLPi9N2RQoEbunMRD56eJ958ZM/
	 30lgMONDLz7XHT1lfDTJsH/1BGJIJ0GYGID3T4VArdh9u3Uq6qcxlX/rJ/o0dnNI7VDbu
	 KXJ8zAjuoxsNajvm8/1UrCserlF7Q16HJoRFWbNMMSniNqlCe/Y331kciTMhMKKB8e+k4
	 FMbJCAdiKmdrurd3hVnKXVcmLP227yTK7z1TQs2xAae0O5kf2geEDksHEZ3nMGEiEDUz3
	 kp6zVhRJDSmh5L8N83WZ+Wy/y00FtfyhHsrHckdBuy0RYN3Hdz9V+LuIFYl4YeH8zpQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1345F1F00A07;
	Tue,  8 Dec 2026 10:47:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796726822;
	bh=cN93ob60mYw2TgY9uU05HPD1YQ62XvcaUzQ8SPN7GEI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=hcYtPuG6n1NGHb5sV47c0Mr2SK3BxfT/mBikxqP0Fwytmw3Ro0KrRfFcseo1MlT1+
	 w8yHTbgqm2cnBpbfCL8ZWTmPnelA/GAuQ3uswiJdRa58IkHLgbH1+ZfjhRXM/qgfqw
	 9KlXOQ8ZZ5wQt9r4y0lAjXQuqBwaMCjHCtMcuUYkGY3qQrUyGtTMhGNi5kzyKl4yuT
	 RXFhhqm+MRcNteSTOfGaPLiyaCjP+bhXk3sK7Matbk+jSZwqMguKhfysv/fDV05zLp
	 +XSzCjjlrGsyIht3aHA4CT0UwbCKKsnRM4G0hD3GNuHJck3iEyRXnulqOrtmeIepIb
	 RyGIjqDWXf8gQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8FF07512B4;
	Tue,  8 Dec 2026 10:47:01 +0000 (UTC)
From: Cunhao Lu via B4 Relay <devnull+1579567540.qq.com@kernel.org>
Date: Tue, 08 Dec 2026 18:46:59 +0800
Subject: [PATCH v6 3/7] pmdomain: rockchip: Allow per-domain idle and ACK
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
Message-Id: <20261208-add-board-ok3572-c-pmdomain-v6-3-600a5260268d@qq.com>
References: <20261208-add-board-ok3572-c-pmdomain-v6-0-600a5260268d@qq.com>
In-Reply-To: <20261208-add-board-ok3572-c-pmdomain-v6-0-600a5260268d@qq.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>, 
 Elaine Zhang <zhangqing@rock-chips.com>, Ulf Hansson <ulfh@kernel.org>, 
 Lina Iyer <lina.iyer@linaro.org>, Kevin Hilman <khilman@baylibre.com>, 
 "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, 
 linux-pm@vger.kernel.org, Cunhao Lu <1579567540@qq.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796726818; l=1944;
 i=1579567540@qq.com; s=20261015; h=from:subject:message-id;
 bh=hr1LAxzPuScmo29JdC329SjUTFLN4ewzMzpRTMLPpAg=;
 b=e17EL/cSAMOfRy56SXIX9Mc3keHki58wWQQ9HZHd0h2DLpkQhG8dRh/4csvWZYPFK2IJqM8Bz
 m8+c82pL2+XCe+R5uupAUr9IoaDINjXbtGYi6sUBqmf7BRqtVzAH85q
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
index f8c741087fbe..c4d8ff2b515d 100644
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
2.34.1


