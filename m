Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903984;
	b=qqa72OshXzq/Z9IYcb9aCM3Zp9IwiaRYJsJMibDasBwRd4qYVIaZYElHcr6Bl6yDqIDY
	 auAmcOQSMlMM4cgmoWAyjIqH13WgVhqITNQ6VUM7iomqySscZsgqP5zbvW4PKyDxkaB4b
	 Z1xwEWdlzvXDPJAYavDeu2sQEDuvjSJ6OUNKcMdH1OXK7rya93zopW9ar7O6L6LlsJCjb
	 Wx5SgHROU2ivrPgm1/j3b1agD6JMG7jY04U2ztyH3X+ptrwTMuyV+J5uSsc/LhdNu3/cZ
	 lyKrUl9C25gVuzKOBLJBhzmmYUxVQ4ecIMSwzMhPB9w4agXokq3ORmDeePZXDA+bXhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903984;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=UBGE9aWh6hDini8c9ANoD08rFT/4BnzKZo0lypx43t4=;
	b=djyHKe0Fb9yJc/4PQsMXGJ7lLFpBAxyXqXNwisxK6xVZZEpMhkElU/1YFJHDo6WAYGRY
	 RxAQItgdf8yjBEi9ETHjNib2ayo2YxpN29e03a1lsOzw5uJVbV8Vhvmdcg5qzDbuoXobo
	 wAk1fNEH3ldPQDcwzE5ZuoVfehAPNl8LGSUOgDYf3/Yx2Scb4qgGTgZwXL0yZG6WqIatW
	 k/i68o2bam+ftppVZERqrLQune/P2icCNV/mTxS0lQQVEYhMWKVO5CLVd5j/p1qHvX4lO
	 OncFvGtsyfKbqlwYS/vhoweBmBnyLJdo06+HfR79Ey7oLnwKYNYQlu1GMXeMuRGkuDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=L9+UANCW;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=cvE9yGHt;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C893606A325
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 11:59:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C893606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=L9+UANCW;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=cvE9yGHt
Date: Thu, 10 Dec 2026 11:59:40 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796903981;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=UBGE9aWh6hDini8c9ANoD08rFT/4BnzKZo0lypx43t4=;
	b=L9+UANCW0EEFQyFOBdYm5qZ2VIRnmDrIuCarXUpnS+AVzfDJ/t2F/vInqHfEcmCpsvtnAa
	bCQhBVfptlZvvTtWS2adlaR64XuXkffGrEeqKKE6Zkq9R+hKuDTzIJoyjfAd5q8stbjc46
	3PczB40MBGwiThnmmZjbYmjpXkMvPKM0iYuACKudb5s5agA/TJ5/vJJBr/BE2qBprRryWr
	9fHIRhzbdGIZ+vzRhw4W58U4WRoDOSZJ1ckjqSI1ISbkaZZtn2xFGmdPAnbrE4HSpDyc3W
	wlP2a+KbI2r4FtL32nrWPjkGGg7p1g9xzMLZ7p6rQuCdN/UhXJ1i3oh3firCng==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796903981;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=UBGE9aWh6hDini8c9ANoD08rFT/4BnzKZo0lypx43t4=;
	b=cvE9yGHtp0UvP1Qe6XQl/LnDVZ8gH5zqg1EHNIVFpp84129WL45k5y2r1OJIzxkrP37KOg
	wFHLtfcWRLv6kOCA==
From: "thermal-bot for Frank Li" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] PM: runtime: fix stub
 pm_runtime_get_if_in_use() for !CONFIG_PM
Cc: Frank Li <Frank.Li@nxp.com>, Ulf Hansson <ulfh@kernel.org>,
 "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, daniel.lezcano@kernel.org
In-Reply-To: <20261117173738.1073856-2-Frank.Li@oss.nxp.com>
References: <20261117173738.1073856-2-Frank.Li@oss.nxp.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179690398026.2286038.14235290538682335523.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     00fa8b8c4678bb20c622331d5ff3f6dae9d22528
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//00fa8b8c4678bb20c622331d5ff3f6dae9d22528
Author:        Frank Li <Frank.Li@nxp.com>
AuthorDate:    Tue, 17 Nov 2026 12:37:36 -05:00
Committer:     Rafael J. Wysocki <rafael.j.wysocki@intel.com>
CommitterDate: Thu, 26 Nov 2026 13:58:27 +01:00

PM: runtime: fix stub pm_runtime_get_if_in_use() for !CONFIG_PM

The stub for pm_runtime_get_if_in_use() under !CONFIG_PM currently
returns -EINVAL.  The real implementation returns:
  1  - device is active and its usage counter is non-zero (bumped)
  0  - device is not in use or not active (counter not bumped)
 -EINVAL - runtime PM disabled for this device

When CONFIG_PM is not set every device is permanently "active" and
always considered "in use", so the stub must return 1, mirroring
__pm_runtime_resume() which already returns 1 in the same build.

Returning -EINVAL breaks callers that test the return value with
comparisons other than "!=3D 0 / =3D=3D 0":

drivers/gpu/drm/i915/intel_runtime_pm.c:
  if (intel_runtime_pm_get_if_in_use(rpm))
  which wraps to: ret =3D pm_runtime_get_if_in_use(); return ret > 0;
  With -EINVAL the wrapper returns false, causing an incorrect error
  path in the GT fence revocation code.

drivers/gpu/drm/xe/xe_pm.c:
  if (pm_runtime_get_if_in_use(xe->drm.dev) > 0)
  With -EINVAL the condition is false; xe_pm_runtime_get_if_in_use()
  returns false, so callers believe the device is not usable.

drivers/gpu/drm/gma500/power.c:
  return pm_runtime_get_if_in_use(dev) =3D=3D 1;
  -EINVAL !=3D 1, so the helper always returns false when !CONFIG_PM.

drivers/gpu/drm/imagination/pvr_power.c:
  if (pm_runtime_get_if_in_use(...) <=3D 0)
  -EINVAL <=3D 0 is true, so the driver always takes the "requeue" error
  path instead of proceeding with the active device.

sound/soc/sof/debug.c:
  if (pm_runtime_get_if_in_use(sdev->dev) =3D=3D 1)
  -EINVAL !=3D 1, so d3_prevented is never set, corrupting exception
  debug accounting.

drivers/iommu/mtk_iommu.c:
  if (pm_runtime_get_if_in_use(dom->plat_dev->dev) <=3D 0)
  -EINVAL <=3D 0 skips the TLB flush, leaving stale IOMMU mappings.

drivers/iommu/rockchip-iommu.c:
  Three call sites use WARN_ON_ONCE(err < 0) or similar patterns.
  -EINVAL < 0 triggers a spurious WARNING on every call.

drivers/media/i2c/isl7998x.c:
  if (pm_runtime_get_if_in_use(dev) <=3D 0)  (two call sites)
  -EINVAL <=3D 0 causes the driver to always skip register programming
  when !CONFIG_PM.

drivers/media/platform/rockchip/rkisp1/rkisp1-debug.c:
  if (pm_runtime_get_if_in_use(dev) <=3D 0)  (two call sites)
  -EINVAL <=3D 0 prevents any debug statistics from being collected.

Fixes: a436b6a19f57 ("PM / runtime: Add new helper for conditional usage coun=
t incrementation")
Fixes: 3b85b7bcccf4 ("drm/xe: Fix display runtime_pm handling")
Fixes: 672c473576ca ("drm/gma500: Rewrite power management code")
Fixes: b30289e7fa92 ("ASoC: SOF: Fix runtime pm usage counter balance after f=
w exception")
Fixes: c0b57581b73b ("iommu/mediatek: Add power-domain operation")
Fixes: 51ef2be546e2 ("media: i2c: isl7998x: Add driver for Intersil ISL7998x")
Signed-off-by: Frank Li <Frank.Li@nxp.com>
Reviewed-by: Ulf Hansson <ulfh@kernel.org>
Link: https://patch.msgid.link/20261117173738.1073856-2-Frank.Li@oss.nxp.com
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 include/linux/pm_runtime.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/include/linux/pm_runtime.h b/include/linux/pm_runtime.h
index b1ddc4a..7972bfb 100644
--- a/include/linux/pm_runtime.h
+++ b/include/linux/pm_runtime.h
@@ -288,7 +288,7 @@ static inline int pm_schedule_suspend(struct device *dev,=
 unsigned int delay)
 }
 static inline int pm_runtime_get_if_in_use(struct device *dev)
 {
-	return -EINVAL;
+	return 1;
 }
 static inline int pm_runtime_get_if_active(struct device *dev)
 {
