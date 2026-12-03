Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796264400;
	b=r1uNz0SbZA/DRwP/29TeIM1mK9ukzk6iYJOokfRZTlMjuH/qTYL4sic1vub5SS7w/NNy
	 O30wL9ntkv5iUm5HqP3KyK1au7jRRJLb+EmATEjP+/nlXxLFT1oxdabTxiOQOIY48cTrE
	 fJQxKyPGXpzfKm7wyqo4li6ZWlRHh0jCeDl5DaxO+RBxx+VQnCdbblPcXU1Eg35AmbgPX
	 MJJAIqqxOJhmCwPqYj2LvkQWgxKAzAS8JfyK5NJPZXDvIHkqWpDnC8A5azfKp3+7fibfh
	 ISSYgLoYZ3TBjTjxXo/OfVDJSteWhE7UP2Osp+Bbgn26BuSr7qCvjW+wVNsufErAPHw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796264400;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:
	 In-Reply-To:References:MIME-Version:Content-Type:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=q/3DvEAJ3svjNh0IX1YdtWknFMV0fPwn2QMaqZQpLKE=;
	b=SUOfoShxdw97Ptvro21S3OFNIgFX/P7Fax4jEAwVunp5LhbRafCwjw/ae9NTNac0fcEO
	 H+M4SBO9qk3ts/Fs7uPU4knEzieq4J8B435c9c3mgx2t6sWOFuZndz0W3ud7SXHFAPwPH
	 OvVNIorOT0qwPzaB9KERH3z3KYmuGW51CcaZkq42BWy8K4c0/Tp0/niqAIae9D5W38mIc
	 QsoYBpX5vj8+SbYpn0i9Ygyqc9aAmOsZBJxNyJJ+e5y+2IjainAd1PglYIjB/NZPTaUuQ
	 g1uO+EU/jGQQCdtucK3vuqofezJNI61q8Z7E1ktaEfmG/mlE0P/cYJIqPrKQdGnmhTw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HP6tX3ks;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC62B606A685;
	Thu,  3 Dec 2026 02:19:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HP6tX3ks
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796264399;
	b=JYX0YTZK3t6uGZRkGBPCdopPddBQPK7BrBfdEBQJN0CYLKxzTkabpAs+NBi2rwdP3H+D
	 JbOJ+nLn0Fu5ypnjs5AgEa+5yhsCeO8tZBoJkflCu6h0oCYCnpGIBDmCFDXUdvaCwWdle
	 XhrV68mQX6lZve5D7bdg8N4UcAc7AN6vvvkq8YnNkvXkme116llPTS8XKR5MDaWknCG1N
	 /h9Vh3/r0xHLRvZegAnwFMcYsrwHHPLGNJCTER0sMBRyw7abxPN2kY8qXwKTZCuUx1Ux4
	 yu8KoZV1PbUTIaBUdFdX+PIwSAHcqGPZdgrA1LhWG5ZFpRzySxM4vgHRSbIweAklnyw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796264399;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:
	 In-Reply-To:References:MIME-Version:Content-Type:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=q/3DvEAJ3svjNh0IX1YdtWknFMV0fPwn2QMaqZQpLKE=;
	b=K/IHSmVAXKyx99/FLmPHnvmUv1wAANfRguI8H4csHWT5DP8UUxrjURENDeXa9vy9uVEi
	 BPzn1vzDzKTCInul5hF2VarVIJ3+fBPG5PQ9hS7BuJP/qDaZkPNtCWj4tjkwDlsTemJMp
	 VLpeOVOm/92d/ZPiyTAjI41bpyqzjkjW8l31puMzN6YrOBSAnNclRwPQMKpjYhxujQ5GG
	 6xC0StQ7Iv+Wk7lB0oVf+y3bac9qrLFzsDcEplJWY8jXDRNjm31O/cJ1X253IdgyKJnwE
	 CzaKQi6kZikig8Hlgls1K3OlS6q5ruPyZPbL2xM2W/cunQ89vuFneertRqEbmnO8M7Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3CF4A1F008A0;
	Thu,  3 Dec 2026 02:19:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796264399;
	bh=q/3DvEAJ3svjNh0IX1YdtWknFMV0fPwn2QMaqZQpLKE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:Reply-To;
	b=HP6tX3ksicXjx5qA7PZm1DXxVjInhPOfaCA0ji1hWtZy/jfd8FqE7hHKFtj+JJHDJ
	 /WW4kc9A6iq6oDXcCmLFZQSO2mzhsvBYhfwxrzzLSkeouiEHJ8uFOSKQk+RIcnUv9e
	 sKbvVxdBLd6geNRzrazhsqbUj3TAfOIUwEHCGFcwmYj3T08DwyujIkX3dPDZyulsgo
	 lkaueTN60RdqaGxCq7y3iEY/UsXUovUfiSfdSgCGq4uHNewhYI0RRKbozQWMBlX6Gv
	 cUjo+XLqi7/HUVuygeeBcmWtqwrv1Q5vWrYfhi9sZ9xezai3Dbl3bHLt4LxYmKZgGS
	 xmpmNAX8f1Fxw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4C3D34F75C;
	Thu,  3 Dec 2026 02:19:58 +0000 (UTC)
From: Ilia Snezhkov via B4 Relay <devnull+iasnezhkov.gmail.com@kernel.org>
To: daniel.lezcano@kernel.org, rafael@kernel.org, rui.zhang@intel.com, 
 lukasz.luba@arm.com
Cc: matthias.bgg@gmail.com, angelogioacchino.delregno@collabora.com, 
 bchihi@baylibre.com, nfraprado@collabora.com, linux-pm@vger.kernel.org, 
 linux-mediatek@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 phone-devel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v2 5/5] thermal/drivers/mediatek/lvts: skip sensors without
 tz in IRQ
Date: Thu, 03 Dec 2026 02:20:01 +0000
Message-Id: <20261203021956.43607-6-iasnezhkov@gmail.com>
In-Reply-To: <20261203021956.43607-1-iasnezhkov@gmail.com>
References: <20261203021956.43607-1-iasnezhkov@gmail.com>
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
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796264396; l=1558;
 i=iasnezhkov@gmail.com; s=mindone2026; h=from:subject:message-id;
 bh=7TChn4l99NNGihwGGvCYvs3sRGCZRS4rLPvfIWBRZDM=;
 b=mbOE2WQwaz4tX6moy/xgS/2ys8UzcRA3D7N/2k7TYWchhuG32OKwRtuDYtaSzH16RKFRklKwa
 Je4z5Zfzd8nApRACEdA+kEUe8OWZbfUGT7MYPeGcoobbA8enGyLH2Oj
X-Developer-Key: i=iasnezhkov@gmail.com; a=ed25519;
 pk=hQgXfiWi4ukk2jh4BHu1vRVhg9BUivo//AFp50AKMag=
X-Endpoint-Received: by B4 Relay for iasnezhkov@gmail.com/mindone2026 with
 auth_id=1643
X-Original-From: Ilia Snezhkov <iasnezhkov@gmail.com>
Reply-To: iasnezhkov@gmail.com
Content-Transfer-Encoding: 7bit

From: Ilia Snezhkov <iasnezhkov@gmail.com>

lvts_ctrl_start() skips sensors absent from valid_sensor_mask as well
as sensors whose thermal zone is not present in the device tree
(-ENODEV), leaving lvts_ctrl->sensors[i].tz as NULL.

lvts_ctrl_irq_handler(), however, loops over all four sensor slots and
passes lvts_ctrl->sensors[i].tz unconditionally to
thermal_zone_device_update(), which dereferences tz immediately if a
status bit for an unpopulated sensor slot is set in LVTS_MONINTSTS.

Check lvts_ctrl->sensors[i].tz before calling
thermal_zone_device_update() while still acknowledging the status bit
with W1C.

Fixes: f5f633b18234 ("thermal/drivers/mediatek: Add the Low Voltage Thermal Sensor driver")
Signed-off-by: Ilia Snezhkov <iasnezhkov@gmail.com>
---
No code changes since v1.
Found and drafted with an AI coding assistant.

 drivers/thermal/mediatek/lvts_thermal.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/thermal/mediatek/lvts_thermal.c b/drivers/thermal/mediatek/lvts_thermal.c
index 7b4ede8..82707be 100644
--- a/drivers/thermal/mediatek/lvts_thermal.c
+++ b/drivers/thermal/mediatek/lvts_thermal.c
@@ -642,8 +642,9 @@ static irqreturn_t lvts_ctrl_irq_handler(struct lvts_ctrl *lvts_ctrl)
 		if (!(value & masks[i]))
 			continue;
 
-		thermal_zone_device_update(lvts_ctrl->sensors[i].tz,
-					   THERMAL_TRIP_VIOLATED);
+		if (lvts_ctrl->sensors[i].tz)
+			thermal_zone_device_update(lvts_ctrl->sensors[i].tz,
+						   THERMAL_TRIP_VIOLATED);
 		iret = IRQ_HANDLED;
 	}
 
-- 
2.54.0 (Apple Git-157)



