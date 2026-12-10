Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918523;
	b=n7h1qA54ce3gqq1HZRCKFwbf3OpxZm+313wbBzvlIrYanhkafVyQrs6qCc0F7+QsTWZR
	 8791BRyOd7BeiYfOxDqWp9t1VeBeX6c1NBORkC6Pwy7mjiBfK/bkqb7KMhwOeHpdlml5A
	 WjtaZahFwG4JpxC7j8zJqI9JxEiLuZ4o8oypex2sb//WnwmYox6PayO3rYsoJB6hK/eDD
	 NV/1OVY0BBFoYKv4m7IUDhhFJYhORRi3liKsx+3FBXkGzJeJKIEqlE6roZxXYaH1B1d8Q
	 855R7tGK+7IHLAJRpIm761Y6g4OYIHJo5KshlwyX3sbdBIWqjd3eSJlTPMnBfydaziA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918523;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=qHmTzVppEsdfGvCzOTFO0Yi8bhpZyCjLS+tc8vXrCFo=;
	b=q0MAeMNGCqq68ZxhxflVinxEXdIoYci0sDfZFSzVPMmPQKzojofMG1WUL36J+NoHT4QW
	 ZpbVpdMOU8QGyMeGOI+7SA9nHYbOWSTGPYGkLKGDIXytRHlEoGEr+AUZSW6xfo8/20WSN
	 PZ+5nPLgFqC4TbEqHUetADJ1FH8pO+nbgmOj9JUHEd79oZ2kqjfW5Hw/+9SaIdoA3WMo2
	 z8l+t15ivUtDq+LjIEjK4s/wYQc7jNVipseUQj5PMYeJj6OkJo0ujDa+L5GLR1BQ6uifT
	 qvk0f0v6GSVWwJ5IPNmN2KFKa/o77r89H7nDdaUMi8m28pZJdwO9DwAiPGbRXDCz9lQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=r9seiDDq;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=ubwakFfg;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76489606A325
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 16:02:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76489606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=r9seiDDq;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=ubwakFfg
Date: Thu, 10 Dec 2026 16:01:56 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796918518;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=qHmTzVppEsdfGvCzOTFO0Yi8bhpZyCjLS+tc8vXrCFo=;
	b=r9seiDDqKDVcKEOwdhOZbe8Ob6Zb8TQsf9UrRdJyJvS/aSt3+jWrZfKLLNvy4f1935XM54
	JSarKrdz+nR7uM7ToXYD5dAZnyCRQeWMhEv89EcxfwDyZYCmTz+uULsMJcothRNg4iBmGC
	A+crqYLlXNRJP544MLk9a0hVEGtTzgbWRTvfDog+rMLxUr3JH0xrulLCQ7+3el4P5fBE0l
	V98/qv/4x89K8+21UfKr4Ir1B8PPrCpe+cTPsUPrmd2ghhOwELGrnpMBEUHnlp9hYxGxzV
	hZ2U0Gu12Y5DpWW9QvkjpOWAisl1ydlEvDtncQ3Km+h9aHFb3Dc1p7oSflnu/Q==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796918518;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=qHmTzVppEsdfGvCzOTFO0Yi8bhpZyCjLS+tc8vXrCFo=;
	b=ubwakFfgWf/2soeS/l89+soHBHfKD0glKYjctGkLQwrhKwF4IxjccmeOGfrDZ3MNnYcTth
	qh+yhYWsnFE4TiDA==
From: "thermal-bot for Ricardo Neri" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] thermal: intel: dpti: Adopt the dpti_
 prefix and the owner terminology
Cc: Ricardo Neri <ricardo.neri-calderon@linux.intel.com>,
 "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, daniel.lezcano@kernel.org
In-Reply-To: <20261109-dpti-custom-cpu-v1-4-ead8e2d2067e@linux.intel.com>
References: <20261109-dpti-custom-cpu-v1-4-ead8e2d2067e@linux.intel.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179691851677.3153827.3871939682015020719.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     3fb05c4d5a82bc55ff01536d9b1509c71515dff8
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//3fb05c4d5a82bc55ff01536d9b1509c71515dff8
Author:        Ricardo Neri <ricardo.neri-calderon@linux.intel.com>
AuthorDate:    Mon, 09 Nov 2026 19:36:31 -08:00
Committer:     Rafael J. Wysocki <rafael.j.wysocki@intel.com>
CommitterDate: Fri, 20 Nov 2026 17:32:51 +01:00

thermal: intel: dpti: Adopt the dpti_ prefix and the owner terminology

The functions and variables that implement the directed package-level
thermal interrupt (DPTI) are spelled four different ways:
directed_thermal_pkg_intr, directed_pkg_thermal_intr, directed_pkg_intr,
and directed_intr. No single spelling covers the whole group, so no single
grep finds it. The longhand also yields names of up to 37 characters, which
crowds the 80-column limit at the call sites.

x86 already uses the short form in the X86_FEATURE_DPTI feature bit and in
the DPTI field names of MSR_IA32_THERM_INTERRUPT and
MSR_IA32_PACKAGE_THERM_STATUS. Reuse it for the C symbols as well: the
namespace becomes uniform, shorter, and greps as one unit.

These names also call the CPU that receives the interrupt the "handler",
which reads as the interrupt service routine. Across the kernel the noun
names a function rather than a CPU. Call that CPU the owner instead. The
handling of the Corrected Machine Check Interrupt already uses this
vocabulary for the same problem: mce_banks_owned tracks which CPU services
each of a package's shared banks, and cmci_rediscover() hands that duty to
another CPU when the owner goes offline.

A planned sysfs attribute, package_interrupt_owner, will use the term too.

No functional change intended.

Signed-off-by: Ricardo Neri <ricardo.neri-calderon@linux.intel.com>
Link: https://patch.msgid.link/20261109-dpti-custom-cpu-v1-4-ead8e2d2067e@lin=
ux.intel.com
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 drivers/thermal/intel/therm_throt.c | 129 +++++++++++++--------------
 1 file changed, 63 insertions(+), 66 deletions(-)

diff --git a/drivers/thermal/intel/therm_throt.c b/drivers/thermal/intel/ther=
m_throt.c
index d89362d..a170dcc 100644
--- a/drivers/thermal/intel/therm_throt.c
+++ b/drivers/thermal/intel/therm_throt.c
@@ -477,7 +477,7 @@ static int __init int_pln_enable_setup(char *s)
 __setup("int_pln_enable", int_pln_enable_setup);
=20
 #ifdef CONFIG_SYSFS
-static int check_directed_thermal_pkg_intr_ack(void)
+static int dpti_wait_for_ack(void)
 {
 	unsigned int count =3D 15000;
 	u64 msr_val;
@@ -500,7 +500,7 @@ static int check_directed_thermal_pkg_intr_ack(void)
 	return 0;
 }
=20
-static void config_directed_thermal_pkg_intr(void *info)
+static void dpti_config(void *info)
 {
 	bool enable =3D *((bool *)info);
 	u64 msr_val;
@@ -520,21 +520,21 @@ static void config_directed_thermal_pkg_intr(void *info)
  * hotplug is inactive: the init and cleanup paths as well as syscore callba=
cks.
  * No extra locking needed.
  */
-static unsigned int *directed_intr_handler_cpus;
+static unsigned int *dpti_owner_cpus;
=20
 /*
  * Set by the syscore shutdown callback before it disables the directed
  * interrupt, so that no CPU hotplug operation enables it again on the way to
  * kexec.
  */
-static bool directed_pkg_intr_shut_down;
+static bool dpti_shut_down;
=20
-static bool directed_thermal_pkg_intr_supported(void)
+static bool dpti_supported(void)
 {
 	if (!boot_cpu_has(X86_FEATURE_DPTI))
 		return false;
=20
-	if (!directed_intr_handler_cpus)
+	if (!dpti_owner_cpus)
 		return false;
=20
 	return true;
@@ -546,53 +546,52 @@ static bool directed_thermal_pkg_intr_supported(void)
  * deadlocks in SMP function calls. The syscore shutdown callback also calls
  * this function, but runs with CPU hotplug disabled (and interrupts enabled=
).
  */
-static void disable_directed_thermal_pkg_intr_all(void)
+static void dpti_clear_all(void)
 {
 	bool enable =3D false;
 	int i;
=20
-	if (!directed_thermal_pkg_intr_supported())
+	if (!dpti_supported())
 		return;
=20
 	/*
-	 * No need to reset the handlers: callers free directed_intr_handler_cpus
-	 * or have shut DPTI down.
+	 * No need to reset the owners: callers free dpti_owner_cpus or have shut
+	 * DPTI down.
 	 */
 	for (i =3D 0; i < topology_max_packages(); i++) {
-		if (directed_intr_handler_cpus[i] =3D=3D nr_cpu_ids)
+		if (dpti_owner_cpus[i] =3D=3D nr_cpu_ids)
 			continue;
=20
-		smp_call_function_single(directed_intr_handler_cpus[i],
-					 config_directed_thermal_pkg_intr,
+		smp_call_function_single(dpti_owner_cpus[i], dpti_config,
 					 &enable, true);
 	}
 }
=20
-static int enable_directed_thermal_pkg_intr(unsigned int cpu)
+static int dpti_online(unsigned int cpu)
 {
 	bool enable =3D true;
 	u16 pkg_id;
=20
-	if (!directed_thermal_pkg_intr_supported())
+	if (!dpti_supported())
 		return 0;
=20
 	pkg_id =3D topology_logical_package_id(cpu);
 	if (pkg_id >=3D topology_max_packages())
 		return -EINVAL;
=20
-	if (directed_pkg_intr_shut_down)
+	if (dpti_shut_down)
 		return 0;
=20
-	/* Another CPU in this package already handles the directed interrupt. */
-	if (directed_intr_handler_cpus[pkg_id] !=3D nr_cpu_ids)
+	/* Another CPU in this package already owns the directed interrupt. */
+	if (dpti_owner_cpus[pkg_id] !=3D nr_cpu_ids)
 		return 0;
=20
 	thermal_clear_package_intr_status(PACKAGE_LEVEL,
 					  PACKAGE_THERM_STATUS_DPTI_ACK);
=20
-	config_directed_thermal_pkg_intr(&enable);
-	if (!check_directed_thermal_pkg_intr_ack()) {
-		directed_intr_handler_cpus[pkg_id] =3D cpu;
+	dpti_config(&enable);
+	if (!dpti_wait_for_ack()) {
+		dpti_owner_cpus[pkg_id] =3D cpu;
 		return 0;
 	}
=20
@@ -602,29 +601,29 @@ static int enable_directed_thermal_pkg_intr(unsigned in=
t cpu)
 	 * CPUs may come online and would otherwise keep trying.
 	 */
 	enable =3D false;
-	config_directed_thermal_pkg_intr(&enable);
+	dpti_config(&enable);
=20
 	return -ETIMEDOUT;
 }
=20
-static void disable_directed_thermal_pkg_intr(unsigned int cpu)
+static void dpti_offline(unsigned int cpu)
 {
 	unsigned int new_cpu;
 	bool enable;
 	u16 pkg_id;
=20
-	if (!directed_thermal_pkg_intr_supported())
+	if (!dpti_supported())
 		return;
=20
 	pkg_id =3D topology_logical_package_id(cpu);
 	if (pkg_id >=3D topology_max_packages())
 		return;
=20
-	if (directed_pkg_intr_shut_down)
+	if (dpti_shut_down)
 		return;
=20
-	/* Not the CPU handling the directed interrupt. */
-	if (directed_intr_handler_cpus[pkg_id] !=3D cpu)
+	/* Not the owner of the directed interrupt. */
+	if (dpti_owner_cpus[pkg_id] !=3D cpu)
 		return;
=20
 	/*
@@ -646,8 +645,7 @@ static void disable_directed_thermal_pkg_intr(unsigned in=
t cpu)
 		 * but it does not reach this path because all the secondary
 		 * CPUs are offline.
 		 */
-		smp_call_function_single(new_cpu, config_directed_thermal_pkg_intr,
-					 &enable, true);
+		smp_call_function_single(new_cpu, dpti_config, &enable, true);
 	}
=20
 	/*
@@ -657,9 +655,8 @@ static void disable_directed_thermal_pkg_intr(unsigned in=
t cpu)
 	 * receive it.
 	 */
 	enable =3D false;
-	if (new_cpu < nr_cpu_ids && check_directed_thermal_pkg_intr_ack()) {
-		smp_call_function_single(new_cpu, config_directed_thermal_pkg_intr,
-					 &enable, true);
+	if (new_cpu < nr_cpu_ids && dpti_wait_for_ack()) {
+		smp_call_function_single(new_cpu, dpti_config, &enable, true);
=20
 		pr_warn_once("Failed to redirect package thermal interrupt from CPU%u to C=
PU%u; reverting to broadcast\n",
 			     cpu, new_cpu);
@@ -671,76 +668,76 @@ static void disable_directed_thermal_pkg_intr(unsigned =
int cpu)
 	 * Clear the directed interrupt on @cpu. Hardware acknowledgment can be
 	 * ignored since @cpu is going offline.
 	 */
-	config_directed_thermal_pkg_intr(&enable);
+	dpti_config(&enable);
=20
-	directed_intr_handler_cpus[pkg_id] =3D (new_cpu < nr_cpu_ids) ? new_cpu : n=
r_cpu_ids;
+	dpti_owner_cpus[pkg_id] =3D (new_cpu < nr_cpu_ids) ? new_cpu : nr_cpu_ids;
 }
=20
 /*
- * CPU0 may be handling the directed interrupt, but the CPU hotplug callbacks
- * are not called for CPU0 during suspend and resume.
+ * CPU0 may own the directed interrupt, but the CPU hotplug callbacks are not
+ * called for CPU0 during suspend and resume.
  */
-static void directed_pkg_intr_syscore_resume(void *data)
+static void dpti_syscore_resume(void *data)
 {
 	/*
 	 * We can't do anything to handle errors. If direction fails for CPU0,
 	 * another CPU will take over or disable direction entirely during CPU
 	 * hotplug.
 	 */
-	enable_directed_thermal_pkg_intr(0);
+	dpti_online(0);
 }
=20
-static int directed_pkg_intr_syscore_suspend(void *data)
+static int dpti_syscore_suspend(void *data)
 {
-	disable_directed_thermal_pkg_intr(0);
+	dpti_offline(0);
=20
 	return 0;
 }
=20
-static void directed_pkg_intr_syscore_shutdown(void *data)
+static void dpti_syscore_shutdown(void *data)
 {
-	directed_pkg_intr_shut_down =3D true;
+	dpti_shut_down =3D true;
=20
-	disable_directed_thermal_pkg_intr_all();
+	dpti_clear_all();
 }
=20
-static const struct syscore_ops directed_pkg_intr_pm_ops =3D {
-	.resume =3D directed_pkg_intr_syscore_resume,
-	.suspend =3D directed_pkg_intr_syscore_suspend,
-	.shutdown =3D directed_pkg_intr_syscore_shutdown,
+static const struct syscore_ops dpti_syscore_ops =3D {
+	.resume =3D dpti_syscore_resume,
+	.suspend =3D dpti_syscore_suspend,
+	.shutdown =3D dpti_syscore_shutdown,
 };
=20
-static struct syscore directed_pkg_intr_pm =3D {
-	.ops =3D &directed_pkg_intr_pm_ops,
+static struct syscore dpti_syscore =3D {
+	.ops =3D &dpti_syscore_ops,
 };
=20
-static __init void init_directed_pkg_intr(void)
+static __init void dpti_init(void)
 {
 	int i;
=20
 	if (!boot_cpu_has(X86_FEATURE_DPTI))
 		return;
=20
-	directed_intr_handler_cpus =3D kmalloc_objs(*directed_intr_handler_cpus,
-						  topology_max_packages());
-	if (!directed_intr_handler_cpus)
+	dpti_owner_cpus =3D kmalloc_objs(*dpti_owner_cpus,
+				       topology_max_packages());
+	if (!dpti_owner_cpus)
 		return;
=20
 	for (i =3D 0; i < topology_max_packages(); i++)
-		directed_intr_handler_cpus[i] =3D nr_cpu_ids;
+		dpti_owner_cpus[i] =3D nr_cpu_ids;
=20
-	register_syscore(&directed_pkg_intr_pm);
+	register_syscore(&dpti_syscore);
 }
=20
-static void cleanup_directed_pkg_thermal_intr(void)
+static void dpti_cleanup(void)
 {
-	if (!directed_thermal_pkg_intr_supported())
+	if (!dpti_supported())
 		return;
=20
-	unregister_syscore(&directed_pkg_intr_pm);
-	disable_directed_thermal_pkg_intr_all();
-	kfree(directed_intr_handler_cpus);
-	directed_intr_handler_cpus =3D NULL;
+	unregister_syscore(&dpti_syscore);
+	dpti_clear_all();
+	kfree(dpti_owner_cpus);
+	dpti_owner_cpus =3D NULL;
 }
=20
 /* Add/Remove thermal_throttle interface for CPU device: */
@@ -827,9 +824,9 @@ static int thermal_throttle_online(unsigned int cpu)
 	 */
 	intel_hfi_online(cpu);
=20
-	if (enable_directed_thermal_pkg_intr(cpu)) {
+	if (dpti_online(cpu)) {
 		pr_info_once("Failed to direct package thermal interrupts. All CPUs will r=
eceive it\n");
-		cleanup_directed_pkg_thermal_intr();
+		dpti_cleanup();
 	}
=20
 	/* Unmask the thermal vector after the above workqueues are initialized. */
@@ -849,7 +846,7 @@ static int thermal_throttle_offline(unsigned int cpu)
 	l =3D apic_read(APIC_LVTTHMR);
 	apic_write(APIC_LVTTHMR, l | APIC_LVT_MASKED);
=20
-	disable_directed_thermal_pkg_intr(cpu);
+	dpti_offline(cpu);
=20
 	intel_hfi_offline(cpu);
=20
@@ -870,7 +867,7 @@ static __init int thermal_throttle_init_device(void)
 	if (!atomic_read(&therm_throt_en))
 		return 0;
=20
-	init_directed_pkg_intr();
+	dpti_init();
=20
 	intel_hfi_init();
=20
@@ -880,7 +877,7 @@ static __init int thermal_throttle_init_device(void)
 	if (ret >=3D 0)
 		return 0;
=20
-	cleanup_directed_pkg_thermal_intr();
+	dpti_cleanup();
=20
 	return ret;
 }
