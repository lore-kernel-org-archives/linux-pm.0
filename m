Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798507841;
	b=bZQSNNOm4a908Oc9RQF3bDt28TvobNX5wkaMGjsuLPFj8aiAsbMlMSmb27oyCOfDxW+h
	 CbwcnK5Hvg9lrQ5q9UI2rFCzx5VqF3I1nhiiitTo46CJFqOvovu2irfKnztRXaL3Wlm74
	 j5YArY8qjlNvWU+K1R04TRmIx7xFUDUKGj4rx8wMyf9XxsRtOZuKJrNDnpfHiq11QxIpY
	 jbipoH9higdLLHMiYbKY4cHcZykMSHJANucErefFazZYL6GPtVlVYStsbrSERYciY7itr
	 cP0lL+8QcyUMvLrQaBAa6ylrFh9r85oKN5pesuLGWkr4iuFgwmZkXSg2OtHGxw6dxRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798507841;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=4fh7bIWlyfUo/KK6Iq7yApQSkaAEJAvleIRSnEoiaVc=;
	b=5rmWh+xQ6IkHsHwYahd3ZPESX+u7GLlruE2iIYMAjSuCSStmhemzT0I6Rq+MsUwRZ27t
	 rulMM3aUbWwVdPI3EvZ1OsaBs4Ds3RA4OUnLYmbTYppR6UW6rUwqybhICg4udOJoCnmhK
	 SIGGiqZIlrKQo+mOjca8zubILs6707B+s4mbN3rjUcmAq3ASLmsTeBWAU61vNn7+C34A3
	 9WooH7a92mX5qZEyXyoSW+UIt9E3DvxBtlcQXZZXT63oeu+MlyCJ/TiGgI+XUBlUAjF3n
	 1NC51pBzIpvQeD+CvH9vh3wgU80NMT/TedSQV5x30LOhlCYPsayUGFhtK0Bqlg6Q1jQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FCnsBlJz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C4B3606A330;
	Tue, 29 Dec 2026 01:30:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FCnsBlJz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 55D461F000E4;
	Tue, 29 Dec 2026 01:30:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798507841;
	bh=4fh7bIWlyfUo/KK6Iq7yApQSkaAEJAvleIRSnEoiaVc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FCnsBlJz9aknFmPuMNJfTP4nuw69/6mIbZD9scUl/MwPJ8hYA7npQTakBGQk+WARO
	 nUyKfYBTq5x8yu1c1GwN4DKRV8DAIk0lhFh82K7iTgZvbmbfHbf4kH8WNZAyGLe4R+
	 SxwSpZdDCA7S0BPjydDrLfWGqIgoMSo/yMGhz2T3Zz+/qWrq+97UGc2ra0SetsmPos
	 9VtBIJpfVyWU4oxrAP6VhADOgHUbk566CWd9yua509GWdRB5YxDPrssbJu/RLhmDzG
	 5aSd204uiQSU0YQ2ArWY9IJKBRdoLO5oc5iaiSUK5XyYHsnMSHETB7eT9MaafQfNtk
	 bZQjj+f6aQDrg==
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
Subject: [PATCH v3 05/19] x86/smp: Add helpers to inhibit deferred mwait_play_dead() WBINVD
Date: Mon, 28 Dec 2026 20:30:05 -0500
Message-ID: <20261229013019.4014719-6-tatashin@kernel.org>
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

Global cache flushers serialize against deferred WBINVD by taking
mwait_dead_rwsem for read, which requires sleeping context. Atomic and
reclaim callers, such as KVM on CPUs without WBINVD exiting, must send
direct IPIs instead and therefore need a guarantee that no offline CPU
is sitting in MWAIT with unflushed dirty caches.

Add helpers to check whether deferral is active, inhibit it by flushing
all dirty offline CPUs under mwait_dead_rwsem before incrementing a
reference count, and re-enable it afterward. Re-enabling drops the count
locklessly so teardown paths cannot invert against mwait_dead_rwsem,
and offline transitions fall back to an immediate WBINVD whenever the
inhibit count is non-zero.

Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
---
 arch/x86/include/asm/smp.h |  6 +++++
 arch/x86/kernel/smpboot.c  | 55 +++++++++++++++++++++++++++++++++++++-
 2 files changed, 60 insertions(+), 1 deletion(-)

diff --git a/arch/x86/include/asm/smp.h b/arch/x86/include/asm/smp.h
index 316224db2348..c25c4560ed13 100644
--- a/arch/x86/include/asm/smp.h
+++ b/arch/x86/include/asm/smp.h
@@ -182,6 +182,9 @@ static inline void __noreturn mwait_play_dead(unsigned int eax_hint) { BUG(); }
 void smp_mwait_wbinvd_init(void);
 void smp_call_with_mwait_wbinvd(const struct cpumask *mask,
 				void (*func)(void *), void *info);
+bool smp_mwait_wbinvd_active(void);
+void smp_mwait_wbinvd_disable(void);
+void smp_mwait_wbinvd_enable(void);
 #else
 static inline void smp_mwait_wbinvd_init(void) { }
 #define smp_call_with_mwait_wbinvd(mask, func, info) do {	\
@@ -190,6 +193,9 @@ static inline void smp_mwait_wbinvd_init(void) { }
 	on_each_cpu_mask(__m ? __m : cpu_online_mask,		\
 			 (func), (info), 1);			\
 } while (0)
+static inline bool smp_mwait_wbinvd_active(void) { return false; }
+static inline void smp_mwait_wbinvd_disable(void) { }
+static inline void smp_mwait_wbinvd_enable(void) { }
 #endif
 
 #ifdef CONFIG_DEBUG_NMI_SELFTEST
diff --git a/arch/x86/kernel/smpboot.c b/arch/x86/kernel/smpboot.c
index 41f8b79ad150..aff74511d019 100644
--- a/arch/x86/kernel/smpboot.c
+++ b/arch/x86/kernel/smpboot.c
@@ -62,6 +62,7 @@
 #include <linux/atomic.h>
 #include <linux/delay.h>
 #include <linux/ktime.h>
+#include <linux/kvm_types.h>
 #include <linux/jump_label.h>
 #include <linux/mc146818rtc.h>
 #include <linux/acpi.h>
@@ -145,6 +146,7 @@ static DEFINE_STATIC_KEY_FALSE(mwait_wbinvd_supported);
  */
 static DEFINE_PER_CPU(bool, mwait_dead_stuck);
 static DECLARE_RWSEM(mwait_dead_rwsem);
+static atomic_t mwait_wbinvd_inhibit;
 #endif
 
 /* Maximum number of SMT threads on any online core */
@@ -1521,6 +1523,15 @@ static int mwait_dead_wait_wbinvd(const struct cpumask *mask)
 	return ret;
 }
 
+static int __smp_wbinvd_mwait_play_dead(const struct cpumask *mask)
+{
+	if (!mask)
+		mask = cpu_present_mask;
+	if (!mwait_dead_kick_wbinvd(mask))
+		return 0;
+	return mwait_dead_wait_wbinvd(mask);
+}
+
 void smp_call_with_mwait_wbinvd(const struct cpumask *mask,
 				void (*func)(void *), void *info)
 {
@@ -1548,6 +1559,48 @@ void smp_call_with_mwait_wbinvd(const struct cpumask *mask,
 		up_read(&mwait_dead_rwsem);
 }
 
+/* True if deferred WBINVD was enabled at boot, even while inhibited. */
+bool smp_mwait_wbinvd_active(void)
+{
+	return static_branch_unlikely(&mwait_wbinvd_supported);
+}
+EXPORT_SYMBOL_FOR_KVM(smp_mwait_wbinvd_active);
+
+/*
+ * May sleep (takes mwait_dead_rwsem inside cpu_hotplug_lock and outside
+ * sparse_irq_lock). Pair 1:1 with smp_mwait_wbinvd_enable().
+ */
+void smp_mwait_wbinvd_disable(void)
+{
+	might_sleep();
+	if (atomic_inc_not_zero(&mwait_wbinvd_inhibit))
+		return;
+	down_write(&mwait_dead_rwsem);
+	/*
+	 * Ignore -ETIMEDOUT (already logged) and still increment below:
+	 * callers are infallible and future offlines must flush immediately.
+	 * Pairs with smp_mb__before_atomic() in smp_mwait_wbinvd_enable().
+	 */
+	if (!atomic_read_acquire(&mwait_wbinvd_inhibit) &&
+	    static_branch_unlikely(&mwait_wbinvd_supported))
+		__smp_wbinvd_mwait_play_dead(NULL);
+	/*
+	 * Publish after flushing so concurrent disable() callers cannot take
+	 * the atomic_inc_not_zero() fast path before DEFER CPUs finish.
+	 */
+	atomic_inc_return_release(&mwait_wbinvd_inhibit);
+	up_write(&mwait_dead_rwsem);
+}
+EXPORT_SYMBOL_FOR_KVM(smp_mwait_wbinvd_disable);
+
+void smp_mwait_wbinvd_enable(void)
+{
+	/* Lockless so teardown paths cannot invert against mwait_dead_rwsem. */
+	smp_mb__before_atomic();
+	atomic_dec(&mwait_wbinvd_inhibit);
+}
+EXPORT_SYMBOL_FOR_KVM(smp_mwait_wbinvd_enable);
+
 bool arch_cpuhp_offline_lock(unsigned int cpu)
 {
 	struct mwait_cpu_dead *md = per_cpu_ptr(&mwait_cpu_dead, cpu);
@@ -1555,7 +1608,7 @@ bool arch_cpuhp_offline_lock(unsigned int cpu)
 	if (!static_branch_unlikely(&mwait_wbinvd_supported))
 		return false;
 	down_write(&mwait_dead_rwsem);
-	if (cpuhp_tasks_frozen ||
+	if (cpuhp_tasks_frozen || atomic_read_acquire(&mwait_wbinvd_inhibit) ||
 	    READ_ONCE(per_cpu(cache_state_incoherent, cpu))) {
 		up_write(&mwait_dead_rwsem);
 		return false;
-- 
2.98.0.rc2.307.g244b56dba8-goog

