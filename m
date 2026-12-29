Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798507871;
	b=exiNDcIDS2dMeFc11WrBbEnfLT0kMB/9eOyOrLo8VyJrMJ/IAYAxtpu8nUaeoi7/n5cH
	 GzB/s1POy1N15vjXUbB2qiUc0uSc61joSQa1G2pUt1HEF9R2Jm1UXvoDMhpacc5VG1q6Q
	 wFNkW2zBaVEbM+GrYLb4NdkY3N/vUaSyskJyvuPTw/wZnfb1QEzYnkSuXKjnCe+0Xrh89
	 PbKQ5QZfAiVWvWdrOunfrfOLXtceacO1D0A5gD4GJ+/2HwATnSOLRui1aWo6uzIVIyZFJ
	 m24tuXWOF7QXdnttR4xEJXsAhE/NDNjMF3M3HjrtgMJsCG2IOD+MYdwPQnpvkO/JKZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798507871;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ZVXirMHalEioejTIVNhmwc2sVOoIUREY6JTGBDvAatA=;
	b=DffZmbBeQ0YR6pTtGAhtA3UW7c5vn7Sgch3AH5aaE9rHHtK1g5Fnd1NEYPk5K5Sk1nqp
	 qdl6mIWJwUEq8rPjubKCmd7Bo0s6gXcGa8FbpQVl14af2y6a/bCUzbdG/QXYmOgZJFZwm
	 iWxd7pT6BbrlIjM55ZQt59Ol+r3f0sKVVw2QuqYwecrMR2o++In3lD8A7MphOXiAIowws
	 hkN9ADdvUbJnmelQcg1+P0FLrxLwScpfRkNpMTlIIA00Jp0rlDTpeOQLIm/aWuwtyLrVf
	 ZxCRl5IFlmDQABmmfhAmWKt6iTZTM5p31ZR7pLZfBWtcK7vYyk8sycGw8hyE/02VEJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R+pA8UIZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48DDB606A6A3;
	Tue, 29 Dec 2026 01:31:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R+pA8UIZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D2C1D1F000E7;
	Tue, 29 Dec 2026 01:31:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798507870;
	bh=ZVXirMHalEioejTIVNhmwc2sVOoIUREY6JTGBDvAatA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=R+pA8UIZOgVQkfotMBTN0PnoIZNjs9tP2H4wRljPGRClLAIa7b/JC2KX2q+XbYklF
	 d9Y5ddIjuS2PWsJ7zhAhLjZrcDl2IeGWAynV1n7iM1wKTJOzAxaS0hSHDFc10s46vQ
	 Fg00MiWgabX3L3vUEKvMmqPNMLQdE1gG5Zj+l2Vr0ip3GoOYJ7gCYWK5Y8r6eYCTgO
	 qtNbwDxn1HfsT5OImtk/mPSInq/KZVtxh9r6nd7CU6pOiRbGwV9qvdWTQ4VtsY+yim
	 UzSBi5dKcwfxK8UQMWz0yIjikhNP3f5g8XsJwcrruMhXuk3j1iJ9QJcKQK6iJEHQyy
	 u0o6/jqzuGfTA==
From: Pasha Tatashin <tatashin@kernel.org>
To: akpm@linux-foundation.org,
	artem.bityutskiy@linux.intel.com,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	david@kernel.org,
	dmatlack@google.com,
	graf@amazon.com,
	juri.lelli@redhat.com,
	kexec@lists.infradead.org,
	liveupdate@lists.linux.dev,
	luto@kernel.org,
	mingo@redhat.com,
	pbonzini@redhat.com,
	peterz@infradead.org,
	pratyush@kernel.org,
	rafael@kernel.org,
	seanjc@google.com,
	ssengar@linux.microsoft.com,
	tglx@kernel.org,
	tim.c.chen@linux.intel.com,
	tony.luck@intel.com,
	vincent.guittot@linaro.org,
	vinicius.gomes@intel.com,
	x86@kernel.org
Cc: bsegall@google.com,
	dietmar.eggemann@arm.com,
	eddie.dong@intel.com,
	hpa@zytor.com,
	kprateek.nayak@amd.com,
	kvm@vger.kernel.org,
	lenb@kernel.org,
	liam@infradead.org,
	linux-acpi@vger.kernel.org,
	linux-edac@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-pm@vger.kernel.org,
	mgorman@suse.de,
	mhocko@suse.com,
	mtosatti@redhat.com,
	riel@surriel.com,
	rostedt@goodmis.org,
	rppt@kernel.org,
	sheng@linux.intel.com,
	vbabka@kernel.org,
	vschneid@redhat.com
Subject: [PATCH v3 14/19] x86/mce/intel: Avoid broadcast IPIs in cmci_rediscover()
Date: Mon, 28 Dec 2026 20:30:14 -0500
Message-ID: <20261229013019.4014719-15-tatashin@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261229013019.4014719-1-tatashin@kernel.org>
References: <20261229013019.4014719-1-tatashin@kernel.org>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

When a CPU goes offline, it clears CMCI on the MCA banks it owns and
then triggers cmci_rediscover() so another CPU can adopt any shared
banks. Today that sends a synchronous broadcast IPI to every online CPU,
causing all of them to contend on the global cmci_discover_lock while
reading up to 32 MSRs each.

Most of that broadcast is unnecessary. Record the banks disabled on the
outgoing CPU, drop any bank index that is already owned by the surviving
SMT sibling or by every remaining online core in the package (since no
remaining CPU can claim those), and pick the innermost online topology
peer (SMT sibling, cluster, LLC, die, then package) that is not already
cleared. That package-wide bitmap scan runs only when a core's last
online thread exits and takes a few microseconds, far less than the
millisecond-scale broadcast where every online CPU contends on the same
lock and reads MSRs.

During rediscovery, probe only that single peer and skip the broadcast
if it claims every remaining orphaned bank. Whenever completeness cannot
be guaranteed -- unclaimed banks left over, overlapping clears, a
missing or already-cleared target, potentially stale ownership after
suspend/resume, or a concurrent CMCI re-enable -- fall back to the
existing broadcast IPI. The stale-ownership flag stays latched until
reboot because cmci_skip_bank() never clears stale mce_banks_owned bits
across later broadcasts (fixing S1/S3/S4 ownership tracking belongs in
a separate change). Also avoid reclaiming banks onto a CPU whose CMCI
has already been cleared so a fallback broadcast does not undo a parked
CPU's teardown.

2-socket, 480-CPU Intel Xeon 6985P-C (N=479, mean of 10 runs):
  Offline:  10.52 s ->  8.75 s (-16.8%)
  Online:   10.12 s -> 10.10 s (-0.2%)
  Total:    20.64 s -> 18.85 s (-8.7%)
  cmci_rediscover() (cpu479 offline):
    8,793.1 us -> 3.3 us (-99.96%)

Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
---
 arch/x86/kernel/cpu/mce/intel.c | 173 ++++++++++++++++++++++++++++++--
 1 file changed, 163 insertions(+), 10 deletions(-)

diff --git a/arch/x86/kernel/cpu/mce/intel.c b/arch/x86/kernel/cpu/mce/intel.c
index 2edb05d5e2d7..46e58240216b 100644
--- a/arch/x86/kernel/cpu/mce/intel.c
+++ b/arch/x86/kernel/cpu/mce/intel.c
@@ -6,17 +6,20 @@
  * Author: Andi Kleen
  */
 
+#include <linux/bitmap.h>
 #include <linux/gfp.h>
 #include <linux/interrupt.h>
 #include <linux/percpu.h>
 #include <linux/sched.h>
 #include <linux/cpumask.h>
+#include <linux/topology.h>
 #include <asm/apic.h>
 #include <asm/cpufeature.h>
 #include <asm/cpu_device_id.h>
 #include <asm/processor.h>
 #include <asm/msr.h>
 #include <asm/mce.h>
+#include <asm/smp.h>
 
 #include "internal.h"
 
@@ -40,6 +43,11 @@
  * owned by the offlined cpu.
  */
 static DEFINE_PER_CPU(mce_banks_t, mce_banks_owned);
+/* Protected by cmci_discover_lock below. */
+static DEFINE_PER_CPU(bool, cmci_cleared);
+static mce_banks_t cmci_orphaned_banks;
+static unsigned int cmci_orphaned_target, cmci_orphaned_seq, cmci_reenable_seq;
+static bool cmci_rediscover_all, cmci_owned_stale;
 
 /*
  * cmci_discover_lock protects against parallel discovery attempts
@@ -274,13 +282,29 @@ static void cmci_claim_bank(int bank, u64 val, int bios_zero_thresh, int *bios_w
  * banks. Called during initial bootstrap, and also for hotplug CPU operations
  * to rediscover/reassign machine check banks.
  */
-static void cmci_discover(int banks)
+static void cmci_discover(int banks, bool reenable, bool init)
 {
 	int bios_wrong_thresh = 0;
 	unsigned long flags;
 	int i;
 
 	raw_spin_lock_irqsave(&cmci_discover_lock, flags);
+	if (!reenable && !init && __this_cpu_read(cmci_cleared)) {
+		raw_spin_unlock_irqrestore(&cmci_discover_lock, flags);
+		return;
+	}
+	if (reenable)
+		cmci_reenable_seq++;
+	/*
+	 * S1/S3/S4 suspend skips cmci_clear() under cpuhp_tasks_frozen, so
+	 * non-empty ownership on init means bitmaps may no longer match
+	 * hardware. Stay latched because cmci_skip_bank() keeps stale bits.
+	 */
+	if (init && !bitmap_empty((void *)this_cpu_ptr(&mce_banks_owned),
+				  MAX_NR_BANKS))
+		cmci_owned_stale = true;
+	if (reenable || init)
+		__this_cpu_write(cmci_cleared, false);
 	for (i = 0; i < banks; i++) {
 		u64 val;
 		int bios_zero_thresh = 0;
@@ -339,15 +363,99 @@ static void __cmci_disable_bank(int bank)
  */
 void cmci_clear(void)
 {
+	unsigned long *owned = (void *)this_cpu_ptr(&mce_banks_owned);
+	unsigned int cpu = smp_processor_id();
 	unsigned long flags;
-	int i;
-	int banks;
+	mce_banks_t cleared;
+	bool had_orphans;
+	int i, banks;
 
 	if (!cmci_supported(&banks))
 		return;
+	bitmap_zero(cleared, MAX_NR_BANKS);
 	raw_spin_lock_irqsave(&cmci_discover_lock, flags);
-	for (i = 0; i < banks; i++)
-		__cmci_disable_bank(i);
+	__this_cpu_write(cmci_cleared, true);
+	had_orphans = cmci_rediscover_all ||
+		      !bitmap_empty(cmci_orphaned_banks, MAX_NR_BANKS);
+	for (i = 0; i < banks; i++) {
+		if (test_bit(i, owned)) {
+			__set_bit(i, cleared);
+			__cmci_disable_bank(i);
+		}
+	}
+	if (!bitmap_empty(cleared, MAX_NR_BANKS) &&
+	    (had_orphans || cmci_owned_stale)) {
+		cmci_rediscover_all = true;
+	} else if (!bitmap_empty(cleared, MAX_NR_BANKS)) {
+		const struct cpumask *siblings = topology_sibling_cpumask(cpu);
+		const struct cpumask *pkg = topology_core_cpumask(cpu);
+		const struct cpumask *masks[] = {
+			siblings,
+			topology_cluster_cpumask(cpu),
+			cpu_llc_shared_mask(cpu),
+			topology_die_cpumask(cpu),
+			pkg,
+		};
+		unsigned int target = nr_cpu_ids;
+
+		for (i = 0; i < ARRAY_SIZE(masks) && target >= nr_cpu_ids; i++) {
+			unsigned int c;
+
+			if (!masks[i])
+				continue;
+			for_each_cpu(c, masks[i]) {
+				if (c != cpu && !per_cpu(cmci_cleared, c)) {
+					target = c;
+					break;
+				}
+			}
+		}
+		if (target < nr_cpu_ids && siblings &&
+		    cpumask_test_cpu(target, siblings)) {
+			bitmap_andnot(cmci_orphaned_banks, cleared,
+				      per_cpu(mce_banks_owned, target), MAX_NR_BANKS);
+		} else if (target < nr_cpu_ids && pkg) {
+			unsigned int c, s;
+
+			/* Check which cleared banks another core still lacks. */
+			for_each_cpu(c, pkg) {
+				const struct cpumask *sibs;
+				mce_banks_t core_owned;
+				unsigned int nb;
+
+				if (c == cpu)
+					continue;
+				sibs = topology_sibling_cpumask(c);
+				if (sibs && cpumask_first(sibs) != c)
+					continue;
+				nb = min_t(unsigned int,
+					   per_cpu(mce_num_banks, c),
+					   MAX_NR_BANKS);
+				bitmap_copy(core_owned, per_cpu(mce_banks_owned, c), MAX_NR_BANKS);
+				if (sibs) {
+					for_each_cpu(s, sibs)
+						bitmap_or(core_owned, core_owned,
+							  per_cpu(mce_banks_owned, s),
+							  MAX_NR_BANKS);
+				}
+				bitmap_andnot(core_owned, cleared, core_owned, MAX_NR_BANKS);
+				if (nb < MAX_NR_BANKS)
+					bitmap_clear(core_owned, nb, MAX_NR_BANKS - nb);
+				bitmap_or(cmci_orphaned_banks, cmci_orphaned_banks,
+					  core_owned, MAX_NR_BANKS);
+				if (bitmap_equal(cmci_orphaned_banks, cleared,
+						 MAX_NR_BANKS)) {
+					break;
+				}
+			}
+		} else if (target < nr_cpu_ids) {
+			cmci_rediscover_all = true;
+		}
+		if (!bitmap_empty(cmci_orphaned_banks, MAX_NR_BANKS)) {
+			cmci_orphaned_target = target;
+			cmci_orphaned_seq = cmci_reenable_seq;
+		}
+	}
 	raw_spin_unlock_irqrestore(&cmci_discover_lock, flags);
 }
 
@@ -357,18 +465,62 @@ static void cmci_rediscover_work_func(void *arg)
 
 	/* Recheck banks in case CPUs don't all have the same */
 	if (cmci_supported(&banks))
-		cmci_discover(banks);
+		cmci_discover(banks, false, false);
 }
 
-/* After a CPU went down cycle through all the others and rediscover */
+/*
+ * Probe the innermost online topology peer selected in cmci_clear() first.
+ * Fall back to on_each_cpu() if any orphaned bank remains unclaimed (e.g.
+ * non-nested scopes, heterogeneous bank layouts, or when the last online CPU
+ * of a cluster/LLC/die domain exits with a domain-scoped bank), if multiple
+ * clears overlapped, or if CMCI was concurrently re-enabled.
+ */
 void cmci_rediscover(void)
 {
+	mce_banks_t orphaned, before, claimed;
+	unsigned int target, seq;
+	unsigned long flags;
+	bool all, empty;
 	int banks;
 
 	if (!cmci_supported(&banks))
 		return;
 
-	on_each_cpu(cmci_rediscover_work_func, NULL, 1);
+	raw_spin_lock_irqsave(&cmci_discover_lock, flags);
+	bitmap_copy(orphaned, cmci_orphaned_banks, MAX_NR_BANKS);
+	empty = bitmap_empty(orphaned, MAX_NR_BANKS);
+	all = cmci_rediscover_all ||
+	      (!empty && cmci_reenable_seq != cmci_orphaned_seq);
+	target = cmci_orphaned_target;
+	seq = cmci_reenable_seq;
+	cmci_rediscover_all = false;
+	bitmap_zero(cmci_orphaned_banks, MAX_NR_BANKS);
+	if (!all && !empty && target < nr_cpu_ids && cpu_online(target) &&
+	    !per_cpu(cmci_cleared, target))
+		bitmap_copy(before, per_cpu(mce_banks_owned, target), MAX_NR_BANKS);
+	else
+		target = nr_cpu_ids;
+	raw_spin_unlock_irqrestore(&cmci_discover_lock, flags);
+
+	if (!all && empty)
+		return;
+
+	if (!all && target < nr_cpu_ids &&
+	    !bitmap_subset(orphaned, before, MAX_NR_BANKS)) {
+		smp_call_function_single(target, cmci_rediscover_work_func, NULL, 1);
+		raw_spin_lock_irqsave(&cmci_discover_lock, flags);
+		if (cmci_reenable_seq == seq) {
+			bitmap_andnot(claimed, per_cpu(mce_banks_owned, target),
+				      before, MAX_NR_BANKS);
+			bitmap_andnot(orphaned, orphaned, claimed, MAX_NR_BANKS);
+		} else {
+			all = true;
+		}
+		raw_spin_unlock_irqrestore(&cmci_discover_lock, flags);
+	}
+
+	if (all || !bitmap_empty(orphaned, MAX_NR_BANKS))
+		on_each_cpu(cmci_rediscover_work_func, NULL, 1);
 }
 
 /*
@@ -377,8 +529,9 @@ void cmci_rediscover(void)
 void cmci_reenable(void)
 {
 	int banks;
+
 	if (cmci_supported(&banks))
-		cmci_discover(banks);
+		cmci_discover(banks, true, false);
 }
 
 void cmci_disable_bank(int bank)
@@ -412,7 +565,7 @@ void intel_init_cmci(void)
 	}
 
 	mce_threshold_vector = intel_threshold_interrupt;
-	cmci_discover(banks);
+	cmci_discover(banks, false, true);
 	/*
 	 * For CPU #0 this runs with still disabled APIC, but that's
 	 * ok because only the vector is set up. We still do another
-- 
2.98.0.rc2.307.g244b56dba8-goog

