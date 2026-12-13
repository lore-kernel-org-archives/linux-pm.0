Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797150827;
	b=Snqkg7g6swPfwHuR19pdCl3eDgJQuvwRfdDqXI80mczH6+sTsAeB6+nlcWfM74RjqnkQ
	 xJFIlifwqq7pObsLdWMFdLOgO9wW9FBB2HQ/EL97+84jrTGfGh0j1Ps7xyio7NDYOyBXn
	 AST4oc+heygz1VscKlz5YT895dLF2eqAb02QDsLQ6GXjak3wj7uzuB7jAJoqaKun7Ebrt
	 eFO/ecgLBLcmsH6ff67lIKd49GRAOaA3F5nfXFICEvuTdQWzzuErGtfHHfMRXdvQXsZWB
	 imSZTpFNvANSWXgLb1Ceob311Jb5UsWacQu2oc+kHsm3NTkjl9QNi2ODXzd/4lz3L4g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797150827;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=t2OU44UCvk4jx32lbJ2l6vsV7I5TD9ZpBIKikp0fOus=;
	b=gR83es1vGqaAMEchWS0FrmrUVDyt7UFvxIBAY96vRdubN2F9fB7xw96k36JWxEOsEeDu
	 2Z92xGOtakQy7hO+Kb0DtkEQxIhdB9/MNQXDY461f+jHmXU4HWd60oWActU6qQ6oVdk1V
	 KCoQTGpHIqjfOuXwVe1PBYrK75Pq8vb547/SkQ9bt4OXg0lq1UBgy8iJ/JmKWpHwnZz1P
	 XcNuXO/2WYhJX9/RUDOjz/v/kLmSC8YnL+vd8/+bd6jc/pskEWTDybPHQbMu7firbsunJ
	 RxMC2D0LOEAqps0yXBLwuECs4fs5hYTlvas5/+0DtnPLipP0B0st0eaPB6nA6gMl/jw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UhKozQHd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80025606E40A;
	Sun, 13 Dec 2026 08:33:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UhKozQHd
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797150827;
	b=KYB4QOboxwJCUGE4PLdEoBIqHDTd5/jDXgrko4vUtG9BkRMtw0E9s2zE7lnSCrYpDHWj
	 xDbTY7mLEgsmvQSr21laosJpFyFEZGIDtIkcWj0zKB5a4N97A/tElykVjHAGoXG4NUAN9
	 2KvbOX9vbcM1BEUdstNjpsXR36KLabue4dLra8Hh9X/KifQaJKKl9IVb5Vfe+P0pRxVeT
	 3xunTj5seb1ycLLdQ5BMivUdF1aAI6i93cryB9WAo4rv3r+bGMi6qb2qfB6rOtDmNXue/
	 7d0xB36px67R/N+IEo+Z0W2mkA8T426N1LWgHHVdqqm3phJZPGQ8Zoef8iaeVOaRVdg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797150827;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=t2OU44UCvk4jx32lbJ2l6vsV7I5TD9ZpBIKikp0fOus=;
	b=0eNdEIlJXCdq+Fm08c7m4L+lGau8mOQflJ5+PAvFr5DBjPAQOWkqZTg//EaBBj7EaB4r
	 afY/SFVwz+aHGcGfjbBKDvSZXQu4kIlCJYk+lrumsGoqpXFookzqg/1GcRzR0cOkL9MQI
	 qCmchwnU2XSsT1zgoc/NuhUBzMCnB/1LIJ5xyOFm9f/ZZ8E3RBirL2RH+jo0e32wKIwEL
	 lFapUTXnilRxbk8ESAIxIkSze55L2HCAjHTC7Wu0yT9i5jFDle/5Bk1pf+61WeM6Dfl+M
	 5YuIDzwmvjmQE3XePbhWFccsO4dbOUvVb+x4ekYdUgJ9fk03v/YLHKUnbEbHdXqNcFg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B0E2A1F0180D;
	Sun, 13 Dec 2026 08:33:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797150827;
	bh=t2OU44UCvk4jx32lbJ2l6vsV7I5TD9ZpBIKikp0fOus=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=UhKozQHd3D8Dw4/+BQ+Gs2ubKH0ElbkQQ+rzhK7IIPmj28NfMaGfqLnUWO9BYBvdc
	 B4TNpVoG1hH6/aH7Giwz92vWaidLcdoVFp9iUtRMW7xsjkG7CJLMTHi8ajNnWiei5l
	 A7hbTV8MZ5WGn0Nkc0aZr3IYNIAYaXeKO5kKkf586RkcnOtPkawFMamLW70R1dN/lf
	 hjA+vXuq+461ofADlcUNVcSVURxqcE43RJoLxjXBFzT7C9yLHNufOVMlO15CmVIM6H
	 XCrgXz+T62bUFklSam8knny4qelynxVkooqp70unNp5F4tqPQBCdA4mzK6b/Cg9f3e
	 iYVVb3hnhAjOQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3E782532E9;
	Sun, 13 Dec 2026 08:33:45 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Sun, 13 Dec 2026 14:03:46 +0530
Subject: [PATCH 4/6] pmdomain: mediatek: Allow optional bus protection
 blocks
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
Message-Id: <20261213-aries-pmdomain-v1-4-325880e0685d@yahoo.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797150822; l=4024;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=cJQpehd2GAUO1H6dACwhmxlPjGbcbbrhKolKjpbRhBQ=;
 b=NBqpzarkBBsU5qyiZ5FJcBbX6sQ6fvQKnbgudh87SLd35Yp08TKr6mtTG1iSsOh8G1fjT/uBz
 UsS4hePIpXMC8Ho3B1KLJbe5NFLN4V7s03suvIs3ggKf+SNBpaKvt5D
X-Developer-Key: i=venkat.yadlapati@yahoo.com; a=ed25519;
 pk=e8KStCtEMvUP1Se/riB/KVnDAQFEVR2Dw2PcuA8/eME=
X-Endpoint-Received: by B4 Relay for venkat.yadlapati@yahoo.com/20261023
 with auth_id=1303
X-Original-From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Reply-To: venkat.yadlapati@yahoo.com
Content-Transfer-Encoding: 7bit

From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

On MT6983 the bus protection registers of the VCP domain are in VLPCFG,
which is taken through the mediatek,vlpcfg phandle rather than
access-controllers (see the binding).

Let the SoC data declare a number of trailing bus protection blocks as
optional in access-controllers, fill a missing VLP block from the
mediatek,vlpcfg phandle, and check at domain creation that every block
a domain uses was found, instead of failing at its first power on.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
 drivers/pmdomain/mediatek/mtk-pm-domains.c | 38 +++++++++++++++++++++++-------
 drivers/pmdomain/mediatek/mtk-pm-domains.h |  1 +
 2 files changed, 31 insertions(+), 8 deletions(-)

diff --git a/drivers/pmdomain/mediatek/mtk-pm-domains.c b/drivers/pmdomain/mediatek/mtk-pm-domains.c
index ae2119949e1d..663490a58b4d 100644
--- a/drivers/pmdomain/mediatek/mtk-pm-domains.c
+++ b/drivers/pmdomain/mediatek/mtk-pm-domains.c
@@ -926,6 +926,20 @@ generic_pm_domain *scpsys_add_one_domain(struct scpsys *scpsys, struct device_no
 	pd->hwv_data = hwv_domain_data;
 	pd->scpsys = scpsys;
 
+	if (domain_data && scpsys->soc_data->num_optional_bus_prot_blocks) {
+		for (i = 0; i < SPM_MAX_BUS_PROT_DATA; i++) {
+			const struct scpsys_bus_prot_data *bpd = &domain_data->bp_cfg[i];
+
+			if (!bpd->bus_prot_set_clr_mask)
+				break;
+			if (!scpsys_bus_protect_get_regmap(pd, bpd) ||
+			    !scpsys_bus_protect_get_sta_regmap(pd, bpd))
+				return dev_err_ptr_probe(scpsys->dev, -EINVAL,
+							 "%pOF: missing bus protection controller\n",
+							 node);
+		}
+	}
+
 	if (MTK_SCPD_CAPS(pd, MTK_SCPD_DOMAIN_SUPPLY)) {
 		pd->supply = devm_of_regulator_get_optional(scpsys->dev, node, "domain");
 		if (IS_ERR(pd->supply))
@@ -1269,32 +1283,40 @@ static int scpsys_get_bus_protection(struct device *dev, struct scpsys *scpsys)
 	int i, num_handles;
 
 	num_handles = of_count_phandle_with_args(np, "access-controllers", NULL);
-	if (num_handles < 0 || num_handles != soc->num_bus_prot_blocks)
+	if (num_handles < 0 ||
+	    num_handles < soc->num_bus_prot_blocks - soc->num_optional_bus_prot_blocks ||
+	    num_handles > soc->num_bus_prot_blocks)
 		return dev_err_probe(dev, -EINVAL,
 				     "Cannot get access controllers: expected %u, got %d\n",
 				     soc->num_bus_prot_blocks, num_handles);
 
-	scpsys->bus_prot = devm_kmalloc_objs(dev, *scpsys->bus_prot,
+	scpsys->bus_prot = devm_kzalloc_objs(dev, *scpsys->bus_prot,
 					     soc->num_bus_prot_blocks);
 	if (!scpsys->bus_prot)
 		return -ENOMEM;
 
 	for (i = 0; i < soc->num_bus_prot_blocks; i++) {
-		enum scpsys_bus_prot_block bp_type;
+		enum scpsys_bus_prot_block bp_type = soc->bus_prot_blocks[i];
 		struct device_node *node;
 
-		node = of_parse_phandle(np, "access-controllers", i);
-		if (!node)
-			return -EINVAL;
-
 		/*
 		 * Index the bus protection regmaps so that we don't have to
 		 * find the right one by type with a loop at every execution
 		 * of power sequence(s).
 		 */
-		bp_type = soc->bus_prot_blocks[i];
 		scpsys->bus_prot_index[bp_type] = i;
+		if (i < num_handles)
+			node = of_parse_phandle(np, "access-controllers", i);
+		else if (bp_type == BUS_PROT_BLOCK_VLP)
+			node = of_parse_phandle(np, "mediatek,vlpcfg", 0);
+		else
+			continue;
 
+		if (!node) {
+			if (i < num_handles)
+				return -EINVAL;
+			continue;
+		}
 		scpsys->bus_prot[i] = device_node_to_regmap(node);
 		of_node_put(node);
 		if (IS_ERR_OR_NULL(scpsys->bus_prot[i]))
diff --git a/drivers/pmdomain/mediatek/mtk-pm-domains.h b/drivers/pmdomain/mediatek/mtk-pm-domains.h
index a6ea5b343bf7..1abc49a9bab5 100644
--- a/drivers/pmdomain/mediatek/mtk-pm-domains.h
+++ b/drivers/pmdomain/mediatek/mtk-pm-domains.h
@@ -219,6 +219,7 @@ struct scpsys_soc_data {
 	int num_hwv_domains;
 	enum scpsys_bus_prot_block *bus_prot_blocks;
 	int num_bus_prot_blocks;
+	int num_optional_bus_prot_blocks;
 	enum scpsys_mtcmos_type type;
 };
 

-- 
2.56.1


