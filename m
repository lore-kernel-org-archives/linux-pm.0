Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798507864;
	b=k7+Pge0J+/MTWkL0+WcY78DUUhHBZctYttlpvXuBOX5N8/3Uo9eLiNENQYvHAKCyDCAr
	 RnhvZV8LHI9M0KmeRt98FTeV9mjdOFMq1bym1ZB88v9rVuwQ6K5UC3CBW55XcVMOL1BCb
	 2WJaXMcz6wmraGNZQRJzZZj8Mhy0XDQltCF1EqF4ZfKH1YlQmNxskhqILphaxtbLTGp5W
	 r8DAXBFnC4hkVU5RNRgnl1cW9WBP6mdaAr6D2NCoZWjvx3wpaCSFK8isnVmf0PQUDSB1N
	 lYtLIYK7AW9WfrR8/M/bGXMBaCyfqJTD7y9PtARK1o9JseUEHqR3CBJ6n83iqmxNYDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798507864;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=q2rrj9ZGWqOnfUTKmHgcuCQ0wtdKOwVRb5P4m4qxVUo=;
	b=2RCykKgDWRLd6+01JS1jAu+J2xCIxlk6P0K0sD4e5YfMsi4sJycseIzR49rFNpUuZmGQ
	 u278i3Sp+uKhytyr0CG2G9Wjj/4kMaSkK9aOyOiHHvPF9ux6yByQx+cPmBqmXhMOwDdk1
	 DbfMG4t/nXDqLBLFXq5AMoCttVHGdtxehx7j2GVXYRRuGRYQAKJ6dhGwRoTWz8tO2cE+M
	 MPUencVj1EmG//8/ZfwnYx9WJjTFaMPEly8B+uzmhRFiK6WtRrhAvcaUSVilLJaHzwCRz
	 6oyFwycnulWxRVE4XGdppcnk8xljCxgK1G3T6VqQYJeMusPgd+lba6nJV9buKb0Ss3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kbq4dZDm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4FAC606A687;
	Tue, 29 Dec 2026 01:31:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kbq4dZDm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 39D421F000DD;
	Tue, 29 Dec 2026 01:31:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798507864;
	bh=q2rrj9ZGWqOnfUTKmHgcuCQ0wtdKOwVRb5P4m4qxVUo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Kbq4dZDmbSyo2fcBLPClzPC+HEIqNqISibOcYmcYtYL58QsnI/ujbk3wMhpJKPls2
	 a+OUmIRoVf29Dh2L04stTxOYTXI0qXbXk19OGDaWZFBAXXHPDlW2nFdt7sInfuQ2MS
	 GtqTR6I3/tdRW4MCk8U7oGAbyOz/ow3mCf1WTp21jlheX3WmyIuKnKESQjY6bKZFGV
	 nxattk6QZT5LHEb2r45GqGs6uIgKZZp4m5r4P/2qzMLrc5aSwK+8fBf/K1NCH5F144
	 v3k6HdJNn7YRfth4tR9A1lHuANn7HM2B8MTVNJ32KRqeIC2ejvsWEg5SqankbzLSxU
	 WDIX1GK2iq/1w==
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
Subject: [PATCH v3 12/19] intel_idle, x86/smp: Defer WBINVD in mwait_play_dead() until requested
Date: Mon, 28 Dec 2026 20:30:12 -0500
Message-ID: <20261229013019.4014719-13-tatashin@kernel.org>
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

When a logical CPU goes offline via mwait_play_dead(), it executes
WBINVD before entering the MWAIT loop. On processors with large shared
last-level caches (such as Intel Xeon 6985P-C with 504 MB L3 per
socket), each WBINVD flushes and invalidates the entire socket's shared
caches and stalls the physical core (including any online SMT sibling
on that core) for tens of milliseconds.

Simply skipping WBINVD based on the MWAIT C-state hint does not
guarantee that an offline core flushed its private caches. MWAIT only
takes a model-specific hint, not a required target state: hardware can
auto-demote the request to C1 (observed on Xeon 6985P-C with default C1
auto-demotion enabled), and the offline path can also pick states
disabled by ACPI or module-scoped states that are not entered alone.

While a C1-parked core remains coherent for normal CPU accesses, any
unflushed dirty lines can break callers that rely on WBINVD to reach
DRAM or drop aliases (such as non-coherent DMA, KeyID transitions, or
memory-type changes). On CPUs where CPUID.04H:EDX[0] is set, a WBINVD on
another core sharing the LLC is not guaranteed to flush another core's
private caches. Even when a core does reach C6 or shares an LLC that
propagates WBINVD, its dirty lines only drain to the local LLC, so a
targeted cross-socket flush (such as KVM's WBINVD emulation) can still
miss them, as can physical unplug or suspend.

Now that the MWAIT mailbox can flush offline CPUs on demand and KVM's
non-coherent DMA paths are handled, enable deferral once intel_idle
finishes registering on known Sandy Bridge / Silvermont and newer CPUs
in intel_idle_ids[] (skipping the generic intel_mwait_ids[] fallback and
opting out the four pre-Sandy-Bridge idle_cpu tables: nehalem, nhx,
atom, and lincroft). Combined with the CONFIG_X86_64 check in
smp_mwait_wbinvd_init(), this keeps deferral off legacy AGP and
intel-gtt chipsets (which end at Ironlake and Pineview) as well as VMs,
AMD, acpi_idle, and 32-bit x86, without touching drivers/char/agp/ or
string-matching driver names in SMP code. Do this right before
rescanning dead SMT siblings so nosmt boots also avoid flushing every
re-offlined sibling.

2-socket, 480-CPU Intel Xeon 6985P-C (N=479, mean of 10 runs):
  Offline:  39.73 s -> 10.62 s (-73.3%)
  Online:   66.06 s -> 66.16 s
  Total:   105.78 s -> 76.78 s (-27.4%)

Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
---
 drivers/idle/intel_idle.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/idle/intel_idle.c b/drivers/idle/intel_idle.c
index c23706f0a02e..e72bfe69583c 100644
--- a/drivers/idle/intel_idle.c
+++ b/drivers/idle/intel_idle.c
@@ -110,6 +110,8 @@ struct idle_cpu {
 	bool disable_promotion_to_c1e;
 	bool c1_demotion_supported;
 	bool use_acpi;
+	/* Keep pre-SNB/SLM flushing eagerly for legacy AGP/intel-gtt. */
+	bool no_defer_mwait_wbinvd;
 };
 
 static bool c1_demotion_supported;
@@ -1499,6 +1501,7 @@ static const struct idle_cpu idle_cpu_nehalem __initconst = {
 	.state_table = nehalem_cstates,
 	.auto_demotion_disable_flags = NHM_C1_AUTO_DEMOTE | NHM_C3_AUTO_DEMOTE,
 	.disable_promotion_to_c1e = true,
+	.no_defer_mwait_wbinvd = true,
 };
 
 static const struct idle_cpu idle_cpu_nhx __initconst = {
@@ -1506,10 +1509,12 @@ static const struct idle_cpu idle_cpu_nhx __initconst = {
 	.auto_demotion_disable_flags = NHM_C1_AUTO_DEMOTE | NHM_C3_AUTO_DEMOTE,
 	.disable_promotion_to_c1e = true,
 	.use_acpi = true,
+	.no_defer_mwait_wbinvd = true,
 };
 
 static const struct idle_cpu idle_cpu_atom __initconst = {
 	.state_table = atom_cstates,
+	.no_defer_mwait_wbinvd = true,
 };
 
 static const struct idle_cpu idle_cpu_tangier __initconst = {
@@ -1519,6 +1524,7 @@ static const struct idle_cpu idle_cpu_tangier __initconst = {
 static const struct idle_cpu idle_cpu_lincroft __initconst = {
 	.state_table = atom_cstates,
 	.auto_demotion_disable_flags = ATM_LNC_C6_AUTO_DEMOTE,
+	.no_defer_mwait_wbinvd = true,
 };
 
 static const struct idle_cpu idle_cpu_snb __initconst = {
@@ -2837,6 +2843,7 @@ static int __init intel_idle_init(void)
 {
 	const struct x86_cpu_id *id;
 	unsigned int eax, ebx, ecx;
+	bool defer_wbinvd;
 	int retval;
 
 	/* Do not load intel_idle at all for now if idle= is passed */
@@ -2870,6 +2877,7 @@ static int __init intel_idle_init(void)
 	pr_debug("MWAIT substates: 0x%x\n", mwait_substates);
 
 	icpu = (const struct idle_cpu *)id->driver_data;
+	defer_wbinvd = icpu && !icpu->no_defer_mwait_wbinvd;
 	if (icpu && ignore_native()) {
 		pr_debug("ignoring native CPU idle states\n");
 		icpu = NULL;
@@ -2925,6 +2933,8 @@ static int __init intel_idle_init(void)
 	pr_debug("Local APIC timer is reliable in %s\n",
 		 boot_cpu_has(X86_FEATURE_ARAT) ? "all C-states" : "C1");
 
+	if (defer_wbinvd)
+		smp_mwait_wbinvd_init();
 	arch_cpu_rescan_dead_smt_siblings();
 
 	return 0;
-- 
2.98.0.rc2.307.g244b56dba8-goog

