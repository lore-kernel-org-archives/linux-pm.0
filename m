Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903982;
	b=nBzTbUZ9i7lQNFDC/YN7s72GOdZoS15e17u2ev8uANOv9K+TklbzKc41Ak5me5NAFpKK
	 271ze20r/37VACXxTjRZcs4eiwDSiMewt8PDufpVmPVUe1Z656dP+CvtLQyZBt1mxgCSs
	 tvmRldBdMSTWTKnLH+tWwqqdFWyVI3/JRyQaIDPeZ6Bu0HTiaUVP5Kk5ddwGy5CRtJ/Lg
	 OaDfTpVD96GzrELT9u/Fm99D1JyUpBFSZTj8KWzTyIZHlKWG++DB9snVxQmt039dnzQXA
	 qAWm6+Dj4YUt+/cFzU4Imf9QTzS+BZ1yKe+QX8wntexwtv9FX0PCQtA+2BV90bvgQpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903982;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=dUPPKC/VBCdtUSgq8+YSuUFILSvesCt5UXhIIKsluXY=;
	b=EzHSn0vyc9nO947fChLSBSTzr3QZCOr7av/+iEzZFgm62PL8k4A2FRWemW2mm/34QWOU
	 xOGzBn508MGxFDz5In3APwTJCYgNLW4YcCE27M4Uj+/FcNjwaXiHHbvesm6fdLbdlJdJB
	 +yfMUWYoqWkPzGNMtsyswYhUoCPH6wmJcwo86Da9GaFZ0e+ImUrsn0BNBKFCK8fu9PUYe
	 MjFjqdL+8VOy+upf1hNrLzcQ9jn4d5zOE9fV/zsAtIOFq25YZ0z7/lcY6iYuisWwQ0IJ1
	 3GHGKKhfSvpqGGjNuLO6U71Ej67I8S2mj9LPcFP3EpNG3qF714xk5+4nhBIbVGOBVTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b="O7/ah/uP";
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=rCZQabCL;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D85B3606A32E
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 11:59:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D85B3606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=O7/ah/uP;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=rCZQabCL
Date: Thu, 10 Dec 2026 11:59:38 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796903980;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=dUPPKC/VBCdtUSgq8+YSuUFILSvesCt5UXhIIKsluXY=;
	b=O7/ah/uP4JB7U42U5825GIaZlwLCUf9LPjKEGDHOXWQb2OnSK4JEbCprvkH268ExVb7L09
	0Z3dKWdGvacHWPXOITb3jmGdhg4uiI4y+7awXzrBsEMOHUzhtAiJaVRUsdEjNRMh/ALQYc
	HhJRAaC82Iw/WNOQKV6a0tXiZDgXo5MXrSWitAyRpUYUcX78EdAtoHtHvlLN4VJjCUAUV1
	IXfq5yyUmM3O6f5Y7yKDcLsIw+LZC6FP8GqO3OMH1eP5bUsfUocwVCsA2kP8/lvjdECH3p
	9+I61oUmqryzOsf8/AOmUR6bJ2M1mWEa858xhhXm6+tJ3cbrXVUvd+7XPW9fXQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796903980;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=dUPPKC/VBCdtUSgq8+YSuUFILSvesCt5UXhIIKsluXY=;
	b=rCZQabCL2OxrbJF3yNN/vxW+AAd9AOcNEebR3T62lPPnPhm+M1zXP4BWDgoy0IqHZ8w571
	hUJbG2c5bmqcZ0BQ==
From: "thermal-bot for Rafael J. Wysocki" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] PM: runtime: Eliminate
 __pm_runtime_put_autosuspend()
Cc: "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>,
 Robin Murphy <robin.murphy@arm.com>, Brian Norris <briannorris@chromium.org>,
 Sakari Ailus <sakari.ailus@linux.intel.com>, Ulf Hansson <ulfh@kernel.org>,
 daniel.lezcano@kernel.org
In-Reply-To: <13014755.O9o76ZdvQC@rafael.j.wysocki>
References: <13014755.O9o76ZdvQC@rafael.j.wysocki>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179690397876.2286038.13273175473144832494.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     15ecde5427d80dc525e8fc9ec192d82fd2cc8d23
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//15ecde5427d80dc525e8fc9ec192d82fd2cc8d23
Author:        Rafael J. Wysocki <rafael.j.wysocki@intel.com>
AuthorDate:    Tue, 24 Nov 2026 17:36:41 +01:00
Committer:     Rafael J. Wysocki <rafael.j.wysocki@intel.com>
CommitterDate: Thu, 26 Nov 2026 13:58:37 +01:00

PM: runtime: Eliminate __pm_runtime_put_autosuspend()

There are two users of __pm_runtime_put_autosuspend(),
pm_runtime_put_autosuspend() and arm_smmu_rpm_put(), but
the latter duplicates the code from the former.

Fold __pm_runtime_put_autosuspend() into pm_runtime_put_autosuspend()
and make arm_smmu_rpm_put() call the latter.

No intentional functional impact.

Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
Reviewed-by: Robin Murphy <robin.murphy@arm.com>
Reviewed-by: Brian Norris <briannorris@chromium.org>
Reviewed-by: Sakari Ailus <sakari.ailus@linux.intel.com>
Reviewed-by: Ulf Hansson <ulfh@kernel.org>
Link: https://patch.msgid.link/13014755.O9o76ZdvQC@rafael.j.wysocki
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 Documentation/power/runtime_pm.rst    |  1 +-
 drivers/iommu/arm/arm-smmu/arm-smmu.c |  7 ++-----
 include/linux/pm_runtime.h            | 26 +-------------------------
 3 files changed, 3 insertions(+), 31 deletions(-)

diff --git a/Documentation/power/runtime_pm.rst b/Documentation/power/runtime=
_pm.rst
index 28f2230..ad700b6 100644
--- a/Documentation/power/runtime_pm.rst
+++ b/Documentation/power/runtime_pm.rst
@@ -338,7 +338,6 @@ It is safe to execute the following helper functions from=
 interrupt context:
 - pm_runtime_put_noidle()
 - pm_runtime_put()
 - pm_runtime_put_autosuspend()
-- __pm_runtime_put_autosuspend()
 - pm_runtime_enable()
 - pm_suspend_ignore_children()
 - pm_runtime_set_active()
diff --git a/drivers/iommu/arm/arm-smmu/arm-smmu.c b/drivers/iommu/arm/arm-sm=
mu/arm-smmu.c
index 889a096..97047ab 100644
--- a/drivers/iommu/arm/arm-smmu/arm-smmu.c
+++ b/drivers/iommu/arm/arm-smmu/arm-smmu.c
@@ -79,11 +79,8 @@ static inline int arm_smmu_rpm_get(struct arm_smmu_device =
*smmu)
=20
 static inline void arm_smmu_rpm_put(struct arm_smmu_device *smmu)
 {
-	if (pm_runtime_enabled(smmu->dev)) {
-		pm_runtime_mark_last_busy(smmu->dev);
-		__pm_runtime_put_autosuspend(smmu->dev);
-
-	}
+	if (pm_runtime_enabled(smmu->dev))
+		pm_runtime_put_autosuspend(smmu->dev);
 }
=20
 static void arm_smmu_rpm_use_autosuspend(struct arm_smmu_device *smmu)
diff --git a/include/linux/pm_runtime.h b/include/linux/pm_runtime.h
index 7972bfb..fcc7dd7 100644
--- a/include/linux/pm_runtime.h
+++ b/include/linux/pm_runtime.h
@@ -588,30 +588,6 @@ static inline void pm_runtime_put(struct device *dev)
 }
=20
 /**
- * __pm_runtime_put_autosuspend - Drop device usage counter and queue autosu=
spend if 0.
- * @dev: Target device.
- *
- * Decrement the runtime PM usage counter of @dev and if it turns out to be
- * equal to 0, queue up a work item for @dev like in pm_request_autosuspend(=
).
- *
- * Return:
- * * %1: Success. Usage counter dropped to zero, but device was already susp=
ended.
- * * %0: Success.
- * * %-EINVAL: Runtime PM error.
- * * %-EACCES: Runtime PM disabled.
- * * %-EAGAIN: Runtime PM usage counter became non-zero or Runtime PM status
- *   change ongoing.
- * * %-EBUSY: Runtime PM child_count non-zero.
- * * %-EPERM: Device PM QoS resume latency 0.
- * * %-EINPROGRESS: Suspend already in progress.
- * * %-ENOSYS: %CONFIG_PM not enabled.
- */
-static inline int __pm_runtime_put_autosuspend(struct device *dev)
-{
-	return __pm_runtime_suspend(dev, RPM_GET_PUT | RPM_ASYNC | RPM_AUTO);
-}
-
-/**
  * pm_runtime_put_autosuspend - Update the last access time, drop usage coun=
ter
  * and request autosuspend.
  * @dev: Target device.
@@ -635,7 +611,7 @@ static inline int __pm_runtime_put_autosuspend(struct dev=
ice *dev)
 static inline int pm_runtime_put_autosuspend(struct device *dev)
 {
 	pm_runtime_mark_last_busy(dev);
-	return __pm_runtime_put_autosuspend(dev);
+	return __pm_runtime_suspend(dev, RPM_GET_PUT | RPM_ASYNC | RPM_AUTO);
 }
=20
 DEFINE_GUARD(pm_runtime_noresume, struct device *,
