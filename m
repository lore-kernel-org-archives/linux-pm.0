Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918525;
	b=xqkAL7wMUEUWcrJBN4zB/7B7UD6OFfLb9W9lh8LRW8y84VT24RQVvd7m/spjSWJul5n2
	 G+MoMB0xxXlTG96cF/6deV//Piky/2KM4PDjDNOZA54mLtkTduSj765Zut1XIzsPzX1y9
	 WRHxE/KAbIB18gYcCiQx5Li00i1U1PTQNeJVDpUUZRqVup3tdkZ/Xg3Tejum6zBBGoHsD
	 YuDYhgAGBb2rz1710EhNMAvag898LZRFpzT65WVeAwn1T8mY2Du5iR+K7t9fIum0aotC4
	 2lA+zcSoobEMdEGHfxFZK0kM9PJt2XkJq7gO9DrcPIEvi3HAf3GtR/B1Z8Ny5PZU2Qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918525;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=yg3l86+9XKo7t9W5CwONuBd7G5neD6gk1s8DacxbiAM=;
	b=PGLCIZ0pCQe8jBmG3d34xsXtyJInIAd0q6pYo1MW9vvb8NeL7PFN04ZrGaa9AalrIMLi
	 h6mDIu8N9kcxa0VvjJ3Iyoi1zoMp/Gn67dbgsD7bDnoi6wPIL4sAOJRoMsKSrsVNoNae8
	 XKYoB2QFhu0nnNRaJ0LdULSawVZkHVK+Hx/dygz5ijo+GLWhBNJNL+jHYElN8MdVdJBOe
	 xfK3nR9iE8Y9g/l8zISa6V6iRsEGJDMhQXAWTpJT9+TXurHEsSyOAnOxtNjSAlqY1V0xC
	 X7QhkZDTWnyrt+fGVmXg2yiTP+oKtm98iF+t0KDzRXuKDfycUxqaxo4RfzczJgIUH5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=SmEO6pCs;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=4haLhvy1;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0815D606A325
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 16:02:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0815D606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=SmEO6pCs;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=4haLhvy1
Date: Thu, 10 Dec 2026 16:02:01 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796918523;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=yg3l86+9XKo7t9W5CwONuBd7G5neD6gk1s8DacxbiAM=;
	b=SmEO6pCsstarw6yu4z2JywaVBslv0LjnVKAJD0+Xkxc0PbGgHXsNcYiVpfoZsHaDmnIySl
	QHfxJ1L9jNe3l+8DDr68EY5gZcCR2OUH1x727QC4x7k6wBZoVJa43rlPNswgw9+sB5rAW4
	lA19BK0ptQZRF5bavx9isfBVwThj2Gx7qIWT99iW/QJiaJgcweuoFQxYfD7RJaUGsr97M3
	Re4TyVsML0vg90hE6f4CRVtjqlbFDUPpr6Dw97rxmS+TKvO/ccFBTmWVKCWZ3rWFBT3kAm
	GHF6jYLMUq7/rYdGZSH2c5w6Vl7IRlEbUq0coJ5YKsXAp8U0hSp01oPobdQ5NA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796918523;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=yg3l86+9XKo7t9W5CwONuBd7G5neD6gk1s8DacxbiAM=;
	b=4haLhvy1pBd0HW1a+aNAjfu4k1As68ycJesLTLgF11KAOB6dWerxhdsYG9KunexcuB+go8
	DDzXBudRhRFn51DQ==
From: "thermal-bot for Ricardo Neri" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] thermal: intel: Keep directed package
 interrupts off after syscore shutdown
Cc: Ricardo Neri <ricardo.neri-calderon@linux.intel.com>,
 "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, daniel.lezcano@kernel.org
In-Reply-To: <20261109-dpti-custom-cpu-v1-1-ead8e2d2067e@linux.intel.com>
References: <20261109-dpti-custom-cpu-v1-1-ead8e2d2067e@linux.intel.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179691852177.3153827.7300951859907760350.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     66f2d12a84fee2b3fcc73aa64e9639431a052a15
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//66f2d12a84fee2b3fcc73aa64e9639431a052a15
Author:        Ricardo Neri <ricardo.neri-calderon@linux.intel.com>
AuthorDate:    Mon, 09 Nov 2026 19:36:28 -08:00
Committer:     Rafael J. Wysocki <rafael.j.wysocki@intel.com>
CommitterDate: Fri, 20 Nov 2026 17:32:50 +01:00

thermal: intel: Keep directed package interrupts off after syscore shutdown

On kexec, the syscore shutdown callback disables the directed package-level
thermal interrupt (DPTI) on every package. kernel_kexec() runs the callback
with CPU hotplug disabled, but re-enables CPU hotplug before
machine_shutdown() stops the other CPUs. A CPU hotplug operation in that
window directs the interrupt again: offlining the CPU that handles it
migrates the interrupt to another CPU, and a CPU coming online claims a
package that has no handler. The next kernel inherits the enable bit on
that CPU, never records the CPU as a handler, and never clears it.

Set a flag in the shutdown callback and make the CPU hotplug callbacks
leave DPTI alone once it is set. No lock is needed. The callback runs with
CPU hotplug disabled. Every later CPU hotplug operation takes
cpu_add_remove_lock, which cpu_hotplug_enable() releases after the flag is
set.

Fixes: 1e768cc92bc7 ("thermal: intel: Add a syscore shutdown callback for kex=
ec reboot")
Signed-off-by: Ricardo Neri <ricardo.neri-calderon@linux.intel.com>
Link: https://patch.msgid.link/20261109-dpti-custom-cpu-v1-1-ead8e2d2067e@lin=
ux.intel.com
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 drivers/thermal/intel/therm_throt.c | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/drivers/thermal/intel/therm_throt.c b/drivers/thermal/intel/ther=
m_throt.c
index 59520ca..1ed604b 100644
--- a/drivers/thermal/intel/therm_throt.c
+++ b/drivers/thermal/intel/therm_throt.c
@@ -578,6 +578,13 @@ static void config_directed_thermal_pkg_intr(void *info)
  */
 static unsigned int *directed_intr_handler_cpus;
=20
+/*
+ * Set by the syscore shutdown callback before it disables the directed
+ * interrupt, so that no CPU hotplug operation enables it again on the way to
+ * kexec.
+ */
+static bool directed_pkg_intr_shut_down;
+
 static bool directed_thermal_pkg_intr_supported(void)
 {
 	if (!boot_cpu_has(X86_FEATURE_DPTI))
@@ -603,6 +610,10 @@ static void disable_directed_thermal_pkg_intr_all(void)
 	if (!directed_thermal_pkg_intr_supported())
 		return;
=20
+	/*
+	 * No need to reset the handlers: callers free directed_intr_handler_cpus
+	 * or have shut DPTI down.
+	 */
 	for (i =3D 0; i < topology_max_packages(); i++) {
 		if (directed_intr_handler_cpus[i] =3D=3D nr_cpu_ids)
 			continue;
@@ -625,6 +636,9 @@ static int enable_directed_thermal_pkg_intr(unsigned int =
cpu)
 	if (pkg_id >=3D topology_max_packages())
 		return -EINVAL;
=20
+	if (directed_pkg_intr_shut_down)
+		return 0;
+
 	/* Another CPU in this package already handles the directed interrupt. */
 	if (directed_intr_handler_cpus[pkg_id] !=3D nr_cpu_ids)
 		return 0;
@@ -662,6 +676,9 @@ static void disable_directed_thermal_pkg_intr(unsigned in=
t cpu)
 	if (pkg_id >=3D topology_max_packages())
 		return;
=20
+	if (directed_pkg_intr_shut_down)
+		return;
+
 	/* Not the CPU handling the directed interrupt. */
 	if (directed_intr_handler_cpus[pkg_id] !=3D cpu)
 		return;
@@ -738,6 +755,8 @@ static int directed_pkg_intr_syscore_suspend(void *data)
=20
 static void directed_pkg_intr_syscore_shutdown(void *data)
 {
+	directed_pkg_intr_shut_down =3D true;
+
 	disable_directed_thermal_pkg_intr_all();
 }
=20
