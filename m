Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797150826;
	b=mZpsPdL6ptm1MszFp9UIa4V5Rk6+IzVEo8M8eVE64trE90X7cC9Etih5exvmRvDKpE/B
	 vK56Z3qT4PiOl6sVitOn0sHgJe6O5cxTmGHll2aszR+Qsvm0v9RTsaNN7VlevaLWw+2JF
	 /Lzwp4meN8huAy3fuwU8dnN7auDxUckZk6yhpvXBpbRsVsdUygyHCOJFSqmTVxK3Jw/fS
	 ZoZkjskdaugpyek1mnUG8imdvzg08GIPUGwz+AoRPULx0wgMgU9ba8TgK4Fbr4P1c0JSI
	 b/rVgS7a5Rnoz78pY8KY1x53ZXg1b54847IjBVUBpmR1zSWf7ENmr0hvVnG1kIesDog==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797150826;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=nEgVw7S+sMjI7oG1Ln3qoSffftFUN6lSA+jN/yHUutM=;
	b=bLcUzjqHaM8PiOC4pUkM126Y2kX9ymxwr0NqJPtul/t0Wp6IPSqgyLjF8UxEf44tCA/k
	 tXyw+SD+2rTm8nzIehR5DtSusIWCqQu89VZsTVMMPQZwvGzSyXDNjdHT2XNjwpPiUkoiO
	 fD0zG6ibLsc8swFZSubF/jwJdrmo5VE4Gt//xKCwV34CPqq1v4wmlaT/vA+Is3geYR1sM
	 ABjbqABPx8qc+Jea6FMklunbFifLI5OmKHfGUirq5Y3iL7dCFAOPmn/eZ7HC+fsaea14d
	 USXp+cytgwRau+/l9nrNXmMonISJf8sjDEQzjY8hxcK1q9foIgYNohv849x1LkoCITg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZiCFerHc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5597060A3819;
	Sun, 13 Dec 2026 08:33:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZiCFerHc
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797150826;
	b=aw1nfH4JSgHyEKOFWdk//po4p5KDPqt9wHTPeyXD9UaMihtZGI2R8/tW8pYZyaSBI5mA
	 zuN7x0NKuE5+aDdjoiUBGiq8o4mrNcoGIlooa0ABQu7QNwdpcv83MVNNswxcIMi6eT6Ad
	 LMrpd3FH8/Kf+6OdJr3n+MKgCy3yMSA3qqqjUXQCqELP3IJXiHAGHM0ro1GFSeY9WKAOJ
	 golD7NDzdvvoq/FpcHkrQmYC4aG8YvQaNwboR2zdrKP9Cv/z47jIrdTydZG87tH8AYhK5
	 ++lPdY1oKOEAteI/ROslWwXBg5JNBySsBLV3KwQtgK3JpQeTtOFaMNz2FMzQIyhrq0w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797150826;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=nEgVw7S+sMjI7oG1Ln3qoSffftFUN6lSA+jN/yHUutM=;
	b=bMuuLLy9P+FXRTFkGoxJqRzJQqCbiaKgHSzpyvNx3Wp2N1ctxnsHy+Z6LrDhqv+otqnQ
	 mzoIyuTRdHzmtmBI7C9rU9565BcFOunY2CQDsKt9gZVMyYSLHkFoLYnvjrn4VFLnTuNzw
	 qI07bPQZK4aAYovB/B9fxiW+2zsMLaMp3BFkp59T9bRMeqO9aqLfrMbnvOQFmfSIgEk1s
	 UdyL/ef+mP0BAaDrc1B3mJ3XFXGpVJoHvTekqFa126GXJs8mvciDXQn6hddKmxpaHmSne
	 mYeK9c93P2fDIlB5R+X9mHXlMEG8VQI4+05rFueYbES2Fp8ci0BLrfwqantnv2pI62g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 50C951F0157E;
	Sun, 13 Dec 2026 08:33:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797150826;
	bh=nEgVw7S+sMjI7oG1Ln3qoSffftFUN6lSA+jN/yHUutM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ZiCFerHczK+uQ0fPeKgKKsAgWhSpnb6ttLCK01dBnKFb+l0YVT9LcoYmjzEHuk3NN
	 7velR4zY/6Ct/E2YqurjZegLWXpzl+2SS9dWsfX4Gb49Px/oR4+u6NAm8lAN7cd35A
	 kSc3ytpEKKUuvJeM4REq2cw3a8HnRPxZoRjgQNN4j2bpHAYXLnkcawdKHqe0Yi5/qT
	 MmX50/iLU1z0fhxCOpmiL9B7RY/LiTnrEUFHSK1VO2uopJFqptCmCRW3FToZ89vNax
	 V0wQ9AwMKS9jfrrsIK2+In1SnFUpOnDas/Nlb3m23EKxB60Uz2ia0/5Kio2OyQr0Dt
	 3EbIbVvYpICvw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D2216532DA;
	Sun, 13 Dec 2026 08:33:44 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Sun, 13 Dec 2026 14:03:44 +0530
Subject: [PATCH 2/6] pmdomain: mediatek: Support extra SRAM bank enable
 bits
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
Message-Id: <20261213-aries-pmdomain-v1-2-325880e0685d@yahoo.com>
References: <20261213-aries-pmdomain-v1-0-325880e0685d@yahoo.com>
In-Reply-To: <20261213-aries-pmdomain-v1-0-325880e0685d@yahoo.com>
To: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Ulf Hansson <ulfh@kernel.org>
Cc: mfd@lists.linux.dev, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, linux-pm@vger.kernel.org, 
 phone-devel@vger.kernel.org, Venkat Yadlapati <venkat.yadlapati@yahoo.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797150822; l=2777;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=il2XhknnyZYMk97rXTkDTYnw7j6WRODZgSH4Qy2xBg0=;
 b=Lmn/FlpEhKGUHr+auxlSoUqVXKTkFHeLJkseIjtvqrERuwkQHN/l3dQoMvSyHsZf5Zab3Jppn
 WHS6ow1NdjFBhaj9rKno/bVgzc4OvdW8cg4Je/pdXMvEfbXFe0/fg+R
X-Developer-Key: i=venkat.yadlapati@yahoo.com; a=ed25519;
 pk=e8KStCtEMvUP1Se/riB/KVnDAQFEVR2Dw2PcuA8/eME=
X-Endpoint-Received: by B4 Relay for venkat.yadlapati@yahoo.com/20261023
 with auth_id=1303
X-Original-From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Reply-To: venkat.yadlapati@yahoo.com
Content-Transfer-Encoding: 7bit

From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

The SRAM of the MT6983 VCP domain is split into banks, which have their
own enable bits in a separate SPM register in addition to the usual
SRAM_PDN bits of the domain.

Add an optional register offset and mask for them, set before the SRAM
is powered on and cleared before it is powered off.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
 drivers/pmdomain/mediatek/mtk-pm-domains.c | 15 +++++++++++++++
 drivers/pmdomain/mediatek/mtk-pm-domains.h |  4 ++++
 2 files changed, 19 insertions(+)

diff --git a/drivers/pmdomain/mediatek/mtk-pm-domains.c b/drivers/pmdomain/mediatek/mtk-pm-domains.c
index 6ec77ed0dd66..29759aee5107 100644
--- a/drivers/pmdomain/mediatek/mtk-pm-domains.c
+++ b/drivers/pmdomain/mediatek/mtk-pm-domains.c
@@ -146,6 +146,13 @@ static int scpsys_sram_enable(struct scpsys_domain *pd)
 	unsigned int tmp;
 	int ret;
 
+	if (pd->data->sram_bank_bits) {
+		ret = regmap_set_bits(scpsys->base, pd->data->sram_bank_offs,
+				      pd->data->sram_bank_bits);
+		if (ret)
+			return ret;
+	}
+
 	if (MTK_SCPD_CAPS(pd, MTK_SCPD_SRAM_PDN_INVERTED)) {
 		regmap_set_bits(scpsys->base, pd->data->ctl_offs, pd->data->sram_pdn_bits);
 		expected_ack = pdn_ack;
@@ -175,6 +182,14 @@ static int scpsys_sram_disable(struct scpsys_domain *pd)
 	u32 expected_ack, pdn_ack = pd->data->sram_pdn_ack_bits;
 	struct scpsys *scpsys = pd->scpsys;
 	unsigned int tmp;
+	int ret;
+
+	if (pd->data->sram_bank_bits) {
+		ret = regmap_clear_bits(scpsys->base, pd->data->sram_bank_offs,
+					pd->data->sram_bank_bits);
+		if (ret)
+			return ret;
+	}
 
 	if (MTK_SCPD_CAPS(pd, MTK_SCPD_SRAM_ISO)) {
 		regmap_set_bits(scpsys->base, pd->data->ctl_offs, PWR_SRAM_CLKISO_BIT);
diff --git a/drivers/pmdomain/mediatek/mtk-pm-domains.h b/drivers/pmdomain/mediatek/mtk-pm-domains.h
index 45da83e9d649..a6ea5b343bf7 100644
--- a/drivers/pmdomain/mediatek/mtk-pm-domains.h
+++ b/drivers/pmdomain/mediatek/mtk-pm-domains.h
@@ -160,6 +160,8 @@ enum scpsys_mtcmos_type {
  * @ctl_offs: The offset for main power control register.
  * @sram_pdn_bits: The mask for sram power control bits.
  * @sram_pdn_ack_bits: The mask for sram power control acked bits.
+ * @sram_bank_offs: Offset of the additional SRAM bank enable register.
+ * @sram_bank_bits: Active-high enable bits for additional SRAM banks.
  * @ext_buck_iso_offs: The offset for external buck isolation
  * @ext_buck_iso_mask: The mask for external buck isolation
  * @caps: The flag for active wake-up action.
@@ -173,6 +175,8 @@ struct scpsys_domain_data {
 	int ctl_offs;
 	u32 sram_pdn_bits;
 	u32 sram_pdn_ack_bits;
+	u32 sram_bank_offs;
+	u32 sram_bank_bits;
 	int ext_buck_iso_offs;
 	u32 ext_buck_iso_mask;
 	u16 caps;

-- 
2.56.1


