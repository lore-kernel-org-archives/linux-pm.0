Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903985;
	b=gbSmcq3Ir2Tc8iVYRIogkxmA8PV+/niB0NykvZq8nXXfo/5gZGS06gJMoK4+rlZ10uQM
	 YJU9k1+OhxmZDsG8N+BZtLKaQtRdqSV4zlTqNRdolG6tLLjo/4AXawG3FqCaepMrACclw
	 Hy8Df7lr34SbIW518XY+FsGyJN/bCkO6qMZvvDQRj/kQg+PA5dPOzj2ZFxqpRRivFR6CO
	 gFAlZHK8vLFObp0UKhUl+QphLrirlQrcXGTmJd7A+nl3Sh8R/PsFakdZ2x5mqE2QFe201
	 TwH+vJCUTOtK7aa+PFY1hPciqKHbenL5cPbsdhMseXD6N5A4Mo1Ptt7XzL1AsDS9dgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903985;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=jozM65SC9D7zvDIerqwIoJDON+wxD/q7BiM/qi/CMIA=;
	b=2lZ6w5fDImbWbvWM09HZqeFdKU2gcxi6U8ClKDUA2U9TQCPfthQvq1/Q8tgGpHcgL7ks
	 dD9jUYMgUjreIIgNljUi6+qzzs+NUt00+u1/QWwYMdmmmuDmUxdhgQ2+GeR5U0nyTimXt
	 Hy4P3XTMOzUiA4pSWRLMZmEXYebIrqpiWcM9PxBBHMY9DWw4VTury9XxmskVve94VkUaP
	 sKpsRfgvMCGPj0BukMaFxLeaN5eOjl3KqPZeX/DQDgsR9A4ezD9YcXVOU6nEyMW5NYtzq
	 JOC9mb20Z8PkcShnj+0rbdEdPLgpG2AHQsWkicVkGwW+kbKWKxms9WYz8DPYLlZMHIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=XoOXWVGt;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=4J0XGQLI;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38DBB606A329
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 11:59:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38DBB606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=XoOXWVGt;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=4J0XGQLI
Date: Thu, 10 Dec 2026 11:59:41 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796903983;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=jozM65SC9D7zvDIerqwIoJDON+wxD/q7BiM/qi/CMIA=;
	b=XoOXWVGtN1OkOVQu8Yygje7qOX74AP/TY2tGrglnmax8BtLI+P4geVxdFAaHbLnG62WxEt
	HMKCUN/Dbh2IxygfVbCOmMIOZirONMQEVpCB2h1b2iMsUZhF9N+6mZKAvo4I037HAvGy2Q
	m5poM3cDx6IbBswaOJu0TuHm15lADQejbGkwydLpvFyvO3F6ghU+CJzr8eouKSvRhaUrKM
	abvhUIrEDSE3++30Qu8EAXfaiB2owERm7EqVUGQ2x07PLz2Jj3d5NnnqspVxhIvUMdJ1yN
	mHPzwzWj6ZPGpS+iy84ljynvAITT86flPl5mrqJ3f5vIsDG3/0pZ7Ui2JPYifg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796903983;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=jozM65SC9D7zvDIerqwIoJDON+wxD/q7BiM/qi/CMIA=;
	b=4J0XGQLI3ECmtHWATnHOgXBQz3LRAKNkIhVVWg9dkX4hmwTwzylPYSmlKgWS28gn/mP1WU
	gTHOfb/np3rBxcCg==
From: "thermal-bot for Frank Li" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] PM: runtime: fix stub
 pm_runtime_get_if_active() for !CONFIG_PM
Cc: Alex Elder <elder@riscstar.com>, Frank Li <Frank.Li@nxp.com>,
 Ulf Hansson <ulfh@kernel.org>,
 "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, daniel.lezcano@kernel.org
In-Reply-To: <20261117173738.1073856-1-Frank.Li@oss.nxp.com>
References: <20261117173738.1073856-1-Frank.Li@oss.nxp.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179690398173.2286038.11698439605678944775.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     ca3525f1edb272eab60ef429e4b19011825a5be7
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//ca3525f1edb272eab60ef429e4b19011825a5be7
Author:        Frank Li <Frank.Li@nxp.com>
AuthorDate:    Tue, 17 Nov 2026 12:37:35 -05:00
Committer:     Rafael J. Wysocki <rafael.j.wysocki@intel.com>
CommitterDate: Thu, 26 Nov 2026 13:58:11 +01:00

PM: runtime: fix stub pm_runtime_get_if_active() for !CONFIG_PM

When CONFIG_PM is not enabled, should be treated as if runtime PM were
enabled for the device and the runtime status is active.

It's a subtle distinction but the previous behavior returned -EINVAL, which
means "runtime PM is disabled for the device"

__pm_runtime_resume() returns 1 (called by pm_runtime_get()).
pm_runtime_get_if_active() is the try-and-get version of pm_runtime_get().
stub pm_runtime_active() also returns true. So pm_runtime_get_if_active()
should return the same value as the stub pm_runtime_get(), which is 1.

Analysis of all callers and their behavior with old (-EINVAL) vs new (1):

Pattern A: if (!pm_runtime_get_if_active(dev)) -- no impact
  Both -EINVAL and 1 are non-zero, so !ret is false in both cases.
  Callers: drivers/accel/ethosu/ethosu_perfmon.c,
           drivers/gpu/drm/msm/adreno/a6xx_gmu.c,
           drivers/gpu/drm/msm/msm_perfcntr.c,
           drivers/gpu/drm/v3d/v3d_mmu.c,
           drivers/gpu/drm/v3d/v3d_perfmon.c (x4),
           drivers/media/i2c/gc08a3.c gc05a2.c og0ve1b.c ov6211.c,
           drivers/media/i2c/ccs/ccs-core.c s5kjn1.c lm3560.c (x2),
           drivers/media/i2c/s5k3m5.c thp7312.c imx283.c ov64a40.c,
           drivers/media/pci/intel/ipu6/ipu6-buttress.c,
           sound/hda/core/device.c

Pattern B: if (!ret) after get -- no impact
  Both -EINVAL and 1 are non-zero, !ret is false in both cases.
  drivers/gpu/drm/amd/pm/amdgpu_pm.c (comment says "allow access"
    in kernels without CONFIG_PM), drivers/pci/pci.c

Pattern C: ret > 0 / ret <=3D 0 / ret !=3D 1 checks -- FIXED
  drivers/usb/core/offload.c: checks (!=3D 1), old -EINVAL caused
    -EBUSY even with !CONFIG_PM. Fixed: now returns 1, proceeds.
  drivers/accel/ivpu/ivpu_job.c: drm_WARN_ON(<=3D 0), old -EINVAL
    spuriously triggered WARN. Fixed: 1 > 0, no warn.
  drivers/gpu/drm/i915/intel_runtime_pm.c: checks (<=3D 0), old
    -EINVAL triggered error path. Fixed: 1 > 0, correct path.
  drivers/accel/ivpu/ivpu_sysfs.c: (> 0), old skipped freq read.
    Fixed: proceeds correctly without CONFIG_PM.
  drivers/gpu/drm/xe/xe_pm.c: wraps (> 0), all xe callers
    (xe_bo.c, xe_shrinker.c, xe_vsec.c, xe_ggtt.c, xe_guc_ct.c,
    xe_pxp.c) now correctly treat !CONFIG_PM as active.
  drivers/net/ipa/ipa_smp2p.c: power_on =3D (> 0), now correctly true.
  drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c: (> 0), now correctly
    executes stall register update.
  drivers/staging/media/ipu7/ipu7-buttress.c: active (<=3D 0) early
    return now skipped, correctly proceeds.

Pattern D: explicit -EINVAL check
  drivers/hwmon/prom21-xhci.c: checks (> 0) then (=3D=3D -EINVAL).
    Old: took -EINVAL fallback. New: takes (> 0) fast path.
    Both succeed when CONFIG_PM is disabled; functionally equivalent.
  drivers/hwmon/eic7700-pvt.c: call is guarded by IS_ENABLED(CONFIG_PM),
    stub is never reached. No impact.

Fixes: c0ef3df8dbaef ("PM: runtime: Simplify pm_runtime_get_if_active() usage=
")
Fixes: bd3d245b0fef5 ("usb: core: use dedicated spinlock for offload state")
Fixes: 7806bad76ac39 ("accel/ivpu: Prevent runtime suspend during context abo=
rt work")
Fixes: 1524c28b99527 ("accel/ivpu: Show NPU frequency in sysfs")
Fixes: 46edb0a3eb16c ("drm/xe: Fix xe_pm_runtime_get_if_active return")
Fixes: a71aeff3dd0a7 ("net: ipa: kill IPA clock reference count")
Fixes: 70892277ca2db ("iommu/arm-smmu-qcom: Make set_stall work when the devi=
ce is on")
Fixes: 9ad65684b9285 ("media: staging/ipu7: Ignore interrupts when device is =
suspended")
Acked-by: Alex Elder <elder@riscstar.com>
Signed-off-by: Frank Li <Frank.Li@nxp.com>
Reviewed-by: Ulf Hansson <ulfh@kernel.org>
Link: https://patch.msgid.link/20261117173738.1073856-1-Frank.Li@oss.nxp.com
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 include/linux/pm_runtime.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/include/linux/pm_runtime.h b/include/linux/pm_runtime.h
index ae68a9d..b1ddc4a 100644
--- a/include/linux/pm_runtime.h
+++ b/include/linux/pm_runtime.h
@@ -292,7 +292,7 @@ static inline int pm_runtime_get_if_in_use(struct device =
*dev)
 }
 static inline int pm_runtime_get_if_active(struct device *dev)
 {
-	return -EINVAL;
+	return 1;
 }
 static inline int __pm_runtime_set_status(struct device *dev,
 					    unsigned int status) { return 0; }
