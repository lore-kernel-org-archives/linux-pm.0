Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918505;
	b=ll+a6oXHpPwp9esqIQq/Ujxs7z0rRDDmSF604jW5CB+D4OWFRIzDghnT0xoQa3noSEPs
	 KjtFpJq1b3CUDZrndU0j+x9ZSuQK2W3SpGuvdnEn09FPG3+QePUi8gkORWXsUi2TcKouR
	 l0Ujx/KdxORhwNpQazVlHydbkNh3K+nQeFBuhRR1usk53FJlyD89HhTiUYSXRDi9rs240
	 IKtlhn2BZI+diUo7tSYibQMbJWqoc4hygreeKqvsgELt+xzRpCD4IoUDB0NuesHckfvnc
	 yPG1/SGQmsu2x+gJ9soI5g4zMe3X4n4OZB9yZ1Lv4WR4QvF9LOVojZpwZ/Hdf5C5rUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918505;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=3ZYg2/MFNzSxr3e3/fDnALEs4DNp/Fu2UeL2NpO9cxM=;
	b=XgkzzQVMahQa9ztNqMIZBkE+WpLLL8FKXtArVIFG7Glo5O/WBMVPznvJ3f88npYzhz+D
	 E5TbLZx5zaWUQwPBhWDsbPzb0LOoEfi1zB8jDFuJizSTTieyWstKzLyjCxch01qKGOBb7
	 jof4HI9G+SIkQu1imp8Qd6h6Qu36QYD+e/ZbnQk6xwmBETkPL7qFoEs3aEwlaP/HXeNB7
	 LZbiSb7kTdISS1KhdhZiv3U4RvpqvB86gTpPff4lIiKg4xu7VpMKW3FInMnrgXZJ3VZtB
	 r5WtYSV/BZmdDuUNGE/3yB+wkKI2kKw64pkYVzN4mme6xaqkxHVuCwovGp9xSkJobLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=45AvyNlz;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=b49HVsHp;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99BF6606A331
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 16:01:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99BF6606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=45AvyNlz;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=b49HVsHp
Date: Thu, 10 Dec 2026 16:01:41 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796918503;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=3ZYg2/MFNzSxr3e3/fDnALEs4DNp/Fu2UeL2NpO9cxM=;
	b=45AvyNlzIR7b1Xhl1S8OtpI+GGaAyXdpXVnkIEJssAxyCVwy0GhO+b7qCB0KRcZixPx2z0
	WlrGhBv5ObfL328kKeIwgLYTVKp97YEsZMsFn8QiGy7E6q+Jep/5+HYG8OHjqUHOOQGigh
	Uj/vUtVlbIB/R/ZTVReJmcKQBfB0JX+IBX/EKD2kmdUKTkg9THW0Jrm+U0hJFA87qZkDGv
	LV4MGYJadbppnAYou5MzlzXKGKyu400ngQYvydoJyXLwyZ0EAWb5yuxrzCoSKmqBo9r0Cu
	XTOQc8SLzNbBdbMqxoIDErS9J0WiZ2CeLbzSMlLvJ/sBidhaSfL8FeLDqch2OQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796918503;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=3ZYg2/MFNzSxr3e3/fDnALEs4DNp/Fu2UeL2NpO9cxM=;
	b=b49HVsHpQvzQrxLK0oC7PiCwHfOa80l0nHhQ7lKzmon6biS7yVGYrrI4z8xh4sxB0mByp2
	g0MbOwafXDOLtRCA==
From: "thermal-bot for Ricardo Neri" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] thermal: intel: dpti: Add sysfs control
 of interrupt owner
Cc: Ricardo Neri <ricardo.neri-calderon@linux.intel.com>,
 "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, daniel.lezcano@kernel.org
In-Reply-To: <20261109-dpti-custom-cpu-v1-13-ead8e2d2067e@linux.intel.com>
References: <20261109-dpti-custom-cpu-v1-13-ead8e2d2067e@linux.intel.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179691850145.3153827.14675587106778957006.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     d40e64b86250cbe134ccf2182a4ccb70409e9bbf
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//d40e64b86250cbe134ccf2182a4ccb70409e9bbf
Author:        Ricardo Neri <ricardo.neri-calderon@linux.intel.com>
AuthorDate:    Mon, 09 Nov 2026 19:36:40 -08:00
Committer:     Rafael J. Wysocki <rafael.j.wysocki@intel.com>
CommitterDate: Fri, 20 Nov 2026 17:32:52 +01:00

thermal: intel: dpti: Add sysfs control of interrupt owner

Override automatic selection and let the user choose a CPU to own a
package's directed package-level thermal interrupt (DPTI). Add a boolean
attribute:

  /sys/devices/system/cpu/cpuX/thermal_throttle/package_interrupt_owner

Reading it reports whether the CPU owns its package's interrupt. Writing 1
migrates the interrupt to the CPU and pins it there. Writing 0 releases the
pin. Documentation/ABI/testing describes the semantics in full.

The read format matches the other boolean attributes under
/sys/devices/system/cpu. The write side uses kstrtobool(), as
umwait_control/enable_c02 does.

A user who isolates a CPU at runtime, through a cpuset isolated partition,
can move the interrupt away with this attribute. A pin to a
nohz_full-isolated CPU is honored with a warning, rate-limited because the
write is repeatable.

The attribute is created before the hardware is programmed, and a
programming failure during boot tears DPTI down for good. Remove the
attribute from the CPUs that already got it: otherwise it outlives the
feature it controls, failing every access with -ENODEV, while CPUs coming
online later get no such file at all. A failure after boot is different:
DPTI stays up, and the attribute keeps reporting hardware state truthfully.
The other thermal_throttle attributes need no equivalent teardown, as the
CPUID features and boot parameter gating them cannot be withdrawn at
runtime.

Although the owner is a per-package property, keep the implementation
simple and report ownership through the per-CPU thermal_throttle directory.
A CPU's file is a stateless view onto the same per-package state. This
mirrors the package_throttle_count attribute.

Signed-off-by: Ricardo Neri <ricardo.neri-calderon@linux.intel.com>
Link: https://patch.msgid.link/20261109-dpti-custom-cpu-v1-13-ead8e2d2067e@li=
nux.intel.com
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 Documentation/ABI/testing/sysfs-devices-system-cpu |  40 +++-
 drivers/thermal/intel/therm_throt.c                | 139 ++++++++++++-
 2 files changed, 179 insertions(+)

diff --git a/Documentation/ABI/testing/sysfs-devices-system-cpu b/Documentati=
on/ABI/testing/sysfs-devices-system-cpu
index 545687e..73dd75c 100644
--- a/Documentation/ABI/testing/sysfs-devices-system-cpu
+++ b/Documentation/ABI/testing/sysfs-devices-system-cpu
@@ -830,3 +830,43 @@ Description:
 		degradations due to underlying physical CPU contention.
=20
 		See Documentation/scheduler/sched-paravirt.rst for more details.
+
+What:		/sys/devices/system/cpu/cpuX/thermal_throttle/package_interrupt_owner
+Date:		November 2026
+Contact:	Linux power management list <linux-pm@vger.kernel.org>
+Description:
+		(RW) Boolean. On CPUs supporting the directed package-level
+		thermal interrupt, a single CPU per package is programmed to
+		receive it. This attribute reports and controls whether cpuX is
+		that CPU.
+
+		Reading returns 1 if cpuX currently owns the package thermal
+		interrupt, 0 otherwise. The owner is per package: at most one
+		CPU of a package reads 1, and every CPU of the package reads 0
+		while the package has no owner. A package has no owner until one
+		is programmed, and none if the hardware does not acknowledge
+		one. On Intel processors, a package without an owner broadcasts
+		the thermal interrupt to all of its CPUs. If such a failure
+		happens while the kernel boots, the attribute does not exist on
+		any CPU.
+
+		Writing 1 (also 'y' or 'on') migrates the interrupt to cpuX and
+		pins it there, overriding automatic selection. The request is
+		honored even if cpuX is nohz_full-isolated; a warning is logged
+		in that case, since a directed interrupt disturbs the isolated
+		CPU. The write fails if the hardware does not acknowledge the
+		new owner.
+
+		Writing 0 (also 'n' or 'off') releases a pin on cpuX and returns
+		the package to automatic selection, which prefers CPUs that are
+		not nohz_full-isolated. If cpuX is nohz_full-isolated and such a
+		preferred CPU of the package is online, the interrupt moves
+		there, provided the hardware acknowledges the new owner.
+		Otherwise cpuX remains the owner and keeps reading 1. Writing 0
+		to a CPU that is not pinned has no effect.
+
+		The pin survives offlining. While a pinned CPU is offline this
+		attribute does not exist for it, and automatic selection hands
+		the interrupt to another CPU of the package, which reads 1 in
+		the meantime. The interrupt returns to the pinned CPU as soon as
+		it comes back online.
diff --git a/drivers/thermal/intel/therm_throt.c b/drivers/thermal/intel/ther=
m_throt.c
index c8c91a6..1688f63 100644
--- a/drivers/thermal/intel/therm_throt.c
+++ b/drivers/thermal/intel/therm_throt.c
@@ -18,6 +18,7 @@
 #define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
=20
 #include <linux/sched/isolation.h>
+#include <linux/sched/signal.h>
 #include <linux/syscore_ops.h>
 #include <linux/interrupt.h>
 #include <linux/notifier.h>
@@ -760,6 +761,13 @@ static void dpti_warn_if_isolated(unsigned int cpu, enum=
 dpti_rank rank)
 			     topology_logical_package_id(cpu), cpu);
 }
=20
+static void dpti_warn_if_pinned_isolated(unsigned int cpu)
+{
+	if (dpti_cpu_rank(cpu) =3D=3D DPTI_RANK_ISOLATED)
+		pr_warn_ratelimited("Package %u thermal interrupt pinned to nohz_full-isol=
ated CPU%u\n",
+				    topology_logical_package_id(cpu), cpu);
+}
+
 /*
  * Reselect the owner for @cpu's package and migrate to it, but only on a
  * strict rank improvement.
@@ -882,6 +890,121 @@ static void dpti_offline(unsigned int cpu)
 }
=20
 /*
+ * The DPTI owner is a per-package property, but it is exposed through the
+ * existing per-CPU thermal_throttle sysfs group.
+ *
+ * Reading reports whether @cpu is the owner programmed in hardware, not
+ * whether it is pinned. A released pin therefore still reads 1 until the
+ * placement changes, and while a pinned CPU is offline the remaining CPUs
+ * report the automatically chosen fallback.
+ */
+static ssize_t package_interrupt_owner_show(struct device *dev,
+					    struct device_attribute *attr,
+					    char *buf)
+{
+	unsigned int cpu =3D dev->id;
+	bool is_owner;
+	u16 pkg_id;
+	int ret;
+
+	ret =3D dpti_lookup_pkg_id(cpu, &pkg_id);
+	if (ret)
+		return ret;
+
+	scoped_guard(mutex, &dpti_mutex)
+		is_owner =3D dpti_pkgs[pkg_id].owner =3D=3D cpu;
+
+	return sysfs_emit(buf, "%u\n", is_owner);
+}
+
+static int dpti_pin_owner(unsigned int cpu)
+{
+	struct dpti_pkg *pkg =3D dpti_pkg_of_cpu_nocheck(cpu);
+	unsigned int old_pin;
+	int ret;
+
+	guard(mutex)(&dpti_mutex);
+
+	/* The pin outranks every automatic choice, so it always migrates. */
+	old_pin =3D pkg->pin;
+	pkg->pin =3D cpu;
+
+	/*
+	 * A failed write must not change policy or get silently retried on the
+	 * next hotplug event.
+	 */
+	ret =3D dpti_update_owner(cpu);
+	if (ret)
+		pkg->pin =3D old_pin;
+	else
+		dpti_warn_if_pinned_isolated(cpu);
+
+	return ret;
+}
+
+static void dpti_unpin_owner(unsigned int cpu)
+{
+	struct dpti_pkg *pkg =3D dpti_pkg_of_cpu_nocheck(cpu);
+
+	guard(mutex)(&dpti_mutex);
+
+	if (pkg->pin !=3D cpu)
+		return;
+
+	pkg->pin =3D nr_cpu_ids;
+
+	/*
+	 * Without the pin, a housekeeping CPU of the package outranks an
+	 * isolated owner. Migrate rather than wait for a re-evaluation that may
+	 * never come. A hardware acknowledgment failure leaves the interrupt in
+	 * place, which is still a valid outcome of releasing a pin.
+	 */
+	dpti_update_owner(cpu);
+}
+
+static ssize_t package_interrupt_owner_store(struct device *dev,
+					     struct device_attribute *attr,
+					     const char *buf, size_t count)
+{
+	unsigned int cpu =3D dev->id;
+	bool want_pin;
+	int ret;
+
+	ret =3D dpti_lookup_pkg_id(cpu, NULL);
+	if (ret)
+		return ret;
+
+	ret =3D kstrtobool(buf, &want_pin);
+	if (ret)
+		return ret;
+
+	/*
+	 * The selection reads the package's online CPUs; the programming runs
+	 * remotely on the CPU it picks. Both need the CPU hotplug lock, which
+	 * this write cannot block on: offlining @cpu holds it while
+	 * sysfs_remove_group() waits for this write to release its reference on
+	 * the attribute. Restart the syscall instead, which drops that
+	 * reference and lets the offline proceed. Avoid busy looping with a 5ms
+	 * sleep between tries. lock_device_hotplug_sysfs() follows the same
+	 * approach.
+	 */
+	if (!cpus_read_trylock()) {
+		msleep(5);
+		return restart_syscall();
+	}
+
+	if (want_pin)
+		ret =3D dpti_pin_owner(cpu);
+	else
+		dpti_unpin_owner(cpu);
+
+	cpus_read_unlock();
+
+	return ret ? ret : count;
+}
+static DEVICE_ATTR_RW(package_interrupt_owner);
+
+/*
  * CPU0 may own the directed interrupt, but the CPU hotplug callbacks are not
  * called for CPU0 during suspend and resume.
  */
@@ -947,9 +1070,17 @@ static __init void dpti_init(void)
=20
 static void dpti_cleanup(void)
 {
+	unsigned int cpu;
+
 	if (!dpti_supported())
 		return;
=20
+	/* The attribute must not outlive the per-package state. */
+	for_each_online_cpu(cpu)
+		sysfs_remove_file_from_group(&get_cpu_device(cpu)->kobj,
+					     &dev_attr_package_interrupt_owner.attr,
+					     thermal_attr_group.name);
+
 	unregister_syscore(&dpti_syscore);
 	dpti_clear_all();
 	kfree(dpti_pkgs);
@@ -966,6 +1097,14 @@ static int thermal_throttle_add_dev(struct device *dev,=
 unsigned int cpu)
 	if (err)
 		return err;
=20
+	if (dpti_supported()) {
+		err =3D sysfs_add_file_to_group(&dev->kobj,
+					      &dev_attr_package_interrupt_owner.attr,
+					      thermal_attr_group.name);
+		if (err)
+			goto del_group;
+	}
+
 	if (cpu_has(c, X86_FEATURE_PLN) && int_pln_enable) {
 		err =3D sysfs_add_file_to_group(&dev->kobj,
 					      &dev_attr_core_power_limit_count.attr,
