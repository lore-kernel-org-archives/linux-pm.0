Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798507874;
	b=w1+RsJ8RdtiulSiHAMB3Ta4kY8Y8QAY9kD2QjhNPXbkegVT+sZtYOdU2xXQZh/Dvi4+i
	 U29Mc/ZZ2TW+2du/Jl6GtDQxHBRwB56eduHuvilZUdl6bhYQ1rRuTD3bnaxCrzWSYVGHE
	 /S7vDqZ5pyZ0m1EGNrGSuU0QNwkFlT1CKbxX+tnRTcFf9BOBnJc0DfsXDioTS82st0jUW
	 3PuC1qoqZ3uwu+Jn4agglM0aozPDbz2mEm4lIiRDKMiOaxE0P4Pv7Ii3oYCouWSf6Au8w
	 0K7F9BBQZ11aYNFmeAwT+k0gsZq9wvPgMoy8VPdJb9lHQ11HaRyvlL9D59i4zg01izA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798507874;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=86l505iRoqMXLVlCjJ+K4H6KcWlIfBzs1ZqbCdcyZfo=;
	b=AH5MtYXNUzDR+kZyn9hrbEs6eRZ06ujrAU6ZRbwWipCRM1JCZkb+jlZ+SKZ+7jwqDzNO
	 CiqcCiUQQkKieD8w7ieL2+i25S+mIVA6dLhiaMW7lhU/HOBetsbH7s4yo3buaoI7adSNF
	 z3eodgmJuGy+d81GSYzsr3blFLKdoGfyKQIyc0lZQ/KgsbqZt7X8/aYNnWvUk9HrAWCmU
	 IPld/yt2yPVBDE1BTIaLWdBz07OHU6M0kcLUCjCS+h1H41CrKPQIM7EaxYdQWHAA9Qf8R
	 Y0lWiVgd5BT26Pr6N6fD9d5QTABrzdOvR15qpA6M8qChx9V68iOwmbkm4omfx5E6IMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="R3Cy2q/l";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C7CF606A682;
	Tue, 29 Dec 2026 01:31:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R3Cy2q/l
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1EEC21F000DD;
	Tue, 29 Dec 2026 01:31:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798507874;
	bh=86l505iRoqMXLVlCjJ+K4H6KcWlIfBzs1ZqbCdcyZfo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=R3Cy2q/lrZjBJ08LJjwOBUqdk2GgCmeHe6SkjFGzRjStFZL+YpXZgTYeJdLhQfV5w
	 lgaA943ut0GRzbJlcNTtspzk7LIPj+25y7FDE2a2Y4ydB6s8l9v84vCsT+7h+gHV6q
	 aY97F3ZGgvsyrXwVNi7l9rRGmuE/Q9Mhsi8jTWMnPFSUGoBYgtHBbPDt7rqCHW1U++
	 37GNzV6ZbmDf/SDBNH7HPaJjIfdptCewIxKqYo8OF0uiji3JwxaQbvzSzoErWEkQr3
	 TSl7bBpw+YlgH4EvRa7qNZan2zL/Td5yEQVuRcy/2GbtdrWYTjrtW7BKcGpqfV+kqz
	 9k9buCAL+esPg==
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
Subject: [PATCH v3 15/19] x86/cacheinfo, mtrr: Skip stop_machine rendezvous in cache_ap_online() when MTRRs match
Date: Mon, 28 Dec 2026 20:30:15 -0500
Message-ID: <20261229013019.4014719-16-tatashin@kernel.org>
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

When a CPU is brought online at runtime, cache_ap_online() always stops
every online CPU via stop_machine() so the incoming AP can disable its
caches, reprogram its MTRRs, and re-enable caches.

Across warm CPU offline/online cycles, however, the AP's MTRRs already
match the kernel's saved MTRR state, so halting the whole machine to
rewrite identical registers is unnecessary.

Compare the incoming AP's default, variable, and fixed MTRR state
against the saved state first (skipping disabled variable slots, since
deleting a range can leave stale base bits behind, and checking the AMD
SYSCFG DRAM modification bit). When everything already matches, just
initialize PAT locally on the AP and skip stop_machine().

2-socket, 480-CPU Intel Xeon 6985P-C (N=479, mean of 10 runs):
  Offline:   8.75 s ->  8.87 s
  Online:   10.10 s ->  7.64 s (-24.4%)
  Total:    18.85 s -> 16.51 s (-12.4%)
  cache_ap_online() (cpu479 online):
    13,430.9 us -> 3.9 us (-99.97%)

2-socket, 512-CPU AMD EPYC 9B45 (N=511, mean of 10 runs):
  Offline:   4.55 s ->  4.63 s
  Online:    3.82 s ->  3.15 s (-17.5%)
  Total:     8.37 s ->  7.78 s (-7.1%)
  cache_ap_online() (cpu511 online):
    1,403.7 us -> 6.9 us (-99.51%)

Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
---
 arch/x86/include/asm/mtrr.h        |  2 ++
 arch/x86/kernel/cpu/cacheinfo.c    |  7 ++++
 arch/x86/kernel/cpu/mtrr/generic.c | 52 ++++++++++++++++++++++++++++++
 3 files changed, 61 insertions(+)

diff --git a/arch/x86/include/asm/mtrr.h b/arch/x86/include/asm/mtrr.h
index 76b95bd1a405..0527e216808c 100644
--- a/arch/x86/include/asm/mtrr.h
+++ b/arch/x86/include/asm/mtrr.h
@@ -61,6 +61,7 @@ extern int amd_special_default_mtrr(void);
 void mtrr_disable(void);
 void mtrr_enable(void);
 void mtrr_generic_set_state(void);
+bool mtrr_generic_state_matches(void);
 #  else
 static inline void guest_force_mtrr_state(struct mtrr_var_range *var,
 					  unsigned int num_var,
@@ -106,6 +107,7 @@ static inline int mtrr_trim_uncached_memory(unsigned long end_pfn)
 #define mtrr_disable() do {} while (0)
 #define mtrr_enable() do {} while (0)
 #define mtrr_generic_set_state() do {} while (0)
+static inline bool mtrr_generic_state_matches(void) { return true; }
 #  endif
 
 #ifdef CONFIG_COMPAT
diff --git a/arch/x86/kernel/cpu/cacheinfo.c b/arch/x86/kernel/cpu/cacheinfo.c
index 13ed16527905..64796d5b34fd 100644
--- a/arch/x86/kernel/cpu/cacheinfo.c
+++ b/arch/x86/kernel/cpu/cacheinfo.c
@@ -770,6 +770,13 @@ static int cache_ap_online(unsigned int cpu)
 	if (!memory_caching_control || get_cache_aps_delayed_init())
 		return 0;
 
+	if (!(memory_caching_control & CACHE_MTRR) ||
+	    mtrr_generic_state_matches()) {
+		if (memory_caching_control & CACHE_PAT)
+			pat_cpu_init();
+		return 0;
+	}
+
 	/*
 	 * Ideally we should hold mtrr_mutex here to avoid MTRR entries
 	 * changed, but this routine will be called in CPU boot time,
diff --git a/arch/x86/kernel/cpu/mtrr/generic.c b/arch/x86/kernel/cpu/mtrr/generic.c
index 4d8034a7fdc8..ac8bfca46067 100644
--- a/arch/x86/kernel/cpu/mtrr/generic.c
+++ b/arch/x86/kernel/cpu/mtrr/generic.c
@@ -981,6 +981,58 @@ void mtrr_generic_set_state(void)
 	}
 }
 
+bool mtrr_generic_state_matches(void)
+{
+	struct msr val;
+	unsigned int i;
+
+	if (!cpu_feature_enabled(X86_FEATURE_MTRR))
+		return true;
+
+	val.q = rdmsrq(MSR_MTRRdefType);
+	if ((val.l & MTRR_DEF_TYPE_TYPE) != mtrr_state.def_type ||
+	    ((val.l & MTRR_DEF_TYPE_ENABLE) >> MTRR_STATE_SHIFT) != mtrr_state.enabled)
+		return false;
+
+	for (i = 0; i < num_var_ranges; i++) {
+		struct mtrr_var_range *vr = &mtrr_state.var_ranges[i];
+
+		val.q = rdmsrq(MTRRphysMask_MSR(i));
+		if (!(vr->mask_lo & MTRR_PHYSMASK_V) &&
+		    !(val.l & MTRR_PHYSMASK_V))
+			continue;
+		if ((vr->mask_lo & ~MTRR_PHYSMASK_RSVD) != (val.l & ~MTRR_PHYSMASK_RSVD) ||
+		    (vr->mask_hi & ~phys_hi_rsvd) != (val.h & ~phys_hi_rsvd))
+			return false;
+
+		val.q = rdmsrq(MTRRphysBase_MSR(i));
+		if ((vr->base_lo & ~MTRR_PHYSBASE_RSVD) != (val.l & ~MTRR_PHYSBASE_RSVD) ||
+		    (vr->base_hi & ~phys_hi_rsvd) != (val.h & ~phys_hi_rsvd))
+			return false;
+	}
+
+	if (mtrr_state.have_fixed) {
+		u64 *saved = (u64 *)mtrr_state.fixed_ranges;
+		int block = -1, range;
+
+		/*
+		 * Ensure MtrrFixDramModEn is clear so fixed MTRR reads do not
+		 * expose K8 RdMem/WrMem bits and cause false mismatches.
+		 */
+		k8_check_syscfg_dram_mod_en();
+
+		while (fixed_range_blocks[++block].ranges) {
+			for (range = 0; range < fixed_range_blocks[block].ranges; range++) {
+				val.q = rdmsrq(fixed_range_blocks[block].base_msr + range);
+				if (val.q != *saved++)
+					return false;
+			}
+		}
+	}
+
+	return true;
+}
+
 /**
  * generic_set_mtrr - set variable MTRR register on the local CPU.
  *
-- 
2.98.0.rc2.307.g244b56dba8-goog

