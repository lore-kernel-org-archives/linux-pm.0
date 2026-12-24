Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798082933;
	b=zmsptYyww8f9rjNkXly8zoeYN4qLlJravLMWpHJXMKdhIygKUIo5+I8kUruNmUlhK5L/
	 iNj15PvA+ng8vlJo4oPTKRfRl0MHJ21XxLKzUhCDPDd6e+mOfnozl+k4CH5xzjXerrRv1
	 ZnIBsQX5LIrdD93Ol+tw/iE2VmWrZkuQmEbaO9ACn0qHtZFrlflL+/rVFOT3+ksoRfIpc
	 vD9lvUi9tdL9GkCnBbh8fntASS+SblQ3Q3fgNZLknwPm2wPq6+MFCNoMHBRmZaYFrbdc4
	 qW+Yue+pTvb1/xZ9Rsc700S+JudZ3XM0nXwGNVjyrlHWRhYief23NHA86Iewta+JF4A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798082933;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=DfL/FsIk/jHIVo8/aCPeaaiUBnkycwipw4Zxam8zdUE=;
	b=MhGBd5i0sisam4xYRR4X2tXBVKD/RySDWwtjzi67EPgbYSPcAXsI5vK501nlI1xeypqG
	 7R8guVZlC7c4YaAUtK8ZE5zJV/OeFzS4SHdEvuW/sP563nqBNpowzBtrB/mbcNAbv8QZy
	 mZbYCMxxSGOCvApw4ogSUpvO7quI44S1E3Ng6yU2n9NC2+Kg+L9CHEMqcIp+mOsKBYOZh
	 wwQ4X9wsreHkDF5rMa5YUokWtt7ol05jIc7+ZLQL38l6YrWV/+8nwVnFN5MX+gtgjsFr3
	 flv0+RWPa/AKS5+gOzcUcnhGDpSMBcZbXveKgY088RuwyBLQr5l8Y3VhMLdqZ40Xh0Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N09e2eQE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC858606A68E;
	Thu, 24 Dec 2026 03:28:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N09e2eQE
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798082933;
	b=uUILGSei6gUOmlwcor0Mrjzzt5gpIkerpiRYbCkXvEmV1kg/yEPf4UZDzujt7Kjt3Srg
	 OCBZ4PaNzcPFEn0Mg8iedbl6+KWwhK3CPndKtb2REmSE0eHhnBaiowqJ4INFVBZWFRdiB
	 qPMo9ouYUFiqVxGABNOsUKk1fh71Yg4d5Pkrp7iNE1sIHZppKe4u/ra/1DLs2DbX3w8p0
	 4M69CEtzdo6GvnJHAbWWEMVVGGc0faGM6gz01lEU+B7nYaOSls3XNh3OtZBS8CC/3a2y7
	 6gGkToXbP5Q7EsIQTcJ5Lpb28LjPp3XAWkoIPQMe5IMl2pgeAhijoRl5BFhjTLkxfgQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798082933;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=DfL/FsIk/jHIVo8/aCPeaaiUBnkycwipw4Zxam8zdUE=;
	b=TmQrE4WsW9oB5vrbHHO8gh39Orq1Enl4f2usxT2HB5BSa/p9niBGIqi0ir63CED8sBok
	 s8yPE3Dh9XDaxan1gGwxT8mOqo6ia6HG40tbVp/f93AD/vZbbYKYG+B64Soaak0qmDmaN
	 ews5KjhOfZUcmQa2Zfe8V2fvkniqXei7aha4z5X2vOnjyGUhpgmzzPZE+gdecE7JI4C96
	 uerv5dtXd5GSbkNieObrNWtd0fmb1uTlLEOBJTG8cxahS5ZZdWpUc/e0Edj1yIuzymJ9F
	 I9upy/p0fIR2qAmGR/4tgHcpyPNEaUWTrkTJeHae7HleljK4OmmM71WNT41JRSne9QA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7EDDA1F000DC;
	Thu, 24 Dec 2026 03:28:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798082933;
	bh=DfL/FsIk/jHIVo8/aCPeaaiUBnkycwipw4Zxam8zdUE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=N09e2eQE78Jjhoopzh7Mafx/Ki630TZhw/woi149ZBHizbYM8GnUQjUVAMpsxCai8
	 051mWv0wqXJtlFZn3tB6wkQ5pgkH3TrkqC+wk4i2UN04hjKsi9F7JMfanPvHZTlwq9
	 wJ6Y0rPfKCtCgDaQX9iGzEBJaHMMGV3q/97qMyRGdWAAvtYb39mR/hoAoS4dJjRaJq
	 KJuEI5WZ5hIPrB6h5kIgTwtD2PUxi1mPR//pu9NQGtNuT3yC6ybCXCDGCaouI4lSQk
	 89auYrG86DnDuWMvp4EdhAt7+rbNRYkmFP/QmTLBBrvlUsfNzXArYD90oCDeVtL8Cl
	 LOLXwqjz6KtrQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0CA0B57307;
	Thu, 24 Dec 2026 03:28:52 +0000 (UTC)
From: Erik Peterson via B4 Relay <devnull+emcp.enser.io@kernel.org>
Date: Thu, 24 Dec 2026 03:28:51 +0000
Subject: [PATCH v2 3/6] power: supply: max17042_battery: Report the Age
 register as state_of_health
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
Message-Id: <20261224-b4-max17042-v2-3-56e1d576995b@enser.io>
References: <20261224-b4-max17042-v2-0-56e1d576995b@enser.io>
In-Reply-To: <20261224-b4-max17042-v2-0-56e1d576995b@enser.io>
To: Sebastian Reichel <sre@kernel.org>
Cc: Hans de Goede <hansg@kernel.org>, Krzysztof Kozlowski <krzk@kernel.org>, 
 Marek Szyprowski <m.szyprowski@samsung.com>, 
 Sebastian Krzyszkowiak <sebastian.krzyszkowiak@puri.sm>, 
 Purism Kernel Team <kernel@puri.sm>, Rob Herring <robh@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Erik Peterson <emcp@enser.io>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798082930; l=2735;
 i=emcp@enser.io; s=ultron; h=from:subject:message-id;
 bh=P1yG223Rt8AAdPeAXwKKbz9rQtpF5SWOWD9jOr5FWLU=;
 b=4C9ysXKl5TA0QA1v3z9uMfxxmgMx5Wy1BZ+XDuIc8ElGnF4Q8nuPJoE3z3Yxk1e5JpAbPJT5c
 2mKJc+F9o7iCb+gawOeOCfr8ldJzm6jHS9XC/p9n/TAKKYlr2/7kAeE
X-Developer-Key: i=emcp@enser.io; a=ed25519;
 pk=5sG48Lul+Vn7OzXu3VZrCWk5uvEFPYMXYnAV0TZR/tY=
X-Endpoint-Received: by B4 Relay for emcp@enser.io/ultron with auth_id=1598
X-Original-From: Erik Peterson <emcp@enser.io>
Reply-To: emcp@enser.io
Content-Transfer-Encoding: 7bit

From: Erik Peterson <emcp@enser.io>

The Age register (0x07) holds the gauge's estimate of cell health:
FullCapNom as a percentage of DesignCap, 1/256 % per LSB. The driver
does not expose it, and userspace cannot derive it: charge_full is
FullCAP, which is compensated for temperature and load and can exceed
the design capacity.

On a Samsung Galaxy Tab S7+ (MAX77705 gauge, handled as a MAX17047), Age
read 0x5eba (94.73 %) and FullCapNom/DesignCap was 8892/9385 mAh
(94.75 %). The vendor firmware reported 94 % health. charge_full /
charge_full_design was 101.7 %.

Report Age in whole percent as POWER_SUPPLY_PROP_STATE_OF_HEALTH,
clamped to 100: the ABI range is 0 to 100, and a new cell's learned
FullCapNom can exceed DesignCap. A gauge without current sensing runs
in voltage-only mode, where FullCapNom is not learned, so it does not
get the property: it goes at the end of the array with the two
current properties, which the no-current-sense descriptor leaves out.

Signed-off-by: Erik Peterson <emcp@enser.io>
---
 drivers/power/supply/max17042_battery.c | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/drivers/power/supply/max17042_battery.c b/drivers/power/supply/max17042_battery.c
index 9217942eb59d..6c7f53dc31fc 100644
--- a/drivers/power/supply/max17042_battery.c
+++ b/drivers/power/supply/max17042_battery.c
@@ -123,7 +123,8 @@ static enum power_supply_property max17042_battery_props[] = {
 	POWER_SUPPLY_PROP_SCOPE,
 	POWER_SUPPLY_PROP_TIME_TO_EMPTY_NOW,
 	POWER_SUPPLY_PROP_TIME_TO_FULL_NOW,
-	// these two have to be at the end on the list
+	// these three need current sensing and have to be at the end on the list
+	POWER_SUPPLY_PROP_STATE_OF_HEALTH,
 	POWER_SUPPLY_PROP_CURRENT_NOW,
 	POWER_SUPPLY_PROP_CURRENT_AVG,
 };
@@ -392,6 +393,14 @@ static int max17042_get_property(struct power_supply *psy,
 		do_div(data64, chip->r_sns);
 		val->intval = data64;
 		break;
+	case POWER_SUPPLY_PROP_STATE_OF_HEALTH:
+		/* Age is a percentage, 1/256 % per LSB. */
+		ret = regmap_read(map, MAX17042_Age, &data);
+		if (ret < 0)
+			return ret;
+
+		val->intval = min(data >> 8, 100U);
+		break;
 	case POWER_SUPPLY_PROP_CHARGE_NOW:
 		ret = regmap_read(map, MAX17042_RepCap, &data);
 		if (ret < 0)
@@ -1440,7 +1449,7 @@ static const struct power_supply_desc max17042_no_current_sense_psy_desc = {
 	.property_is_writeable	= max17042_property_is_writeable,
 	.init		= max17042_init_battery,
 	.properties	= max17042_battery_props,
-	.num_properties	= ARRAY_SIZE(max17042_battery_props) - 2,
+	.num_properties	= ARRAY_SIZE(max17042_battery_props) - 3,
 };
 
 static int max17042_probe(struct i2c_client *client, struct device *dev, int irq,

-- 
2.56.1


