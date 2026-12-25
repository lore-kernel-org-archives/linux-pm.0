Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798222472;
	b=cmaGQJqcV5pjn16O/avRxyCvzpxfUKI4BgDfCpBvIkBRCgsSY+tAlFCec2jil5csBM2/
	 1y5pgDKBjx+Tw5dAI/dlxUQ9XuRS/atSwdheyni4xlJHtSIyyIIVm75SAn1c9iLv/LjhN
	 hmetGCHNMDyP8etllHQN2RnSjabCs+0W2qV3QG8YJQcBpJYdSTyPI5H3x1FbU5cCK+Xfk
	 KmRmksSWXmmPHatlMFihytR66ZFYxy0mZSWCQ+QbTlzLnHAxdLXYh2ZcO2CweLyMgetFw
	 pZELz/JrVPH2UxPj9yZ0CWqnXNGGodYI7nGb2NI+ujqZFUBuAGyWcvMMz4gCvkDhdWw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798222472;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=lenOuMxYrIwFFQRiCSQON6LCl4PBdDyhr9vGLRG72DY=;
	b=jN8NZUbjz6lFW5Akhr8QjjqxdgxH3sYy5xOOx6IDPe6jGi5rpa4s7z4ku0D7a9mAKmie
	 ZKx2Z/H7HyVq0ytF/1AvmZij8gXZjUo2XLYQuPCOZGWaBpF0dsAgW7RuyaZzzJXK1cdDQ
	 d9xh7wiO7Ww28xZ/1qnWocKkfQPRpMxNmFHBoI9MSgmUP97mXxB1Z8zjJ43yN1nTEk/ae
	 yK6mzRMvHviTvTYwkzWOxoBaS9WSoOvlLguilF0g6rmO2igkKg937UJkV5wY75hv9Jd13
	 6J5WhJSvnXmBQKfietPSIaoGw5LdPWVe1Ap8SqhAtALhKAOSL2JV1s3ZnpSSrdxxOdQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ltko78Wb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6E36606A31A
	for <linux-pm@vger.kernel.org>; Fri, 25 Dec 2026 18:14:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ltko78Wb
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798222471;
	b=W58o1ZQLv/wrH65UuPpNOzQ9N1o0e/J4YZx90PlzPMRHGPVDP8OKTPire3QcOuWfMlJ0
	 kbMOmWjcvz2+707BEN9c2IylFDNDmkF4VZaCTJagJG2uhFdMBGA9PftfwN0hZw7p8n5S9
	 7l9Y1QUzpTFJHKlBAC7va7vgaQcAaylZ9iueKmhFyBwOveKHpKLO2tR09Yp6iHNrVZUaE
	 R3hA6aiZmGzyvxK4OkNjvVr3LUd2PcVpMD+dinH7DBjkmx+G5LyhNH6lfOyDw0/y8KB8F
	 7i6MagdFIb8FJQrTrnNjszetLrwd41Pm3zWv7+rkQ92sZK5WM+NHgrmDrO0q2qOp6Sw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798222471;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=lenOuMxYrIwFFQRiCSQON6LCl4PBdDyhr9vGLRG72DY=;
	b=ycMUnR6zsNMnarVWpk9Xdwa5VmSV2S6JvI1VvULmHv6RiGOmfy4y4M2sVYMVjBEmm6UZ
	 8U04aa50RUxaq8C5ENL5DYgWvfwWjrz3RHABHfrU3sT73h/RD3JpskkHyEIEhTLlkWNdd
	 +uQk8jLxwR7EVCtjbT3PsArLguMle6vfWmOJ3mcHJQT+GiRE06r2535sJcKyAb0ceuJ9m
	 80yKt64pN5nCWpv5UIGm6CEsqJeGslwQS38aGEuLUYMtgPr2EdbyMvvjiDIUGY71bhCjS
	 xCC+lH6dpvAdLFbfpkN4SHnLHoS5pZAOgHSXNaIYsXJJxoHSA237AU3/hwqVsj0psCA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4EF1A1F000D9;
	Fri, 25 Dec 2026 18:14:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798222471;
	bh=lenOuMxYrIwFFQRiCSQON6LCl4PBdDyhr9vGLRG72DY=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=Ltko78WbcplByCyCw/V3rTNcS5dYRhebc0hesWTS2j1uv/b8xZDNPxKt6V2gO0zXM
	 mjRl7Lqx0DK1GFZPjlnQ2DW9OnGvwPypF6lBDsJE0hRq5N2iFTc94cjfSxYFkylDpb
	 8aW4y6JCIPEiXFyIk82OevVMYLPY6rZCSPC0ZB66EH5if3l7NZzf2QsYE2pSJZ4qYF
	 YxBpmFLAH7jZgTBEG1OfLBINu9NMOdTEa9M11ThIhUgm6ditRzsh9ZwBLkgsDDNxfa
	 7omTlrNlI5Wc6E94PygnYTNq//++LCxMda46kirqRPGQ6105Vjrns55aF67RNTGDg5
	 9f9Jh8WrrppqQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A347C57A28;
	Fri, 25 Dec 2026 18:14:30 +0000 (UTC)
From: Haipeng Lin via B4 Relay <devnull+jimmie.lin.gmail.com@kernel.org>
Date: Fri, 25 Dec 2026 13:14:20 -0500
Subject: [PATCH] power: supply: mm8013: fix current_now sign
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
Message-Id: <20261225-b4-mm8013-current-sign-v1-1-2755761a917b@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x3MQQ5AMBBA0avIrE1iqkRcRSxaBrNQMkUk4u4ay
 7f4/4HIKhyhzR5QviTKFhIoz2BYXJgZZUwGU5iajKnQW1zXpqASh1OVw4FR5oCls7Ym5z1bghT
 vypPc/7jr3/cDrCoCr2gAAAA=
X-Change-ID: 20261225-b4-mm8013-current-sign-3a4461abbe41
To: Konrad Dybcio <konradybcio@kernel.org>, 
 Sebastian Reichel <sre@kernel.org>
Cc: Sebastian Reichel <sebastian.reichel@collabora.com>, 
 linux-pm@vger.kernel.org, Haipeng Lin <jimmie.lin@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798222470; l=2082;
 i=jimmie.lin@gmail.com; s=20261011; h=from:subject:message-id;
 bh=nuK0p+FiK00suKZ3/S2ik4ZUKgBAYIpgBp5sgQA2xxo=;
 b=WdCPxRn3C3MGZfAKKAcJ8ECEE42o5hlcLjbGQrqGiqR/KaO6tsiBU7/igg3KVexHZP482KBIe
 lEZRcMXFChdDXlhYVMG8T4uTSvrZ2t3mB9IVX0r7G4d12wJ7EHSXZb6
X-Developer-Key: i=jimmie.lin@gmail.com; a=ed25519;
 pk=3KDRF1RQ/9A7ZUVTdRVEZnVrGltdmq1bRocsOYeXezI=
X-Endpoint-Received: by B4 Relay for jimmie.lin@gmail.com/20261011 with
 auth_id=1164
X-Original-From: Haipeng Lin <jimmie.lin@gmail.com>
Reply-To: jimmie.lin@gmail.com
Content-Transfer-Encoding: 7bit

From: Haipeng Lin <jimmie.lin@gmail.com>

The MM8013 driver has the wrong current_now convention instead of using
negative values while discharging and positive values while charging
(per Documentation/ABI/testing/sysfs-class-power)

This was likely carried over from the Qualcomm downstream Android
driver it was adapted from.

The MM8013's AverageCurrent register 0x14 already uses the right sign
convention, so drop the negation in the driver when reporting
POWER_SUPPLY_PROP_CURRENT_NOW.

Tested on Moto Pad 2026 where 0x14 read -179 mA while discharging.

Fixes: c75f4bf6800b ("power: supply: Introduce MM8013 fuel gauge driver")
Signed-off-by: Haipeng Lin <jimmie.lin@gmail.com>
---
The MM8013 driver appears to have a wrong negation for AverageCurrent
that may have been carried from the downstream Android driver that it
was adapted from, leading to current_now reporting positive while
discharging and negative while charging, because userspace e.g. UPower
treats a negative current_now on a non-full battery as discharging
regardless of the status property.

Drop the negation when reporting POWER_SUPPLY_PROP_CURRENT_NOW. 

POWER_SUPPLY_PROP_CURRENT_MAX does not need a fix, as MaxLoadCurrent 
(0x1e) records a discharge current and reads negative.

Tested on Moto Pad 2026 on a downstream kernel based on 7.4.0-rc1.
---
 drivers/power/supply/mm8013.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/power/supply/mm8013.c b/drivers/power/supply/mm8013.c
index a8d4416e857f..0358f5c25df2 100644
--- a/drivers/power/supply/mm8013.c
+++ b/drivers/power/supply/mm8013.c
@@ -135,7 +135,7 @@ static int mm8013_get_property(struct power_supply *psy,
 		if (ret < 0)
 			return ret;
 
-		val->intval = -1000 * (s16)regval;
+		val->intval = 1000 * (s16)regval;
 		break;
 	case POWER_SUPPLY_PROP_CYCLE_COUNT:
 		ret = regmap_read(chip->regmap, REG_CYCLE_COUNT, &regval);

---
base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
change-id: 20261225-b4-mm8013-current-sign-3a4461abbe41

Best regards,
-- 
Haipeng Lin <jimmie.lin@gmail.com>


