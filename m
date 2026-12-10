Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903872;
	b=s7Wj3KM+kPmn+/h1IEo2l0yT0Fx3EKpHElrc4iei0LTtftii1Ao4Xi6ImTAKHv4L9Mqn
	 WHvoFzpPHbzHPfu3SDpi16nlgn8GI2a7Ir07TPCk+wiJ+rFMSHCBf63C9to8rPIbpy/+w
	 aXMURy2mwH2f2H85ouf+08ZIJzf+4jya7vgIvV9p/RSaHErN8pEWICxxOC/7P+JRjKBG6
	 fBN0MH62QASpEIhSFq+SwuDAt3JLiFhhw9t0CQ7tkQVfelbJAYw56cWEPgPPILmiWd2NF
	 VYwqcfTi61jeekV8mWL8w0YR6pfcg8q+SFtfiKF2Ifq9jj4I/CAj22Sgc6FCyYHUfAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903872;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=GaMw/CcbRIiZy69Eev4V+L4/rkpqLbC4foEAmoUd348=;
	b=o88i9sopjPH2082rV1gSMJMd6wdQ/bfh1+ijQriX+ITOxtxWH+7mHyjc5g7Y+idRlYfZ
	 VOBTQGxXyL0j1wpoz+qbIl39yBe/UVD3Mppzdy2/KQAe2I1+E0bj40+teARldGzLVN3nO
	 EQFdGp1i+ozoR1rIW/NTYztbdpocP02vxpRZHAAWTpJ27WCTGoQ+QU63CEgC4rvQY88oI
	 wM3us1/QJe5q22/RSUOJJyWpxPwq6Lw47P5Zl4UDYmH0DgvXdMK+7OvO2GA6CUgZGoMcb
	 B7wZd2p+E9rStarTpLQa6Q/VC5Ha/kqIUi//uWzI5BBgBZwkawHMvRt4KFnv0jSue3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=cY3gVOsN;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=oNi766dh;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A53CA606A681
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 11:57:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A53CA606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=cY3gVOsN;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=oNi766dh
Date: Thu, 10 Dec 2026 11:57:48 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796903869;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=GaMw/CcbRIiZy69Eev4V+L4/rkpqLbC4foEAmoUd348=;
	b=cY3gVOsNSCPKAjFs0QfDoGQ1Mr6xgZXyz42JKHXyBtGaL9nUr9mZWcv1o6rERb7TxKHNdm
	24+gvJ5xrdOy4016ja2m6v1sbQ8pbPniN1UpFxlw2UkFWBTeLObZazGNubjX0KEnLebJ0z
	KoB9o9DbvL0rP1h0KD86Ur0JR0RVC/nmqsqA30jsKs5jj6w0dkkSj3qv1YD6cMtGSWhxI9
	Wihzr+WimRiajFh/VoF26Wqwywm+jmzsm3s8y5U+FnFZE2SKg9gyNJlMSG6W9gZL6bHjXg
	KcrvfhTSgz01pGzihS/oCAubGykh1nrNLwUnGQrHVcgH9R/wBWzlLrJHlzRbqA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796903869;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=GaMw/CcbRIiZy69Eev4V+L4/rkpqLbC4foEAmoUd348=;
	b=oNi766dhbJBSzrdEHveLA/+O1WpDjj7VF+OxfkLmQEIM60SIhfWVrBVYp18gsMKxOjo3GQ
	Jhd5TAcpy9GBzdAg==
From: "thermal-bot for Tudor Ambarus" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] thermal/drivers/samsung: acpm-tmu:
 Disable IRQ across system suspend/resume
Cc: Sashiko <sashiko-bot@kernel.org>, Tudor Ambarus <tudor.ambarus@linaro.org>,
 Daniel Lezcano <daniel.lezcano@kernel.org>
In-Reply-To: <20261026-acpm-tmu-fixes-v1-4-0637431b7268@linaro.org>
References: <20261026-acpm-tmu-fixes-v1-4-0637431b7268@linaro.org>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179690386816.2286038.13895728815012507374.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     279b713d1413a41c0fa1265778318a84b06b21b9
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//279b713d1413a41c0fa1265778318a84b06b21b9
Author:        Tudor Ambarus <tudor.ambarus@linaro.org>
AuthorDate:    Mon, 26 Oct 2026 16:01:21=20
Committer:     Daniel Lezcano <daniel.lezcano@kernel.org>
CommitterDate: Wed, 09 Dec 2026 15:18:05 +01:00

thermal/drivers/samsung: acpm-tmu: Disable IRQ across system suspend/resume

The PM core masks device IRQs in dpm_suspend_noirq() and unmasks them in
dpm_resume_noirq(), leaving the TMU interrupt enabled after
acpm_tmu_suspend() and before acpm_tmu_resume() while runtime PM is
disabled and PCLK is gated:

1. If acpm_tmu_thread_fn() runs in that window,
   pm_runtime_resume_and_get() fails with -EACCES and returns IRQ_NONE
   without clearing the level-high hardware interrupt, triggering an
   unhandled IRQF_ONESHOT interrupt storm when the line is unmasked.
2. If acpm_tmu_thread_fn() is already running when acpm_tmu_suspend()
   executes, pm_runtime_force_suspend() ignores usage_count and gates
   PCLK underneath MMIO INTPEND reads.

Call disable_irq() at the start of acpm_tmu_suspend() to mask and
synchronize the interrupt before tearing down sensors and runtime PM,
and re-enable it with enable_irq() on acpm_tmu_suspend() rollback and
before returning from acpm_tmu_resume().

Fixes: 50a2c5d4062a ("thermal/drivers/samsung: Add Exynos ACPM TMU driver GS1=
01")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/patchset/20260603-acpm-tmu-v8-0-0f1810a356e6@li=
naro.org?part=3D2
Signed-off-by: Tudor Ambarus <tudor.ambarus@linaro.org>
Signed-off-by: Daniel Lezcano <daniel.lezcano@kernel.org>
Link: https://patch.msgid.link/20261026-acpm-tmu-fixes-v1-4-0637431b7268@lina=
ro.org
---
 drivers/thermal/samsung/acpm-tmu.c | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/drivers/thermal/samsung/acpm-tmu.c b/drivers/thermal/samsung/acp=
m-tmu.c
index 22707f1..11e3518 100644
--- a/drivers/thermal/samsung/acpm-tmu.c
+++ b/drivers/thermal/samsung/acpm-tmu.c
@@ -539,6 +539,8 @@ static int acpm_tmu_suspend(struct device *dev)
 	const struct acpm_tmu_ops *ops =3D &handle->ops->tmu;
 	int ret, restore_ret;
=20
+	disable_irq(priv->irq);
+
 	ret =3D acpm_tmu_control(priv, false);
 	if (ret)
 		goto err_restore_sensors;
@@ -566,6 +568,8 @@ err_restore_sensors:
 		dev_err(dev, "Failed to re-enable TMU after suspend failure: %d\n",
 			restore_ret);
=20
+	enable_irq(priv->irq);
+
 	return ret;
 }
=20
@@ -578,14 +582,19 @@ static int acpm_tmu_resume(struct device *dev)
=20
 	ret =3D pm_runtime_force_resume(dev);
 	if (ret)
-		return ret;
+		goto out_enable_irq;
=20
 	/* APB clock not required for this specific msg */
 	ret =3D ops->resume(handle, priv->mbox_chan_id);
 	if (ret)
-		return ret;
+		goto out_enable_irq;
+
+	ret =3D acpm_tmu_control(priv, true);
=20
-	return acpm_tmu_control(priv, true);
+out_enable_irq:
+	enable_irq(priv->irq);
+
+	return ret;
 }
=20
 static int acpm_tmu_runtime_suspend(struct device *dev)
