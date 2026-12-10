Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918511;
	b=RBDZxoOI/9rOJL7I6KN1ryiqqMTFwAo3gfKibHZZDgLXjIu5g6u2ngnPQBW6iHAHPnZM
	 Zf2Wts5Sl2gtrrtPZ7RSYsgs/NU+DIPVMjwUWr0GzJyXH8E+mEJVEz8GHZ7QUkjLqHwkq
	 OhgwPT60Sj+Bg28fZnHGn4qb0EvZUpP/0HgNopsD1KFzhT4Do7b6vF3rh7ifMO8KgCmDm
	 JeWUA8h6AlCEBcQW6HdW2MMKUctp+0AfzQA5NJmX5vCubgutFTzQE8IpmLAxSoo+4AdMQ
	 j0Af5Wk4YLYuTr7FqBfuLymEGM+VYs8+BKe+cYA9IKKjFrVmjp57OoJyKborjykfMLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918511;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=xWBoTySsKHoFiQ7qzTyKWTi+uZRaHrvfQ9daRa6KWQY=;
	b=eOaI6+FqIdAsoqQPdUP+pzrQUZ8E2jOR6pXK62JHKXSNLE3LFKu7wI5vniPaXNHuLnGj
	 IFnypJQSQevGV0FdLbRGhkHY5fAolZXgqUXQC/HPjCGF+f3DtQVBgVskONSSRtskXSHmy
	 JJqXfFiHmoM/3wSoG9t1CvGELqvpZGZS//WkFG/giF92Q481DV3m/WePOjH3lKxfsPNAx
	 X9oUNpCDOtzJsqFfhZIGwrnwU2r2HoOZQw+CsapenzOpm6s2e3r7SIzKFmg7dz0d41YrR
	 EHU3wvs1t8AXyIQiCk7ihMwSpEN1C3g5FSpkhdrSY49ZOeWy7btLRePXP+ry/WPIYFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=Op1CHWNn;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=JELRcQUx;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FE4E606A31D
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 16:01:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FE4E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=Op1CHWNn;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=JELRcQUx
Date: Thu, 10 Dec 2026 16:01:46 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796918508;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=xWBoTySsKHoFiQ7qzTyKWTi+uZRaHrvfQ9daRa6KWQY=;
	b=Op1CHWNnNL1YQG+7SjYzztBJSuuF+4KuQB8fP2WvTNNiva/iiRk4mGmv1etgw9NoCaBaNz
	9FzOSvqX4CkgEdeARx5BhVy4xJ3wOeNb0IOXZ2G6ut2BsBM1zy967jaDPyI4idVp7cVn2U
	h5wRbjWVudSGsLxFLajEzX8mUP2EdPoLKVzzZpt/pFEEgCRT8Hg2ScJ8gXYIxYyeC/iNDC
	rXtGw9gPrs6G3n+gzLYBLfV55KqbPjEQ4984vFb7SOXJHrBpwZW1Nob01OrTwMqN4XbvZS
	dFRHBrkZWscHyj2Zbqf/qTP2tS78WYi5pXbPLl66XlcZSVw4J14zLiu834O7qQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796918508;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=xWBoTySsKHoFiQ7qzTyKWTi+uZRaHrvfQ9daRa6KWQY=;
	b=JELRcQUxoSr41r+wSC8Lhx9kpnNn7yOX0AdkYBAy9GeVLJDRwfwvLbOm2Dbpmqp+VWkh5n
	z6gKMgp+l9djClCQ==
From: "thermal-bot for Ricardo Neri" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] thermal: intel: dpti: Add rank-based
 owner selection
Cc: Ricardo Neri <ricardo.neri-calderon@linux.intel.com>,
 "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, daniel.lezcano@kernel.org
In-Reply-To: <20261109-dpti-custom-cpu-v1-10-ead8e2d2067e@linux.intel.com>
References: <20261109-dpti-custom-cpu-v1-10-ead8e2d2067e@linux.intel.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179691850687.3153827.2764760372029834541.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     0c40ae2655765b301771d050bdc5e2af6b47e21d
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//0c40ae2655765b301771d050bdc5e2af6b47e21d
Author:        Ricardo Neri <ricardo.neri-calderon@linux.intel.com>
AuthorDate:    Mon, 09 Nov 2026 19:36:37 -08:00
Committer:     Rafael J. Wysocki <rafael.j.wysocki@intel.com>
CommitterDate: Fri, 20 Nov 2026 17:32:51 +01:00

thermal: intel: dpti: Add rank-based owner selection

Prepare for a sysfs interface that lets the user choose a CPU to own a
package's directed package-level thermal interrupt (DPTI). Add the state
and selection functionality for a pinned owner.

Implement a ranking mechanism to identify the best-suited CPU to own the
interrupt. The highest-ranked CPU in a package is the one the user selects
(DPTI_RANK_PINNED). All other CPUs are ranked as DPTI_RANK_ONLINE until
owner selection becomes isolation-aware.

On CPU hotplug events, re-evaluate which CPU owns the DPTI. If a
better-ranked CPU comes online, move the interrupt to that CPU. Likewise,
if the owner goes offline, find the next best-ranked CPU and move the
interrupt there. Both cases can occur if the user-selected CPU changes its
online status.

dpti_select_cpu() also reports the rank of its choice, which the online
path needs for its strict-improvement test. dpti_offline() ignores it until
isolation-aware selection warns about an isolated owner, but passes it
anyway rather than making the argument optional.

Route both hotplug callbacks through dpti_lookup_pkg_id() so that they
validate the package id the same way. dpti_online() needs only the
validation: let dpti_lookup_pkg_id() take a NULL pkg_id. dpti_online() now
returns the lookup's -ENODEV rather than -EINVAL: the CPU comes from the
hotplug core and is valid; what is missing is a per-package slot. The
caller only tests the value against zero.

With all CPUs ranked equally, behavior changes only after a failed
acknowledgment: the package then retries on its lowest-numbered online CPU
rather than on the CPU coming online.

Signed-off-by: Ricardo Neri <ricardo.neri-calderon@linux.intel.com>
Link: https://patch.msgid.link/20261109-dpti-custom-cpu-v1-10-ead8e2d2067e@li=
nux.intel.com
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 drivers/thermal/intel/therm_throt.c | 151 +++++++++++++++++++++++----
 1 file changed, 130 insertions(+), 21 deletions(-)

diff --git a/drivers/thermal/intel/therm_throt.c b/drivers/thermal/intel/ther=
m_throt.c
index e6ce443..97c205d 100644
--- a/drivers/thermal/intel/therm_throt.c
+++ b/drivers/thermal/intel/therm_throt.c
@@ -559,9 +559,13 @@ static int dpti_program_on_cpu(unsigned int cpu)
  * struct dpti_pkg - Per-package DPTI state
  * @owner:	CPU currently programmed to receive the package-level
  *		interrupt, or nr_cpu_ids when the package has no owner.
+ * @pin:	CPU the user requested as the owner, or nr_cpu_ids for
+ *		automatic selection. A pinned CPU overrides the automatic
+ *		selection whenever it is online.
  */
 struct dpti_pkg {
 	unsigned int owner;
+	unsigned int pin;
 };
=20
 /*
@@ -596,6 +600,7 @@ static bool dpti_supported(void)
 	return true;
 }
=20
+/* @pkg_id may be NULL for a caller that only validates @cpu. */
 static int dpti_lookup_pkg_id(unsigned int cpu, u16 *pkg_id)
 {
 	u16 id;
@@ -607,7 +612,8 @@ static int dpti_lookup_pkg_id(unsigned int cpu, u16 *pkg_=
id)
 	if (id >=3D topology_max_packages())
 		return -ENODEV;
=20
-	*pkg_id =3D id;
+	if (pkg_id)
+		*pkg_id =3D id;
=20
 	return 0;
 }
@@ -655,44 +661,145 @@ static void dpti_clear_all(void)
 	}
 }
=20
-static int dpti_online(unsigned int cpu)
+/**
+ * enum dpti_rank - How suitable a CPU is as a DPTI owner
+ * @DPTI_RANK_NONE:		No eligible CPU.
+ * @DPTI_RANK_ONLINE:		An online CPU of the package (automatic choice).
+ * @DPTI_RANK_PINNED:		Explicitly requested by the user; overrides any
+ *				automatic choice.
+ *
+ * Higher is better; the selection picks the highest-ranked online CPU in the
+ * package.
+ */
+enum dpti_rank {
+	DPTI_RANK_NONE,
+	DPTI_RANK_ONLINE,
+	DPTI_RANK_PINNED,
+};
+
+static enum dpti_rank dpti_cpu_rank(unsigned int cpu)
 {
-	u16 pkg_id;
-	int ret;
+	/* No concept of isolation yet: every online CPU ranks the same. */
+	return DPTI_RANK_ONLINE;
+}
=20
-	if (!dpti_supported())
-		return 0;
+/*
+ * Select the owner of the package-level thermal interrupt for @pkg_cpu's
+ * package. @skip is excluded from the selection (e.g., if it is going offli=
ne).
+ * @rank receives the rank of the selected CPU.
+ *
+ * A user-pinned CPU takes precedence whenever it is online; otherwise the b=
est
+ * ranked CPU in the package is chosen.
+ */
+static unsigned int dpti_select_cpu(unsigned int pkg_cpu, unsigned int skip,
+				    enum dpti_rank *rank)
+{
+	const struct cpumask *pkg_mask =3D topology_core_cpumask(pkg_cpu);
+	enum dpti_rank best_rank =3D DPTI_RANK_NONE;
+	unsigned int cpu, pin, best =3D nr_cpu_ids;
=20
-	pkg_id =3D topology_logical_package_id(cpu);
-	if (pkg_id >=3D topology_max_packages())
-		return -EINVAL;
+	lockdep_assert_cpus_held();
+
+	/*
+	 * Choose the user-pinned CPU if available: it is online and not going
+	 * offline (as indicated by @skip).
+	 */
+	pin =3D dpti_pkg_of_cpu_nocheck(pkg_cpu)->pin;
+	if (pin < nr_cpu_ids && pin !=3D skip &&
+	    cpumask_test_cpu(pin, pkg_mask)) {
+		*rank =3D DPTI_RANK_PINNED;
+		return pin;
+	}
+
+	for_each_cpu(cpu, pkg_mask) {
+		enum dpti_rank cpu_rank;
+
+		if (cpu =3D=3D skip)
+			continue;
+
+		cpu_rank =3D dpti_cpu_rank(cpu);
+		if (cpu_rank > best_rank) {
+			best_rank =3D cpu_rank;
+			best =3D cpu;
+			/*
+			 * Nothing outranks an online CPU in automatic selection.
+			 */
+			if (best_rank =3D=3D DPTI_RANK_ONLINE)
+				break;
+		}
+	}
+
+	*rank =3D best_rank;
+
+	return best;
+}
+
+/*
+ * Reselect the owner for @cpu's package and migrate to it, but only on a
+ * strict rank improvement.
+ */
+static int dpti_update_owner(unsigned int cpu)
+{
+	struct dpti_pkg *pkg =3D dpti_pkg_of_cpu_nocheck(cpu);
+	enum dpti_rank new_rank, old_rank;
+	unsigned int new_cpu, old_cpu;
+	int ret;
=20
 	if (dpti_shut_down)
 		return 0;
=20
-	/* Another CPU in this package already owns the directed interrupt. */
-	if (dpti_pkgs[pkg_id].owner !=3D nr_cpu_ids)
+	old_cpu =3D pkg->owner;
+	new_cpu =3D dpti_select_cpu(cpu, nr_cpu_ids, &new_rank);
+	if (new_cpu =3D=3D old_cpu)
 		return 0;
=20
-	ret =3D dpti_program_on_cpu(cpu);
+	old_rank =3D DPTI_RANK_NONE;
+	if (old_cpu < nr_cpu_ids)
+		old_rank =3D dpti_cpu_rank(old_cpu);
+	if (new_rank <=3D old_rank)
+		return 0;
+
+	ret =3D dpti_program_on_cpu(new_cpu);
 	if (ret)
 		return ret;
=20
-	dpti_pkgs[pkg_id].owner =3D cpu;
+	if (old_cpu < nr_cpu_ids)
+		dpti_clear_on_cpu(old_cpu);
+
+	pkg->owner =3D new_cpu;
=20
 	return 0;
 }
=20
+static int dpti_online(unsigned int cpu)
+{
+	int ret;
+
+	if (!dpti_supported())
+		return 0;
+
+	/*
+	 * Validate @cpu's package id on behalf of dpti_update_owner(), which
+	 * indexes dpti_pkgs[] based on @cpu.
+	 */
+	ret =3D dpti_lookup_pkg_id(cpu, NULL);
+	if (ret)
+		return ret;
+
+	/*
+	 * A CPU coming online may be a better owner than the one currently
+	 * programmed.
+	 */
+	return dpti_update_owner(cpu);
+}
+
 static void dpti_offline(unsigned int cpu)
 {
+	enum dpti_rank new_rank;
 	unsigned int new_cpu;
 	u16 pkg_id;
=20
-	if (!dpti_supported())
-		return;
-
-	pkg_id =3D topology_logical_package_id(cpu);
-	if (pkg_id >=3D topology_max_packages())
+	if (dpti_lookup_pkg_id(cpu, &pkg_id))
 		return;
=20
 	if (dpti_shut_down)
@@ -706,7 +813,7 @@ static void dpti_offline(unsigned int cpu)
 	 * The package-level interrupt must remain directed after this CPU goes
 	 * offline.
 	 */
-	new_cpu =3D cpumask_any_but(topology_core_cpumask(cpu), cpu);
+	new_cpu =3D dpti_select_cpu(cpu, cpu, &new_rank);
=20
 	/*
 	 * dpti_program_on_cpu() undoes a setup that the hardware does not
@@ -727,7 +834,7 @@ static void dpti_offline(unsigned int cpu)
 	 */
 	dpti_config_this_cpu(false);
=20
-	dpti_pkgs[pkg_id].owner =3D (new_cpu < nr_cpu_ids) ? new_cpu : nr_cpu_ids;
+	dpti_pkgs[pkg_id].owner =3D new_cpu;
 }
=20
 /*
@@ -785,8 +892,10 @@ static __init void dpti_init(void)
 	if (!dpti_pkgs)
 		return;
=20
-	for (i =3D 0; i < topology_max_packages(); i++)
+	for (i =3D 0; i < topology_max_packages(); i++) {
 		dpti_pkgs[i].owner =3D nr_cpu_ids;
+		dpti_pkgs[i].pin =3D nr_cpu_ids;
+	}
=20
 	register_syscore(&dpti_syscore);
 }
