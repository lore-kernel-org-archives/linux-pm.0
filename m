Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798507825;
	b=JlPemR/AUN4wPhv9rFCDJ4f2RLDr6K+2XOuIVl5D0qQ3j9SyOjPsbNoC2gj9m7RHnKEY
	 qFjoMK/aJp82ycidDctuoLvyV0N9DBz1skVgctXgVg2yTZQqRziGdYpUUsJTvQ5v3Iu4l
	 fFuPO3Wm2bgW/pSD0uqIejZhASqDjdM7SIQxsptEVD9FfHRixXRPlKFvU6tsAcHaq8ee1
	 3DeUixMjf7u3xCLAq6W3vOolEsbfMlkGWqoyZ+hmxFNOWojYvB+T8bOL8MKoqU+RYjHdk
	 E8dZqXlKKUybsJ+WyNPelDG9Q9U70EMVlzXoGFU9F2+49Sriopfzn/PGK1037vPbUrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798507825;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HffH8Z5A8+dUIpg3V7zfsYCFpwcgdQDeA3AqiMLRBBY=;
	b=4TwPuQ6QhXL1yd+XNB5DlKNFp6Sa7UgSibhpwr8+MNkcXJA52UDdq6hUSdgJwEykWICY
	 nDsucy80W5aRRKrhAUSFJYX7LdH96omLGzxcfvtwGrvjMk7eHXJ4AWFGQsWUwGlnKrLcz
	 dMLbdBfcE9/SjbqiO1twzMsuKU4lrjJTOcUeDjIvdC05DFO9+mJWancO19v7cI8HG2uS0
	 ws82eUWffspRaD0L77ybER91Amf/0Zze6IhFG0G37iDx4miDc8G9zLQjiH99lcmu4b7VC
	 zdxE3FgkC0ezPl3pV22TBHNcod73rQX8chK4f1EqMyEGpW0yRnikrvXk/Idi0MXpczg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OhNPk9Se;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39437606A31F;
	Tue, 29 Dec 2026 01:30:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OhNPk9Se
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 09EC81F000DA;
	Tue, 29 Dec 2026 01:30:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798507825;
	bh=HffH8Z5A8+dUIpg3V7zfsYCFpwcgdQDeA3AqiMLRBBY=;
	h=From:To:Cc:Subject:Date;
	b=OhNPk9Sey15NrOwdHyvUpeWSRbyqVIU8UGdZVW5+4a0xMRLc0Rf3PDXyFTvB9yx4O
	 bGr7OpKRoYE0ZK69B+B6yH540HyiiRBpO4qDfI9WXFTbiySqEYw5ziLGag3SnvU+V8
	 EX2zwx8LfuDuoMRwAcP6gHrFRaKeJ2tePiFLUiVsVrqoyVDEuBTcDFJxKhet/aHyGQ
	 eENtmX1+c26cK25Ua1kAPCdnwgcfcBrorDsNV7jIutFk3y3P/fvhYjYyLRLR/vcmVw
	 yqCEctyPEXmqVgjRukdhZheHTs+4Yn4McfsIby0WIb8go5mgGulxdywSfIHQBlMwzp
	 MFWaDtFrCgczA==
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
Subject: [PATCH v3 00/19] x86, sched, mm: Speed up CPU hotplug on large systems
Date: Mon, 28 Dec 2026 20:30:00 -0500
Message-ID: <20261229013019.4014719-1-tatashin@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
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

For live update we require a fast CPU online and offline capability.
However, sequentially offlining and onlining all application processors
on modern high-core-count x86 servers exposes a series of hardware and
algorithmic bottlenecks across arch/x86, the scheduler topology builder,
deadline bandwidth accounting, and vmstat.

This series addresses these bottlenecks, reducing the time to offline and
online all AP CPUs by 95.5% (22.0x faster) on a 2-socket, 480-CPU Intel
Xeon 6985P-C and by 55.2% (2.2x faster) on a 2-socket, 512-CPU AMD EPYC
9B45.

Benchmark workload (mean of 10 runs per step):

  # echo 1 > /sys/kernel/rcu_expedited
  # for i in {1..N}; do echo 0 > /sys/devices/system/cpu/cpu$i/online; done
  # for i in {1..N}; do echo 1 > /sys/devices/system/cpu/cpu$i/online; done
  # echo 0 > /sys/kernel/rcu_expedited

  2-socket, 480-CPU Intel Xeon 6985P-C (N=479):
    Offline:  39.73 s ->  2.96 s  (-92.6%, 13.4x faster)
    Online:   66.06 s ->  1.84 s  (-97.2%, 35.9x faster)
    Total:   105.78 s ->  4.80 s  (-95.5%, 22.0x faster)

  2-socket, 512-CPU AMD EPYC 9B45 (N=511):
    Offline:   4.46 s ->  2.48 s  (-44.4%,  1.8x faster)
    Online:    3.82 s ->  1.23 s  (-67.8%,  3.1x faster)
    Total:     8.29 s ->  3.71 s  (-55.2%,  2.2x faster)

The series is broken down into three parts:

1. Deferred WBINVD preparation (Patches 1-11):

   This is the biggest difference compared to v2. In v2, we skipped
   WBINVD based on the MWAIT C-state hint, assuming a deep state would
   flush the core's private caches into the shared LLC. That cannot be
   relied on: MWAIT only takes a model-specific hint and does not
   guarantee that the CPU enters that state or flushes its caches -- for
   example, hardware can auto-demote the request to C1 (observed on Xeon
   6985P-C with default C1 auto-demotion enabled). Even when a core does
   enter C6, its lines only drain to the local LLC, so targeted
   cross-socket flushes can still miss them.

   Instead of guessing, v3 defers WBINVD and runs it on demand whenever
   a cache flush, suspend, or physical unplug needs it, reusing the
   MWAIT mailbox pattern kexec already uses to wake parked CPUs into
   HLT (kept off behind a static key until Patch 12). The rest keeps the
   play-dead paths uninstrumented so they cannot dirty caches after
   WBINVD, fixes pre-existing KVM wbinvd_dirty_mask tracking gaps
   uncovered via Sashiko (Patch 9), and updates KVM so every flush
   either wakes parked CPUs or inhibits deferral.

2. Performance improvements: x86 WBINVD, CMCI, and MTRR (Patches 12-15):

   On processors with large shared last-level caches (such as the 504 MB
   L3 per socket on Xeon 6985P-C), CPU hotplug is initially dominated by
   full coherence-domain cache flushes (WBINVD), each taking tens to
   over 100 ms per CPU while stalling active cores:

   - Patch 12 enables deferred WBINVD in mwait_play_dead() once
     intel_idle finishes registering on 64-bit Sandy Bridge / Silvermont
     and newer Intel platforms (skipping the generic MWAIT fallback and
     older idle tables so legacy AGP and intel-gtt chipsets stay off),
     flushing offline caches on demand instead of up front without
     relying on MWAIT C-state hints. This cuts 479-CPU offline time on
     Intel from 39.73 s to 10.62 s (-73.3%) and total time from 105.78 s
     to 76.78 s (-27.4%).

   - Patch 13 removes the obsolete WBINVD from the 64-bit kernel's 16-bit
     startup trampoline (added in the 1990s for Sequent NUMA-Q, removed
     in commit b5660ba76b41 ("x86, platforms: Remove NUMAQ")), while
     keeping WBINVD for ACPI S3 resume, kdump capture kernels, and
     non-coherent AMD SME via a trampoline header flag (leaving
     trampoline_32.S untouched). This cuts 479-CPU online time on Intel
     from 66.16 s to 10.12 s (-84.7%) and total time from 76.78 s to
     20.64 s (-73.1%).

   - Patch 14 avoids broadcast IPIs in cmci_rediscover() on CPU
     teardown by tracking disabled banks, skipping banks already owned
     by the surviving SMT sibling or every remaining online core in the
     package, and probing the innermost eligible topology peer (falling
     back to broadcast whenever completeness cannot be guaranteed). This
     reduces 479-CPU offline time on Intel from 10.52 s to 8.75 s
     (-16.8%) and total time from 20.64 s to 18.85 s (-8.7%).

   - Patch 15 skips the stop_machine_from_inactive_cpu() rendezvous in
     cache_ap_online() when the AP's hardware MTRRs already match
     mtrr_state (skipping disabled variable slots and checking the AMD
     SYSCFG DRAM modification bit). This cuts online time on Intel from
     10.10 s to 7.64 s (-24.4%; total 18.85 s -> 16.51 s, -12.4%) and on
     AMD from 3.82 s to 3.15 s (-17.5%; total 8.37 s -> 7.78 s, -7.1%).

3. Performance improvements: sched and vmstat (Patches 16-19):

   Once the x86 hardware bottlenecks are removed, CPU hotplug on both
   Intel and AMD is dominated by O(N^2) and O(N^3) work inside
   partition_sched_domains_locked(), build_sched_domains(), and
   refresh_zone_stat_thresholds():

   - Patch 16 skips redundant O(N^3) group capacity walks, reuses shared
     sched_group_capacity instances, caches group weights and core
     counts in a temporary kvcalloc() array on overlapping NUMA levels,
     and lazily allocates group, capacity, and shared-domain structures
     (aligning capacity and shared allocations to SMP_CACHE_BYTES). This
     cuts total hotplug time on Intel from 16.51 s to 8.73 s (-47.1%)
     and on AMD from 7.78 s to 5.62 s (-27.8%).

   - Patch 17 eliminates three O(N^2) dl_server bandwidth walks per
     hotplug step: under CONFIG_CPUSETS, accumulate only total bandwidth
     in O(1) while attaching CPUs and defer per-CPU extra-bandwidth
     updates to the single rebuild pass (leaving !CONFIG_CPUSETS
     unchanged), and convert dl_clear_root_domain() to two linear O(N)
     passes. This cuts dl_clear_root_domain() at ~500 CPUs from
     1.8-4.9 ms to 13-70 us, reducing total hotplug time by 31.1% on
     Intel (8.73 s -> 6.02 s) and 18.1% on AMD (5.62 s -> 4.60 s).

   - Patch 18 skips already-covered group spans in build_sched_groups(),
     reuses temporary per-CPU domain pointer arrays across rebuilds,
     reuses precomputed domain/child span weights, and reuses the first
     verified sibling's cached LLC size. This cuts total hotplug time by
     11.4% on Intel (6.02 s -> 5.33 s) and 17.2% on AMD (4.60 s ->
     3.81 s).

   - Patch 19 avoids unconditionally zeroing and rewriting every online
     CPU's stat_threshold in refresh_zone_stat_thresholds() on every
     hotplug step, reducing refresh_zone_stat_thresholds() by ~94% on
     Intel and ~27-54% on AMD, and bringing total hotplug time down to
     4.80 s on Intel (-10.0%) and 3.71 s on AMD (-2.6%).

Changelog:
v3:
- Rebased onto mainline (a79543c10b20) and refreshed all benchmark
  numbers.
- Expanded from 8 to 19 patches as a number of issues pointed out by
  Sashiko were addressed, and reordered as deferred-WBINVD preparation
  (Patches 1-11) and performance improvements (Patches 12-19).
- Replaced the MWAIT C-state hint heuristic (formerly Patch 2) with
  on-demand WBINVD in mwait_cpu_dead under mwait_dead_rwsem (Patches
  1-12), limited to 64-bit x86 Sandy Bridge / Silvermont and newer
  CPUs in intel_idle_ids[] (avoiding legacy AGP and intel-gtt chipsets),
  covering noinstr/GCOV hygiene for mwait_play_dead() and
  hlt_play_dead(), ACPI/APIC hot-unplug, suspend, kexec, and KVM
  non-coherent DMA, plus a pre-existing fix for KVM wbinvd_dirty_mask
  tracking (Patch 9), and a per-vCPU wbinvd_flush_mask for preemptible
  KVM flushes (Patch 10).
- Updated the trampoline WBINVD removal (Patch 13) to leave
  trampoline_32.S untouched and keep flushes for S3 resume, kdump, and
  non-coherent AMD SME.
- Hardened CMCI rediscovery (Patch 14) with per-CPU cleared-bank
  tracking and broadcast fallback, and skipped disabled variable MTRR
  slots plus checked AMD SYSCFG in cache_ap_online() (Patch 15).
- Adapted to upstream rdmsrq() and init_sched_domain_shared() changes,
  moved sched/topology group-weight caching to a temporary kvcalloc()
  array with SMP_CACHE_BYTES-aligned allocations (Patch 16), and kept
  O(1) total-bandwidth updates on attach under CONFIG_CPUSETS (Patch
  17).
- Collected Tested-by from Saurabh Sengar on Patches 16-18.
v2:
- Rebased onto tip/master.
- Patch 2:
  - In addition to cpuhp_tasks_frozen, also flush in mwait_play_dead()
    when the target MWAIT state is C1/C1E/C2, when no online CPU remains
    in the same package and LLC, or when cache_state_incoherent is set, so
    shallow C-states and packages offlined at runtime do not retain dirty
    cache lines across wbinvd_on_all_cpus(), subsequent S3/S4 sleep, or
    kexec.
- Patch 5 (Suggested by K Prateek Nayak):
  - Key sdd->sgc lookup in init_overlap_sched_group() by group_balance_cpu
    via a new find_group_balance_cpu() helper instead of
    cpumask_first(sg_span) with a child-span equality check, allowing
    overlap groups to reuse sched_group_capacity even when the group span
    differs from the child domain span.
  - Pass group_balance_cpu into build_balance_mask() and iterate via
    for_each_cpu_from().
  - Use atomic_set(&sgc->ref, 1) directly on the init_overlap_sched_group()
    allocation slow path.
- Patch 6:
  - Wire !CONFIG_CPUSETS cpuset_lock(), cpuset_unlock(), and
    lockdep_assert_cpuset_lock_held() to sched_domains_mutex so concurrent
    SCHED_DEADLINE sched_setattr() calls are serialized against
    dl_rebuild_rd_accounting().
  - Skip TASK_DEAD tasks on inactive CPUs in dl_add_task_root_domain() so
    their pending 0-lag bandwidth is not leaked on the active root domain
    when inactive_task_timer() fires on def_root_domain.
  - Combine the two writes to rq->dl.extra_bw in dl_clear_root_domain()
    into a single WRITE_ONCE() assignment.
- Patch 7 (Suggested by Tim Chen):
  - Add lockdep_assert_cpus_held() to __sdt_free_percpu() and clarify in
    the commit log that sched_init_numa() / sched_reset_numa() are
    serialized against domain rebuilds by the CPU hotplug lock.
  - Add a comment and WARN_ON_ONCE() checks in __sdt_alloc() and
    __sds_alloc() verifying that reused per-CPU pointer slots in cpu_map
    are NULL at the start of a domain build.
Link: https://lore.kernel.org/all/20261019011446.834487-1-pasha.tatashin@soleen.com/ # v2
Link: https://lore.kernel.org/all/20261015153331.1872641-1-pasha.tatashin@soleen.com/ # v1

Pasha Tatashin (19):
  x86/smp: Keep mwait_play_dead() and hlt_play_dead() uninstrumented
  x86/smp: Support on-demand WBINVD in mwait_cpu_dead
  cpu/hotplug: Add arch hooks around offline and online transitions
  x86/smp: Serialize deferred WBINVD against CPU hotplug
  x86/smp: Add helpers to inhibit deferred mwait_play_dead() WBINVD
  x86/smp: Flush deferred WBINVD before system suspend
  x86/smp: Handle deferred WBINVD during kexec wakeup
  x86/smp, acpi: Flush or clear deferred WBINVD on CPU hot-unplug
  KVM: x86: Keep wbinvd_dirty_mask accurate across loads and flushes
  KVM: x86: Flush wbinvd_dirty_mask with preemption enabled
  KVM: x86: Inhibit deferred mwait_play_dead() WBINVD without WBINVD
    exit
  intel_idle, x86/smp: Defer WBINVD in mwait_play_dead() until requested
  x86/realmode: Remove unnecessary WBINVD from AP startup trampoline
  x86/mce/intel: Avoid broadcast IPIs in cmci_rediscover()
  x86/cacheinfo, mtrr: Skip stop_machine rendezvous in cache_ap_online()
    when MTRRs match
  sched/topology: Avoid redundant O(N^3) group capacity walks and unused
    allocations in build_sched_domains()
  sched/deadline: Avoid O(N^2) dl_server bandwidth walks during
    root_domain rebuilds
  sched/topology: Avoid redundant percpu allocations and bitmap walks in
    build_sched_domains()
  mm/vmstat: Avoid redundant per-CPU stat_threshold writes in
    refresh_zone_stat_thresholds()

 arch/x86/include/asm/kvm_host.h      |   2 +
 arch/x86/include/asm/mtrr.h          |   2 +
 arch/x86/include/asm/realmode.h      |   2 +
 arch/x86/include/asm/smp.h           |  20 ++
 arch/x86/kernel/Makefile             |   2 +
 arch/x86/kernel/cpu/cacheinfo.c      |   7 +
 arch/x86/kernel/cpu/mce/intel.c      | 173 ++++++++-
 arch/x86/kernel/cpu/mtrr/generic.c   |  52 +++
 arch/x86/kernel/cpu/topology.c       |   1 +
 arch/x86/kernel/smp.c                |  13 +-
 arch/x86/kernel/smpboot.c            | 506 +++++++++++++++++++++++++--
 arch/x86/kvm/x86.c                   |  37 +-
 arch/x86/lib/cache-smp.c             |  12 +-
 arch/x86/mm/pat/set_memory.c         |   5 +-
 arch/x86/realmode/init.c             |  13 +
 arch/x86/realmode/rm/trampoline_64.S |  11 +-
 arch/x86/realmode/rm/wakeup_asm.S    |   7 +
 drivers/acpi/acpi_processor.c        |  52 ++-
 drivers/idle/intel_idle.c            |  10 +
 include/linux/cpuhotplug.h           |  39 +++
 include/linux/sched/deadline.h       |   1 -
 kernel/cpu.c                         |  60 +++-
 kernel/sched/deadline.c              |  66 ++--
 kernel/sched/topology.c              | 444 ++++++++++++++++-------
 mm/vmstat.c                          |  62 ++--
 25 files changed, 1362 insertions(+), 237 deletions(-)


base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.98.0.rc2.307.g244b56dba8-goog

