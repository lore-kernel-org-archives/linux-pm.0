Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798507828;
	b=G9GhdrJG/7JwcV6GRF69k3LYJ2gGJHvHhbeScEmQzwmC9xNBmsFGNsyB9uKWckWEzagr
	 Mu6LUQmQwO6Scz/k38lo3u5UKU76d+OMkH8hJdz+QORbwh1ejVCoM++gI7vI9Ric5gJGg
	 yElTEMZLS43CJIY6aUja09BM4y+L5Js+Sh/DCzkbDRavdTdzweF5r9LmxcKFVNGQsdNM2
	 fhhE+26qTwQpBIldHoM/+ArmeX04uVMebIjCEWZRJ7W3ufrCqvL84QI5h/OXFIT0IgsZ3
	 MBoUjGPMt770LwqLaWv9Ba+Q3j4dxBWsH+6M7iSbQ4xMXSIOLLs5Qx7D3IPLYkFl7wA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798507828;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=3PKMIJ8kjowI6hS6/yMjiNOXFu8pVNJgY1zWagK96Mw=;
	b=15XwkkE4v3eYjfsKjXr1JvYosksHlnnyp4fE0t/0UkYiNujwe6UcD4fDTKDktL0OB1+H
	 AGxYCjGgO3pTSxvpBYAy+gQjgra6tsm7NZLFXX2mUseq5qRKPdNSFYgPLEKkZDkFwM+2P
	 t89H3aIGnrgTUlLu4622emmU7In/Od00iM94/7gWzj+ciBTmQchWkDbW6Yv1zWNWatLgx
	 ivTydI07phrFPmnQhCxyFtHgkv89/EQl9wGeFPZW+bERB940AZrYlvP3+QxNUqSAMdNVj
	 qfxoVto8qQH+JJq7rRwxMFWXQV3f2H3rsluPDmFYSFplbg63l7fqyvBrWlyKCZI+WnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nIJuDtEL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB58A606A335;
	Tue, 29 Dec 2026 01:30:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nIJuDtEL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B6CE1F000D9;
	Tue, 29 Dec 2026 01:30:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798507828;
	bh=3PKMIJ8kjowI6hS6/yMjiNOXFu8pVNJgY1zWagK96Mw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nIJuDtELUIeO89HesyD3LKay+f8V38xrHtJ3FamWIEeGsUItgpQGV2AjpxFUGscRr
	 cfRaTVotyqyiWOr7fhHYu063w/j+wtay4TFgLJAPY74nTTHPoiy4vTf+TApVyCGZ4L
	 gBJoOxZ5QePgoV4CQV+nm/m75rpNMa2AGaYH83jAqpEwB5rTPZ+LMGsdlV5tNNDH/0
	 OtAIRH14ySSTPjGjTRE7t+CMFd2ZJXN/WQijzgWxOijS4YXHNDMkpqvaj/aWQkq2nK
	 vpOu1HC8qE07R5Q/JcQ5pDNDP14fThV07c+uxUuWbkF/nPHUETkjVFqE+JSPJgo5jl
	 qUygLod1J8xHA==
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
Subject: [PATCH v3 01/19] x86/smp: Keep mwait_play_dead() and hlt_play_dead() uninstrumented
Date: Mon, 28 Dec 2026 20:30:01 -0500
Message-ID: <20261229013019.4014719-2-tatashin@kernel.org>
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

After an offline CPU reports itself dead and disables interrupts,
mwait_play_dead() and hlt_play_dead() execute WBINVD so no dirty cache
lines remain while the CPU is parked or powered down. Neither function
currently suppresses compiler instrumentation, leaving sanitizers and
coverage tracking active across the post-WBINVD loops. Out-of-line
checks or counter updates can write to the stack or global memory after
the flush, dirtying cache lines that the MWAIT loop's mailbox flush does
not cover. The upcoming on-demand WBINVD path depends on keeping that
same post-flush region clean whenever a parked CPU wakes to flush and
returns to sleep.

Adding noinstr to both functions is not enough by itself. First, their
per-CPU lookups use preempt-checked helpers that call into instrumented
code under CONFIG_DEBUG_PREEMPT, violating the no-instrumentation
boundary even though interrupts are already off. Second, under
CONFIG_GCOV_PROFILE_ALL, GCC still emits counter increments for inlined
helpers inside a noinstr function, dirtying global memory immediately
after WBINVD. Because those updates are inline writes rather than
function calls, objtool does not catch them.

Mark both functions noinstr, switch their per-CPU accesses to the raw
variants, and disable GCOV profiling for smpboot.o to keep the dead-CPU
wait loops free of instrumentation. Although this closes a pre-existing
gap, it only affects instrumented builds or active probing of these
functions, so there is no need to backport it to stable.

Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
---
 arch/x86/kernel/Makefile  | 2 ++
 arch/x86/kernel/smpboot.c | 8 ++++----
 2 files changed, 6 insertions(+), 4 deletions(-)

diff --git a/arch/x86/kernel/Makefile b/arch/x86/kernel/Makefile
index 702536938433..4d109e9a4de3 100644
--- a/arch/x86/kernel/Makefile
+++ b/arch/x86/kernel/Makefile
@@ -31,6 +31,8 @@ KASAN_SANITIZE_paravirt.o				:= n
 KCSAN_SANITIZE := n
 KMSAN_SANITIZE_head$(BITS).o				:= n
 KMSAN_SANITIZE_nmi.o					:= n
+# GCC still emits gcov updates for always-inline helpers inside noinstr code.
+GCOV_PROFILE_smpboot.o					:= n
 
 # If instrumentation of the following files is enabled, boot hangs during
 # first second.
diff --git a/arch/x86/kernel/smpboot.c b/arch/x86/kernel/smpboot.c
index dcbaf3f27862..e42319a1a5e1 100644
--- a/arch/x86/kernel/smpboot.c
+++ b/arch/x86/kernel/smpboot.c
@@ -1416,9 +1416,9 @@ void play_dead_common(void)
  * We need to flush the caches before going to sleep, lest we have
  * dirty data in our caches when we come back up.
  */
-void __noreturn mwait_play_dead(unsigned int eax_hint)
+noinstr void __noreturn mwait_play_dead(unsigned int eax_hint)
 {
-	struct mwait_cpu_dead *md = this_cpu_ptr(&mwait_cpu_dead);
+	struct mwait_cpu_dead *md = raw_cpu_ptr(&mwait_cpu_dead);
 
 	/* Set up state for the kexec() hack below */
 	md->status = CPUDEAD_MWAIT_WAIT;
@@ -1490,9 +1490,9 @@ void smp_kick_mwait_play_dead(void)
 	}
 }
 
-void __noreturn hlt_play_dead(void)
+noinstr void __noreturn hlt_play_dead(void)
 {
-	if (__this_cpu_read(cpu_info.x86) >= 4)
+	if (raw_cpu_read(cpu_info.x86) >= 4)
 		wbinvd();
 
 	while (1)
-- 
2.98.0.rc2.307.g244b56dba8-goog

