Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797440766;
	b=EC1RP3VBN+YcT063yLBdqX7JIXtQGDJPmXdzZ5A6yvkapZCeFiq5yohMcTUgc4sszgjI
	 00wQgMC02Oil7XFF1oHkrFbMXJezkKSej9mKZSUoqN2j4GWYkFe63ALlurFnDanbt5tKD
	 duYcah6qhZpYqFC8pVroXZP4NHn6XzqENx1sdkHgLCIpgBLE5Z/mNfXkl8E1ZthqAT+xQ
	 xmV+3krwU6K8BpzE/vTklyVEuAd3kfJrqD2W+f0LIVeOR9Vz21ubtjj64c/BTwpo4Rrei
	 r5Ys5XbEnYTFFgpZ3jBPDGvP8m6dwnplxlcRFCSzrUjpnxjDgw5eRNpYGouGMSc0U5w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440766;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=VtXu4nHHNVsdawejjygwQyRWb28bJXNEgpzp+GRVJFo=;
	b=SlN46d785fzDzdn/TQLmjVu+HX5VLs179bJHSWzwuLLeJ2absqNC8WGKtiKt41LOIPdc
	 tR76n3/hBYMKgJ8YZ4j8I+lbaFnhrDhuRZr1ROpsEfRTn81+a5df8MghgVL/kIfKGfhNR
	 1SgxzdFJpOea86l2zTS7NbiZYAbgKwMzpiGvPn0xwQYDKtPN77Ymcx1j/qaGGOr/VxAgk
	 0Po3ZK+SG5pbonON7u6XWr0eXrwyBiAV+kuHOIenSQwCTwMBgsDaJ3gK/7/2X71NB+5V1
	 R3tTDeaY0qUm1SVPyRZOlUzH978cij/jj01k06cbaQ5uY5eGph24Xz7uD25kaxhtPqQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PUjuahMs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B592606A331;
	Wed, 16 Dec 2026 17:06:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PUjuahMs
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797440766;
	b=1cVzj7Yi+mN8IUvuAIVIvrFx99FvQDrkbEwB6wiHBlPcLM93y3NHFmo/22/ev+A7bOdv
	 ZIU1UWu2SMRL2fn7X/ebsSUq5G4N/2Uo1MayP4qLjlsSI0MiOjalkWfGLa4NWA77QHjms
	 4wdOPfEVRKzZ8IHpMtGZL0rinYHrwqlrB05qalcpPCSpMV9595r0gpL5w5T+cu0R4HUjE
	 QHQy8FOBqrTCe01tXC3OgXlbV6/rjjwlMEAq4MtZbrcYPdn8+aV1u8y/XAxt+zMbNLlay
	 PRyAuXZuBfPPrgV0/j1OK8da3JonfchxKSkKWTUbGOsQIEGa7dWHofkByGwnB0J5GuQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797440766;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=VtXu4nHHNVsdawejjygwQyRWb28bJXNEgpzp+GRVJFo=;
	b=0+jaus0aZvZe7Erv048+R+WAruByayeLxSKYAmQkND8fw6vObXNbB8POffaK/bIxUjoC
	 GODZ2vIjYSSSSrmXKY8S/lZtB0k0lIaliiTI044+AaXB7FXIBvq5NihmnRny+gQ5zkbBQ
	 r06TxEmT1X51CqFnG8n7pbj9tknRjR/rLvXdJyUEoudFEJGpmTNDbUOFZZtyj8ztt2kZi
	 qjn7HoEY6O6fhDDxuOvgSJK7y4eYedK7FnHw1JMoC9Tw6cRztEQaFJQMYzeMtIf/9RFh7
	 +qaRUgDkM9EBrtc/6M+JSS+5kTaPJVYJe1zz6Q8kSLRGBvPmF/bjKIJA5Xe2bgwSYAw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E14C91F0156E;
	Wed, 16 Dec 2026 17:06:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797440766;
	bh=VtXu4nHHNVsdawejjygwQyRWb28bJXNEgpzp+GRVJFo=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=PUjuahMsD/SBdv/PCF9G+DmvI4NEbuEh5qeTmUr9ZBu1lYrWYCAZ5eHaGNAGvBpdX
	 KEUgbVyzuhdlJ/8wef/+MD34WCd/zMIA4/Vry4/LVZR0e8f25bZw0x8MrAhnA/gw+6
	 LimN7xmfK8bRfSHiLjdr/Hgz3MwJkKDlcOhYh7BFcGzKLbFThGxkCz0sKCEVNHh01n
	 LzQQPAWFMd3rI0vQB/c/lt0SQYKk+BUqMd6CsM6SaH9v44lJjHnxUEYjBTZKiggI+C
	 q161nm4xvlrCpbZPz+tx9VvqHD6BLGTtq73ZWFi0tUucP8kWf3rlBUWt0PllS7UlsO
	 xwV+wlOposgrw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 70BF654813;
	Wed, 16 Dec 2026 17:06:04 +0000 (UTC)
From: Karp Arabachyan via B4 Relay <devnull+karpacho8.gmail.com@kernel.org>
Date: Wed, 16 Dec 2026 20:06:03 +0300
Subject: [PATCH] pmdomain: mediatek: Release a partly set bus protection on
 failure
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
Message-Id: <20261216-mtk-pm-bus-prot-undo-v1-1-fba03880589d@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQrCMBBA0auUWTvQDJJSryIu0mbUaWkSMokIp
 Xc36vIt/t9BOQsrXLodMr9EJYYGc+pgfrrwYBTfDNSTNWQsbmXFtOFUFVOOBWvwEckPNNrz4Bw
 TtDRlvsv7t73e/tY6LTyX7wuO4wM4Su7MeAAAAA==
X-Change-ID: 20261216-mtk-pm-bus-prot-undo-2d729647aae2
To: Ulf Hansson <ulfh@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 Karp Arabachyan <karpacho8@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797440763; l=5485;
 i=karpacho8@gmail.com; s=20261214; h=from:subject:message-id;
 bh=btQ4G0Au/S1H2HLfj9I4gPlEr3I5RZIMrmbnRGqe7kQ=;
 b=HXlvFKoG2EX+PhM9wea1rqWtxyJWAzM54RY9Zriq5he9fPPJBjpt4Gj4ISVoH3V7qGCt6Age+
 FxfGK7LuM0EA5I5rsEKXZzHS5T4RBu4RRY9Mh5yb2FMGia7UNDjD8UJ
X-Developer-Key: i=karpacho8@gmail.com; a=ed25519;
 pk=isAeDsLzAggQuxLMx36bYb1MGG32Hqe0nigmU/noZRY=
X-Endpoint-Received: by B4 Relay for karpacho8@gmail.com/20261214 with
 auth_id=1881
X-Original-From: Karp Arabachyan <karpacho8@gmail.com>
Reply-To: karpacho8@gmail.com
Content-Transfer-Encoding: 7bit

From: Karp Arabachyan <karpacho8@gmail.com>

A domain's power-off sets its bus protection step by step and waits for
each step to be acknowledged. When an acknowledge does not come,
scpsys_bus_protect_enable() returns the error and leaves set what it
has set so far, the failed step included. The power-off fails and genpd
keeps the domain on, but with its bus closed; since genpd counts the
domain as on, no power-on comes to release it, and its devices stall
at their next bus access.

Release the failed step and the ones set before it, in reverse order,
and log it. The release is not waited for: if it is not acknowledged
either, there is nothing more to undo.

Fixes: 916d6d71ba56 ("soc: mediatek: pm-domains: Add bus protection protocol")
Signed-off-by: Karp Arabachyan <karpacho8@gmail.com>
---
Found on a Samsung Galaxy A13 (SM-A137F, MT6768), with MT6768 power
domain data from my port, which is not upstream: one step of the camera
domain's bus protection was never acknowledged, the domain stayed on
with its bus closed, and the camera's DMA stalled at its first request.

Rebased onto next-20261214, builds without new warnings with W=1
(arm64), passes checkpatch --strict.

How this patch was made: the fix comes from my port of Linux to this
phone, whose code Claude (an AI coding assistant by Anthropic) and I
write together. I decided what to fix and how, and tested the fix on
the phone. The version posted here is Claude's work: Claude brought it
to upstream standards, rebased it onto linux-next, found the commit
that introduced the stepwise bus protection and wrote this message. I
have read the code and I am responsible for it.
---
 drivers/pmdomain/mediatek/mtk-pm-domains.c | 61 ++++++++++++++++++++++++------
 1 file changed, 49 insertions(+), 12 deletions(-)

diff --git a/drivers/pmdomain/mediatek/mtk-pm-domains.c b/drivers/pmdomain/mediatek/mtk-pm-domains.c
index 6ec77ed0d..6d448dcaf 100644
--- a/drivers/pmdomain/mediatek/mtk-pm-domains.c
+++ b/drivers/pmdomain/mediatek/mtk-pm-domains.c
@@ -214,6 +214,23 @@ static struct regmap *scpsys_bus_protect_get_sta_regmap(struct scpsys_domain *pd
 	return scpsys->bus_prot[block_idx];
 }
 
+static void scpsys_bus_protect_write(struct regmap *regmap,
+				     const struct scpsys_bus_prot_data *bpd,
+				     bool set)
+{
+	u32 mask = bpd->bus_prot_set_clr_mask;
+
+	if (bpd->flags & BUS_PROT_REG_UPDATE) {
+		if (set)
+			regmap_set_bits(regmap, bpd->bus_prot_set, mask);
+		else
+			regmap_clear_bits(regmap, bpd->bus_prot_clr, mask);
+	} else {
+		regmap_write(regmap, set ? bpd->bus_prot_set : bpd->bus_prot_clr,
+			     mask);
+	}
+}
+
 static int scpsys_bus_protect_clear(struct scpsys_domain *pd,
 				    const struct scpsys_bus_prot_data *bpd)
 {
@@ -225,10 +242,7 @@ static int scpsys_bus_protect_clear(struct scpsys_domain *pd,
 
 	expected_ack = (bpd->bus_prot_sta_block == BUS_PROT_BLOCK_INFRA_NAO ? sta_mask : 0);
 
-	if (bpd->flags & BUS_PROT_REG_UPDATE)
-		regmap_clear_bits(regmap, bpd->bus_prot_clr, bpd->bus_prot_set_clr_mask);
-	else
-		regmap_write(regmap, bpd->bus_prot_clr, bpd->bus_prot_set_clr_mask);
+	scpsys_bus_protect_write(regmap, bpd, false);
 
 	if (bpd->flags & BUS_PROT_IGNORE_CLR_ACK)
 		return 0;
@@ -246,10 +260,7 @@ static int scpsys_bus_protect_set(struct scpsys_domain *pd,
 	u32 sta_mask = bpd->bus_prot_sta_mask;
 	u32 val;
 
-	if (bpd->flags & BUS_PROT_REG_UPDATE)
-		regmap_set_bits(regmap, bpd->bus_prot_set, bpd->bus_prot_set_clr_mask);
-	else
-		regmap_write(regmap, bpd->bus_prot_set, bpd->bus_prot_set_clr_mask);
+	scpsys_bus_protect_write(regmap, bpd, true);
 
 	return regmap_read_poll_timeout(sta_regmap, bpd->bus_prot_sta,
 					val, (val & sta_mask) == sta_mask,
@@ -258,9 +269,11 @@ static int scpsys_bus_protect_set(struct scpsys_domain *pd,
 
 static int scpsys_bus_protect_enable(struct scpsys_domain *pd, u8 flags)
 {
-	for (int i = 0; i < SPM_MAX_BUS_PROT_DATA; i++) {
-		const struct scpsys_bus_prot_data *bpd = &pd->data->bp_cfg[i];
-		int ret;
+	const struct scpsys_bus_prot_data *bpd;
+	int i, ret;
+
+	for (i = 0; i < SPM_MAX_BUS_PROT_DATA; i++) {
+		bpd = &pd->data->bp_cfg[i];
 
 		if (!bpd->bus_prot_set_clr_mask)
 			break;
@@ -274,10 +287,34 @@ static int scpsys_bus_protect_enable(struct scpsys_domain *pd, u8 flags)
 		else
 			ret = scpsys_bus_protect_set(pd, bpd);
 		if (ret)
-			return ret;
+			goto err_release;
 	}
 
 	return 0;
+
+err_release:
+	/*
+	 * A domain whose power-off fails stays on for genpd, so it must stay
+	 * usable: release the step that was not acknowledged and the ones
+	 * set before it, in reverse order. The release is not waited for:
+	 * if it is not acknowledged either, there is nothing more to undo.
+	 */
+	dev_err_ratelimited(pd->scpsys->dev,
+			    "%s: bus protection step %d not acknowledged (%d), released\n",
+			    pd->genpd.name, i, ret);
+
+	for (; i >= 0; i--) {
+		bpd = &pd->data->bp_cfg[i];
+
+		if ((bpd->flags & BUS_PROT_IGNORE_SUBCLK) !=
+		    (flags & BUS_PROT_IGNORE_SUBCLK))
+			continue;
+
+		scpsys_bus_protect_write(scpsys_bus_protect_get_regmap(pd, bpd), bpd,
+					 bpd->flags & BUS_PROT_INVERTED);
+	}
+
+	return ret;
 }
 
 static int scpsys_bus_protect_disable(struct scpsys_domain *pd, u8 flags)

---
base-commit: 18bc3012f24ca15c0650f707cbaf55e49d3d64f8
change-id: 20261216-mtk-pm-bus-prot-undo-2d729647aae2

Best regards,
--  
Karp Arabachyan <karpacho8@gmail.com>


