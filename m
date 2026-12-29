Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798507857;
	b=1rkO4vQKODtB8CTeLfFBY67lNw3rdNWXocDoI4MrNGu128Pyqs59wvoJEsCpkfh01O6L
	 uwAtmwCFAOcGYn/3Bcv6lXLseX8Wq5EWl6eOE1kv3eLi9c2BgkOfRilOP18DkGqiIOcK2
	 yhhhoKpUoPw4FIx9j0ItBBtCoD7twSfVI8f8pRnZg4zGFL34NaPN4PY9C0AxfcUkQEfst
	 yWrvRDmscZB7ICbYYxGaR5BKqQCo3CbX9VEtYWuvZ8dFyRGcIvF8L8M8Jo+dG+vH4/m47
	 SLDCmoSPWZj57TCtPLg9Qlj5zn93Sd8IaZbk3WVBYTJnxw/X8mEXdB5B33DOPn2ocdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798507857;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=dz4Vo0Dpr1mAVGfv1ScH1CP6s3CRH4Ol3eEGdQedwAg=;
	b=VX5M/gsgdUX1svwxFjpuIcbsQ+I58MmiI7bZjZoT52fGShft8RV+qNzKrenKMvx9BEX5
	 JrGPs5ntvF6HjsKZsHhVIiErL2ELVhKoM33fBbd8oFw9vpH18cDZQ3POF/63ghyRPROhO
	 JR6b7XesIIPylf0i/dj//1X5M/5g+AR/FjNR+acWPxAPv/yJYKRih1BjBR4uw1FlBYRJ8
	 9IZ3NyhGgRdIhJeRSfnQdJCbg6PGa/PEXJ7ElEqsrnqDv6LxjPPrpnJDbAdeSt4CooFce
	 0Pdf86UWU4X7BaOknTt/CWcNNgf9kwBJl7/o0c6tmF9xbgJ7LTjkaaI5ly7AVVaT0FQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZZhwR6cA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5A11606A68B;
	Tue, 29 Dec 2026 01:30:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZZhwR6cA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 95C331F00AEE;
	Tue, 29 Dec 2026 01:30:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798507857;
	bh=dz4Vo0Dpr1mAVGfv1ScH1CP6s3CRH4Ol3eEGdQedwAg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZZhwR6cAE4gQ86fKJfgK9xwCSclrBtaHVURRJAm/QhkJ/Ou/b4bnFNpPQ/A5NX+NS
	 q/Vu4cGl/G4l2PwlIsEKUbX+Ywf+Hhl6OuiFsjKrXkTmlN3rT9eomdfOk6Ic8cOw3E
	 cHKTXtabQKG0LPns4jo5m4vm3qaDSzUpEiZRVC8W6lvsSaPL4YvlxeesUwD6Wru76V
	 W5XBmV+EBVFAurZ5r5RfDlx5B3ZFHPnRzS55GUEnvqIvtqlP7eE9FiVbSH7KOcdAX6
	 vXKNffO3duNjNgkYWHc9+MaZoGB669J891VokcLR5UZ3Up6B1abGHgGgaFQlSYHCmb
	 /fvHM/AKZUqlw==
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
Subject: [PATCH v3 10/19] KVM: x86: Flush wbinvd_dirty_mask with preemption enabled
Date: Mon, 28 Dec 2026 20:30:10 -0500
Message-ID: <20261229013019.4014719-11-tatashin@kernel.org>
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

When WBINVD exiting is available, KVM tracks which physical CPUs a vCPU
has run on in wbinvd_dirty_mask and flushes them on an emulated WBINVD
while holding preemption disabled around wbinvd_on_cpus_mask(). Although
the underlying online IPI helper still disables preemption while waiting
for online CPUs, holding preemption off across the outer call prevents
it from sleeping around the IPI to synchronize with and wait for
deferred offline WBINVD.

Both callers of WBINVD emulation (the VM-exit handler and the
instruction emulator) run in preemptible context under vcpu->mutex.
Preemption only needs to stay disabled long enough to guard the per-vCPU
dirty mask against a concurrent preempt-notifier migration in
kvm_arch_vcpu_load().

Add a per-vCPU wbinvd_flush_mask scratch cpumask allocated alongside
wbinvd_dirty_mask at vCPU creation (with GFP_KERNEL_ACCOUNT), avoiding
per-exit allocation under vcpu->mutex and kvm->srcu as well as any
all-CPU fallback. Snapshot wbinvd_dirty_mask into it before resetting
the dirty mask to the current CPU and releasing preemption, then run
the flush with preemption enabled.

Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
---
 arch/x86/include/asm/kvm_host.h |  2 ++
 arch/x86/kvm/x86.c              | 14 ++++++++++++--
 2 files changed, 14 insertions(+), 2 deletions(-)

diff --git a/arch/x86/include/asm/kvm_host.h b/arch/x86/include/asm/kvm_host.h
index db6dac384ae3..313d49547750 100644
--- a/arch/x86/include/asm/kvm_host.h
+++ b/arch/x86/include/asm/kvm_host.h
@@ -935,6 +935,8 @@ struct kvm_vcpu_arch {
 	struct kvm_vcpu_xen xen;
 #endif
 	cpumask_var_t wbinvd_dirty_mask;
+	/* Scratch snapshot of wbinvd_dirty_mask; serialized by vcpu->mutex. */
+	cpumask_var_t wbinvd_flush_mask;
 
 	unsigned long last_retry_eip;
 	unsigned long last_retry_addr;
diff --git a/arch/x86/kvm/x86.c b/arch/x86/kvm/x86.c
index 3102d248c871..8b07d582e7dc 100644
--- a/arch/x86/kvm/x86.c
+++ b/arch/x86/kvm/x86.c
@@ -5503,10 +5503,13 @@ static int kvm_emulate_wbinvd_noskip(struct kvm_vcpu *vcpu)
 	if (kvm_x86_call(has_wbinvd_exit)()) {
 		int cpu = get_cpu();
 
+		lockdep_assert_held(&vcpu->mutex);
 		cpumask_set_cpu(cpu, vcpu->arch.wbinvd_dirty_mask);
-		wbinvd_on_cpus_mask(vcpu->arch.wbinvd_dirty_mask);
+		cpumask_copy(vcpu->arch.wbinvd_flush_mask,
+			     vcpu->arch.wbinvd_dirty_mask);
 		cpumask_copy(vcpu->arch.wbinvd_dirty_mask, cpumask_of(cpu));
 		put_cpu();
+		wbinvd_on_cpus_mask(vcpu->arch.wbinvd_flush_mask);
 	} else
 		wbinvd();
 	return X86EMUL_CONTINUE;
@@ -9476,9 +9479,13 @@ int kvm_arch_vcpu_create(struct kvm_vcpu *vcpu)
 				GFP_KERNEL_ACCOUNT))
 		goto fail_free_mce_banks;
 
-	if (!alloc_emulate_ctxt(vcpu))
+	if (!alloc_cpumask_var(&vcpu->arch.wbinvd_flush_mask,
+			       GFP_KERNEL_ACCOUNT))
 		goto free_wbinvd_dirty_mask;
 
+	if (!alloc_emulate_ctxt(vcpu))
+		goto free_wbinvd_flush_mask;
+
 	if (!fpu_alloc_guest_fpstate(&vcpu->arch.guest_fpu)) {
 		pr_err("failed to allocate vcpu's fpu\n");
 		goto free_emulate_ctxt;
@@ -9517,6 +9524,8 @@ int kvm_arch_vcpu_create(struct kvm_vcpu *vcpu)
 	fpu_free_guest_fpstate(&vcpu->arch.guest_fpu);
 free_emulate_ctxt:
 	kmem_cache_free(x86_emulator_cache, vcpu->arch.emulate_ctxt);
+free_wbinvd_flush_mask:
+	free_cpumask_var(vcpu->arch.wbinvd_flush_mask);
 free_wbinvd_dirty_mask:
 	free_cpumask_var(vcpu->arch.wbinvd_dirty_mask);
 fail_free_mce_banks:
@@ -9561,6 +9570,7 @@ void kvm_arch_vcpu_destroy(struct kvm_vcpu *vcpu)
 	kvm_x86_call(vcpu_free)(vcpu);
 
 	kmem_cache_free(x86_emulator_cache, vcpu->arch.emulate_ctxt);
+	free_cpumask_var(vcpu->arch.wbinvd_flush_mask);
 	free_cpumask_var(vcpu->arch.wbinvd_dirty_mask);
 	fpu_free_guest_fpstate(&vcpu->arch.guest_fpu);
 
-- 
2.98.0.rc2.307.g244b56dba8-goog

