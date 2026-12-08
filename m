Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796747752;
	b=QhlH5BkRbHi0XxLCFeZDkpx/TY/OsdHLrfYjFQRgUYTQ5Cjha3llz0ZM6cbWUR6fafZo
	 szwdl30gwb67Fj1sYjFqAWJ124A1GpblESNmNN7d1dRdwVsBZbYR9SaVm/pS73Sd/bHdJ
	 aFPimcFbzTFYkA6rzhW6rupO2WEkUMKkpXUiuekNvviPv4O9C6HQqVTclWvVHYd89Dboc
	 mYjJ9INuOvoQIsEoNmS3IThB8ngwg/S6QJx1pqPFueNR7g1YLoEruoo5jRClZalYi85p4
	 WT1MI1i5TL1eAhHGnLY5b28+Kn8hdqQlh8Rjc+oACSKr7Tgn3Qg1USsZfVzXqlMaBGA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796747752;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=5dogTekjezZm/S5JD0qJBgkp3qoSkLsa/RV9RL8JejM=;
	b=jJRlwV2eqSsBJsAIIwFqS3fRkUGOyifGQ4juIrrIuJxxVEfUarI2vt6DuCDF017lF09B
	 QQZgG/qb7hx/MtFnaVc0T7exuo2WRfslUJrR2SBkbwsnBGVdLqfAHWRRrWr7m4c1+sxuT
	 oeC1W2gjW3meyeXsDxgZKTbin2R0H5ugmvAZp4EvVsI1nxy5pF9zz4xaqpRaMZFmEU2HV
	 di4e7njvuxG/JaFGCqoJNvMkc5krtyte10rBOjPs0sYAlL6saIxaZQGmhkaxf8PxIAKsB
	 XUU8E1mcRrRLoafPvsH5OuV59csUQd23kNskRWfpP2qJHP+y1pKz5ceIVdEO3uFxjvg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=frk0Q31e;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7637E606A69B;
	Tue,  8 Dec 2026 16:35:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=frk0Q31e
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796747752;
	b=tWI/ZPIouYu0eS7JHGKPqMuSL0wgcnmiBudm5kiGmWAdm9ViJ4bx7H4OKZDPfnS0dvWq
	 idTwlFCIzREFGSmVU6cSA63dHMU7wgYzhZnFOzHCGRWCE81wrOlS/yrDUdC1PruM3b9IE
	 ZBgIenbkJGjOE8vwnOQoJlyNYEl1yI997UOW8BNK+dJBonhZWcPrz9RYoZeq1U1sbnwwr
	 sSUEl4k1yIFngQTxFyA1Ih9DAwuSMp+2HeBQvWf0uauB4yU5I0dfTOLcZDqnITWpK6FdX
	 URNpICyIa6DdC6JyuF79rS9u5X4+5Ai9GmWDDvhSvPX0EvdvG+fgwHNhePodPA+om8w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796747752;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=5dogTekjezZm/S5JD0qJBgkp3qoSkLsa/RV9RL8JejM=;
	b=Zs1VVdl2c5c5lrCyhRChiUb8NerX+kfHc70T8T6kCKrqAptF3PZhjNHG6++fuu0IGi0/
	 YO4yb0Bg6sZ+xH06zDFm96FkiVgL4gEABw+RCIv3V1h3oI09V4+ZMKnxR8cGiiu7bTng/
	 25XzwqJfBnPX1U4el6eZouvjDXyvZuVLNziF6/CEsje+WkF3WtFM/3jsq3X/PWpbKH2Xo
	 /+7i6zbv6IGZojpBBaQsmTekdG61Ca/Hd5pQHeqnaCkD1UxSDkO9XLXa12IjbxCcsG6yp
	 HMtnEik8xQSOzz4BanDYS3U6Pevo+vsKa6pC5GNCxX3o53xi4gvmIEgmASJUB+sZW4A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D1A4E1F00A17;
	Tue,  8 Dec 2026 16:35:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796747752;
	bh=5dogTekjezZm/S5JD0qJBgkp3qoSkLsa/RV9RL8JejM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=frk0Q31eY8KaF5mfAc/Sl9og1+4iPAmGL3teL9QTeWeJ4aK7p1PPckPk66CmCgJsJ
	 6rCFZVgIwJjnEb1C50WeyLkuKKS/QQHCN8Yvy/UAhqXuKIeeRV/16XpHHC8IK9ZAp/
	 tWPO6IWKyrC42GKoxeoZ950iEjUcu273bDI02OaX9dJzz3NHP6ErsQTe4r4tv/ncZ0
	 snT2SQPTp4NBKP2Y2QCV0gRtZALDiaC+sN4b+XwtUyFVry08hYMayBa7oU5l7TK+zk
	 Qw5ru6Z3s37AhNary/lW1euvaALQyQgdS/1+nia/3eKue8lNO7SYF81H/lKcVEdTxh
	 ms0tb9ySKNl4w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3BCAD51422;
	Tue,  8 Dec 2026 16:35:50 +0000 (UTC)
From: David Heidelberg via B4 Relay <devnull+david.ixit.cz@kernel.org>
Date: Tue, 08 Dec 2026 17:35:50 +0100
Subject: [PATCH 5/5] power: supply: max1720x: use FullCapRep register for
 CHARGE_FULL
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
Message-Id: <20261208-max1720x-fixes-v1-5-8fd6760bc8dd@ixit.cz>
References: <20261208-max1720x-fixes-v1-0-8fd6760bc8dd@ixit.cz>
In-Reply-To: <20261208-max1720x-fixes-v1-0-8fd6760bc8dd@ixit.cz>
To: Sebastian Reichel <sre@kernel.org>, 
 Dimitri Fedrau <dimitri.fedrau@liebherr.com>, 
 Dimitri Fedrau <dima.fedrau@gmail.com>, 
 Thomas Antoine <t.antoine@uclouvain.be>, 
 Matti Vaittinen <mazziesaccount@gmail.com>, 
 Linus Walleij <linusw@kernel.org>
Cc: Sebastian Reichel <sebastian.reichel@collabora.com>, 
 linux-pm@vger.kernel.org, stable@vger.kernel.org, 
 phone-devel@vger.kernel.org, David Heidelberg <david@ixit.cz>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2771; i=david@ixit.cz;
 h=from:subject:message-id;
 bh=Smo1RZnLZch2Y7ncV3qgtsWqo9hxD1MLK8f7lRQN8Pg=;
 b=owEBbQKS/ZANAwAIAWACP8TTSSByAcsmYgBrGDHkflb+AQdloIwP4EVsFGnjgcIJFMBGiuA/7
 2/nVmLdSmOJAjMEAAEIAB0WIQTXegnP7twrvVOnBHRgAj/E00kgcgUCaxgx5AAKCRBgAj/E00kg
 cnWlD/44w15Qs22ELvZF9ivterV8v5rJwmR+K7fApEGoLFhaZB/1Vf78o0S7D1vZjspvg5q9p4B
 dNt8xbyBX8z72CVo74eHF2kXv+LAXIeoRZLdLqeuY4b39TJMEStVtJ0YufEJCQb0nHyd1xj56f7
 jpBg3jVmBMnh/gIrtF1TkkCG1mh6XcTqrf6YUbxzk2VN3AMyFfxTGmYaQS11IEKFCb94ZByWlFU
 d3aPIJUvWVZe1+AWKKI4upex+P/dPNFQ8XpZPbU86b8NYmQ9nmKT6TzlaDs4u6lJj89IAe9mlhj
 A9mCJiQWw4LwepNT3yTxNTdJG99njrMfAt0MgPVpiMHFQDdpxc3HML6IqZWtZIjma1EQZkHheQZ
 hY0O3GjdnsfU0dbSbe2/tsFdVJ3kjPj3VI//026bUOjM8rvW/z1qxrrs7W4lmILCljVL2IvEdnd
 +aUVxrxLCnaGLJpfnn59e9IIOjtUUlmiU84vfPAf5IyQasBocKNgD1LCztUSvm/PViwbThV9Wsi
 MfnFXK6n6GWjor2jU8aSD+Ms6VsOMTILB839dga/5r8RKF9gCncf4snJNNY7F5rRGRKawervtLR
 GTp9lrGsHPofhMxFT9U9VoeZsS5LPl4q9mN0iXqRiJV77fHIuuUR06g1GszhkCOmjRWufLvm4BJ
 XpQKQeBwW42QQgA==
X-Developer-Key: i=david@ixit.cz; a=openpgp;
 fpr=D77A09CFEEDC2BBD53A7047460023FC4D3492072
X-Endpoint-Received: by B4 Relay for david@ixit.cz/default with auth_id=355
X-Original-From: David Heidelberg <david@ixit.cz>
Reply-To: david@ixit.cz
Content-Transfer-Encoding: 7bit

From: David Heidelberg <david@ixit.cz>

The driver reports remaining capacity from RepCap (0x05) and state of
charge from RepSOC (0x06), but currently reads CHARGE_FULL from
FullCap (0x10).

Per the MAX17201/MAX17205 datasheet, FullCap (0x10) holds the
instantaneous empty-compensated full capacity, whereas FullCapRep
(0x35) is the reported full capacity paired with RepCap and RepSOC
(RepSOC = RepCap / FullCapRep * 100%). Reading FullCap (0x10) allows
CHARGE_AVG (RepCap) to exceed CHARGE_FULL under varying load or
temperature.

Read FullCapRep (0x35) for POWER_SUPPLY_PROP_CHARGE_FULL so reported
remaining capacity, full capacity, and SOC remain consistent.

Fixes: dc90aa3a72e6 ("power: supply: max1720x: add charge full property")
Cc: stable@vger.kernel.org
Signed-off-by: David Heidelberg <david@ixit.cz>
---
 drivers/power/supply/max1720x_battery.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/power/supply/max1720x_battery.c b/drivers/power/supply/max1720x_battery.c
index 0e4bb44de1039..a76c6642f5291 100644
--- a/drivers/power/supply/max1720x_battery.c
+++ b/drivers/power/supply/max1720x_battery.c
@@ -48,16 +48,17 @@
 #define MAX172XX_DESIGN_CAP		0x18	/* Design capacity */
 #define MAX172XX_AVG_VCELL		0x19
 #define MAX172XX_TTF			0x20	/* Time to full */
 #define MAX172XX_DEV_NAME		0x21	/* Device name */
 #define MAX172XX_DEV_NAME_TYPE_MASK	GENMASK(3, 0)
 #define MAX172XX_DEV_NAME_TYPE_MAX17201	BIT(0)
 #define MAX172XX_DEV_NAME_TYPE_MAX17205	(BIT(0) | BIT(2))
 #define MAX172XX_QR_TABLE10		0x22
+#define MAX172XX_FULL_CAP_REP		0x35	/* Reported full capacity */
 #define MAX172XX_BATT			0xDA	/* Battery voltage */
 #define MAX172XX_ATAVCAP		0xDF
 
 static const char *const max1720x_manufacturer = "Maxim Integrated";
 static const char *const max17201_model = "MAX17201";
 static const char *const max17205_model = "MAX17205";
 
 struct max1720x_device_info {
@@ -427,17 +428,19 @@ static int max1720x_battery_get_property(struct power_supply *psy,
 		break;
 	case POWER_SUPPLY_PROP_CURRENT_AVG:
 		ret = regmap_read(info->regmap, MAX172XX_AVG_CURRENT, &reg_val);
 		if (ret < 0)
 			return ret;
 		val->intval = max172xx_current_to_ps(reg_val, info);
 		break;
 	case POWER_SUPPLY_PROP_CHARGE_FULL:
-		ret = regmap_read(info->regmap, MAX172XX_FULL_CAP, &reg_val);
+		ret = regmap_read(info->regmap, MAX172XX_FULL_CAP_REP, &reg_val);
+		if (ret < 0)
+			return ret;
 		val->intval = max172xx_capacity_to_ps(reg_val, info);
 		break;
 	case POWER_SUPPLY_PROP_MODEL_NAME:
 		ret = regmap_read(info->regmap, MAX172XX_DEV_NAME, &reg_val);
 		if (ret)
 			return ret;
 		reg_val = FIELD_GET(MAX172XX_DEV_NAME_TYPE_MASK, reg_val);
 		if (reg_val == MAX172XX_DEV_NAME_TYPE_MAX17201)

-- 
2.55.0


