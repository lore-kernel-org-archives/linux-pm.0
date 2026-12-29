Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798507861;
	b=n5wil28mD3xsgvWSAHCsj+GWlD3JC6yIqxmXkLRCPNmnBiAyGvuIozfeIPCjrh87UCBZ
	 LuKyEFY7MhqU9Obsch4fUj7nAQd91H6FOvK1nD6x+UQqNNjcTEd1t6gfqg1LsJ1G94KW1
	 f1ZG8jU7uPn+kN3R3Yj/J2qsSKLEMbw0m1VTf0174HmXFWncT9iXAtKAQjwJAbgUVc1ov
	 UlaamD3vYUNFXsKwSqcGaxN72q24AdJ99Taff3XQqSZToG8qpl9xbEN3UDq0ZwwAqNQSY
	 k8CGTxRJSjZEnNyd5ODUp1E9wB3aoeN+vzsY2b+bag0tFO2VMniNDFGabRfmoD0BIdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798507861;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=YfK3aCHqPMzAFMNFkTiF3+0Cz/mn144PgsKCvGTWgvI=;
	b=b8AB24zm/wnQfo8EjrKSW9oC+Wz8cgq9qpP6WhTfkxGSEdtbThYlxMMhJfs+V+qDss8S
	 zEl7PzwomcZKdGM8lqrzuDD2MROdl8xuxAsv3JVvVC195UqE0jXAgWIBOnndN316SqnZN
	 +aaxmJiMP/nMvJuTwx2U72itz3dzMYcqdy7xq6HAMEkqAYV66N4kggHkPsIAWL+nhtSzg
	 DitCwNX1q6N4ltvKMEW6OMlGCp2HjJkP56YX+yc1F3xF/agQ3c1SZGu63nANDCOt5+z7N
	 oIL7Beu3Zb17Jsh//2+w3BzrRhwnVIsEwobTIfqFWWH3iUJKMLGlC2lr6hWn6VTUBwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SGFT9Oc8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 259F0606A6A8;
	Tue, 29 Dec 2026 01:31:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SGFT9Oc8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DBD641F008B4;
	Tue, 29 Dec 2026 01:30:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798507861;
	bh=YfK3aCHqPMzAFMNFkTiF3+0Cz/mn144PgsKCvGTWgvI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SGFT9Oc8cUl9dA/21giJEfe5ifrKu3I+gvxgQvyp883FCeSuA6cxuxPhpLdez849x
	 6Rox3QsULUDIRwj8elYZixD6R3JaXnJYLF+6G1814ZJ4URQak5S/MEOAYzUZU0clZ6
	 cNTCNWWk3R1AW7oDMCEdIN3lDkASTdYLRqTaAJww0p36RzJy4kdmXZqG2iInOTFCJx
	 EXN1lCEtaBXy702XKpGb8wlSkT86p8i0c5P7+YO2HLiGDsSpSSi3+T5Q9V+SeYLcSL
	 2uEPztPnbMurFiaqDJYTwxgSwf/Xp2ctgKt2FWsi4BBIoVp2P41braobwtrf75mRYM
	 k0aKvg3YDW8IQ==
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
Subject: [PATCH v3 11/19] KVM: x86: Inhibit deferred mwait_play_dead() WBINVD without WBINVD exit
Date: Mon, 28 Dec 2026 20:30:11 -0500
Message-ID: <20261229013019.4014719-12-tatashin@kernel.org>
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

Without WBINVD exiting, KVM must flush the previous physical CPU when
a vCPU with non-coherent DMA migrates. This runs with preemption
disabled, so wbinvd_on_cpu() uses smp_call_function_single() and cannot
reach a CPU parked in MWAIT. With WBINVD exiting, KVM can instead flush
dirty offline CPUs on demand during preemptible WBINVD emulation.

On CPUs without WBINVD exiting, inhibit deferral while a VM has
non-coherent DMA registered. This flushes any already-dirty offline CPUs
and ensures that a CPU going offline flushes its caches instead of
leaving them dirty in MWAIT.

When the VM loses its last non-coherent device, wait for an RCU grace
period if deferral is active so in-flight vCPU loads finish before
deferral resumes. Keep the wait per VM so re-enabling stays lockless
without risking a global 1-to-0 ABA race.

Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
---
 arch/x86/kvm/x86.c | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/arch/x86/kvm/x86.c b/arch/x86/kvm/x86.c
index 8b07d582e7dc..411fb9c34183 100644
--- a/arch/x86/kvm/x86.c
+++ b/arch/x86/kvm/x86.c
@@ -10731,14 +10731,24 @@ static void kvm_noncoherent_dma_assignment_start_or_stop(struct kvm *kvm)
 
 void kvm_arch_register_noncoherent_dma(struct kvm *kvm)
 {
+	if (!kvm_x86_call(has_wbinvd_exit)())
+		smp_mwait_wbinvd_disable();
 	if (atomic_inc_return(&kvm->arch.noncoherent_dma_count) == 1)
 		kvm_noncoherent_dma_assignment_start_or_stop(kvm);
 }
 
 void kvm_arch_unregister_noncoherent_dma(struct kvm *kvm)
 {
-	if (!atomic_dec_return(&kvm->arch.noncoherent_dma_count))
+	bool inhibit = !kvm_x86_call(has_wbinvd_exit)();
+
+	if (!atomic_dec_return(&kvm->arch.noncoherent_dma_count)) {
 		kvm_noncoherent_dma_assignment_start_or_stop(kvm);
+		/* Drain per-VM; lockless global 1->0 grace periods race ABA. */
+		if (inhibit && smp_mwait_wbinvd_active())
+			synchronize_rcu();
+	}
+	if (inhibit)
+		smp_mwait_wbinvd_enable();
 }
 
 bool kvm_arch_has_noncoherent_dma(struct kvm *kvm)
-- 
2.98.0.rc2.307.g244b56dba8-goog

