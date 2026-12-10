Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918473;
	b=OF/NWsONKEwtNE0oOF0KJ6vEjI02uc8xnu2PxMmrp2H6xnV7O+XIorDMRaQKXJdMZBSg
	 /uq8PxgYW55Db0mF2g7HcEzmxLjjRLTyqrCjIin/1qzztPx7GtD1b+QRPNqFoELjwAmLJ
	 1u0Cv0fifpc/PQCO7tvrAerKGNGfCAQnba0KT7iCXkcVxZ/JOk4U1Y6wowCcn8qOBheUd
	 quVk0YZn56oiwwsQyJpZ0EtOUTwuzuM8ClgJ+Y9FZS+aojA+zjDGGPbuCx1BIedGlMGWk
	 m+nW5eCrTY2/v8bfG0QWedva7UXNPhQNr4ZVM462069bii+XDpp2rfxdhepltcYcu4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918473;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=W6bybqQMyUlyQ6vt3UocnExmIR0lAHfJYlSobCcy2R0=;
	b=oHgR4hoLuyHjjNbK4b1ywVdao8po/1WCao2WylPNtRSHePG9sJUMFw5fIIrOReYtQ3av
	 r3WxiyKFVPdj2budyCBlPzrAiVw0O1ylamvIeLn60UAbVicSv2L62wFbUBaokGU1mQqLL
	 AjRIdmITk5ChyP3EjxTjobf218hQxhEKGGoTbTf4YX/y+AU8tZHMDPhKraODy8hx826Uk
	 oaV+ik9maiELLCOMdBDfbYlw/kYnBeS4Ks7hKrB5b+F7BeGoKqVtY2jsDS6hMP8j4XrRk
	 o6W6cQ05+nQ0dg9DTl5xf82NI1a/NLiS0SYZodzJQxfIfShN3mo4Yi6SJXJDGTNOmPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=PM1ONiSs;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=+J+RbMlD;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B08BE606A31A
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 16:01:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B08BE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=PM1ONiSs;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=+J+RbMlD
Date: Thu, 10 Dec 2026 16:01:07 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796918470;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=W6bybqQMyUlyQ6vt3UocnExmIR0lAHfJYlSobCcy2R0=;
	b=PM1ONiSsefRsmeqgXzUYU6kD/TuJW7KLiPIXietVXOPdKk9LOWZ1gq9JnFeTuCxKpnSgqt
	OKXFMP9AC4ahp/MULr2vqDCmdPoQwB1G0gsqcfUxaxbbnBaChszr7aiN3qtrXNESnY9SSy
	wBOJ42SMKeREGty8okfi0+FZxVXd03OtuHhRV0V9TnklhAY/ruvREhBhHeycEzpjD/vh5X
	QUXJLU2oqzQNkxxz6wdEmg/frM+/ONuAIbgKBU5/Byxi/p/1Zbx8jLGUsD/BO33h9MnXVo
	OnNs+cCwrNtLByfFk9Or2cI1OSg05zOYXnk9+CeZ3KygByCJdx4t8j8s3lxyBA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796918470;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=W6bybqQMyUlyQ6vt3UocnExmIR0lAHfJYlSobCcy2R0=;
	b=+J+RbMlDmR1yFZZnxlHYs11NbEpNJBj5mgxrMvhPEwpcAkmEf9jHsbVcgCulqaoMoHJ0XE
	Eh8Ipwwu+gELisBw==
From: "thermal-bot for Daniel Lezcano" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] powercap: idle_inject: Create per-CPU
 threads on registration
Cc: Andrew Morton <akpm@linux-foundation.org>,
 Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>,
 Bradley Morgan <brads@mainlining.org>,
 "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, daniel.lezcano@kernel.org
In-Reply-To: =?utf-8?q?=3C0fd0b28b29f6d9ad38bc91f3582bfee511fbf4f8=2E1794992?=
 =?utf-8?q?905=2Egit=2Edaniel=2Elezcano=40oss=2Equalcomm=2Ecom=3E?=
References: =?utf-8?q?=3C0fd0b28b29f6d9ad38bc91f3582bfee511fbf4f8=2E17949929?=
 =?utf-8?q?05=2Egit=2Edaniel=2Elezcano=40oss=2Equalcomm=2Ecom=3E?=
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179691846758.3153827.17881917090311336476.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     35fcc94e90bc84960351d1bcb60c237eaea40914
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//35fcc94e90bc84960351d1bcb60c237eaea40914
Author:        Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
AuthorDate:    Wed, 18 Nov 2026 11:33:49 +01:00
Committer:     Rafael J. Wysocki <rafael.j.wysocki@intel.com>
CommitterDate: Fri, 20 Nov 2026 20:11:19 +01:00

powercap: idle_inject: Create per-CPU threads on registration

Create idle injection threads when a device registers instead of
creating them unconditionally during early initialization. Destroy the
threads when the device unregisters.

Use a per-device smpboot descriptor with the device's CPU mask so thread
creation and CPU hotplug handling are limited to the CPUs registered by
that device. Allow stopping devices whose offline CPUs have not yet had
a thread created, and update the registration documentation to describe
the thread lifecycle and possible failures.

Serialize CPU ownership checks and claims with a framework-wide mutex.
Without serialization, registrations with overlapping masks can both
observe an unclaimed CPU and overwrite each other's device pointer.
Their smpboot descriptors can then share the same per-CPU task, allowing
one device's teardown to destroy a thread belonging to another device.
Registration rollback can also clear another caller's ownership.

Hold the mutex through smpboot registration and failure rollback, and
during thread unregistration through ownership release. This prevents a
CPU from being claimed again until its previous thread is destroyed.

Stop idle injection before acquiring the mutex, keeping timer callback
cancellation and stop-side hotplug exclusion outside the ownership
critical section. Neither the idle injection threads nor their smpboot
hotplug paths acquire this mutex. The existing caller-side lifecycle
synchronization requirement remains in effect.

Reported-by: Andrew Morton <akpm@linux-foundation.org>
Signed-off-by: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
Reviewed-by: Bradley Morgan <brads@mainlining.org>
Link: https://patch.msgid.link/0fd0b28b29f6d9ad38bc91f3582bfee511fbf4f8.17949=
92905.git.daniel.lezcano@oss.qualcomm.com
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 drivers/powercap/idle_inject.c | 69 ++++++++++++++++++++-------------
 1 file changed, 42 insertions(+), 27 deletions(-)

diff --git a/drivers/powercap/idle_inject.c b/drivers/powercap/idle_inject.c
index a25eb20..24646b8 100644
--- a/drivers/powercap/idle_inject.c
+++ b/drivers/powercap/idle_inject.c
@@ -10,11 +10,9 @@
  * It relies on the smpboot kthreads feature providing common code for CPU
  * hotplug and thread [un]parking.
  *
- * All of the kthreads used for idle injection are created at init time.
- *
- * Next, the users of the idle injection framework provide a cpumask via
- * its register function. The kthreads will be synchronized with respect to
- * this cpumask.
+ * Users of the idle injection framework provide a cpumask via its register
+ * function. The kthreads are created on demand for CPUs in this mask and
+ * will be synchronized with respect to it.
  *
  * The idle + run duration is specified via separate helpers and that allows
  * idle injection to be started.
@@ -40,6 +38,7 @@
 #include <linux/cpu.h>
 #include <linux/hrtimer.h>
 #include <linux/kthread.h>
+#include <linux/mutex.h>
 #include <linux/sched.h>
 #include <linux/slab.h>
 #include <linux/smpboot.h>
@@ -60,6 +59,7 @@ struct idle_inject_thread {
 /**
  * struct idle_inject_device - idle injection data
  * @timer: idle injection period timer
+ * @threads: per-device CPU hotplug thread descriptor
  * @idle_duration_us: duration of CPU idle time to inject
  * @run_duration_us: duration of CPU run time to allow
  * @latency_us: max allowed latency
@@ -82,6 +82,7 @@ struct idle_inject_thread {
  */
 struct idle_inject_device {
 	struct hrtimer timer;
+	struct smp_hotplug_thread threads;
 	unsigned int idle_duration_us;
 	unsigned int run_duration_us;
 	unsigned int latency_us;
@@ -92,6 +93,9 @@ struct idle_inject_device {
 static DEFINE_PER_CPU(struct idle_inject_thread, idle_inject_thread);
 static DEFINE_PER_CPU(struct idle_inject_device *, idle_inject_device);
=20
+/* Serialize CPU ownership changes and the associated thread lifecycle. */
+static DEFINE_MUTEX(idle_inject_lock);
+
 /**
  * idle_inject_wakeup - Wake up idle injection threads
  * @ii_dev: target idle injection device
@@ -279,7 +283,8 @@ void idle_inject_stop(struct idle_inject_device *ii_dev)
 		iit =3D per_cpu_ptr(&idle_inject_thread, cpu);
 		iit->should_run =3D 0;
=20
-		wait_task_inactive(iit->tsk, TASK_ANY);
+		if (iit->tsk)
+			wait_task_inactive(iit->tsk, TASK_ANY);
 	}
=20
 	cpu_hotplug_enable();
@@ -319,12 +324,12 @@ static int idle_inject_should_run(unsigned int cpu)
  * idle
  *
  * This function creates an idle injection control device structure for the
- * given set of CPUs and initializes the timer associated with it. This
+ * given set of CPUs, registers their kthreads and initializes the timer. Th=
is
  * function also allows to register update()callback.
  * It does not start any injection cycles.
  *
- * Return: NULL if memory allocation fails, idle injection control device
- * pointer on success.
+ * Return: NULL if allocation or thread registration fails, or a CPU is alre=
ady
+ * registered; idle injection control device pointer on success.
  */
=20
 struct idle_inject_device *idle_inject_register_full(struct cpumask *cpumask,
@@ -342,6 +347,8 @@ struct idle_inject_device *idle_inject_register_full(stru=
ct cpumask *cpumask,
 	ii_dev->latency_us =3D UINT_MAX;
 	ii_dev->update =3D update;
=20
+	mutex_lock(&idle_inject_lock);
+
 	for_each_cpu(cpu, to_cpumask(ii_dev->cpumask)) {
=20
 		if (per_cpu(idle_inject_device, cpu)) {
@@ -352,6 +359,20 @@ struct idle_inject_device *idle_inject_register_full(str=
uct cpumask *cpumask,
 		per_cpu(idle_inject_device, cpu) =3D ii_dev;
 	}
=20
+	ii_dev->threads =3D (struct smp_hotplug_thread) {
+		.store =3D &idle_inject_thread.tsk,
+		.setup =3D idle_inject_setup,
+		.thread_fn =3D idle_inject_fn,
+		.thread_comm =3D "idle_inject/%u",
+		.thread_should_run =3D idle_inject_should_run,
+		.cpumask =3D to_cpumask(ii_dev->cpumask),
+	};
+
+	if (smpboot_register_percpu_thread(&ii_dev->threads))
+		goto out_rollback;
+
+	mutex_unlock(&idle_inject_lock);
+
 	return ii_dev;
=20
 out_rollback:
@@ -361,6 +382,8 @@ out_rollback:
 		per_cpu(idle_inject_device, cpu_rb) =3D NULL;
 	}
=20
+	mutex_unlock(&idle_inject_lock);
+
 	kfree(ii_dev);
=20
 	return NULL;
@@ -372,11 +395,11 @@ EXPORT_SYMBOL_NS_GPL(idle_inject_register_full, "IDLE_I=
NJECT");
  * @cpumask: CPUs to be affected by idle injection
  *
  * This function creates an idle injection control device structure for the
- * given set of CPUs and initializes the timer associated with it.  It does =
not
- * start any injection cycles.
+ * given set of CPUs, registers their kthreads and initializes the timer. It
+ * does not start any injection cycles.
  *
- * Return: NULL if memory allocation fails, idle injection control device
- * pointer on success.
+ * Return: NULL if allocation or thread registration fails, or a CPU is alre=
ady
+ * registered; idle injection control device pointer on success.
  */
 struct idle_inject_device *idle_inject_register(struct cpumask *cpumask)
 {
@@ -398,23 +421,15 @@ void idle_inject_unregister(struct idle_inject_device *=
ii_dev)
=20
 	idle_inject_stop(ii_dev);
=20
+	mutex_lock(&idle_inject_lock);
+
+	smpboot_unregister_percpu_thread(&ii_dev->threads);
+
 	for_each_cpu(cpu, to_cpumask(ii_dev->cpumask))
 		per_cpu(idle_inject_device, cpu) =3D NULL;
=20
+	mutex_unlock(&idle_inject_lock);
+
 	kfree(ii_dev);
 }
 EXPORT_SYMBOL_NS_GPL(idle_inject_unregister, "IDLE_INJECT");
-
-static struct smp_hotplug_thread idle_inject_threads =3D {
-	.store =3D &idle_inject_thread.tsk,
-	.setup =3D idle_inject_setup,
-	.thread_fn =3D idle_inject_fn,
-	.thread_comm =3D "idle_inject/%u",
-	.thread_should_run =3D idle_inject_should_run,
-};
-
-static int __init idle_inject_init(void)
-{
-	return smpboot_register_percpu_thread(&idle_inject_threads);
-}
-early_initcall(idle_inject_init);
