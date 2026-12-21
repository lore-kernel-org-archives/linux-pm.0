Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797840686;
	b=i3MyZnlm6WB5tn1fItsYkOp2shq+JoE9cy06DguNm4kPLFNptaO0k+Fv5WsJoN2ZOLmh
	 9ccDe9o0YrcWlVNZwKp6oTfGavkYqtENVc8T0j16251uVLR9YwWlFPatlKjWX9ABkSwo9
	 T186mYXHcrpZeqTd73aGb1+orBWfCFhET/tf7WkGMN+PkZf8CECK00ZjQ1pLvQO8Xz0Cm
	 0d3qzTGoPz9w6ioy7GK6zPaO8jZ1t9xRZlOzECbIi8COa+spAzVb6lH5iR/k/MzGlpR0I
	 JKbtKluEhhmF+LkLdyZ8Pqh1/0odBmXr8OORCWLZLBaA9Qg+Cd8HX3N5hZJmUFiWcgA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797840686;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=AiLg2H/OjtOMN9fLMzAkUKGaVw+Ii1atymuqRCFqn3o=;
	b=36pTqyxORv2tLGscnD24P1qehodTVe595WzGd2SLU1v9oi2qC3OwE7mwB9mlxcReDvIj
	 119jYBMuVoq72ntU2RHICjN8qQ1h7GP4EMinARY8/ZbYAauBAvbs4SCOJ80MxWk7HI64E
	 P+QdrE9mElN3YwKOSyp2EZtJQqV01g8t3sU1jo9VqZmd5fuWHHY+w4LMB8Jfwzgzy+0kz
	 DLdsnDRYff7+utuND3yid7+gNO/k9Lq79buic0qVmOACLkSOk5esYeI4xCH0dZP3c8xbF
	 f2Oa12aeKgV0zZFTrfQUikDzcpiA41RrMniIEFthf7Nk630/htkOiRFSbf0Tj5GNRWw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BVzfuvkU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C1D0606A31A
	for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 08:11:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BVzfuvkU
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797840685;
	b=TD94oUVdTNxEcXzAeWxCrjqYaPaSl5pYzsEfLWDA26g82KV5O07Q733y4NTQG19y1R0/
	 5Z9xKZcO6sLf5ik0GLamFSh4HYvqNV/U9MBdjfIHuxJfrQmaP251EntR1FPgieF/WKsSA
	 RuMWRZHU6eBQSC0E5k+u1bKxsK89WPLfZYdHWuVC/vpGNKv/XObaF6WTIlMTwMlQpOskR
	 qN2pP/0fzHM6m6uHYRcx01OUDBCR4xbuQa6roBo8QFHYTNHmqVECzezAPcl2sVf3Urn7C
	 DGooSed/ZPxJprPYItpdlFsmYoWNuQgtMGAexs58A9cjhzb1g++kaNk1B8/Yn1D1wUQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797840685;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=AiLg2H/OjtOMN9fLMzAkUKGaVw+Ii1atymuqRCFqn3o=;
	b=U3xvqcdzIIzFsScwfR35TWxkvU+6olqm/MarKN6NLeAP+YcKmFCJ8JBF+794p5/x49Lj
	 DtJjyjmEJ/okzcpbJnUUc6r64C94tkrFBAKcQ5VOdWFahr2pFB/v3AT9ILBNKkTeWDMaC
	 RnxIyFTdnbpSmJRYSJ7nr1fKAqjp33dUEvdEOsfESO5/K1Iu333FHEEOWnCM9vFJS5ZSa
	 /FQYVpEdha4ieqwBXUPhkeGq4CgaV8GrM1M53rodlAMM7Ke7I6GUEQ50J1obn+J6CqVBg
	 HgQ70afHcNMupho++vEsxGw/vJVVKIbH+9QKYavyWWbTvZlqixCQYYBoe68lUF38Wag==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 30BE61F000DA;
	Mon, 21 Dec 2026 08:11:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797840685;
	bh=AiLg2H/OjtOMN9fLMzAkUKGaVw+Ii1atymuqRCFqn3o=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=BVzfuvkUaMLumQI/MN3XeqCJbqXVTm3QNEUWvsCqGVIafErqG7T473JJCO4kslECZ
	 2Vn2DjegckZnimosbk63hSjVk7vfYPmgpLr1ZO0/vTn7zNThnbBrHCCRky+lMavc/C
	 tu/wVZRk4WE9VMXUJk7LJ1AkEfXyVCOrGfAzSUV3yagvTdQTliUlTn9/BP57sweuG1
	 THWkrpUhqR31mNAdOFgPAnM13b0CdrxK9vIQrthFpvYqiR9y32lSHcgAIu200dRE0A
	 krxCQRtz39aIog2cO2MKObSz9G+IfYZFQHZ4TGm+yzvEqBMS+7zaPxKNn9Tz2ZjKxs
	 lSOb8nmiTruQA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B9CCE56065;
	Mon, 21 Dec 2026 08:11:24 +0000 (UTC)
From: Erik Peterson via B4 Relay <devnull+emcp.enser.io@kernel.org>
Date: Mon, 21 Dec 2026 08:11:22 +0000
Subject: [PATCH] power: supply: bq24190: use the BQ2429x input current
 limit steps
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
Message-Id: <20261221-b4-bq2429x-iinlim-v1-1-f0e503b37277@enser.io>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/zWOTQ7CIBCFr9KwdqJMSGO9inEBdJAxShXQYBruL
 mhcfi/vbxWJIlMSh2EVkV6ceAkN5GYQ1utwJuC5scAdjhLlHowC80CFUwHmcOUbTDMq5aQb0Wn
 RcvdIjsu383j6cXqaC9nci7rD6ERgog7Wd6njNlDJ8F/pJs8pL/Hdn9VaPzDOQc6pAAAA
X-Change-ID: 20261218-b4-bq2429x-iinlim-9d244f1f62fa
To: Sebastian Reichel <sre@kernel.org>
Cc: linux-pm@vger.kernel.org, Erik Peterson <emcp@enser.io>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797840684; l=5463;
 i=emcp@enser.io; s=ultron; h=from:subject:message-id;
 bh=VWsNsC6A4HOc17H6eQjFUiNVlrHNl/fA75ENU9IFhB8=;
 b=oZurCussLwdxBVuvrEoRrBzmWbBifQ5LA7fBV3OlT1UyMxXKbhmee1zayw9ikGFXzk5HDbqg7
 oRDhQAsAmvnBWAb0XBTED2hSxApynaA1SadMjocPeOaGJD/bHHJ2LJR
X-Developer-Key: i=emcp@enser.io; a=ed25519;
 pk=5sG48Lul+Vn7OzXu3VZrCWk5uvEFPYMXYnAV0TZR/tY=
X-Endpoint-Received: by B4 Relay for emcp@enser.io/ultron with auth_id=1598
X-Original-From: Erik Peterson <emcp@enser.io>
Reply-To: emcp@enser.io
Content-Transfer-Encoding: 7bit

From: Erik Peterson <emcp@enser.io>

IINLIM step 4 is 1.2 A on the BQ2419x but 1 A on the BQ24296 and
BQ24297 (datasheet SLUSBP6D, REG00). The driver uses the BQ2419x table
for all of them, so on a BQ2429x it reports 1.2 A where the chip limits
to 1 A, and a request between 1 A and 1.2 A is rounded down to 900 mA.

Give each chip its input current limit table.

Prepared with help from an AI coding assistant.

Fixes: b150a703b56f ("power: supply: bq24190_charger: Add support for BQ24296")
Signed-off-by: Erik Peterson <emcp@enser.io>
---
Found by comparing the driver with the datasheet.

Tested on an Amazon Fire HD 7 (2014, MT8135) running next-20261218 with
further MT8135 patches that are not posted yet. The kernel was started by
kexec from the vendor 3.10 kernel; a cold boot was not tested.
The tablet has a BQ24297 and charges with this patch. The 1 A step itself
was not measured.
---
 drivers/power/supply/bq24190_charger.c | 25 ++++++++++++++++++++-----
 1 file changed, 20 insertions(+), 5 deletions(-)

diff --git a/drivers/power/supply/bq24190_charger.c b/drivers/power/supply/bq24190_charger.c
index 2eafd7c4bf84..17ea6b965bbc 100644
--- a/drivers/power/supply/bq24190_charger.c
+++ b/drivers/power/supply/bq24190_charger.c
@@ -167,10 +167,17 @@
  */
 
 /* REG00[2:0] (IINLIM) in uAh */
-static const int bq24190_isc_iinlim_values[] = {
+#define BQ24190_ISC_IINLIM_VALUES_LEN	8
+
+static const int bq24190_isc_iinlim_values[BQ24190_ISC_IINLIM_VALUES_LEN] = {
 	 100000,  150000,  500000,  900000, 1200000, 1500000, 2000000, 3000000
 };
 
+/* The BQ2429x step 4 is 1 A, not 1.2 A */
+static const int bq24296_isc_iinlim_values[BQ24190_ISC_IINLIM_VALUES_LEN] = {
+	 100000,  150000,  500000,  900000, 1000000, 1500000, 2000000, 3000000
+};
+
 /* REG02[7:2] (ICHG) in uAh */
 static const int bq24190_ccc_ichg_values[] = {
 	 512000,  576000,  640000,  704000,  768000,  832000,  896000,  960000,
@@ -248,6 +255,7 @@ struct bq24190_dev_info {
 
 struct bq24190_chip_info {
 	int ichg_array_size;
+	const int *iinlim_values;
 #ifdef CONFIG_REGULATOR
 	const struct regulator_desc *vbus_desc;
 #endif
@@ -1300,8 +1308,8 @@ static int bq24190_charger_get_iinlimit(struct bq24190_dev_info *bdi,
 	ret = bq24190_get_field_val(bdi, BQ24190_REG_ISC,
 			BQ24190_REG_ISC_IINLIM_MASK,
 			BQ24190_REG_ISC_IINLIM_SHIFT,
-			bq24190_isc_iinlim_values,
-			ARRAY_SIZE(bq24190_isc_iinlim_values), &iinlimit);
+			bdi->info->iinlim_values,
+			BQ24190_ISC_IINLIM_VALUES_LEN, &iinlimit);
 	if (ret < 0)
 		return ret;
 
@@ -1315,8 +1323,8 @@ static int bq24190_charger_set_iinlimit(struct bq24190_dev_info *bdi,
 	return bq24190_set_field_val(bdi, BQ24190_REG_ISC,
 			BQ24190_REG_ISC_IINLIM_MASK,
 			BQ24190_REG_ISC_IINLIM_SHIFT,
-			bq24190_isc_iinlim_values,
-			ARRAY_SIZE(bq24190_isc_iinlim_values), val->intval);
+			bdi->info->iinlim_values,
+			BQ24190_ISC_IINLIM_VALUES_LEN, val->intval);
 }
 
 static int bq24190_charger_get_batfet_ctrl(struct bq24190_dev_info *bdi,
@@ -2060,6 +2068,7 @@ static int bq24190_get_config(struct bq24190_dev_info *bdi)
 
 static const struct bq24190_chip_info bq24190_chip_info_tbl[] = {
 	[BQ24190] = {
+		.iinlim_values = bq24190_isc_iinlim_values,
 		.ichg_array_size = ARRAY_SIZE(bq24190_ccc_ichg_values),
 #ifdef CONFIG_REGULATOR
 		.vbus_desc = &bq24190_vbus_desc,
@@ -2071,6 +2080,7 @@ static const struct bq24190_chip_info bq24190_chip_info_tbl[] = {
 		.set_otg_vbus = bq24190_set_otg_vbus,
 	},
 	[BQ24192] = {
+		.iinlim_values = bq24190_isc_iinlim_values,
 		.ichg_array_size = ARRAY_SIZE(bq24190_ccc_ichg_values),
 #ifdef CONFIG_REGULATOR
 		.vbus_desc = &bq24190_vbus_desc,
@@ -2082,6 +2092,7 @@ static const struct bq24190_chip_info bq24190_chip_info_tbl[] = {
 		.set_otg_vbus = bq24190_set_otg_vbus,
 	},
 	[BQ24192i] = {
+		.iinlim_values = bq24190_isc_iinlim_values,
 		.ichg_array_size = ARRAY_SIZE(bq24190_ccc_ichg_values),
 #ifdef CONFIG_REGULATOR
 		.vbus_desc = &bq24190_vbus_desc,
@@ -2093,6 +2104,7 @@ static const struct bq24190_chip_info bq24190_chip_info_tbl[] = {
 		.set_otg_vbus = bq24190_set_otg_vbus,
 	},
 	[BQ24193] = {
+		.iinlim_values = bq24190_isc_iinlim_values,
 		.ichg_array_size = ARRAY_SIZE(bq24190_ccc_ichg_values),
 #ifdef CONFIG_REGULATOR
 		.vbus_desc = &bq24190_vbus_desc,
@@ -2104,6 +2116,7 @@ static const struct bq24190_chip_info bq24190_chip_info_tbl[] = {
 		.set_otg_vbus = bq24190_set_otg_vbus,
 	},
 	[BQ24196] = {
+		.iinlim_values = bq24190_isc_iinlim_values,
 		.ichg_array_size = ARRAY_SIZE(bq24190_ccc_ichg_values),
 #ifdef CONFIG_REGULATOR
 		.vbus_desc = &bq24190_vbus_desc,
@@ -2115,6 +2128,7 @@ static const struct bq24190_chip_info bq24190_chip_info_tbl[] = {
 		.set_otg_vbus = bq24190_set_otg_vbus,
 	},
 	[BQ24296] = {
+		.iinlim_values = bq24296_isc_iinlim_values,
 		.ichg_array_size = BQ24296_CCC_ICHG_VALUES_LEN,
 #ifdef CONFIG_REGULATOR
 		.vbus_desc = &bq24296_vbus_desc,
@@ -2126,6 +2140,7 @@ static const struct bq24190_chip_info bq24190_chip_info_tbl[] = {
 		.set_otg_vbus = bq24296_set_otg_vbus,
 	},
 	[BQ24297] = {
+		.iinlim_values = bq24296_isc_iinlim_values,
 		.ichg_array_size = BQ24296_CCC_ICHG_VALUES_LEN,
 #ifdef CONFIG_REGULATOR
 		.vbus_desc = &bq24296_vbus_desc,

---
base-commit: 1c7085b7b1c1af7a491a7c8275f02acb853e4045
change-id: 20261218-b4-bq2429x-iinlim-9d244f1f62fa

Best regards,
--  
Erik Peterson <emcp@enser.io>


