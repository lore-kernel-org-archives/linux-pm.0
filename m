Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798507838;
	b=NbhWStJseRBNa5hrHvK5LjhAZnOXwzeq12uDEaTcZyMCJwIZirmi2ztE3WWMmERI3os8
	 0hM+FTJBxMcYVnq1Yf+ISQAuPVmIQIATPt7X7VMR3KsI8bYEYBxu7APf5A+mJeOV1dNYV
	 AP6JSGjPeIlPBwl8z9/8A98oeiPrD3OrfFqGIFcEY79rFZDhJ3j7Sh0eQx91Y9joWhDYd
	 nhhG635FO0Zs9PR0EadHO7S7cXQ9tKn8F7D3ei3++BRTlXde6S8mb2STd++KD1rqrW4D6
	 6+hPDJ/35QcnqV1Mgmli5QAagtfdpsUnZfeg0zXeFkyakzUTl70pLM0/VneUFuPJhJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798507838;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=kMhwz0AxcG4FRby4Y85y08bOnHZrRHhV2X5Z+suIjbE=;
	b=L2QONrI2eEPWODOSRVEncFAl5bBtM+q2GBn0iKvy7kbpIwUvrw43gSnnhrAiiV+BwyhO
	 0pQGrQVoZczqb2q/vTiW9N7e/DN1NWF8nMAQMf+2Qtgq4hFSZfIHkIw2VJHxePSI+jyr1
	 y06Nt/LCtF3e7yj31Nz87qPz6tEiLfer2dZ3vktd25zUo9hPx+0xYfMSDIe5zWEVJqFaT
	 YwYagpoRYZ6JJbVignOpMPIBOb2TjnZ7ah9jYHrf7nA8F/n2HRGmGZDW1VFLuVGbYeu+T
	 67IFO2TvHGnS9MCt1j5bbBhKOIC71WO9fN2xNibRtsgpOJjx2n3dKjEdrsKIGW5DFZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qb1NZO1E;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 869BB606A682;
	Tue, 29 Dec 2026 01:30:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qb1NZO1E
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E2741F008B5;
	Tue, 29 Dec 2026 01:30:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798507838;
	bh=kMhwz0AxcG4FRby4Y85y08bOnHZrRHhV2X5Z+suIjbE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Qb1NZO1EDMG0iskw4r6opMs41bfVSqOLaYYikvOQBMKvJsBz9P/CsjLobVU6hr3S6
	 rmxkDWG8j1wv+8m2XOmEZFh+1d0uWfrWDA+5JMA7lm2q2zGeQBr0YVt7/qN6fRmfYn
	 JUAtGUoSt0Dx+JmEs9oNqwh/KUG/I3CGK78yOvA30zDabs114L8GsOOCErOtrRnV9x
	 ortxd34j5bglg/7KVkoeTzEeCA4dwMMqwnGDZqwVkJS3BcyoqcDCANH68iVzZZjwLb
	 GlVb+WQmuaEdQwpnFqUpcgzefwfTUrpko4rQHVKmZ9KiGaCSjq8T+cudWny5tN/O82
	 Als+DYnm3F2Iw==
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
Subject: [PATCH v3 04/19] x86/smp: Serialize deferred WBINVD against CPU hotplug
Date: Mon, 28 Dec 2026 20:30:04 -0500
Message-ID: <20261229013019.4014719-5-tatashin@kernel.org>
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

With on-demand WBINVD in the MWAIT mailbox, a global cache flush can
race with a CPU leaving or joining the online mask before it parks in
MWAIT or after it wakes for bringup. Rather than building a lockless
state machine across INIT/SIPI startup, serialize those narrow windows
with the same mwait_dead_rwsem that global flushers take for read.

Implement the hotplug lock and unlock hooks on x86 using the write side
of mwait_dead_rwsem. During offline, arm deferral when allowed and wait
for the dying CPU to report its mailbox state before dropping the lock,
clearing the request if teardown fails or revoking it safely on timeout.
On bringup, skip the lock entirely when the CPU is not dirty, and leave
DEFER and mwait_dead_stuck untouched on a failed boot so an AP still
parked in MWAIT completes the next flush before it returns, while a hung
AP is marked stuck once a flush times out instead of stalling subsequent
flushes. Because only the MWAIT dead loop reports dirty, other halt
paths leave no stale state behind.

Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
---
 arch/x86/kernel/smpboot.c | 88 ++++++++++++++++++++++++++++++++++++++-
 1 file changed, 87 insertions(+), 1 deletion(-)

diff --git a/arch/x86/kernel/smpboot.c b/arch/x86/kernel/smpboot.c
index e07d2e31a970..41f8b79ad150 100644
--- a/arch/x86/kernel/smpboot.c
+++ b/arch/x86/kernel/smpboot.c
@@ -134,7 +134,9 @@ static DEFINE_PER_CPU_ALIGNED(struct mwait_cpu_dead, mwait_cpu_dead);
  * serializing WBINVD on a big shared LLC plus SMI latency, without hanging
  * forever if a CPU is stuck or gone.
  */
-#define MWAIT_DEAD_TIMEOUT_US	(30 * USEC_PER_SEC)
+#define MWAIT_DEAD_TIMEOUT_US		(30 * USEC_PER_SEC)
+/* Coarse post-timeout poll; avoids hrtimer churn if an AP stays wedged. */
+#define MWAIT_DEAD_STUCK_POLL_MS	20
 
 static DEFINE_STATIC_KEY_FALSE(mwait_wbinvd_supported);
 /*
@@ -1546,6 +1548,90 @@ void smp_call_with_mwait_wbinvd(const struct cpumask *mask,
 		up_read(&mwait_dead_rwsem);
 }
 
+bool arch_cpuhp_offline_lock(unsigned int cpu)
+{
+	struct mwait_cpu_dead *md = per_cpu_ptr(&mwait_cpu_dead, cpu);
+
+	if (!static_branch_unlikely(&mwait_wbinvd_supported))
+		return false;
+	down_write(&mwait_dead_rwsem);
+	if (cpuhp_tasks_frozen ||
+	    READ_ONCE(per_cpu(cache_state_incoherent, cpu))) {
+		up_write(&mwait_dead_rwsem);
+		return false;
+	}
+	WRITE_ONCE(md->status, 0);
+	WRITE_ONCE(per_cpu(mwait_dead_stuck, cpu), false);
+	/* Clear status/stuck before DEFER so it cannot wipe the AP's reply. */
+	smp_store_release(&md->control, CPUDEAD_MWAIT_DEFER);
+	return true;
+}
+
+void arch_cpuhp_offline_unlock(unsigned int cpu, bool dead)
+{
+	struct mwait_cpu_dead *md = per_cpu_ptr(&mwait_cpu_dead, cpu);
+	unsigned int waited_us = 0;
+	ktime_t start = 0;
+
+	if (!dead) {
+		WRITE_ONCE(md->control, 0);
+		up_write(&mwait_dead_rwsem);
+		return;
+	}
+	/* Pairs with mwait_play_dead_enter() / hlt_play_dead() status store. */
+	while (!smp_load_acquire(&md->status)) {
+		if (waited_us >= MWAIT_DEAD_TIMEOUT_US) {
+			unsigned int ctrl = CPUDEAD_MWAIT_DEFER;
+
+			pr_err_once("CPU%u failed to reach play_dead()\n", cpu);
+			if (try_cmpxchg(&md->control, &ctrl, 0))
+				break;
+			/*
+			 * AP already updated control with IRQs off and is one
+			 * store away from writing status; keep waiting because
+			 * dropping the rwsem early could let a flusher miss a
+			 * DEFER reply if the AP is only delayed by an SMI.
+			 */
+			while (!smp_load_acquire(&md->status))
+				msleep(MWAIT_DEAD_STUCK_POLL_MS);
+			break;
+		}
+		if (waited_us < USEC_PER_MSEC) {
+			/* AP is already in play_dead_common(); avoid sleep. */
+			udelay(1);
+			waited_us++;
+		} else {
+			mwait_dead_wait_step(&start, &waited_us);
+		}
+	}
+	up_write(&mwait_dead_rwsem);
+}
+
+bool arch_cpuhp_online_lock(unsigned int cpu)
+{
+	struct mwait_cpu_dead *md = per_cpu_ptr(&mwait_cpu_dead, cpu);
+
+	if (!static_branch_unlikely(&mwait_wbinvd_supported) ||
+	    READ_ONCE(md->status) != CPUDEAD_MWAIT_DEFER)
+		return false;
+	down_write(&mwait_dead_rwsem);
+	if (READ_ONCE(md->status) != CPUDEAD_MWAIT_DEFER) {
+		up_write(&mwait_dead_rwsem);
+		return false;
+	}
+	return true;
+}
+
+void arch_cpuhp_online_unlock(unsigned int cpu)
+{
+	/*
+	 * On a failed boot before ap_starting(), leave DEFER and
+	 * mwait_dead_stuck intact so an AP still parked in MWAIT completes the
+	 * next flush, while a hung AP is marked stuck once a flush times out.
+	 */
+	up_write(&mwait_dead_rwsem);
+}
+
 /* Called only once intel_idle registers (Intel-only, always mwait_play_dead). */
 void __init smp_mwait_wbinvd_init(void)
 {
-- 
2.98.0.rc2.307.g244b56dba8-goog

