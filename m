Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797512669;
	b=Oob8Zxe9sMOliDh1LoJs8+uw7vhzMlNnFhfBET1DGcMSo3RZTGDzYOccMrZ2h4z0h+GO
	 MEgOYAxOZ+pMjbibfG+LlRf3zspBMlrLtdI1HwXJhLMnSMSOIxez0PvyjqN+duo+YKYld
	 OGoV+tbHX36yt40g6x6kgIiIsElG4QBO38A5P9WF2Q13CAznMQRbpUTCygKMI3WC5ynny
	 ZYCeXapd4qSOj6H07ASz2QHzrp98V9r2cJxdyOUtf3RbGigeFqkFBhQib4buZdFo/3an/
	 oX7CNlxUcOVvZQCGBF6F6FZ8zidxIPvFoRt+YYUHnAYFcIRi50SkWa31UOLFgC/1zcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797512669;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=gCE/ov9OBsO5Eg93o2sQ3Qpcn/fGO72rUzYTDbbLs60=;
	b=hwt15butxDES5kpNIEpBipfvx9BSJj9vCridgebvS+LvNdy2LkGn8onuzfR3JR3qiiZI
	 HfWv64//tEr/dXxsUK2yXvs7DSUdB1A+uOMhfYO+DcA485uMi0wbORwYb1XTeEH8uF20E
	 BcPK3oZaEKBAFyfQwvOsTdfIfiG+pO1uzUae9Gw0xrmnRroEeTkzabV8qSdjokdQdePYZ
	 HxtnAueZru490PCsj7Y/qsKFL6QklROkE1fYCf40vvdfnprJR/yTfksPNb44k8vXvwI+c
	 naA4TnbISJpubdKuyBOBiU7LsfzN8YpgZ5OcSNFnltwrCiJjLmBpjk7Xs2Yq8Y0Kzpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YRvOtuWb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F25AA606A332
	for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 13:04:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YRvOtuWb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1875E1F0156A;
	Thu, 17 Dec 2026 13:04:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797512668;
	bh=gCE/ov9OBsO5Eg93o2sQ3Qpcn/fGO72rUzYTDbbLs60=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YRvOtuWb0EiFbM4H4rT9VetmoxGJjz867j5S13QRWVL3l0q0OYN7REYE9uqiEwolr
	 SKnZ2FoKfbAtb8n4je5zHLXYE+E5oK+YrEpOqo1EnHOgYELNUUSChXTm+9cDJG4Bgz
	 m3p+5WfGddBqDEs5U4s2fe1J+ZdJCId5oVPhwZPVtIpJHZWqUhcC6IT6UNOexUGjWg
	 zdyU2Co/Aop5NOLkq7udrco88lIORnjrNINTIQq5BoUbld5nvsKLfUJoJ0wIX/H8BB
	 uel+NkQE433mvFDNC5YwMTmCaXhf89sYLYEP5UrdlDA693uPScykPI13JlJ8Jogke/
	 wfc95zX7a182g==
From: Sasha Levin <sashal@kernel.org>
To: Sebastian Reichel <sre@kernel.org>
Cc: Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Hang Nan <2122295973@qq.com>,
	linux-pm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH 2/2] power: supply: mt6370-charger: read the online state without epc_sem
Date: Thu, 17 Dec 2026 08:04:25 -0500
Message-ID: <20261217130425.2741745-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217130425.2741745-1-sashal@kernel.org>
References: <20261217130425.2741745-1-sashal@kernel.org>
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

Reading the status of the MT6370 charger while the charger driver is
being unbound or unloaded can hang both the reader and the task doing
the unbind or unload. The status attribute is world readable, and the
core also reads it for every uevent of the supply.

power_supply_get_property() holds the supply's epc_sem for read while
it calls mt6370_chg_get_property(). For POWER_SUPPLY_PROP_STATUS,
mt6370_chg_get_status() then reads the online state through
power_supply_get_property() on the same supply, which takes epc_sem for
read again. If power_supply_unregister() has queued for the write side
in between, the second down_read() waits behind the writer, and the
writer waits for the first reader: both tasks hang. With lockdep
enabled, the first such read prints "possible recursive locking
detected".

Get the online state from mt6370_chg_get_online(), as the ONLINE
property itself does.

Found while reading the code around a lockdep report from slockdep.

Fixes: 9f7f7a859451 ("power_supply: serialize property access with unregister")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/power/supply/mt6370-charger.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/power/supply/mt6370-charger.c b/drivers/power/supply/mt6370-charger.c
index ceb246b8bf34e..569fbb3668751 100644
--- a/drivers/power/supply/mt6370-charger.c
+++ b/drivers/power/supply/mt6370-charger.c
@@ -439,8 +439,7 @@ static int mt6370_chg_get_status(struct mt6370_priv *priv,
 	unsigned int chg_stat;
 	union power_supply_propval online;
 
-	ret = power_supply_get_property(priv->psy, POWER_SUPPLY_PROP_ONLINE,
-					&online);
+	ret = mt6370_chg_get_online(priv, &online);
 	if (ret) {
 		dev_err(priv->dev, "Failed to get online status\n");
 		return ret;
-- 
2.53.0

