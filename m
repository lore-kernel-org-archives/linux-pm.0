Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918509;
	b=gHdCEGaq1tx1ftu023muIfY3EY02L1D2TgjADNCBAELx8FUMPbK4z/kB1wGKhps2W/zj
	 h0iNBSIgE6KDPfmV+U5Nmnzn8ggod45kEbihQDZRlAtYJ20BBIrNSwjQZCJsYcI5EBMGT
	 nKKYOV6IgezxnpPPirdOhnKQ+HhBLw8emA3leBkKit4uRO1a9skWHhjV/TZ5NUwuA8x2W
	 IojJHBtgqsCoigXYZB2sccRqWNQ1DIMt/sw4QaVtCcerrUe/3YMvU471UlcoTIMmMM4Bw
	 bTr4h0WI4qV61kg6KjM10EV/+bhc3vfQ14eJExDp8PJE2g38oWcd4luwL6Uy3y07qjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918509;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=/XGMIsDMIqS66nYIdkjEF9aYRBjj4Hv4ZppogNboTN4=;
	b=bUXVIzdoRYLIe5jn6lBQh/rSEfXN6Q9PoT6gbRZdaCWJE/J6S/DkzFDSZRi9wM6VLbGH
	 G3/nHIuJVv8wdMa4TrH9Jr3uOl+XtHjPUDazDUKw7br74ydM3unuUIu0R5CUKnXubudDS
	 UdrM5W8XqhaoDvmpLA0zMn1vtWXD/Haxg4ChvEdESejTCwTmTvf9GYQned/Cm+lrXcuG9
	 Fooucx2asKXX0mdW62i5sTDHuOFIPIQP/6O2sAkBFXmSVXFonT5NdM5E81DuekBWV+VGy
	 rs/emRKsD1joLsHtif79JC/doi83yFStoK0GxUXsgwjeJxLFl+mUhUYToou2k60HrnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=KEV8uELq;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b="8rb/1zk9";
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84113606A31A
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 16:01:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84113606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=KEV8uELq;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=8rb/1zk9
Date: Thu, 10 Dec 2026 16:01:45 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796918507;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=/XGMIsDMIqS66nYIdkjEF9aYRBjj4Hv4ZppogNboTN4=;
	b=KEV8uELqP97d45VgUkwUW7E/L4lZy6xXgVN/ClYBM52O2f9n04i3dRVHt0xbc9qTJ6WpSG
	UFc+QrMOJNDvHJ345aXe/wZz/LoVsyraMjjSPXCBJjcgW3PxokjpjJL8xPfowXvVJX7X02
	e2SFZnnP/0bvvuwvWCko05Gfp9Y2Ny1Q8+bvmuIobhI/7Z690EotlpxGlbiuqBVFSxweTp
	MKn2M12ArlrKDsT8qbTsSDOZa62IQ9hSjW2ZjV2UZVz4MmzQGQf78y77qiV118sVPQFDJp
	aLzONXr8ZH6lev/UPwi2KxYx7hGw1/qXUEhu7n/6wmfKp8kRK+tJVqpzyTw6Dg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796918507;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=/XGMIsDMIqS66nYIdkjEF9aYRBjj4Hv4ZppogNboTN4=;
	b=8rb/1zk9HyN+bD+JNrPL6a87G3ZdIgJIJ93ksMTeAzykhn8+BSS4aP3SJlRI8+kmER/y/v
	uQSt+4JzfPw8fIDA==
From: "thermal-bot for Ricardo Neri" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] thermal: intel: dpti: Serialize updates
 to the directed interrupt state
Cc: Ricardo Neri <ricardo.neri-calderon@linux.intel.com>,
 "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, daniel.lezcano@kernel.org
In-Reply-To: <20261109-dpti-custom-cpu-v1-11-ead8e2d2067e@linux.intel.com>
References: <20261109-dpti-custom-cpu-v1-11-ead8e2d2067e@linux.intel.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179691850514.3153827.2225246632185364914.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     7e7b697a3943da9d2f0508e694c75269838d2b4e
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//7e7b697a3943da9d2f0508e694c75269838d2b4e
Author:        Ricardo Neri <ricardo.neri-calderon@linux.intel.com>
AuthorDate:    Mon, 09 Nov 2026 19:36:38 -08:00
Committer:     Rafael J. Wysocki <rafael.j.wysocki@intel.com>
CommitterDate: Fri, 20 Nov 2026 17:32:51 +01:00

thermal: intel: dpti: Serialize updates to the directed interrupt state

dpti_pkgs[] is written from the CPU hotplug callbacks, from the init and
cleanup paths, and from the syscore callbacks. None of those can run
concurrently with one another: the array needs no lock of its own today.

A sysfs interface to select the owner will access dpti_pkgs[] concurrently
with the CPU hotplug callbacks. Introduce dpti_mutex to serialize them. The
mutex is always taken inside the CPU hotplug lock, never the other way
around.

dpti_shut_down needs the same protection. The syscore shutdown callback
sets it with CPU hotplug disabled, which keeps out the CPU hotplug
callbacks but not a sysfs writer. Set it under the mutex too.

No functional change intended: until the sysfs writer lands, there is only
one class of writer, so the mutex is never contended.

Signed-off-by: Ricardo Neri <ricardo.neri-calderon@linux.intel.com>
Link: https://patch.msgid.link/20261109-dpti-custom-cpu-v1-11-ead8e2d2067e@li=
nux.intel.com
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 drivers/thermal/intel/therm_throt.c | 30 +++++++++++++++++++++-------
 1 file changed, 23 insertions(+), 7 deletions(-)

diff --git a/drivers/thermal/intel/therm_throt.c b/drivers/thermal/intel/ther=
m_throt.c
index 97c205d..c418471 100644
--- a/drivers/thermal/intel/therm_throt.c
+++ b/drivers/thermal/intel/therm_throt.c
@@ -26,6 +26,7 @@
 #include <linux/export.h>
 #include <linux/delay.h>
 #include <linux/types.h>
+#include <linux/mutex.h>
 #include <linux/init.h>
 #include <linux/smp.h>
 #include <linux/sysfs.h>
@@ -569,16 +570,17 @@ struct dpti_pkg {
 };
=20
 /*
- * Accessed from CPU hotplug callbacks and from code that runs while CPU
- * hotplug is inactive: the init and cleanup paths as well as syscore callba=
cks.
- * No extra locking needed.
+ * Serializes updates to dpti_pkgs[] and dpti_shut_down. To avoid deadlock, a
+ * path that needs both this mutex and the CPU hotplug lock always takes the
+ * hotplug lock first.
  */
+static DEFINE_MUTEX(dpti_mutex);
+
 static struct dpti_pkg *dpti_pkgs;
=20
 /*
- * Set by the syscore shutdown callback before it disables the directed
- * interrupt, so that no CPU hotplug operation enables it again on the way to
- * kexec.
+ * Set under dpti_mutex by the syscore shutdown callback before it disables
+ * DPTI, so that no owner update enables it again on the way to kexec.
  */
 static bool dpti_shut_down;
=20
@@ -624,6 +626,10 @@ static struct dpti_pkg *dpti_pkg_of_cpu_nocheck(unsigned=
 int cpu)
 	return &dpti_pkgs[topology_logical_package_id(cpu)];
 }
=20
+/*
+ * Reads dpti_pkgs[] without dpti_mutex: the syscore callers run with
+ * interrupts disabled on the only online CPU.
+ */
 static bool dpti_cpu_is_owner(unsigned int cpu)
 {
 	u16 pkg_id;
@@ -647,6 +653,8 @@ static void dpti_clear_all(void)
 	if (!dpti_supported())
 		return;
=20
+	guard(mutex)(&dpti_mutex);
+
 	/*
 	 * No need to reset the owners: callers free dpti_pkgs[] or have shut
 	 * DPTI down.
@@ -699,6 +707,7 @@ static unsigned int dpti_select_cpu(unsigned int pkg_cpu,=
 unsigned int skip,
 	unsigned int cpu, pin, best =3D nr_cpu_ids;
=20
 	lockdep_assert_cpus_held();
+	lockdep_assert_held(&dpti_mutex);
=20
 	/*
 	 * Choose the user-pinned CPU if available: it is online and not going
@@ -745,6 +754,8 @@ static int dpti_update_owner(unsigned int cpu)
 	unsigned int new_cpu, old_cpu;
 	int ret;
=20
+	lockdep_assert_held(&dpti_mutex);
+
 	if (dpti_shut_down)
 		return 0;
=20
@@ -786,6 +797,8 @@ static int dpti_online(unsigned int cpu)
 	if (ret)
 		return ret;
=20
+	guard(mutex)(&dpti_mutex);
+
 	/*
 	 * A CPU coming online may be a better owner than the one currently
 	 * programmed.
@@ -802,6 +815,8 @@ static void dpti_offline(unsigned int cpu)
 	if (dpti_lookup_pkg_id(cpu, &pkg_id))
 		return;
=20
+	guard(mutex)(&dpti_mutex);
+
 	if (dpti_shut_down)
 		return;
=20
@@ -866,7 +881,8 @@ static int dpti_syscore_suspend(void *data)
=20
 static void dpti_syscore_shutdown(void *data)
 {
-	dpti_shut_down =3D true;
+	scoped_guard(mutex, &dpti_mutex)
+		dpti_shut_down =3D true;
=20
 	dpti_clear_all();
 }
