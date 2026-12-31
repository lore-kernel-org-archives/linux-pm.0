Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.155
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798728146;
	b=oKy3ot2I8tF5/Fg1rU2EehdBGJuNROPnQ6QVAN1dpE9ACk4kUMmdrxUhcpaExQGC/Ery
	 h/VcEWNyRstgtkZdQpDIrvBmj9DeBen3bI1FuNc4BffGWMlfXgsfBOQowUFmr+S8KtJm8
	 Rb/uXnk25J16lIojh7OiOyWWR39fEkM4pZ9WmyXs0GLAKNL/z4UpgOXPANb4pH6CO03tz
	 2kS4jOR2+2haVdfsnkBqCWWfW1cJ392/xrGLIRlY6UP94wKwhTIl1jQOhJIJ6i0Zj6ARV
	 oq9LiXgkhq20qnlcfZBPtwwdWdg68A0bcaRWD0cTKdiZ5syuU1BFLL5QCPdXJMrsqQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798728146;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VkNdArEz2WRH0VqG5QNAP2HY11qPYcLPZSt8sW1jY8Q=;
	b=xsCUSJqnjn9mqbFWiKXPivXyzowbCowdf4QVdQWTWe+PCq67X95iwD6wS43IRR2B5jff
	 CyA0qgrfXWdKj3nQzh/nWRa+ETzWxyTLSH28DTS5fkohOOmM1k7GIA2M04dcrepqfPImf
	 QsJSMjCWbniAZW1+U/HuZi99QjT7KPHRkC+T6NAem9ickSJI0luAoh73AHz9puN3GvLFQ
	 kz0c9johuUHbIa5Sb1f9nM/zYRIJUgmQ/s5hvfFImlXmM5bKh5xedxNl60Ho0MHdHqEic
	 zidd4p4UQKC61AVYcwITZ04YYWDPE0NpjxWh3tz1yUN8LaytHGmDR2q5nmFPe8btH0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=astier.eu;
	spf=pass smtp.mailfrom=astier.eu;
	dkim=pass header.d=astier.eu header.i=@astier.eu header.a=rsa-sha256 header.s=fm1 header.b=nANld5Ug;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=sFMJgS2z;
	arc=none smtp.remote-ip=202.12.124.155
Received: from fhigh-b4-smtp.messagingengine.com (fhigh-b4-smtp.messagingengine.com [202.12.124.155])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68091606A31F
	for <linux-pm@vger.kernel.org>; Thu, 31 Dec 2026 14:42:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68091606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=astier.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=astier.eu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=astier.eu header.i=@astier.eu header.a=rsa-sha256 header.s=fm1 header.b=nANld5Ug;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=sFMJgS2z
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfhigh.stl.internal (Postfix) with ESMTP id D0A167A00E9
	for <linux-pm@vger.kernel.org>; Thu, 31 Dec 2026 09:42:25 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-10.internal (MEProxy); Thu, 31 Dec 2026 09:42:25 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=astier.eu; h=cc
	:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to; s=fm1; t=1798728143; x=1798814543; bh=VkNdArEz2WRH0VqG5QNAP
	2HY11qPYcLPZSt8sW1jY8Q=; b=nANld5Ug1sHMUpYGJp/cmPSZfuONLFokoVwfZ
	W+VKUJZgK2S7uaSX1plHGkW/LPGqQVV+Xi40V/gPeJS8CABiJQzhI89yTYlvTexB
	IGFenjJTKMkH5qRbQWOZ/gs7VShCr5CxugWmsVmcbS0whojSnnjGTjPjfJJ7vatY
	wPE4f4Q2rKKuWbRx505aHesefOFxYI0zXnOMyLK5AjnFEO0fTQ9y1f23J0Mpdct7
	r18Ohp+cEw2LHbZDWW4PpD9pIlXW83M1hvAKN0WfDJ0b90Q8H0teWyrNEaCY8Lfw
	4skqzL+R2zAaogDWP6dwpKknAYMzauu4iuZwEWZMe/LQobVgA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1798728143; x=1798814543; bh=VkNdArEz2WRH0VqG5QNAP2HY11qPYcLPZSt
	8sW1jY8Q=; b=sFMJgS2ztKo4RxlsI1HauW/UcPMKyfpxSWiYdObqORBi72is3X9
	3VKoAg5s1g2MwIFEEliBtSjs6yZZas3EPHBAL3OoIZSLFBJ+yvzzbHKUdL5py8xy
	Sz+lGJ+liT1eTRpK1fZ9ABH4Z2qu6QHx1vTIQsQk91rB3OkER0ArDr9mNrcx0XMa
	B7KO07eCvVh8+AaXHUrW9EF+mTEY+7AtC6KAwoCgai3DLca6lk6vmZo71V1RnNlf
	y0dL0tAOSXlomMTsWqODIoLvbYwHP7c9lQvjGVkYMX/t7QKd2gl26WbMYeW5jJ+n
	Nm1PKq+oW7TEbAWX/usqq0/bCTqCDL2mzog==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=astier.eu a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798728143; d=astier.eu;
	mf=PGFuaXNzZUBhc3RpZXIuZXU+;
	rt=PGxpbnV4LXBtQHZnZXIua2VybmVsLm9yZz4=;
	s=fm1:rsa-sha256:KnYszhTBMWrk/+4jNhI3RJpgv5ikxzr55iy1uDQpAzFFiD/
	SEpPs63gEPFymczklH9KpTf4hoJRyuFvwNtP6cGqg80ABupi1jpscZw1ac9pflBs
	rhShskAXLAYMy44VSun+02O9rqh/GmJuuFDA5FrMy3dleXHFgkc4QTE+MEUfPspP
	CF5GZrGYbNy7VMLcH7MoOrV3uEILNInAUbPtvF4ROu38POdzo9vvlcPx7LKXNe34
	bPfD5GwnEIhNQ5L0u3SKkCfG1H2yFssHxtXe7cyq7J4cq4iL3fgbQvlF/yXym60U
	cqDJEwuD8DLOScQe1h+SGGYE965e89sFCzCxLag==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=9;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:s8uNRmlGb7QLPXFwO3oQySfuSdsy4Jqxz56/lqinPts=:vCVMv6rxcI3hee86Bfg2MOkGpZCL26xQMtZA5rbblx0=;
X-ME-Sender: <xms:z2k2awVC2zLV6WD9G2oexn_ZEH4IVcpQ6ZUpy0RPGbBj7_TUQ-TGWw>
    <xme:z2k2a1BQ6eh5vE7c98HQOXTMGAsnNXwI3NvAwtdnfQReB4-7Zl47bv5AVJIyEeLxN
    aRJ-ue5kEhqR-L1C56vqUZIhfpF7o5Ubd-HhdETMAClpIoB8SGKBiV->
X-ME-Received: <xmr:z2k2a1EORvx4fGJig2KHLIgXceyAOi3r35n8BaH-Nv4RSkWGd1inRLmdzX6i74VGrQEylu9FKzh8ZIOlxH9oXQ>
X-ME-Proxy-Cause: dmFkZTEIHjqADzXMR6yIEWo+HTSJ1BnLsmABzzvN3FVkyAndq68M4uKNeyRORP644GTojK
    GtHPKiyATLJhRrll5bWddjVU0SMiGCTPHg7eqIWh8jB3GygIBXgRggH4ZrPJS6JymdOge5
    0PMTxzU/VrwzHOuW6TOwgb9iC9aY1sWVIAKAqkFvYMUV8YrNN9K7ONY3Nl3GtmRjFgb7e9
    QpjeWQc/GvWj0cZinSq6JKTTYYdT5DG3pREtpPLE4VumQbDPHyg9Tpg3JVlLq06Wq0Xk6v
    VOiaS7phwnjvHjfi5w+x8SMfE6KuDSPz1/k+YgV3r9ijrgqzHTAgFFbMoGvFRssTwTXAYT
    IQtgKtM5/+qHsV+4D04pFR3bc+fE+yxdj0oRsblW4vanwL14dPicEmeErwMpBVZtkAJtPe
    KBbLmomQupFFmn+kiB1GT16HxmK3sqtme5DbnPXg1wQ96WNjtr6qDeEiyAMwbBg8LZcxj+
    U+xR4ocr9mF9Krqwo9k9k5UH5z9E5dWduPJnk53KQG3IBQSoMW+RIsQwwLTgStr1FMZFQJ
    ADVZU/syfWvhFyzsD2MvTTio58cwUsMGMYZ/sCtLygp22w0+kltKXSkevjCxzWoeeO5Fwi
    aGURK5ZDwpRoKwNh4clzUNMeDcrpRTyKWKgTxhStBZW9MsUJCWk7Z7JS2Nqw
X-ME-Proxy: <xmx:z2k2a27FKEMK2vcLdlz3DnbM6OlT0Mapn83OVYvdMpqfSH5p4nkZlA>
    <xmx:z2k2a7kcyxJ6s0_xIDYUaAJ_t4WeOLZFIYfDDaxEJE8eqrtHk4rxLw>
    <xmx:z2k2ax5ySpVc3qI1e6xrZmS9lnP_mArQKwuwRYQQ3h0mpbgKHf4DMw>
    <xmx:z2k2a8Ri_wYl5aJpUw760cEcPP_9TPYihKDy-pXFPA2AoDucj_jBvQ>
    <xmx:z2k2axDLYvUBwaWWBEMa7L4ihq4fg5pqxL3tVlFFRi5RFnTp8Z0FS43m>
Feedback-ID: iccec46d4:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 31 Dec 2026 09:42:22 -0500 (EST)
From: Anisse Astier <anisse@astier.eu>
To: Sven Peter <sven@kernel.org>,
	Janne Grunau <j@jannau.net>,
	Neal Gompa <neal@gompa.dev>,
	Sebastian Reichel <sre@kernel.org>
Cc: Satya Benson <satya@benson.earth>,
	Anisse Astier <anisse@astier.eu>,
	asahi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-pm@vger.kernel.org
Subject: [PATCH] power: supply: macsmc-power: fix unit of charge counter
Date: Thu, 31 Dec 2026 15:42:16 +0100
Message-ID: <20261231144217.67479-1-anisse@astier.eu>
X-Mailer: git-send-email 2.98.0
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

This unit seems to be in mA/s and not uAh, as it should be in kernel
uapi.

This can be seen easily with a simple test:

    cat /sys/class/power_supply/macsmc-battery{capacity,charge_counter}

With 70 minutes of discharge (sleeping, mostly), I lose about 2% of
battery capacity, and charge_counter reduces by "333170"; if it were
mAh, it would mean I have a ~16Ah battery, while the current charge_full
of my battery is 4.2Ah. As mA/s, I get an estimated battery size of
4.6Ah instead (FYI: design size 5.1 Ah according to charge_full_design).

On a charge cycle of 10 minutes, I see capacity increasing by 10% and
"charge_counter" by "1591643"; and I get the same result: ~15.9Ah
battery as uAh, and ~4.4Ah as mA/s.

After this patch, the reported unit is now coherent with document kernel
uapi.

Signed-off-by: Anisse Astier <anisse@astier.eu>
---
Before I sent this I did a bit of research and found that other people
had independently discovered this previously, but did not submit it:

https://github.com/aurora-silicon/linux/commit/583391ef8579446787a391a22fbbbcc994ea7e4d

Adding the author in Cc: as a courtesy.

---
 drivers/power/supply/macsmc-power.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/power/supply/macsmc-power.c b/drivers/power/supply/macsmc-power.c
index ad2c4dea0334..142ce173af65 100644
--- a/drivers/power/supply/macsmc-power.c
+++ b/drivers/power/supply/macsmc-power.c
@@ -442,7 +442,7 @@ static int macsmc_battery_get_property(struct power_supply *psy,
 		break;
 	case POWER_SUPPLY_PROP_CHARGE_COUNTER:
 		ret = apple_smc_read_s64(power->smc, SMC_KEY(BAAC), &vs64);
-		val->intval = vs64;
+		val->intval = vs64 * 5 / 18; /* mA/s to uAh */
 		break;
 	case POWER_SUPPLY_PROP_CYCLE_COUNT:
 		ret = apple_smc_read_u16(power->smc, SMC_KEY(B0CT), &vu16);
-- 
2.98.0

