Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903870;
	b=NQwsPAYR50NV0rhHyyEJuSUDofsPdtveOqkG64y0hHMqMPVHrL5QQkYUhVdrzj8lzruk
	 LmASd+238pPR0FpsZVEUla2ygFdZ7FO7541yHYbz/pebPLUheQty0mXpEzaSatmi/TZST
	 LWvbd6P0+dMC/9uAcFYio4kJH59pMN3kGC+HMTmOe/tDMe0FLNaKRbxYZ/wPfoabz/9+r
	 tfQ2ovKYigMuoP55q+/TzZSHWL+afsZDL2+/S9+JU6+xoLKu4Nor8c5D2jRTBAsBKV2tk
	 cKNPiSkemTTfG0xtQkrmcWLKfCAxXvdSQ9zhHDpFSSjKWtriHE8pb79sLMSo7XbbYNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903870;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=ehKSUwAR4vS1Hdvp5tFbfKS6HyLbY0hLJuzQSwrS1Fg=;
	b=hrq+jXGXimJmQrCuLitsVYRvcb3HyQYp6/fQt+H3LhTB/fld9fRvrMzxCXuAgNydTzTq
	 8sre0YuYSojPbUSKHHvHN13CzoGcUMrz66MTmueIYjpypLob48s0sCmiBlanJWE+JPzGF
	 y23rQD9i2V1+xPaQXYjYwjBzrb3p2efg+kABiKK9hQ0VQJOk9eT2KHUnlLxquYqT8bcE3
	 2m/YX2CG3jpNuk/+D+BGq17/kos9+GRxgXaUSjELj3jWKhaa850d+F28K0FPMHl4aXcjk
	 kTS+upogIBCcnzbOLcgWnueTVngJLdyfZHH634u+k0jZn6JGSrfYuvj3bRNoEO0KRSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=3a6GTlYj;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b="uAsu/5Xw";
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9071D606A325
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 11:57:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9071D606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=3a6GTlYj;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=uAsu/5Xw
Date: Thu, 10 Dec 2026 11:57:43 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796903865;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ehKSUwAR4vS1Hdvp5tFbfKS6HyLbY0hLJuzQSwrS1Fg=;
	b=3a6GTlYjm/2IjEZ53a1Y5Xip0jvtzhky4hrQiMm3jnQROY2/dYGsYE5v6Jn/XHKocnlssX
	tYh11lgQDtIN+YPP1j+HmbsOqZ+OhM76u7XOdm04KrkG+6KWS7QozRWuCH3QOuJLiirFzv
	QS+bSh1XyvJkhFb7z50Qu+6HA+NiRl88v+LjGf64ovZh8QAA65Q3Z50upnzAnOWpHohWGB
	PJU6Ku2OIETNt8lFyY9ZkNWZ5JwcEbuCfM9PPYZ/BBG9+eAl4GaibqA9+5sgVgihx6CsRG
	Lp1CE2JfddaEzTtRjxpIhrvxaaEcLTq4bB6gIqq56W7/vTIqTLJBW24012SJmw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796903865;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ehKSUwAR4vS1Hdvp5tFbfKS6HyLbY0hLJuzQSwrS1Fg=;
	b=uAsu/5XwPy4w3k2uFmg5/h7Ju7xikWZKYnNd70kFxH58u9dOjWaGj0wwRj1Uyr65HX8Upi
	WrW1F/wIMr9dT2DQ==
From: "thermal-bot for Tudor Ambarus" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] thermal/drivers/samsung: acpm-tmu:
 Return -ENODATA when sensor is disabled
Cc: Tudor Ambarus <tudor.ambarus@linaro.org>,
 Daniel Lezcano <daniel.lezcano@kernel.org>
In-Reply-To: <20261026-acpm-tmu-fixes-v1-7-0637431b7268@linaro.org>
References: <20261026-acpm-tmu-fixes-v1-7-0637431b7268@linaro.org>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179690386329.2286038.395872581022109913.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     0fcd398e5101048dcccfd3474362a7cf08ac557c
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//0fcd398e5101048dcccfd3474362a7cf08ac557c
Author:        Tudor Ambarus <tudor.ambarus@linaro.org>
AuthorDate:    Mon, 26 Oct 2026 16:01:24=20
Committer:     Daniel Lezcano <daniel.lezcano@kernel.org>
CommitterDate: Wed, 09 Dec 2026 15:18:05 +01:00

thermal/drivers/samsung: acpm-tmu: Return -ENODATA when sensor is disabled

In the thermal core, returning -EAGAIN from .get_temp() instructs
__thermal_zone_device_update() -> thermal_zone_recheck() to schedule a
250 ms (4 Hz) retry loop with no backoff. If re-enabling a sensor fails
(for example on resume, or after an acpm_tmu_update_thresholds() failure
when polling is active), sensor->enabled remains false while tz->mode is
still THERMAL_DEVICE_ENABLED, causing an infinite 4 Hz retry loop
instead of backing off and disabling the broken zone via
thermal_zone_broken_disable(). In addition, hwmon's temp_input_show()
forwards -EAGAIN directly to userspace rather than -ENODATA.

Return -ENODATA instead of -EAGAIN when !sensor->enabled in
acpm_tmu_get_temp().

Fixes: 50a2c5d4062a ("thermal/drivers/samsung: Add Exynos ACPM TMU driver GS1=
01")
Signed-off-by: Tudor Ambarus <tudor.ambarus@linaro.org>
Signed-off-by: Daniel Lezcano <daniel.lezcano@kernel.org>
Link: https://patch.msgid.link/20261026-acpm-tmu-fixes-v1-7-0637431b7268@lina=
ro.org
---
 drivers/thermal/samsung/acpm-tmu.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/thermal/samsung/acpm-tmu.c b/drivers/thermal/samsung/acp=
m-tmu.c
index 1c0b61c..5aa1c46 100644
--- a/drivers/thermal/samsung/acpm-tmu.c
+++ b/drivers/thermal/samsung/acpm-tmu.c
@@ -200,7 +200,7 @@ static int acpm_tmu_get_temp(struct thermal_zone_device *=
tz, int *temp)
 	 * after PM resume.
 	 */
 	if (!sensor->enabled)
-		return -EAGAIN;
+		return -ENODATA;
=20
 	ret =3D pm_runtime_resume_and_get(dev);
 	if (ret < 0)
@@ -208,7 +208,7 @@ static int acpm_tmu_get_temp(struct thermal_zone_device *=
tz, int *temp)
=20
 	scoped_guard(mutex, &sensor->lock) {
 		if (!sensor->enabled) {
-			ret =3D -EAGAIN;
+			ret =3D -ENODATA;
 		} else {
 			ret =3D ops->read_temp(handle, priv->mbox_chan_id,
 					     sensor->group->id, &acpm_temp);
