Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798883257;
	b=fIMtl7yGr4qsWZY+Ar5OEM5z3RpDqk9J4+h2cogbNABwKxjglvL3D95TnCvFpfECLHKg
	 +QxZt9nb/X5ZHm68p4NlM5/YSOVH3dshIAqkKAXIN5gorw5bkPdu27uilALI0zfLB8gTZ
	 0posCDvGOoWminisRTC8jkBWfnNGkqix8ACfwC4zYe13c10j2qbI2J/+VUn2IdExn3Bks
	 RtA9nK1BnXkMunuozFjlW47S7OLaMHAYkawcWppGc+X7ubFH4w35kahjHaEkHTV2nCZbQ
	 M2lXQ4TgLTTainmBX3iQ9qtqM3XdiDxzpmb7j/OitAIPmFhBKX5ZYQvGlubkkqiBkEw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798883257;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=gIAtF6qmdWaPpw/S7JdqOqyDrUuJuGVoYR0YGeEVX8I=;
	b=aMX/lweEa5MEsQqW2O58PTY0j1OGdaD8zYjSc7bciTqeE/NCIZbqJVMbTg17Dq2C0H9m
	 XUYVo5vLotYrugocYcymd1yg9zR+L4I2f7t1vbYYWoBgND1fdv5ElgOd1gDd65IDgM5TR
	 MMaPWMX0/qpoDRl7e9h5rSjgl6C0qs4XMDy5yzUxw6oVKyn/3KmqxKx9+h7bsCO56D1X9
	 hvNW3mTHBqYCuNqu7e/m3v2lV3oWet8dq6QPsArGuWdvFdkUoWu1yYTxOV/1oPmiXV9kh
	 yBXbLmE/zBe7pSc/u60wnUQ9PvsIqH/dM5DvAiswRHmPruEsFBvCGWiEvhbyNLVOjqg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jb010wwP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E4F3606A31F;
	Sat,  2 Jan 2027 09:47:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jb010wwP
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798883256;
	b=XFiMm0rrsMUVtdy8JHbO+qt7CTvMjfAEjYclf7s28opBPwcD+PDqChCzArByQbgK56x7
	 u9nMzE0xFh1AveuhkM8ZTWKV0t6LqnIVciSQvt/ya3MCJevbYMRllSiwSkNRFVfbL7Qns
	 Q43DfEE4DJQ7JdZOLKoh/ReECTJtvxK8ePAscxTq1SkTXurqVbsk/XzxqPy9wF4h55NDn
	 fKrWhb/tBNwbu7G7o7rTYP3kr/T54MWVlqRuWOjueJ7S8g3eYYAb3jP2Hq8ax103CXGmK
	 lWpSDbRKMiw9yMbrNf1dtODhkljOmAnJ8WYX/sYFn4FRpdvl54IGyPYa+npLjZfKbkQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798883256;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=gIAtF6qmdWaPpw/S7JdqOqyDrUuJuGVoYR0YGeEVX8I=;
	b=HpN+Fcm1/7dAMT1YoJwVOzSiaQHOM3RFlcLQBGp+Q9VoBZVySQou4rGzJ0Y8+4kTGlrv
	 Cuf2MgsyPhGEfj9aAEz6fI+0lWqe5RTCxIzKwF/kzDnmWFLRqirG6aDF6EHC67Z9zHocX
	 RnLPbvD2zOjeq4ENCBtijALT9wl+c8f1Dt+6G7URmZb70YOox9gRVjwRTdpQyUS0M8oyU
	 9vcIVRVi8BL4yB0mCdZBUJhMh6UADTy8E+FPGF+Mo3pZXSdykBrUC/HlpkmGMozbje7bE
	 I1Jj/gqZ8Y8b/0F5ciMvnf9Tlkegv1SWsmtkS1dkCcDiG52WzcclzDTLZ0hN2K+Q0iQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 17B961F000C4;
	Sat,  2 Jan 2027 09:47:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798883256;
	bh=gIAtF6qmdWaPpw/S7JdqOqyDrUuJuGVoYR0YGeEVX8I=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=Jb010wwPETJAgweyGw41hG8m7CTGpio5zjwEc3sNVq5hlVNoq25ELtPiA6k3AxORE
	 UCQcNVeO/TQmuj8WpeGVMB0pA+KbieAlQD9Ja6whNpp4rPi+UDJPsQUDovWbl3Qg4c
	 +Vi/RBQ3sh1Z2CmAQnjiVPrMhyTVr7G4E4HuM0ocvK71sNaUQR+ehblsbNA7UrAoQG
	 MMm3Xw8gauOfCJqt9H9husz6218K/bbodMlN787McD9TA2h5YHfoXf/Qz59+ls3XLZ
	 dssGhwDS1xoE6iHCaH+fsQNaMcYx+CA1XWgenBiacmYM+jg8ttJyIxudm0iYGMc1RP
	 hiaYNVBUtc1+w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9F7A059505;
	Sat,  2 Jan 2027 09:47:35 +0000 (UTC)
From: Liangchuan Mi via B4 Relay <devnull+dev.miliangchuan.cn@kernel.org>
Date: Sat, 02 Jan 2027 17:47:32 +0800
Subject: [PATCH] thermal/drivers/mediatek/lvts: Fix golden temp bit offset
 for MT7987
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
Message-Id: <20270102-mt7987-golden-temp-v1-1-3ccb35602a3b@miliangchuan.cn>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/y2Oy27DIBBFf8Vi3YlgwHaxoqr/UWUxwDilCnZic
 BMpyr+HPFajI9175l5F5iVyFkNzFQv/xxznqYL6aIT/pWnPEENlgRJ7qSRCKr397GE/HwJPUDg
 dAVtGaRi71ihRi8eFx3h5Sn92L86r+2NfHqZ3YuHTWr+VV0w4ygx+TimWoQk0auoCW/K+c4pQW
 WsxGI1kNbuWesNStvqhSpwzPWcOzbau7KRWWK/ReqOttAgKDnFaL9/jGc7sNoG/xO52uwPbXdT
 G+gAAAA==
X-Change-ID: 20270102-mt7987-golden-temp-25e204e26541
To: "Rafael J. Wysocki" <rafael@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 Frank Wunderlich <frank-w@public-files.de>, 
 Daniel Golle <daniel@makrotopia.org>, Laura Nao <laura.nao@collabora.com>, 
 Liangchuan Mi <dev@miliangchuan.cn>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798883254; l=3602;
 i=dev@miliangchuan.cn; s=20270101; h=from:subject:message-id;
 bh=1Z1pOcOxryIuBp1wiYU19z+rW1aR8aTPqzy5xdZQPac=;
 b=pXi38WaeKFwwxnE+0GCLAPp63oSptcgvpCTL5wTD1BklJr2OnbCJC3G158uKgd2l3HYMzsGa8
 mQhrmoYYBmAAKchfNvSCosmzjlE7L3259V3V8HicNK/hKlvoJqHU0Y3
X-Developer-Key: i=dev@miliangchuan.cn; a=ed25519;
 pk=+9Yjm0wuDRgNIPif15kZBhzWU2hx206ikhmnzqqKqYI=
X-Endpoint-Received: by B4 Relay for dev@miliangchuan.cn/20270101 with
 auth_id=2073
X-Original-From: Liangchuan Mi <dev@miliangchuan.cn>
Reply-To: dev@miliangchuan.cn
Content-Transfer-Encoding: 7bit

From: Liangchuan Mi <dev@miliangchuan.cn>

The driver takes the golden temperature from the first 32-bit word of
the factory calibration data. For MT7987 the bit offset is set to 32,
which is past the end of that word, as it only has bits 0 to 31. C does
not define what happens when a 32-bit value is shifted by 32 bits. I
tested this on my MT7987B and got 0. The driver takes 0 to mean that the
chip has no calibration data, so it uses the default values instead.

I searched online and found that MediaTek's own 5.4 driver reads the
golden temperature from bits 24 to 31. See the link below for the code.
Set the offset to 24, the same as for MT7988.

On this MT7987B router the first word is 0x3c000000, so the golden
temperature value is 60. With an offset of 32, the driver prints "fake
golden temp=50", which means that it uses the default value. In my tests
at idle, the CPU reads about 4 degrees Celsius lower with 32 than with
24, and the 2.5G PHY reads about 3 degrees lower.

I tested the latest driver from the thermal tree together with Frank
Wunderlich's patch for the missing MT7987 fields. It was built as a
module and loaded on a 6.12 system. It was not tested on a full new
kernel.

An AI coding assistant found the bug, drafted the fix and ran the tests.
I reviewed the fix line by line. I wrote this commit message in Chinese.
An AI assistant translated it into English, and I checked every line of
the translation.

Fixes: 78c24e67d6f8 ("thermal/drivers/mediatek/lvts_thermal: Add mt7987 support")
Link: https://github.com/mediatek/mtk-openwrt-feeds/blob/01ca3d000fcf588d1ffd22778c64794080cfd26b/21.02/files/target/linux/mediatek/files-5.4/drivers/thermal/mediatek/soc_temp_lvts.c#L1673
Signed-off-by: Liangchuan Mi <dev@miliangchuan.cn>
---
This patch applies on top of Frank Wunderlich's v2:
https://lore.kernel.org/r/20260312202433.39092-1-linux@fw-web.de

His patch adds the missing conversion callbacks and the number of
calibration bytes. I tested his patch on my MT7987B router, and the
driver does not crash. Without it, this change has no benefit on its
own, and reading the temperature still crashes the kernel.

MediaTek's own 5.4 driver and the OpenWrt patch that adds MT7987 support
to my 6.12 kernel both read the golden temperature starting from bit 24.
Mainline has 32, so I believe that it should be 24.

The code that reads the golden temperature is shared by all chips that
this driver supports. It has not changed in mainline since 6.12, and my
test already used the latest driver. So I do not expect a different
result on a newer kernel.
---
 drivers/thermal/mediatek/lvts_thermal.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/thermal/mediatek/lvts_thermal.c b/drivers/thermal/mediatek/lvts_thermal.c
index 5c5c63e65..75c9060a8 100644
--- a/drivers/thermal/mediatek/lvts_thermal.c
+++ b/drivers/thermal/mediatek/lvts_thermal.c
@@ -2101,7 +2101,7 @@ static const struct lvts_data mt7987_lvts_ap_data = {
 	.num_init_cmd	= ARRAY_SIZE(mt7987_init_cmds),
 	.temp_factor	= LVTS_COEFF_A_MT7987,
 	.temp_offset	= LVTS_COEFF_B_MT7987,
-	.gt_calib_bit_offset = 32,
+	.gt_calib_bit_offset = 24,
 	.def_calibration = 19380,
 	.num_cal_offsets = LVTS_NUM_CAL_OFFSETS_MT7988,
 	.ops = &lvts_platform_ops_mt7988,

---
base-commit: daf3a6de9acc6b1a219992d432a93eb5a74e0053
change-id: 20270102-mt7987-golden-temp-25e204e26541
prerequisite-message-id: <20260312202433.39092-1-linux@fw-web.de>
prerequisite-patch-id: a32a28633d7ed7de4361993b7cf75d3e4f533a0a

Best regards,
--  
Liangchuan Mi <dev@miliangchuan.cn>


