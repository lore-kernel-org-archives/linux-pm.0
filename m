Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918515;
	b=WpuBfYqKnKw9mI8B36qwP9xoJSk+4+g6pLDfLAAMSBYbctn99ueQiOu/ywuLGRgGfXE5
	 Eao6lcE0fFX1ltxwsd+aHbw+Rmgv+SfDwfrfiiRpfnTFcs8Jgtkv0KvnZ8mAJvpUs5H0M
	 +cdX418qjR1idU0ye9yNBF4hciT4hEpnsdP0gWHVpIXbyS60PAgK6Xwt2o/ODo+O8tbFz
	 7lh0B+mlc0R0BX/askebJPpsexyFE7ZJSLRQHa9puq9vxypnizeetTjCVN+6dm51vtgft
	 wyOOdGBszjSSKBIZfSvF5cijEEyAudZms6jflqb+X9Yaa6SpnJBNcoQ1XqlJF/f6SIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918515;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=Ri/Db9QuaFNHqi2X6prSGFx+Di54XTi9Z+8KStPjnp0=;
	b=NJayHvL4sevxrybrXRnPFTqUunesb6TBxMK5fT6kFQWWJx3747JtJhmG4O8DmZ68E3G8
	 M5N+nfJjFSQ+kj0iviC30umac0OF4VDr5ZV891XM2zPhNYwMEL/wiitz9KgY0i+KQ2d2h
	 7lgbBFNMKBEP293O8vi3ugZXIYNJ9JFqB8P4VMnYVEpa6/Yti7/cV1SOkoNeSmunwesTk
	 pypcyhr4K5qeW0wj1Igj5nZpQs+1Cig26b1qZi5EN1dHhxmfwGW9kfTM0Jdazz54jgBee
	 oMBYcG9S4F1ip/VPVLh1OX1tD/9GfiOlQwWHU6HnRWdnqtLUFzKfcR67TvOxTA6f+JA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b="F7BsPsZ/";
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=o1jfaJtr;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E2C6606A325
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 16:01:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E2C6606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=F7BsPsZ/;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=o1jfaJtr
Date: Thu, 10 Dec 2026 16:01:50 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796918512;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Ri/Db9QuaFNHqi2X6prSGFx+Di54XTi9Z+8KStPjnp0=;
	b=F7BsPsZ/ma4BqSFWP48QL7v+ZhGM/qTnoKOpPruryjpnix/ghH6WDzXuAc93GhzQ4ZFWO4
	MKiOBnZp5Db3+ZnmiQ1XNNsXhRBCNTlt4VGhK+aoRMTVLrhtp8wwanoUFlnBRnmtoFX8o+
	qwcCY0L7/zRXDfY5nzMxaMf5KQ1MQc/S7IXFgJCr0fBUKBW+X4RONjqVJEfcPw4Wyh93un
	TJwRzFt9GO2y7qsUfUGp/gubWB/3nmWUMXqu0XztIn7W6/qmfG5GSflXoxHtR2Kx4iaEpi
	BPLkUtA0v+OPChaZNRia+bVtmWf1Z5U7ZFH4KKjuNjEErJdZfCotCn0yCbehXg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796918512;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Ri/Db9QuaFNHqi2X6prSGFx+Di54XTi9Z+8KStPjnp0=;
	b=o1jfaJtrafnXyi1R1Mj0Gu1MXTdkZEjyPdYObIj9AAySmK7rRHcqG1weTG9yzbw36yA85J
	W1mDZ7Iw5/hXlfCA==
From: "thermal-bot for Ricardo Neri" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] thermal: intel: dpti: Factor the
 programming sequence out into a helper
Cc: Ricardo Neri <ricardo.neri-calderon@linux.intel.com>,
 "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, daniel.lezcano@kernel.org
In-Reply-To: <20261109-dpti-custom-cpu-v1-8-ead8e2d2067e@linux.intel.com>
References: <20261109-dpti-custom-cpu-v1-8-ead8e2d2067e@linux.intel.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179691851025.3153827.3952713381056866053.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     0c38321f6b3c2ed4080e7e125027ceb71fcd4f23
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//0c38321f6b3c2ed4080e7e125027ceb71fcd4f23
Author:        Ricardo Neri <ricardo.neri-calderon@linux.intel.com>
AuthorDate:    Mon, 09 Nov 2026 19:36:35 -08:00
Committer:     Rafael J. Wysocki <rafael.j.wysocki@intel.com>
CommitterDate: Fri, 20 Nov 2026 17:32:51 +01:00

thermal: intel: dpti: Factor the programming sequence out into a helper

The hardware programming sequence for the directed package-level thermal
interrupt (DPTI) is embedded in dpti_online(): clear the acknowledgment
status, enable the interrupt, wait for the hardware to acknowledge, and
roll back on failure. The syscore resume callback reuses it to
unconditionally restore the DPTI on CPU0.

The programming sequence will have to run on a selected owner CPU. CPU0
will no longer always be the boot package's owner. The syscore resume
callback then cannot reuse dpti_online().

Factor the sequence out into dpti_program_this_cpu() and call it from both
the online callback and syscore resume. Its unused argument gives it the
callback signature, so that it can run on a remote CPU via
smp_call_on_cpu(). The syscore callbacks now act only if CPU0 owns the
DPTI.

Add dpti_lookup_pkg_id() to check, at entry points, that a CPU's package
has per-package state, and dpti_pkg_of_cpu_nocheck() for code that runs
after that check. Owner selection and the sysfs interface will reuse them.

No locking is needed in the syscore path: interrupts are disabled and
only the boot CPU is online at this point.

A suspend and resume cycle leaves the same state as before: the DPTI
directed to CPU0, or broadcasting if the hardware does not acknowledge.

Signed-off-by: Ricardo Neri <ricardo.neri-calderon@linux.intel.com>
Link: https://patch.msgid.link/20261109-dpti-custom-cpu-v1-8-ead8e2d2067e@lin=
ux.intel.com
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 drivers/thermal/intel/therm_throt.c | 83 ++++++++++++++++++++++------
 1 file changed, 68 insertions(+), 15 deletions(-)

diff --git a/drivers/thermal/intel/therm_throt.c b/drivers/thermal/intel/ther=
m_throt.c
index 36cdbe0..72dabff 100644
--- a/drivers/thermal/intel/therm_throt.c
+++ b/drivers/thermal/intel/therm_throt.c
@@ -519,6 +519,25 @@ static void dpti_config_ipi(void *info)
 	dpti_config_this_cpu(*((bool *)info));
 }
=20
+/* The unused argument matches the smp_call_on_cpu() callback signature. */
+static int dpti_program_this_cpu(void *unused)
+{
+	int ret;
+
+	thermal_clear_package_intr_status(PACKAGE_LEVEL,
+					  PACKAGE_THERM_STATUS_DPTI_ACK);
+
+	dpti_config_this_cpu(true);
+	ret =3D dpti_wait_for_ack();
+	if (!ret)
+		return 0;
+
+	/* Undo the enable on failure, leaving the package as it was before. */
+	dpti_config_this_cpu(false);
+
+	return ret;
+}
+
 /**
  * struct dpti_pkg - Per-package DPTI state
  * @owner:	CPU currently programmed to receive the package-level
@@ -560,6 +579,38 @@ static bool dpti_supported(void)
 	return true;
 }
=20
+static int dpti_lookup_pkg_id(unsigned int cpu, u16 *pkg_id)
+{
+	u16 id;
+
+	if (!dpti_supported())
+		return -ENODEV;
+
+	id =3D topology_logical_package_id(cpu);
+	if (id >=3D topology_max_packages())
+		return -ENODEV;
+
+	*pkg_id =3D id;
+
+	return 0;
+}
+
+/* For callers already past dpti_lookup_pkg_id(). */
+static struct dpti_pkg *dpti_pkg_of_cpu_nocheck(unsigned int cpu)
+{
+	return &dpti_pkgs[topology_logical_package_id(cpu)];
+}
+
+static bool dpti_cpu_is_owner(unsigned int cpu)
+{
+	u16 pkg_id;
+
+	if (dpti_lookup_pkg_id(cpu, &pkg_id))
+		return false;
+
+	return dpti_pkgs[pkg_id].owner =3D=3D cpu;
+}
+
 /*
  * Must be called with cpu_hotplug_lock held to prevent CPUs from going offl=
ine
  * while iterating through packages and interrupts must be enabled to avoid
@@ -590,6 +641,7 @@ static void dpti_clear_all(void)
 static int dpti_online(unsigned int cpu)
 {
 	u16 pkg_id;
+	int ret;
=20
 	if (!dpti_supported())
 		return 0;
@@ -605,19 +657,13 @@ static int dpti_online(unsigned int cpu)
 	if (dpti_pkgs[pkg_id].owner !=3D nr_cpu_ids)
 		return 0;
=20
-	thermal_clear_package_intr_status(PACKAGE_LEVEL,
-					  PACKAGE_THERM_STATUS_DPTI_ACK);
-
-	dpti_config_this_cpu(true);
-	if (!dpti_wait_for_ack()) {
-		dpti_pkgs[pkg_id].owner =3D cpu;
-		return 0;
-	}
+	ret =3D dpti_program_this_cpu(NULL);
+	if (ret)
+		return ret;
=20
-	/* Roll back on failure so the package reverts to broadcasting mode. */
-	dpti_config_this_cpu(false);
+	dpti_pkgs[pkg_id].owner =3D cpu;
=20
-	return -ETIMEDOUT;
+	return 0;
 }
=20
 static void dpti_offline(unsigned int cpu)
@@ -695,16 +741,23 @@ static void dpti_offline(unsigned int cpu)
  */
 static void dpti_syscore_resume(void *data)
 {
+	if (!dpti_cpu_is_owner(0))
+		return;
+
+	if (!dpti_program_this_cpu(NULL))
+		return;
+
 	/*
-	 * We can't do anything to handle errors. If direction fails for CPU0,
-	 * another CPU will take over during CPU hotplug.
+	 * Let another CPU take over via CPU hotplug. No lock is needed here:
+	 * only CPU0 is online and interrupts are disabled.
 	 */
-	dpti_online(0);
+	dpti_pkg_of_cpu_nocheck(0)->owner =3D nr_cpu_ids;
 }
=20
 static int dpti_syscore_suspend(void *data)
 {
-	dpti_offline(0);
+	if (dpti_cpu_is_owner(0))
+		dpti_config_this_cpu(false);
=20
 	return 0;
 }
