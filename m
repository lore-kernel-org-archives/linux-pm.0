Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796314447;
	b=JQARo9EtJR5SoOYLACRnptQ9PwZZbUZsJJa1PU9f/EMSHcANPl/BATRsf/SkiBcskpfe
	 Nh836Wvf0OJwLnjPr4RgYyhQl28BOM0UztdZJWHbp7O73gI9YU0fJLhjazcs837FCHhnX
	 kV+G/KYDknS3kNpd6lmILZy5NnYnvqo5ZPmoDXaSm9kUWFv+aAsWm0RzVcJb1KcIJNm14
	 b/mdchaMYXrz2HuKGP0erPrPRtAAo+AaIGDbXuPZg1qHvtC0o5358v0oCmp2LAruEyhFE
	 ndCQ3nrXxXnNVpfug4YwAdtvm7DfvfJSWSsRdo0+4SZkaU37O6MZHJEFM1cd30pcJag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796314447;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=y4tEpDJ63MHEHdkx7c6M6pdrTMVCBOm16PNUbNqLPXI=;
	b=iVKAfDcXAuqFHCJnjZSI24GuTbwV3ULOo7EnX5OFJwdkHmRKQ6MbpZRF5aAnxoA33H/5
	 Uk205eW8rFqQBwwA/l252VYcMwMaB7vrgxVs1FL9gedbNjve9rBFz66TLgwlhT5N3gaXn
	 UJpgBiOCnDvFUGgpDRHw6y0pbraZ76tG0ptl7t1AwQsW5TIf3VEAe2hKXiNZWm/IUtzQJ
	 S+SJBlT+dG0D/tUrS8oGjoi1xyjlmG3Lwg6tn8c/f1Qo1tU3RKhuk69fpY1p90TkUV05b
	 vuWqNaD4WXTVbwK3EL6m7vznH7H9jZEV/f0W+mmzFFZb+DWhQ1quX++yA5lz50f83Gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VcuKxOdN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05C29606A322;
	Thu,  3 Dec 2026 16:14:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VcuKxOdN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 535471F000C1;
	Thu,  3 Dec 2026 16:14:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796314446;
	bh=y4tEpDJ63MHEHdkx7c6M6pdrTMVCBOm16PNUbNqLPXI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VcuKxOdNGSALsVE4C/WzbSdDnp9clYKLBBnbuCDgwx+sYUwSQ3NWXBasFot0zoea/
	 3CSpAC2E5ksM/FDRBKVvGl9v2ZgyY+BOlc+7V9LpPOhdEYqaV2X3XhYDj5DvYSZCHs
	 YB644g5vZmylhBzuqGpPerzIcGIh8ZVbHcvOSKSTdzz19MMwEh79IoiBy/VOjww1Sq
	 PBcUv8IiWQGPjSkgZ6AJIxvm4ZvP8nHdU9wZ6P+yCh6BhhsOQC0b1kq9vtMzQNbK6N
	 WjY6oTGbjrkZ6skJ4Qt37T19Cuw9dIk51MojhVOmmVCtSw16rpkkQj7TiC0SDKZoX6
	 Et+8syhy6vbpA==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Sebastian Reichel <sre@kernel.org>,
	Anton Vorontsov <cbou@mail.ru>,
	Ian Molton <spyro@f2s.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Hans de Goede <johannes.goede@oss.qualcomm.com>,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org
Subject: [PATCH 07/10] power: supply: core: Reject empty ocv-capacity-table properties
Date: Thu,  3 Dec 2026 16:12:28 +0000
Message-ID: <20261203161316.319090-8-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
In-Reply-To: <20261203161316.319090-1-lee@kernel.org>
References: <20261203161316.319090-1-lee@kernel.org>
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

In power_supply_get_battery_info(), an empty ocv-capacity-table
property yields proplen == 0, which passes the current length check.
devm_kcalloc() then returns ZERO_SIZE_PTR and stores it in
info->ocv_table[index] with size 0, causing power_supply_ocv2cap_simple()
to dereference ZERO_SIZE_PTR when indexing table[0].

Reject proplen <= 0 with -EINVAL.

Fixes: 570ba047a654 ("power: supply: core: battery-info: fully switch to fwnode")
Closes: https://sashiko.dev/#/bug/linux-4a0a5d5f-629d-4b0d-b4be-07415bcb018e
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/power/supply/power_supply_core.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/power/supply/power_supply_core.c b/drivers/power/supply/power_supply_core.c
index 7488c7b94f40..4280f2aff7f7 100644
--- a/drivers/power/supply/power_supply_core.c
+++ b/drivers/power/supply/power_supply_core.c
@@ -910,7 +910,7 @@ int power_supply_get_battery_info(struct power_supply *psy,
 			goto out_put_node;
 		}
 		proplen = fwnode_property_count_u32(fwnode, propname);
-		if (proplen < 0 || proplen % 2 != 0) {
+		if (proplen <= 0 || proplen % 2 != 0) {
 			dev_err(&psy->dev, "failed to get %s\n", propname);
 			power_supply_put_battery_info(psy, info);
 			err = -EINVAL;
-- 
2.56.1.911.g883d8bcb20-goog

