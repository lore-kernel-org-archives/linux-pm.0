Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797637612;
	b=l0Jta5CR1TgSHiDcYmDJmu40+N4dR/iYgeOI0aRV+Jhh8jn4JJ0uaLV9CE7KaXdPeEyP
	 MzamS5Pkz2mMEa5WLUBYIP+sh23R3gUM+tkycWT/zUvim0YXA2LC2l/SOMdc16olm619D
	 O3W5BZTX5WpEec/NbstJWeaVxAaDwNgo5AHshsh8Xy2i9dWEToqkTJoIbRn9rsehD6GI5
	 5NVELkcOj9F1SOHtZB7vdpJNata8HvDPgqN+BxX+EDgfPht9fVOhZedQgLDU498E4oOps
	 rHyDwy0M/DwutLuLa8YwH+EYP0FZQzRu+ZmwjgBousVxHLw24LSb9fmdCPwM4ysW9Sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797637612;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Jk+E4ZMt7kqYN9ADqeGC1+TwYKIDzyDowB1FATc7mTs=;
	b=OoY+jhVGkeXywU10tUjhxHrSdizF2lZspP8vDChHE1oYEojLrLA/Y42X1fEtCEydym0I
	 JlqnFUee2KhMOtXYys2JsdNJrNQmChpOznIWVrJxkMSd/R1+AHW6WmGGCY88YC6YvwWVk
	 k/+fMg5Qf+WKrS7nLhzdjZfN9s4TGFSk2oyQtPrfGKN8roJGI6g8GtT3VFfu5+OsHWwCE
	 e1Qm88sqRwggEFW9VHL9b234JiS3F5NUMbxszsZDmhYOQwcrK2UHqJAC7RMTe60iYzDg0
	 va9FD4k/5bUocoTmlfb2K6yYW9GF5vZzY0qKPBLgf7cmExD6r9PKrxIiqbZTr5xa7RQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="I/GSU3XZ";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD44A606A32F
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 23:46:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I/GSU3XZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 480EC1F000DA
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 23:46:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797637612;
	bh=Jk+E4ZMt7kqYN9ADqeGC1+TwYKIDzyDowB1FATc7mTs=;
	h=From:Date:Subject:To:Cc;
	b=I/GSU3XZv01wZ98VnS2Op+P0oRdMQ9JjnR8m1G7kE8UGIU9S/RAObNxzmLcSu8Gms
	 7xVyhd5vvqbDlNUkS4BUgcfKcvarxGVK6tnovX9DsL5IubdND0fGQUsUwHmJW1y8uL
	 yrRF2AiI/8sFDBl/UzpX51RDz2hyCPUNJNOLSxA8ogER6r/iM455o7uwUqpLadG9Un
	 orFA9w+fZR4nd0/t8fznDNqmie4NWmisu12mGBaAkyLHOlOb1K3NFayKlQ8k+xxrFj
	 0PNmsiRGDLQDANXuWwyZn6oJD6UitDdNEWft7PbkksKmJeeIE4cshGqwXg+s0frQCI
	 NlEVkUtcU3HpA==
Received: by mail-lf1-f44.google.com with SMTP id 2adb3069b0e04-5c39dfe8f97so2410031e87.0
        for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 15:46:52 -0800 (PST)
X-Gm-Message-State: AB4q+uHjwj8ZItMs1Gxjlzz8Ig1tK8JZf48PfMTk9h9O9wCR8LK6d2nG
	B90ywyZaaXXvDrtQGa/bUXVmw97uCiQtmYb5K2AFTd3dUigDALAC1wRlxMhxKBiKganN0lLiJDO
	BVwHoGMjqrD67QkdM8ljl0pqlRA8y7Vk=
X-Received: by 2002:a05:6512:33c8:b0:5c5:7894:edea with SMTP id
 2adb3069b0e04-5c57894eec5mr376021e87.49.1797637610649; Fri, 18 Dec 2026
 15:46:50 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Sat, 19 Dec 2026 00:46:37 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0j=O9PQ6hoGuan0XKVGPFP6dYZteuApVxPd8a5-RLomKg@mail.gmail.com>
X-Gm-Features: Aa3M54q65MSFjTHCKCVgjPgGl0OZZxRzq4Xoz-71ZoM_hjXaiG6Lizp1ITa2_JU
Message-ID: <CAJZ5v0j=O9PQ6hoGuan0XKVGPFP6dYZteuApVxPd8a5-RLomKg@mail.gmail.com>
Subject: [GIT PULL] Power management updates for 7.5-rc1
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Linux PM <linux-pm@vger.kernel.org>, 
	ACPI Devel Maling List <linux-acpi@vger.kernel.org>, 
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>, Viresh Kumar <viresh.kumar@linaro.org>, 
	Christian Loehle <christian.loehle@arm.com>, Mario Limonciello <superm1@kernel.org>, 
	Shuah Khan <shuah@kernel.org>, "Chanwoo Choi (samsung.com)" <chanwoo@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Linus,

This is sent early because I will be mostly offline for the next two
weeks.

Please pull from the tag

 git://git.kernel.org/pub/scm/linux/kernel/git/rafael/linux-pm.git \
 pm-7.5-rc1

with top-most commit 62ffe2e4356a124332dc9a8abbab08a5b1459c04

 Merge branch 'acpi-cppc'

on top of commit 0c2bc7e77f8a46125d6da37a048612fe7dd4be24

 Linux 7.4-rc7

to receive power management updates for 7.5-rc1.

Once again, cpufreq updates are dominant, even without the ACPI CPPC
updates that are mostly related to cpufreq.  They include new hardware
support (Qualcomm SM6125, Qualcomm Halliday, Tegra264), fixes in the
core and drivers, cpufreq rust updates, assorted cleanups, and updates
of cpufreq selftests.

The ACPI CPPC updates are mostly related to adding support for the new
OSPM Nominal Performance register, both in the CPPC library and in the
CPPC cpufreq driver, but they also include some fixes.

By the number of new non-merge commits, the second largest group are
devfreq updates.  They also include new hardware support (Rockchip
RK3576) and a DT bindings update (Rockchip RK3588) as well as multiple
fixes and cleanups.

Next in line are the updates related to the device runtime PM framework
that, among other things, rework the handling of suspend delays for
devices that use autosuspend and make the documentation reflect these
changes.  The runtime PM documentation also gets a new Example Driver
Patterns section and some fixes are included for a good measure.

The power capping updates include support for registering a full
powercap zone hierarchy in one go that is used for the Rockchip
RK3588 powercap zone hierarchy registration, an idle_injnect driver
change to make it create per-CPU threads when it is actually in use,
and a usual bunch of fixes and cleanups.

The updates related to system sleep are mostly hibernation fixes this
time, plus a fix related to wake IRQs and a freezer optimization.

The cpuidle updates include core fixes, an optimization related to
using cpumasks, and an intel_idle driver update related to ACPI
support.

The rest is some assorted fixes and cleanups in various places
including the cpupower utility.

Specifics:

 - Avoid regarding CPUs as continuously busy in the schedutil cpufreq
   governor if NOHZ is disabled or fails to activate (Avi Weiss)

 - Prevent the acpi-cpufreq driver from using an incorrect P-state index
   if some entries in the ACPI _PSS return package are skipped due to
   ordering issues (Li RongQing)

 - Mark the irq_work in the schedutil governor as IRQ_WORK_HARD_IRQ so
   that it runs in hardirq context on PREEMPT_RT to prevent RT or DL
   tasks from delaying frequency updates (Zhongqiu Han)

 - Fix global boost knob handling in the cpufreq core (Jiangtian Feng)

 - Add support for Intel Coral Rapids in out-of-band (OOB) mode to the
   intel_pstate driver (Kuppuswamy Sathyanarayanan)

 - Fix error code paths in the gx-suspmod, speedstep, and e_powersaver
   cpufreq drivers (Haoxiang Li)

 - Add Zhongqiu Han to MAINTAINERS as cpufreq reviewer (Zhongqiu Han)

 - Generic cpufreq rust cleanups and improvements (Bilal Hashim, Priya
   Bala Govindasamy, and Poil Zero)

 - Miscellaneous cpufreq driver cleaups / fixes (Haoxiang Li, Junlin Li,
   Krzysztof Kozlowski, Majid Hajiheidari, Manuel Ebner, Rajan Yadav,
   Stanislav Aleksandrov, Suyuan Wang, and Tian Xuechen)

 - Add support for Tegra264 and other cleanups (Sumit Gupta)

 - EPP handling updates for amd-pstate: preserve named EPP preference
   names for aliased values (Zen6), restore original EPP state in the
   unit test, fix shmem_get_epp() extracting the wrong bits, and require
   exact mode string matches (Mario Limonciello)

 - Limit/perf consistency updates for amd-pstate: snapshot policy limits
   when updating min/max, clamp desired perf on resume, keep minimum
   requests within policy limits, fix a frequency unit mismatch in init,
   and guard a NULL deref in amd_prefcore_param() (Mario Limonciello,
   Christian Loehle)

 - Improve cpufreq selftests (Lo=C3=AFc Minier, Gyokhan Kochmarla, xiong
   yining)

 - Update ACPI support in the intel_idle driver to allow it to prefer
   ACPI _CST idle states to ACPI _LPI idle states and to disregard
   ACPI _CST evaluation returning no states (Rafael Wysocki)

 - Prevent hibernation from locking up the system in some cases if the
   cpuidle pause started by the PM core before taking secondary CPUs
   offline is undone by calling cpuidle_register_device(),
   cpuidle_switch_governor(), or cpuidle_resume_and_unlock() in the
   meantime (Wondertan)

 - Use cpumask_intersects_and() where applicable in cpuidle to reduce
   overhead (Shrikanth Hegde)

 - Respect latency constraints when accounting below misses and skip
   miss accounting for timer broadcast fallbacks in cpuidle (Christian
   Loehle)

 - Fix performance-domain dump pagination in the energy model management
   netlink interface (Shubhang Kaushik)

 - Add Example Driver Patterns section to the runtime PM framework
   documentation (Brian Norris)

 - Make the suspend deferral usage for devices enabling autosuspend more
   consistent and predictable, and fix some concurrency issues related
   to it (Rafael Wysocki)

 - Check refcount value in pm_runtime_release_supplier() to prevent it
   from draining the supplier's runtime PM usage counter in some corner
   cases (Rafael Wysocki)

 - Eliminate the __pm_runtime_put_autosuspend() helper (Rafael Wysocki)

 - Update runtime PM documentation to make it reflect the behavior after
   changes related to autosuspend more accurately (Brian Norris)

 - Fix runtime PM helper stubs for !CONFIG_PM (Frank Li)

 - Make device_unbind_cleanup() clear wake IRQs set up by a drivers
   with dev_pm_set_wake_irq() to prevent driver rebinding from failing
   due to existing wake IRQs (Prasanth R)

 - Invoke PM notifiers with PM_POST_RESTORE on failures to open
   /dev/snapshot for writing to undo PM_RESTORE_PREPARE changes (Haowen
   Tu)

 - Exclude unusable free pages from image preallocation to prevent
   aborting hibernation due to insufficient image memory (Nhat-Trieu
   Huynh-Pham)

 - Flush icache for restored pages from task context to prevent a
   WARN_ON_ONCE(!in_task()) from triggering on ARM64 (Xiong Xin)

 - Prevent hibernation image memory from being freed on failures to
   read the image when some restore I/O may still be in flight and
   reset clean_pages_on_read after load_image() (Xiong Xin)

 - Check frozen() before freezing() in freeze_task() to short circuit
   the more expensive freezing_slow_path() calls, while retaining
   identical return semantics (Samuel Wu)

 - Fix partial reads in snapshot_read() (Avi Weiss)

 - Remove duplicate extern declarations from a local header file in the
   core system suspend support code (Safocl Stollmannovic)

 - Log the hibernation mode on entry to allow it to be identified on
   failures (Yongxin Yang)

 - Wait for in-flight reads before freeing the read-ahead ring in
   load_compressed_image() (Andrea Parri)

 - Report clock enable failures from pm_clk_resume() (Abel Vesa)

 - Fix governor handling when the device has no current governor in
   the devfreq core (Yaxiong Tian)

 - Fix frequency handling in the devfreq core (Bean Huo, Arun Iyengar)

 - Fix memory leak in userspace_init() when sysfs_create_group() fails
   in the devfreq core (Malaya Kumar Rout)

 - Use trace_call__##name() at guarded tracepoint call sites in the
   devfreq core (Vineeth Pillai)

 - Add RK3576 support and fix issues in the rockchip-dfi devfreq-event
   driver (Sebastian Reichel, Nicolas Frattarolii, Anas Iqbal)

 - Update rockchip,dfi dt-binding document (Nicolas Frattaroli)

 - Clean up devfreq drivers (Pan Chuang, Triet Hoang, Sumeet Pawnikar)

 - Use package scope for MSR RAPL on all chips except for CLX-AP in the
   intel_rapl power capping driver (Srinivas Pandruvada)

 - Restore power limits in the intel_rapl power capping driver after
   hibernation (Sebastien WALD)

 - Fix possible overflow in duration calculations in the idle_inject
   power capping driver (Sumeet Pawnikar)

 - Create idle injection threads when a device registers instead of
   creating them unconditionally during early initialization in the
   idle_inject power capping driver (Daniel Lezcano)

 - Hold control_type->lock when removing a zone ID in the powercap core
   to address a possible zone ID allocation race (Changyul Lee)

 - Add support for creating powercap zone hierarchies in one go along
   with a selftest, make the DTPM power capping framework use it, and
   add Rockchip RK3588 zone hierarchy to DTPM (Daniel Lezcano)

 - Remove duplicate RK3399 CPU hierarchy nodes from the power capping
   DTPM framework (Daniel Lezcano)

 - Avoid releasing powercap zones that fail to register to avoid
   use-after-free (Yuqiang Sun)

 - Constify some structures in the powercap DTPM framework (Christophe
   JAILLET)

 - Fixes to build failure using musl by including stdint.h for int64_t
   in the CPPC helper and a use-after-free and stale limits in
   frequency-set code path in cpupower (Florian Fainelli, Lukas
   Beckmann)

 - Order performance-control updates in the ACPI CPPC library to
   preserve the ordering of values required by ACPI (Christian Loehle)

 - Add lightweight offline and online callbacks to the CPPC cpufreq
   driver to make the cpufreq core reuse the driver's cpu_data across
   CPU hotplug (Sumit Gupta)

 - Preserve OSPM-set CPPC registers across hotplug and unload and across
   system suspend and resume in the CPPC cpufreq driver (Sumit Gupta)

 - Add support for the OSPM Nominal Performance register, introduced in
   ACPI 6.6, to the ACPI CPPC library and the CPPC cpufreq driver (Sumit
   Gupta)

 - Program policy limits during CPU initialization in the CPPC cpufreq
   driver to prevent them from being missed if the first governor target
   equals policy->cur (Christian Loehle)

 - Add autonomous mode boot parameter support to the CPPC cpufreq driver
   to allow autonomous selection and Energy Performance Preference to be
   configured without per-policy sysfs writes (Sumit Gupta)

 - Enable boost by default in the CPPC cpufreq driver (Pengjie Zhang)

 - Tolerate a zero Guaranteed Performance value in the ACPI CPPC library
   to prevent the CPPC cpufreq driver from failing to initialize on some
   platforms (Pengjie Zhang)

 - Operating performance points (OPP) Rust cleanups (Bilal Hashim and
   Maurice Hieronymus).

 - Improve OPP DT bindings (Rob Herring (Arm)

 - Minor fixup in OPP core (Ziheng Wei)

Thanks!


---------------

Abel Vesa (1):
      PM: clk: Report clock enable failures from pm_clk_resume()

Anas Iqbal (1):
      PM / devfreq: event: rockchip-dfi: Fix missing
clk_disable_unprepare() on error

Andrea Parri (1):
      PM: hibernate: Wait for in-flight reads before freeing the read-ahead=
 ring

Arun Iyengar (1):
      PM / devfreq: Resume at the frequency from before suspend

Avi Weiss (2):
      cpufreq: schedutil: Skip busy-CPU hold when NOHZ is inactive
      PM: hibernate: Fix partial snapshot reads

Bean Huo (2):
      PM / devfreq: Fall back to previous_freq when get_cur_freq() fails
      PM / devfreq: Add more details to the get_cur_freq() comment

Bilal Hashim (2):
      rust: cpufreq: mark Policy::data() as unsafe
      rust: opp: clone cpumask before adding OF table in from_of_cpumask()

Brian Norris (6):
      PM: runtime: Add Example Driver Patterns section
      PM: runtime: Drop excess last_busy update from docs
      PM: runtime: Document automatic last_busy updates for idle/put helper=
s
      PM: runtime: Deprecate *_autosuspend() put and guard helpers in
pm_runtime.h
      PM: runtime: Update autosuspend helper recommendations in docs
      PM: runtime: Reduce *_autosuspend() choices in doc Examples

Changyul Lee (1):
      powercap: Hold control_type->lock when removing a zone ID

Christian Loehle (6):
      ACPI: CPPC: Order performance-control updates
      cpufreq: CPPC: Program policy limits during initialization
      cpuidle: Skip miss accounting for timer broadcast fallbacks
      cpuidle: Respect latency constraints when accounting below misses
      cpufreq/amd-pstate: Keep minimum requests within policy limits
      cpufreq/amd-pstate: Clamp desired perf on resume

Christophe JAILLET (1):
      powercap: dtpm: Constify some structures

Daniel Lezcano (8):
      powercap: Add generic zone hierarchy creation helpers
      selftests/powercap: Add powercap hierarchy creation API tests
      powercap: dtpm: Remove duplicate RK3399 CPU hierarchy nodes
      powercap: dtpm: Use generic powercap hierarchy helpers
      powercap: dtpm: Rename Rockchip virtual node descriptor
      powercap: dtpm: Add RK3588 hierarchy
      smpboot: Allow restricting per-CPU threads to a CPU mask
      powercap: idle_inject: Create per-CPU threads on registration

Florian Fainelli (1):
      cpupower: Include stdint.h for int64_t in the CPPC helper

Frank Li (2):
      PM: runtime: fix stub pm_runtime_get_if_active() for !CONFIG_PM
      PM: runtime: fix stub pm_runtime_get_if_in_use() for !CONFIG_PM

Gyokhan Kochmarla (1):
      selftests: cpufreq: Disable the runner timeout

Haowen Tu (1):
      PM: hibernate: Restore PM notifiers on snapshot open failure

Haoxiang Li (6):
      cpufreq: mediatek-hw: Release resources when hardware enable fails
      cpufreq: mediatek-hw: Clean up on frequency table creation failure
      cpufreq: spear: Fix clock reference leak in spear_cpufreq_target()
      cpufreq: gx-suspmod: Drop the PCI device reference on init failure
      cpufreq: speedstep: Drop the chipset device reference on failure
      cpufreq: e_powersaver: Release ACPI data when BIOS limit lookup fails

Jiangtian Feng (2):
      cpufreq: Allow global boost updates without active capable policies
      cpufreq: Keep global boost enabled after partial enable

Junlin Li (1):
      cpufreq: apple-soc: release args.np after of_iomap()

Krzysztof Kozlowski (1):
      dt-bindings: cpufreq: qcom-cpufreq-nvmem: Simplify bindings

Kuppuswamy Sathyanarayanan (1):
      cpufreq: intel_pstate: Add Coral Rapids OOB mode support

Li RongQing (2):
      cpufreq: acpi-cpufreq: fix P-state index mismatch in get_cur_freq_on_=
cpu()
      cpufreq: acpi-cpufreq: report filtered-out P-states in extract_msr()

Lo=C3=AFc Minier (1):
      selftests: cpufreq: Propagate do_test() exit status

Lukas Beckmann (1):
      cpupower: fix use-after-free and stale limits in frequency-set

Majid Hajiheidari (1):
      dt-bindings: cpufreq: cpufreq-qcom-hw: Add SM6125 compatible

Malaya Kumar Rout (1):
      PM / devfreq: userspace: Fix memory leak in userspace_init()

Manuel Ebner (2):
      cpufreq: longrun: fix typo in kernel-doc
      cpufreq: longrun: fix kernel-doc warning

Mario Limonciello (7):
      cpufreq: amd-pstate: Fix NULL dereference in amd_prefcore_param()
      cpufreq/amd-pstate: Fix EPP extraction in shmem_get_epp()
      cpufreq/amd-pstate: Fix unit mismatch in amd_pstate_init_freq()
      cpufreq: amd-pstate: Require exact mode string match
      cpufreq/amd-pstate-ut: Restore EPP state at end of amd_pstate_ut_epp(=
)
      cpufreq/amd-pstate: Snapshot policy limits in
amd_pstate_update_min_max_limit()
      cpufreq: amd-pstate: Preserve names for aliased EPP values

Maurice Hieronymus (1):
      rust: opp: Handle NULL OPP in `config_clks` callback

Nhat-Trieu Huynh-Pham (1):
      PM: hibernate: exclude unusable free pages from image preallocation

Nicolas Frattaroli (6):
      dt-bindings: devfreq: event: rockchip,dfi: add clocks to rk3588
      dt-bindings: devfreq: event: rockchip,dfi: add rk3576
      PM / devfreq: rockchip-dfi: move to per-variant const structs
      PM / devfreq: rockchip-dfi: add NO_INTERRUPT perf capability
      PM / devfreq: rockchip-dfi: use bulk clock APIs
      PM / devfreq: rockchip-dfi: make RK3588 use its clocks

Pan Chuang (1):
      PM / devfreq: tegra30: Remove redundant dev_err()

Pengjie Zhang (2):
      cpufreq: CPPC: Enable boost by default
      ACPI: CPPC: Tolerate a zero Guaranteed Performance value

Poil Zero (1):
      cpufreq: rcpufreq_dt: implement software boost support

Prasanth R (1):
      PM: wakeirq: Clear driver wake IRQs on unbind

Priya Bala Govindasamy (2):
      rust: rcpufreq_dt: Remove unused `CpumaskVar` from `CPUFreqDTDevice`
      rust: cpufreq: Add `Send` and `Sync` bounds for `Driver::PData`

Rafael J. Wysocki (12):
      PM: runtime: Update last_busy before calling rpm_suspend() in rpm_idl=
e()
      PM: runtime: Eliminate __pm_runtime_put_autosuspend()
      intel_idle: Update no_acpi and use_acpi module parameter descriptions
      intel_idle: Disregard ACPI _CST evaluation returning no states
      intel_idle: Allow ACPI _CST to be preferred to ACPI _LPI
      PM: runtime: Add memory barrier before reading last_busy
      PM: runtime: Avoid suspends without respecting autosuspend delay
      PM: runtime: Update last_busy in all rpm_idle() paths
      PM: runtime: Update stale pm_runtime_put_sync() kerneldoc comment
      PM: runtime: Drop redundant last_busy update from rpm_resume()
      PM: runtime: Call rpm_idle() in rpm_resume() for active devices
      PM: runtime: Check refcount value in pm_runtime_release_supplier()

Rajan Yadav (1):
      cpufreq: sun50i: Handle boards with the allwinner,sun50i-a133 compati=
ble

Rob Herring (Arm) (1):
      dt-bindings: opp: Allow 'clock-latency' with dynamically populated OP=
Ps

Safocl Stollmannovic (1):
      PM: suspend: fix duplicate extern declarations

Samuel Wu (1):
      freezer: Check frozen() before freezing() in freeze_task()

Sebastian Reichel (5):
      PM / devfreq: rockchip-dfi: drop incorrect shift of LP5 bank mode
      PM / devfreq: rockchip-dfi: initialize dmc_count structs
      PM / devfreq: rockchip-dfi: move register offsets to variant struct
      PM / devfreq: rockchip-dfi: prepare support for v4 DDRMON
      PM / devfreq: rockchip-dfi: add RK3576 support

Sebastien WALD (1):
      powercap: intel_rapl: Restore power limits after hibernation

Shrikanth Hegde (1):
      cpuidle: Use cpumask_intersects_and() where applicable

Shubhang Kaushik (1):
      PM: EM: Fix netlink performance-domain dump pagination

Srinivas Pandruvada (1):
      powercap: intel_rapl: Use package scope for MSR RAPL on Intel
except CLX-AP

Stanislav Aleksandrov (2):
      dt-bindings: cpufreq: qcom-hw: Document Halliday CPUFREQ hardware
      cpufreq: dt-platdev: Add Halliday to blocklist

Sumeet Pawnikar (2):
      PM / devfreq: Use %pe to print error pointers symbolically
      powercap: idle_inject: Fix overflow in duration calculations

Sumit Gupta (17):
      cpufreq: CPPC: Keep the policy across CPU hotplug
      ACPI: CPPC: Make autonomous selection helpers take a u64
      cpufreq: CPPC: Preserve OSPM-set registers across hotplug and unload
      cpufreq: CPPC: Preserve OSPM-set registers across suspend/resume
      ACPI: CPPC: Add ospm_nominal_perf support
      cpufreq: CPPC: Add ospm_nominal_freq attribute
      cpufreq: CPPC: Reflect the OSPM nominal in boost and limits
      cpufreq: CPPC: Add autonomous mode boot parameter support
      cpufreq: tegra194: move MPIDR read to CPU hotplug callback
      cpufreq: tegra194: remove duplicate counter sampling loops
      cpufreq: tegra194: add tegra_counter_delta helper
      cpufreq: tegra194: add per-SoC counter mask
      cpufreq: tegra194: split MMIO mapping from ACTMON offset
      dt-bindings: arm: nvidia: Document the Tegra264 CCPLEX cluster
      cpufreq: tegra194: derive frequency domain from device tree
      cpufreq: tegra194: Add support for Tegra264
      arm64: tegra: Add CCPLEX cluster node for Tegra264

Suyuan Wang (3):
      cpufreq: highbank: Put cpu clock if clk notifier registration fails
      cpufreq: kirkwood: Put clocks on error and in remove
      cpufreq: s5pv210: Fix resource leaks on probe error paths

Tian Xuechen (1):
      cpufreq: s5pv210: Release clock references on policy exit

Triet Hoang (1):
      PM / devfreq: Convert to DEFINE_SIMPLE_DEV_PM_OPS()

Vineeth Pillai (1):
      PM / devfreq: Use trace_call__##name() at guarded tracepoint call sit=
es

Wondertan (1):
      cpuidle: Do not reinstall the idle handler while paused

Xiong Xin (3):
      PM: hibernate: reset clean_pages_on_read after load_image()
      PM: hibernate: do not free the image in place while restore I/O
is in flight
      PM: hibernate: flush icache for restored pages from task context

Yaxiong Tian (4):
      PM / devfreq: Fix possible null pointer issue in devfreq_add_governor=
()
      PM / devfreq: Fix available_governors_show() when no governor is set
      PM / devfreq: Optimize error return value of governor_show()
      PM / devfreq: Fix governor_store() failing when device has no
current governor

Yongxin Yang (1):
      PM: hibernate: Log the hibernation mode on entry

Yuqiang Sun (1):
      powercap: Do not release the zone when device_register() fails

Zhongqiu Han (2):
      cpufreq: schedutil: Run irq_work in hardirq context on PREEMPT_RT
      MAINTAINERS: Add Zhongqiu Han as cpufreq reviewer

Ziheng Wei (1):
      OPP: unlink opp_table from lazy_opp_tables before freeing
required_opp_tables

xiong yining (1):
      selftests: cpufreq: stop CPU hotplug loop after cpufreq update test

---------------

 Documentation/ABI/testing/sysfs-devices-system-cpu |  31 +
 Documentation/admin-guide/kernel-parameters.txt    |  26 +
 Documentation/admin-guide/pm/intel_idle.rst        |  16 +-
 .../arm/tegra/nvidia,tegra-ccplex-cluster.yaml     |  27 +-
 .../bindings/cpufreq/cpufreq-qcom-hw.yaml          |   4 +
 .../bindings/cpufreq/qcom-cpufreq-nvmem.yaml       |  78 +-
 .../bindings/devfreq/event/rockchip,dfi.yaml       |  89 ++-
 Documentation/devicetree/bindings/opp/opp-v1.yaml  |   4 +-
 Documentation/driver-api/pm/cpuidle.rst            |  13 +-
 Documentation/power/pci.rst                        |   4 +-
 Documentation/power/runtime_pm.rst                 | 584 ++++++++++++++-
 MAINTAINERS                                        |   1 +
 arch/arm64/boot/dts/nvidia/tegra264.dtsi           |  21 +
 drivers/acpi/cppc_acpi.c                           | 377 +++++++---
 drivers/base/dd.c                                  |   1 +
 drivers/base/power/clock_ops.c                     |  56 +-
 drivers/base/power/power.h                         |   3 +
 drivers/base/power/runtime.c                       |  94 ++-
 drivers/base/power/wakeirq.c                       |  22 +-
 drivers/cpufreq/Kconfig.arm                        |   4 +-
 drivers/cpufreq/acpi-cpufreq.c                     |  13 +-
 drivers/cpufreq/amd-pstate-ut.c                    |  63 +-
 drivers/cpufreq/amd-pstate.c                       |  61 +-
 drivers/cpufreq/amd-pstate.h                       |   4 +-
 drivers/cpufreq/apple-soc-cpufreq.c                |   6 +-
 drivers/cpufreq/cppc_cpufreq.c                     | 802 +++++++++++++++++=
++--
 drivers/cpufreq/cpufreq-dt-platdev.c               |   2 +
 drivers/cpufreq/cpufreq.c                          |  15 +-
 drivers/cpufreq/e_powersaver.c                     |   7 +-
 drivers/cpufreq/gx-suspmod.c                       |  18 +-
 drivers/cpufreq/highbank-cpufreq.c                 |   1 +
 drivers/cpufreq/intel_pstate.c                     |   1 +
 drivers/cpufreq/kirkwood-cpufreq.c                 |  15 +-
 drivers/cpufreq/longrun.c                          |   4 +-
 drivers/cpufreq/mediatek-cpufreq-hw.c              |  31 +-
 drivers/cpufreq/rcpufreq_dt.rs                     |  13 +-
 drivers/cpufreq/s5pv210-cpufreq.c                  |  20 +-
 drivers/cpufreq/spear-cpufreq.c                    |   6 +-
 drivers/cpufreq/speedstep-ich.c                    |  24 +-
 drivers/cpufreq/sun50i-cpufreq-nvmem.c             |   1 +
 drivers/cpufreq/tegra194-cpufreq.c                 | 456 +++++++++---
 drivers/cpuidle/coupled.c                          |   4 +-
 drivers/cpuidle/cpuidle.c                          |  28 +-
 drivers/cpuidle/cpuidle.h                          |   1 +
 drivers/cpuidle/governors/haltpoll.c               |   2 +-
 drivers/cpuidle/governors/ladder.c                 |   2 +-
 drivers/cpuidle/governors/menu.c                   |   2 +-
 drivers/cpuidle/governors/teo.c                    |   2 +-
 drivers/devfreq/devfreq.c                          |  68 +-
 drivers/devfreq/event/rockchip-dfi.c               | 299 +++++---
 drivers/devfreq/governor_userspace.c               |  13 +-
 drivers/devfreq/imx-bus.c                          |   4 +-
 drivers/devfreq/imx8m-ddrc.c                       |   3 +-
 drivers/devfreq/rk3399_dmc.c                       |   8 +-
 drivers/devfreq/sun8i-a33-mbus.c                   |   8 +-
 drivers/devfreq/tegra30-devfreq.c                  |   4 +-
 drivers/idle/intel_idle.c                          |  22 +-
 drivers/iommu/arm/arm-smmu/arm-smmu.c              |   7 +-
 drivers/opp/of.c                                   |   6 +-
 drivers/powercap/dtpm.c                            | 184 +++--
 drivers/powercap/dtpm_cpu.c                        |  62 +-
 drivers/powercap/dtpm_devfreq.c                    |  22 +-
 drivers/powercap/idle_inject.c                     |  81 ++-
 drivers/powercap/intel_rapl_common.c               |  15 +-
 drivers/powercap/powercap_sys.c                    | 218 +++++-
 drivers/soc/rockchip/dtpm.c                        | 129 +++-
 include/acpi/cppc_acpi.h                           |  21 +-
 include/linux/cpuidle.h                            |   2 +-
 include/linux/devfreq.h                            |   7 +-
 include/linux/dtpm.h                               |   6 +-
 include/linux/pm_runtime.h                         | 140 ++--
 include/linux/powercap.h                           | 205 ++++++
 include/linux/smpboot.h                            |   6 +
 include/linux/suspend.h                            |   4 +-
 kernel/freezer.c                                   |   2 +-
 kernel/power/em_netlink.c                          |  22 +-
 kernel/power/hibernate.c                           |  24 +-
 kernel/power/snapshot.c                            |  35 +-
 kernel/power/swap.c                                |  58 +-
 kernel/power/user.c                                |   5 +-
 kernel/sched/cpufreq_schedutil.c                   |   5 +-
 kernel/smpboot.c                                   |  45 +-
 rust/kernel/cpufreq.rs                             |  35 +-
 rust/kernel/opp.rs                                 |  40 +-
 tools/power/cpupower/utils/cpufreq-set.c           |  15 +-
 tools/power/cpupower/utils/helpers/cppc.c          |   1 +
 tools/testing/selftests/Makefile                   |   1 +
 tools/testing/selftests/cpufreq/main.sh            |   5 +-
 tools/testing/selftests/cpufreq/settings           |   5 +
 tools/testing/selftests/cpufreq/special-tests.sh   |  30 +-
 tools/testing/selftests/powercap/Kbuild            |   5 +
 tools/testing/selftests/powercap/Makefile          |  46 ++
 tools/testing/selftests/powercap/config            |   3 +
 .../selftests/powercap/powercap_hierarchy.c        | 314 ++++++++
 .../selftests/powercap/powercap_hierarchy.sh       | 128 ++++
 95 files changed, 4390 insertions(+), 1037 deletions(-)
