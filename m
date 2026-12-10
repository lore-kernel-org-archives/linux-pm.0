Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918474;
	b=ccginscM75wvGU1tDFRJF+tm5wJxC80arVyGLXRgjhw+Nv/+zBqmJOV/2KyhvGsvFVDs
	 OCqhEzI6KyF0R16FLZaAO2IG1O6YJh0fz6nQS+20TS+9oAJVfr80yjdC+hY8fSAqH8PbI
	 JnsSO3fHYhoyWTrYhUjyh+SSXH5BNBIRLoZ4PSh+Q5qa2o3J5s9ODZOQvbnDW6tnI6PYl
	 BU9IBLuW5hYI0Zdh7myPkbJ0mjV8wr/DLPLAUGbieeBiwIfEkwiDZsCLgdKAxWegh/08+
	 +tUI5OdfEbl3cSpsieoTkQbqLYqNFVx/RAzArFOUkaB1QM5P+HLxb9InOB868vwEMsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918474;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=4lpNIV7XR7RXwNu5eOGxW8QldWRrMUod0EsFaykuX2Y=;
	b=ImYZ/h7YhpZuBpJvpMfJj3Ollmu83ur9Muc0oAmtjEpM1ijcXsQKDMkbWZ9AdJHJ/lt8
	 +kBDQV2On1CNYlaj/6Gj276NCxTwO347x/atmSkhyfTzBCKO9rQ/q7MzdHZVxRo3S9m12
	 u0XJLKj6SRhZ1fEaqejUppU3Q/fd6BemMzd3eM3kRdjGJ6uqdNvmpsuOqUZ4uEfPVsLnV
	 v18doHZBLf7nQWc/IHqtX8JYTB4lNIUXHtwH8FnHwnXVehM9ySnTTUhhM6hiwOKKTBnjW
	 d0qqdzpZNOEo0bQ/ETNGwrbhwkwWrxph9JUW94CbkUQjo7CGdhR3uG8T7tmWmjldIYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=Uee6rk9E;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=6I1vKD6d;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9A08606A335
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 16:01:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9A08606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=Uee6rk9E;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=6I1vKD6d
Date: Thu, 10 Dec 2026 16:01:10 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796918472;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=4lpNIV7XR7RXwNu5eOGxW8QldWRrMUod0EsFaykuX2Y=;
	b=Uee6rk9E8JMCu9q4UwhTo6F2cw45QRSlJHWZ/kQYuMsHgcFudpU0y3kFMLNdKJ/3F38Blb
	Zk+sEJSNa82hJ3OLUCzHG4AlXF4ETN5S/b6UAJC4ih7R7QKeVHur5trHGhI3aTcywgANmw
	ssZPTmY5fbJH8oXv8hHB8Z7IviaQPIRS/82+WF3kEYYyetyBmoLKtO4DjxHp+z58EyYjBH
	tuFkrAnoo+vF8Sfy5arWftsWi2xGNudXHVELfzkqEXrF+2YGtRhuUTZwjT6G1ZqbZKIiD6
	GL8Tw1wVJpiigDQk/RMEgmPpScG1+PR0b9R0XB0IgNTI1VCFjI182GpcFA59mg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796918472;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=4lpNIV7XR7RXwNu5eOGxW8QldWRrMUod0EsFaykuX2Y=;
	b=6I1vKD6dWnx05cfwYLmeL6zJB2dAq0/1pxBAk9unPTppWDqdWMny8GXQDrYxbwzPyhJdTi
	fKUPzMUovHXMrwCg==
From: "thermal-bot for Daniel Lezcano" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] smpboot: Allow restricting per-CPU
 threads to a CPU mask
Cc: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>,
 Bradley Morgan <bradley.morgan@linux.dev>,
 "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, daniel.lezcano@kernel.org
In-Reply-To: =?utf-8?q?=3C7a1e55d24c39d70caa157e6e2c823d9be5db07e7=2E1794992?=
 =?utf-8?q?905=2Egit=2Edaniel=2Elezcano=40oss=2Equalcomm=2Ecom=3E?=
References: =?utf-8?q?=3C7a1e55d24c39d70caa157e6e2c823d9be5db07e7=2E17949929?=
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
Message-ID: <179691847024.3153827.5873336945721218614.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     28d0d40c57d1907dd7ca476fe21ce6adf382897b
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//28d0d40c57d1907dd7ca476fe21ce6adf382897b
Author:        Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
AuthorDate:    Wed, 18 Nov 2026 17:15:26 +01:00
Committer:     Rafael J. Wysocki <rafael.j.wysocki@intel.com>
CommitterDate: Fri, 20 Nov 2026 20:06:22 +01:00

smpboot: Allow restricting per-CPU threads to a CPU mask

smpboot_register_percpu_thread() creates a thread for every online CPU
and registers the descriptor for subsequent CPU hotplug operations.
There is currently no way to restrict these threads to a subset of
CPUs, even when the user only needs work performed on that subset.

For example, an idle injection device targets a specific CPU mask.
Creating threads outside that mask consumes resources unnecessarily.
Supporting multiple such devices also requires each descriptor to
manage only the threads associated with its own CPUs.

Add an optional CPU mask to struct smp_hotplug_thread and apply it
throughout the thread lifecycle. Registration creates threads only for
online CPUs in the mask. CPU bring-up creates threads for selected
CPUs that were offline at registration, while parking and unparking
are restricted to the same mask.

Apply the restriction to thread destruction as well, both during
unregistration and registration failure cleanup. This is necessary
when descriptors with disjoint masks share the same per-CPU task
storage: tearing down one descriptor must not stop or clear threads
owned by another descriptor.

Reject registrations that share task storage with an existing
descriptor and have overlapping CPU masks. Check for overlaps under
smpboot_threads_lock before creating any threads, warn once and return
-EBUSY on a conflict. Checking the masks also covers offline CPUs,
whose task pointers may not yet be populated. This prevents descriptors
from sharing a thread and interfering with each other's teardown.

Default a NULL mask to cpu_possible_mask at registration, preserving
the existing all-CPU behavior and allowing the lifecycle helpers to
use the mask unconditionally. Use scoped guards for the registration
locks so all error returns release them in the correct order.

The caller must keep the mask valid and unchanged until the descriptor
is unregistered. smpboot serializes the overlap check and descriptor
registration against other registration and unregistration operations.

Signed-off-by: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
Reviewed-by: Bradley Morgan <bradley.morgan@linux.dev>
Link: https://patch.msgid.link/7a1e55d24c39d70caa157e6e2c823d9be5db07e7.17949=
92905.git.daniel.lezcano@oss.qualcomm.com
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 include/linux/smpboot.h |  6 +++++-
 kernel/smpboot.c        | 45 +++++++++++++++++++++++++++++++---------
 2 files changed, 41 insertions(+), 10 deletions(-)

diff --git a/include/linux/smpboot.h b/include/linux/smpboot.h
index 9d1bc65..57b945d 100644
--- a/include/linux/smpboot.h
+++ b/include/linux/smpboot.h
@@ -5,6 +5,7 @@
 #include <linux/types.h>
=20
 struct task_struct;
+struct cpumask;
 /* Cookie handed to the thread_fn*/
 struct smpboot_thread_data;
=20
@@ -27,6 +28,10 @@ struct smpboot_thread_data;
  *			unparked (cpu online)
  * @selfparking:	Thread is not parked by the park function.
  * @thread_comm:	The base name of the thread
+ * @cpumask:		Optional mask of CPUs on which to create threads. Must remain
+ *			valid and unchanged until the descriptor is unregistered.
+ *			Registration defaults NULL to cpu_possible_mask. Descriptors
+ *			sharing @store must have disjoint masks.
  */
 struct smp_hotplug_thread {
 	struct task_struct		* __percpu *store;
@@ -40,6 +45,7 @@ struct smp_hotplug_thread {
 	void				(*unpark)(unsigned int cpu);
 	bool				selfparking;
 	const char			*thread_comm;
+	const struct cpumask		*cpumask;
 };
=20
 int smpboot_register_percpu_thread(struct smp_hotplug_thread *plug_thread);
diff --git a/kernel/smpboot.c b/kernel/smpboot.c
index 3f60e8c..c618534 100644
--- a/kernel/smpboot.c
+++ b/kernel/smpboot.c
@@ -170,6 +170,9 @@ __smpboot_create_thread(struct smp_hotplug_thread *ht, un=
signed int cpu)
 	struct task_struct *tsk =3D *per_cpu_ptr(ht->store, cpu);
 	struct smpboot_thread_data *td;
=20
+	if (!cpumask_test_cpu(cpu, ht->cpumask))
+		return 0;
+
 	if (tsk)
 		return 0;
=20
@@ -227,6 +230,9 @@ static void smpboot_unpark_thread(struct smp_hotplug_thre=
ad *ht, unsigned int cp
 {
 	struct task_struct *tsk =3D *per_cpu_ptr(ht->store, cpu);
=20
+	if (!cpumask_test_cpu(cpu, ht->cpumask))
+		return;
+
 	if (!ht->selfparking)
 		kthread_unpark(tsk);
 }
@@ -246,6 +252,9 @@ static void smpboot_park_thread(struct smp_hotplug_thread=
 *ht, unsigned int cpu)
 {
 	struct task_struct *tsk =3D *per_cpu_ptr(ht->store, cpu);
=20
+	if (!cpumask_test_cpu(cpu, ht->cpumask))
+		return;
+
 	if (tsk && !ht->selfparking)
 		kthread_park(tsk);
 }
@@ -269,6 +278,9 @@ static void smpboot_destroy_threads(struct smp_hotplug_th=
read *ht)
 	for_each_possible_cpu(cpu) {
 		struct task_struct *tsk =3D *per_cpu_ptr(ht->store, cpu);
=20
+		if (!cpumask_test_cpu(cpu, ht->cpumask))
+			continue;
+
 		if (tsk) {
 			kthread_stop_put(tsk);
 			*per_cpu_ptr(ht->store, cpu) =3D NULL;
@@ -281,28 +293,41 @@ static void smpboot_destroy_threads(struct smp_hotplug_=
thread *ht)
  * 					    to hotplug
  * @plug_thread:	Hotplug thread descriptor
  *
- * Creates and starts the threads on all online cpus.
+ * Creates and starts the threads on online CPUs selected by the descriptor's
+ * cpumask, or all online CPUs if no mask is specified.
+ *
+ * Return: 0 on success, -EBUSY if a registered descriptor shares the same t=
ask
+ * storage and has an overlapping CPU mask, or a thread creation error.
  */
 int smpboot_register_percpu_thread(struct smp_hotplug_thread *plug_thread)
 {
+	struct smp_hotplug_thread *ht;
 	unsigned int cpu;
-	int ret =3D 0;
+	int ret;
+
+	if (!plug_thread->cpumask)
+		plug_thread->cpumask =3D cpu_possible_mask;
+
+	guard(cpus_read_lock)();
+	guard(mutex)(&smpboot_threads_lock);
+
+	list_for_each_entry(ht, &hotplug_threads, list) {
+		if (ht->store !=3D plug_thread->store)
+			continue;
+		if (WARN_ON_ONCE(cpumask_intersects(ht->cpumask, plug_thread->cpumask)))
+			return -EBUSY;
+	}
=20
-	cpus_read_lock();
-	mutex_lock(&smpboot_threads_lock);
 	for_each_online_cpu(cpu) {
 		ret =3D __smpboot_create_thread(plug_thread, cpu);
 		if (ret) {
 			smpboot_destroy_threads(plug_thread);
-			goto out;
+			return ret;
 		}
 		smpboot_unpark_thread(plug_thread, cpu);
 	}
 	list_add(&plug_thread->list, &hotplug_threads);
-out:
-	mutex_unlock(&smpboot_threads_lock);
-	cpus_read_unlock();
-	return ret;
+	return 0;
 }
 EXPORT_SYMBOL_GPL(smpboot_register_percpu_thread);
=20
@@ -310,7 +335,7 @@ EXPORT_SYMBOL_GPL(smpboot_register_percpu_thread);
  * smpboot_unregister_percpu_thread - Unregister a per_cpu thread related to=
 hotplug
  * @plug_thread:	Hotplug thread descriptor
  *
- * Stops all threads on all possible cpus.
+ * Stops all threads associated with the descriptor, including offline CPUs.
  */
 void smpboot_unregister_percpu_thread(struct smp_hotplug_thread *plug_thread)
 {
