Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903840;
	b=1aLmCV0m82nArWKpxwEMxVSWE/117lZ4V9Uosr5uHKzySNNDYaHzgoBqvtU7hdACWZnz
	 T2aNijtng7gf8d4swMPqit7wM26wTH/n5aYJ0sggx/vLD7W6m0TDYujEANESzxSaAlxKJ
	 NoAVxv1lyLI6dMutblBGn4JPSf5aaDfzu/8pDvDngS34oDotA7rxiNXEcgvQQr8BdCUW9
	 LpR/uPe3Jz/x/7BCSK1SMCDifTAMl60XTmRqk+miX3DY6AGg/f2VYaoWRweD52CtmjJot
	 lN+h8GdT3KqaDz9LyEk1IQFpTi/W9DnO9njBxyvLS1zFatkDmktB0uFDCdIzl+FfTsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903840;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=SWq73iens5pyWHah1qZ7RBzUVh7Gm5xEDAdtHhJ0V7g=;
	b=quRQLKNaHFeDJCNG5Tu46m5pa7QRm3ly8+jc8cNfHNbVhmf4Kk7rIW/+PJB7h4HlEj6U
	 d8S3YUQ2nlicKomLePHsw9O2+DJUhOtQaQLjpZgyfz0o6SIu0nQiAECK3rkX6b2U7c22W
	 5pQiNXBwvozQYgoRMpgvEvlJr1NKtyhnEGXXEBDBkZsOemfRtdaiFHoODQhZISM9KvvhQ
	 /0DxlRszeA0KQmrbzprk8COek9U4JC8CPm6KYvjaMxM/XgA/SAE/Nd6VvwwsFU0j7j7Dl
	 +MnuizSyQG50mCtYq2Ak7mo4KZpZm+YrbZjMIdU5Y4eyTL5V+TYQXNH724zBJtTTg8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=Jpe2zfLb;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=cadPAHr2;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C72D360A261A
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 11:57:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C72D360A261A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=Jpe2zfLb;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=cadPAHr2
Date: Thu, 10 Dec 2026 11:57:16 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796903838;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=SWq73iens5pyWHah1qZ7RBzUVh7Gm5xEDAdtHhJ0V7g=;
	b=Jpe2zfLb1bGy7fSkyrHA/fIwM8qu0yK8mBupTDVe4hOV65ChnFgeAJZmKYDxp/FE+KyZWA
	l1Q8rqpybEZ3hxEpCuOc35mOPmgzB8BxXsMJ4HQ1bVeFr6HtrUhk8wNE1fjnB3sEZ9hDKW
	NSf5fz8ZhDgaRvh11xtCVSijEeUR6yMRIy+FGJf1m60T/r6ZmU2Yi9DBT6akAGZshrdch9
	JK3IxNYpbtIxvbIMgok3tRb+kYitbJPmfuvESlxsf98gCID+W9kyharP0apedpt4fRfxdD
	Gz6y3mR996DHJUcmZ8WFV6rH49ytZ4uwZ8DrB34Pwe238ti8T9Go+0V1poL74A==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796903838;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=SWq73iens5pyWHah1qZ7RBzUVh7Gm5xEDAdtHhJ0V7g=;
	b=cadPAHr2ALe0dGIaY6BdjLJ5yEgWPqGQVvnWXwqDrSG38UXwh4CmsyYh6VA4kYfVwo/QwC
	Ezmp5jvE3yPh9CAA==
From: "thermal-bot for Ilia Snezhkov" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] thermal/drivers/mediatek/lvts: Write
 LVTS_CALSCALE in lvts_ctrl_configure()
Cc: Ilia Snezhkov <iasnezhkov@gmail.com>,
 Daniel Lezcano <daniel.lezcano@kernel.org>
In-Reply-To: <20261203021956.43607-2-iasnezhkov@gmail.com>
References: <20261203021956.43607-2-iasnezhkov@gmail.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179690383676.2286038.13353217353595480771.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     73d70f52d36ac838aca5f2c7607e80cde75ffaac
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//73d70f52d36ac838aca5f2c7607e80cde75ffaac
Author:        Ilia Snezhkov <iasnezhkov@gmail.com>
AuthorDate:    Thu, 03 Dec 2026 02:19:57=20
Committer:     Daniel Lezcano <daniel.lezcano@kernel.org>
CommitterDate: Wed, 09 Dec 2026 16:39:38 +01:00

thermal/drivers/mediatek/lvts: Write LVTS_CALSCALE in lvts_ctrl_configure()

lvts_ctrl_configure() assigns 0x300 and LVTS_CALSCALE_CONF (0x300) to
the local variable `value`, then immediately overwrites `value` with
the LVTS_MSRCTL0 filter setting without ever writing LVTS_CALSCALE
(0x0048).

Remove the dead duplicate assignment and write LVTS_CALSCALE_CONF to
LVTS_CALSCALE(lvts_ctrl->base), matching the comment above it and
MediaTek's downstream initialization sequence.

Fixes: f5f633b18234 ("thermal/drivers/mediatek: Add the Low Voltage Thermal S=
ensor driver")
Signed-off-by: Ilia Snezhkov <iasnezhkov@gmail.com>
Signed-off-by: Daniel Lezcano <daniel.lezcano@kernel.org>
Link: https://patch.msgid.link/20261203021956.43607-2-iasnezhkov@gmail.com
---
 drivers/thermal/mediatek/lvts_thermal.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/thermal/mediatek/lvts_thermal.c b/drivers/thermal/mediat=
ek/lvts_thermal.c
index 350fffd..e034c6c 100644
--- a/drivers/thermal/mediatek/lvts_thermal.c
+++ b/drivers/thermal/mediatek/lvts_thermal.c
@@ -1197,8 +1197,8 @@ static int lvts_ctrl_configure(struct device *dev, stru=
ct lvts_ctrl *lvts_ctrl)
 	/*
 	 * LVTS_CALSCALE : ADC voltage round
 	 */
-	value =3D 0x300;
 	value =3D LVTS_CALSCALE_CONF;
+	writel(value, LVTS_CALSCALE(lvts_ctrl->base));
=20
 	/*
 	 * LVTS_MSRCTL0 : Sensor filtering strategy
