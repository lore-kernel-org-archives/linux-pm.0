Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797175586;
	b=Ri+6TQJmu9vytamHAxLf2cSR6sy6UNAgdVuAfnr0hxLXysGkYJvWTN4kaj5EK1T7m7jH
	 quK+xMHW4yCxKdzzp+YAI/ENNqv2HqzM26bs/ugVYypxtftKum0b4gSH4MO0NAjmVOF4a
	 oPTpDQvROIXROQY9ldzLHSNgmrDZErqsAVTUx1fOaXsH0PXwdl4mzJmAqGOM29Q70NpUS
	 jdlIjyjiOfmaa5LfP/8xJK4ZERKwQyl1HOcg3Fdk2vLa5S08cC8o0q7ncTN6ViuVSG188
	 9Zo97PxTuqyzMpGkXBNeby0q+hhxMMSTJdCjMhvDCiXXTiNt/w9FtJezNVA9j7U3/DQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797175586;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=+u4El5yorcyop4tUihT3AokARHMFpGk6CDVVOJ9apPc=;
	b=Sh8mTHbdR5dM8LwX5IL2guYZRjhIGVkMLVHDc1sXqo2OLuwHNHo3+r0VwgZ6zbIpaAgA
	 /Tkoenh7B4oOuv7oG8jInGZYc77R2+kbvUxD4XdRZEuyhwcAzK7/b/3E3gVKBSJXH8uOl
	 ATlniwH0gy70t1fDGtzCujf/RQklEIHNXua5qRI7m7KrkqBQXvSuS7Ep1y+kwoPTDEa71
	 8fp0nzMI449shI69nbGzYeNZ7BsHGnTxzVQDwF3jmpjTGe5KU17YsrLFmNWBJ5KFmnODj
	 i3E/UClrObw/RvOAI5eNtlCObnS6wt7EsrVfg1HRLHqbMtVEn9cmygvePNptP1x5ZKg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nuz4rkHA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F897606A681;
	Sun, 13 Dec 2026 15:26:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nuz4rkHA
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797175586;
	b=HNCPfEmcGjf5H/hQ0pVCXEVV7aojRVc6lJOgOSdtkhbUEnBVd3SonmtcRqRwdn1Rvthk
	 utgTP9mMTRXdZklOJZ7lzatLoEQD2LvF3XiK9T+4FkHqmqU9tvhqwUKG2hAugu1qsB9gV
	 WHrX38OfLjvUpHzAUiTXEutDqii97L9zV/OLV6kXDT+TbCF/tMjHX5aNXwz3Cu3hJ4K55
	 6z08wb8Pb7xxO3R4SIBlAJwZrGVbB6M/PBmxPQ24DA2xcx4UAtGGwC+U/atG0XktO7wad
	 K85Mi8qAxKLMi2HLNdbusgFJ9+XOVVV4MLIaHSQ+WWmlNFuxfMI1OXuxSBG56luxWjQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797175586;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=+u4El5yorcyop4tUihT3AokARHMFpGk6CDVVOJ9apPc=;
	b=Ned5PFsQA5JZ60F/2u67yVtSMoReYd/CnfoqxDEowPfKp7E7w3wljguEI3/sa5SAszII
	 EDsOP3S1RkbjP8atbBFuVYpRc5FMdxx0tNY3uyeK3gkryoYuNzMdDZqAbL63Ze5uhFPLw
	 sDYuhGGbB1zZq/mQmTMbZceJkiH39bzy4t6TbX6wTLLGqxqdEzBxdL9WxaC7MaeLE5kad
	 XI+yUrdU98eS53bdN68JLZW8tPsSfSmaEGrMLfX62eZtncrm7psLpcKh4/pEYLI52NWHT
	 ZsFAMAB94JeUTx8VxQqi3gSrfiV2JCwilQ/A+QDXSF525kl47PVVHcwybuNO2ewX21w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 821F71F0156B;
	Sun, 13 Dec 2026 15:26:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797175586;
	bh=+u4El5yorcyop4tUihT3AokARHMFpGk6CDVVOJ9apPc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Nuz4rkHA16wRVRRkm4RRI/VGymNZtClVEaAPu2kLxnpobSacwfnxV5Ri6lUdyMCpv
	 vthU4Ene7857R4WLhR585UMBWlSM7vc4C0i+KQlFINQrQTSFk/0k7EL5ss/1wWRGg7
	 IbtSZj0siZx9HBZQQ2usw7VJVUGa7j6jH9T+3I1wUXS+C9kcI83IwS8dqSR2Yhyqcm
	 EkhVsq07CPc8pOKGbmALgKPf30L7ZSFBMFQy0oVbZ7h6y5asmjOMA9TOnwml3guFCV
	 6vKWDz2UnSXrLrUr+OFqXxi0G5mb9trqDne/IUs8k0Llw1ltPonpc895zRvdfYkTJ8
	 JUUm44vzWGi9w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 114CC53547;
	Sun, 13 Dec 2026 15:26:25 +0000 (UTC)
From: Ben Grisdale via B4 Relay <devnull+bengris32.protonmail.ch@kernel.org>
Date: Sun, 13 Dec 2026 15:26:11 +0000
Subject: [PATCH 3/5] pmdomain: mediatek: Support separate SRAM control
 registers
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
Message-Id: <20261213-mt6797-power-domains-v1-3-2bb5854f6ed2@protonmail.ch>
References: <20261213-mt6797-power-domains-v1-0-2bb5854f6ed2@protonmail.ch>
In-Reply-To: <20261213-mt6797-power-domains-v1-0-2bb5854f6ed2@protonmail.ch>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Lee Jones <lee@kernel.org>, Ulf Hansson <ulfh@kernel.org>
Cc: Matthias Brugger <mbrugger@suse.com>, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, mfd@lists.linux.dev, 
 linux-pm@vger.kernel.org, Ben Grisdale <bengris32@protonmail.ch>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797175583; l=4462;
 i=bengris32@protonmail.ch; s=20261018; h=from:subject:message-id;
 bh=evnXeu7f81KSK/ba5vak3pGxIz4IPglR4csgUZSceOc=;
 b=YWWMsFIJhQrQ7ZfT15HBbMQe2T+/wOCHRaCkG+V29zt66foQb/2ixtw0wLhvwAkWG0ngrUu7B
 BalAbHlKm4iAgm5hUwZ2tBxW1ZMCMjDcbm3qfK+LK9gSO86qUOrJiqd
X-Developer-Key: i=bengris32@protonmail.ch; a=ed25519;
 pk=4ewFRC2yNph/tXokHVzIDlgOA9Hxecf1AlBuD4eOnaU=
X-Endpoint-Received: by B4 Relay for bengris32@protonmail.ch/20261018 with
 auth_id=1233
X-Original-From: Ben Grisdale <bengris32@protonmail.ch>
Reply-To: bengris32@protonmail.ch
Content-Transfer-Encoding: 7bit

From: Ben Grisdale <bengris32@protonmail.ch>

On some SoCs, a power domain's SRAM power-down and ACK bits are not
located in the main power control register.

For example, on MT6797, each MFG_COREx domain has its SRAM power-down
bits in its own control register, while the ACK bits, along with the SRAM
power-down bit for the main MFG domain reside in a shared MFG_SRAM_CON
register.

Add optional register offsets for SRAM power-down and acknowledgment,
falling back to the main power control register when unset.

Signed-off-by: Ben Grisdale <bengris32@protonmail.ch>
---
 drivers/pmdomain/mediatek/mtk-pm-domains.c | 16 ++++++++++------
 drivers/pmdomain/mediatek/mtk-pm-domains.h |  6 ++++++
 2 files changed, 16 insertions(+), 6 deletions(-)

diff --git a/drivers/pmdomain/mediatek/mtk-pm-domains.c b/drivers/pmdomain/mediatek/mtk-pm-domains.c
index 6ec77ed0dd66..034c9c2e99c9 100644
--- a/drivers/pmdomain/mediatek/mtk-pm-domains.c
+++ b/drivers/pmdomain/mediatek/mtk-pm-domains.c
@@ -142,20 +142,22 @@ static int scpsys_sec_infra_power_on(bool on)
 static int scpsys_sram_enable(struct scpsys_domain *pd)
 {
 	u32 expected_ack, pdn_ack = pd->data->sram_pdn_ack_bits;
+	u32 pdn_offs = pd->data->sram_pdn_offs ?: pd->data->ctl_offs;
+	u32 pdn_ack_offs = pd->data->sram_pdn_ack_offs ?: pd->data->ctl_offs;
 	struct scpsys *scpsys = pd->scpsys;
 	unsigned int tmp;
 	int ret;
 
 	if (MTK_SCPD_CAPS(pd, MTK_SCPD_SRAM_PDN_INVERTED)) {
-		regmap_set_bits(scpsys->base, pd->data->ctl_offs, pd->data->sram_pdn_bits);
+		regmap_set_bits(scpsys->base, pdn_offs, pd->data->sram_pdn_bits);
 		expected_ack = pdn_ack;
 	} else {
-		regmap_clear_bits(scpsys->base, pd->data->ctl_offs, pd->data->sram_pdn_bits);
+		regmap_clear_bits(scpsys->base, pdn_offs, pd->data->sram_pdn_bits);
 		expected_ack = 0;
 	}
 
 	/* Either wait until SRAM_PDN_ACK all 1 or 0 */
-	ret = regmap_read_poll_timeout(scpsys->base, pd->data->ctl_offs, tmp,
+	ret = regmap_read_poll_timeout(scpsys->base, pdn_ack_offs, tmp,
 				       (tmp & pdn_ack) == expected_ack,
 				       MTK_POLL_DELAY_US, MTK_POLL_TIMEOUT);
 	if (ret < 0)
@@ -173,6 +175,8 @@ static int scpsys_sram_enable(struct scpsys_domain *pd)
 static int scpsys_sram_disable(struct scpsys_domain *pd)
 {
 	u32 expected_ack, pdn_ack = pd->data->sram_pdn_ack_bits;
+	u32 pdn_offs = pd->data->sram_pdn_offs ?: pd->data->ctl_offs;
+	u32 pdn_ack_offs = pd->data->sram_pdn_ack_offs ?: pd->data->ctl_offs;
 	struct scpsys *scpsys = pd->scpsys;
 	unsigned int tmp;
 
@@ -183,15 +187,15 @@ static int scpsys_sram_disable(struct scpsys_domain *pd)
 	}
 
 	if (MTK_SCPD_CAPS(pd, MTK_SCPD_SRAM_PDN_INVERTED)) {
-		regmap_clear_bits(scpsys->base, pd->data->ctl_offs, pd->data->sram_pdn_bits);
+		regmap_clear_bits(scpsys->base, pdn_offs, pd->data->sram_pdn_bits);
 		expected_ack = 0;
 	} else {
-		regmap_set_bits(scpsys->base, pd->data->ctl_offs, pd->data->sram_pdn_bits);
+		regmap_set_bits(scpsys->base, pdn_offs, pd->data->sram_pdn_bits);
 		expected_ack = pdn_ack;
 	}
 
 	/* Either wait until SRAM_PDN_ACK all 1 or 0 */
-	return regmap_read_poll_timeout(scpsys->base, pd->data->ctl_offs, tmp,
+	return regmap_read_poll_timeout(scpsys->base, pdn_ack_offs, tmp,
 					(tmp & pdn_ack) == expected_ack,
 					MTK_POLL_DELAY_US, MTK_POLL_TIMEOUT);
 }
diff --git a/drivers/pmdomain/mediatek/mtk-pm-domains.h b/drivers/pmdomain/mediatek/mtk-pm-domains.h
index 45da83e9d649..5a384996138a 100644
--- a/drivers/pmdomain/mediatek/mtk-pm-domains.h
+++ b/drivers/pmdomain/mediatek/mtk-pm-domains.h
@@ -160,6 +160,10 @@ enum scpsys_mtcmos_type {
  * @ctl_offs: The offset for main power control register.
  * @sram_pdn_bits: The mask for sram power control bits.
  * @sram_pdn_ack_bits: The mask for sram power control acked bits.
+ * @sram_pdn_offs: The offset for the sram power control bits, if they are
+ *		   not in the main power control register.
+ * @sram_pdn_ack_offs: The offset for the sram power control acked bits, if
+ *		       they are not in the main power control register.
  * @ext_buck_iso_offs: The offset for external buck isolation
  * @ext_buck_iso_mask: The mask for external buck isolation
  * @caps: The flag for active wake-up action.
@@ -173,6 +177,8 @@ struct scpsys_domain_data {
 	int ctl_offs;
 	u32 sram_pdn_bits;
 	u32 sram_pdn_ack_bits;
+	int sram_pdn_offs;
+	int sram_pdn_ack_offs;
 	int ext_buck_iso_offs;
 	u32 ext_buck_iso_mask;
 	u16 caps;

-- 
2.56.0


