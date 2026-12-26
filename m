Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798285772;
	b=TykIej6mt0xUFTnQuYSD1NlkIeuWI4Vcv9EPMD6w2gEtggYwCoFUfNDCu3wn0fjB0hE2
	 Aa41JznW23atSbqyaFkkbY3It/wRTWLdgq9RsPLN3/JqKliKfklOhj21D9SdAI2Izc5Ng
	 S21IGoRsHZoUIv4EyEv7gmhLRbi/fTFFHm8vyAeyvI5G/Y9ridV6IlxopVGQkhbS4dFQs
	 kphI3QgmIXgEIi77OrzbeJIgIjlG3cg9I7S9ewymNecMdfnH6dzFsFf5h9dvGLG9XB8AX
	 QP6JCjPf/8nlwrsEetQptWlbtZmwghHb3LIskF0VrA8sqOY4oyr6JCIhIqGR2V2sG9g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798285772;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=vePpcyzSO6t9Wr1SJ0nnlEHzIQsu0Otonu6FVlYzzTw=;
	b=3dNXTpWEIj4DC4c5zXEnpt9Jm7lYD+GP43/j4FKxHWnfLjyOEgMZ5XLXs/Y3o1PujVn1
	 jJr+xvgbVgLneW9vaGRbDbcQ6uiQgZCEJg+zYc0E1lo2ZY9kG97kR8BxDwLLZwli4d5O6
	 vCErIlN9b8g1anl027n27NR7d7gomBh3Yu4+QNnzeCzSltHRjhU5QTOevG0l+4aliGldt
	 JmzkcmVNPUvvKue3ChYNE+pQ4IkZ6Q080aFs5yQRcC3EHkduSHD7UG1v8P4nrWgHjR1wZ
	 gZ2WOfEIpVnsHSdwblDkOd5D1iAMpJOJto7Wf81hV4YW+q521l8JUF1DQFTZaeFvYvg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kxew4nfP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 764A4606A334;
	Sat, 26 Dec 2026 11:49:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kxew4nfP
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798285772;
	b=jY4ewHSn9g8f0C2/dXUPUHA42uiNHvEiA/yfJU1pgDVkm5tENZoT3EJNu9RIXPmHDcA1
	 Ss1yANPLkP7Ds8iFvzXayycS+jAsUmv/j31AXcFie7qIimZHk5eCfhc8rpNFkp7yitWph
	 zqXZVKg+7/MQrVrtb549kHGVT4+iowlfYdtLHAK62ou+cmis/RNpSKpAKRiE6YXnoADQJ
	 DDXU4CBgPY12Ti/A+bdYoc+ivxopyPg7WIRDTx2y3EtrCBXCVhrKzQPDg0hLOFg4hF8lI
	 0DeuLqCYofmicZghSB03ClJn/Tabp53/X7Mm8NEDUi/3ezKHZ/tsxvULNSvfXRPkM3g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798285772;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=vePpcyzSO6t9Wr1SJ0nnlEHzIQsu0Otonu6FVlYzzTw=;
	b=lYY4RwO1tFO4EbAcxax9yTaGC7Ka7s4W4jV9KGqU1b2YtOtaYucwfjtFRcKLK8AAiuhd
	 j448zAo0Mx4HM/jyQflx/kiyc3YPpCvzp60KvXh1UbfJVf5d1jS41qDJmdRkmUIZ0qa5U
	 h3SnLKtfLRobTaUjg1jD0QcVI/FX5MtfE9teQKgAMbEEEcderr66LzkzzpbUuaepmBAy3
	 FjQALmymRT3Ggh/szV/NuGB5DnfPMjR2pmovGrdhO37o1wEG6jZpNr5iIo46pqn4mAdMU
	 4WLB27FCtHwC6izzsfJisQJj+lWWKXPwICDSI1haOeuICkz4dKAjY3ENtcKG9g6lNfg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4FA271F008B4;
	Sat, 26 Dec 2026 11:49:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798285772;
	bh=vePpcyzSO6t9Wr1SJ0nnlEHzIQsu0Otonu6FVlYzzTw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=kxew4nfPb7KYPrj56qcCmtyDSxiP3OMX0Bnu6qzMxxJv5A5k9gb3VP4SaVnAKNvwS
	 /EPL7B9MRHLkCGwcv+GSjigt5EG/jO6SA4g00ziU+uZCgbUbl+PS51DGmtWvrUyYbB
	 mtcjBCnr4+9uF9vaJqRUmEwHvdBXPJUelQU+zwAMc2o5xs5oCemKhLiUS7CQVZvVfc
	 MmKteYlzO3tode1LKV+SdfGDRn4GedzaSXirdlAUMVGe39CyAMec74cz4eaEUKqhzK
	 IbCsvAoRvAphzHGw8Ip8Aq78ncA1w8eJNjp/zVd4bpmfSMrnrf2nXqMTIvG7kvoyUf
	 HZZRTIMU2bxzQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D046357C73;
	Sat, 26 Dec 2026 11:49:30 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Date: Sat, 26 Dec 2026 11:49:31 +0000
Subject: [PATCH v4 3/5] regulator: max77693: Preserve the MAX77843 OTG
 current limit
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
Message-Id: <20261226-power-supply-max77843-charger-v4-3-3ed918e7fe64@gmail.com>
References: <20261226-power-supply-max77843-charger-v4-0-3ed918e7fe64@gmail.com>
In-Reply-To: <20261226-power-supply-max77843-charger-v4-0-3ed918e7fe64@gmail.com>
To: lee@kernel.org, sre@kernel.org, krzk@kernel.org, cw00.choi@samsung.com
Cc: linux-samsung-soc@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-pm@vger.kernel.org, mfd@lists.linux.dev
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798285768; l=1892;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=ePXKSVdy7o7D1emm+TUJbAZYN6LQhI3LbL+Z7Lcog90=;
 b=2lBhUOSbslIaWPl85av8+RXG0WiNMjTeHwrS6h4PolDE7cnJvRlQlFRTth8gCGdzkHLrqNhxQ
 9ITwRSwOjffDi2mabzBxZrvM9+Vbbt5sb8WyMrj4A2UUMdKDoBM4aip
X-Developer-Key: i=jiangtianyou189@gmail.com; a=ed25519;
 pk=4uLehdKTyYvyZDq7e33C2k5cY7Jo95krjI//yU5NOKo=
X-Endpoint-Received: by B4 Relay for jiangtianyou189@gmail.com/default with
 auth_id=1914
X-Original-From: Jiang Tianyou <jiangtianyou189@gmail.com>
Reply-To: jiangtianyou189@gmail.com
Content-Transfer-Encoding: 7bit

From: Jiang Tianyou <jiangtianyou189@gmail.com>

The MAX77843 uses the low six bits of CHG_CNFG_02 for fast charge
current. Writing the entire register resets the OTG current limit
in bits 7 and 6, even though it is independent of charging.

Bound the selector search to the per-device mask and update only the
current field. This also preserves the unrelated high bit of
CHG_CNFG_09 on MAX77693 and rejects out-of-range 2560-2580 mA
requests (selectors 0x80-0x81) with -EINVAL instead of wrapping
to 60 mA.

Fixes: 9e9a08e86733 ("regulator: max77693: Add support for MAX77843 device")
Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
---
 drivers/regulator/max77693-regulator.c | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/drivers/regulator/max77693-regulator.c b/drivers/regulator/max77693-regulator.c
index a8b3a20..1ac29b1 100644
--- a/drivers/regulator/max77693-regulator.c
+++ b/drivers/regulator/max77693-regulator.c
@@ -85,18 +85,21 @@ static int max77693_chg_set_current_limit(struct regulator_dev *rdev,
 {
 	const struct chg_reg_data *reg_data = rdev_get_drvdata(rdev);
 	unsigned int chg_min_uA = rdev->constraints->min_uA;
-	int sel = 0;
+	unsigned int max_sel = reg_data->linear_mask - reg_data->min_sel;
+	unsigned int sel = 0;
 
-	while (chg_min_uA + reg_data->uA_step * sel < min_uA)
+	while (sel <= max_sel &&
+	       chg_min_uA + reg_data->uA_step * sel < min_uA)
 		sel++;
 
-	if (chg_min_uA + reg_data->uA_step * sel > max_uA)
+	if (sel > max_sel || chg_min_uA + reg_data->uA_step * sel > max_uA)
 		return -EINVAL;
 
 	/* the first four codes for charger current are all 60mA */
 	sel += reg_data->min_sel;
 
-	return regmap_write(rdev->regmap, reg_data->linear_reg, sel);
+	return regmap_update_bits(rdev->regmap, reg_data->linear_reg,
+				  reg_data->linear_mask, sel);
 }
 /* end of CHARGER regulator ops */
 

-- 
2.98.0


