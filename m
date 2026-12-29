Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798507854;
	b=LqBfffqdCOeFAQM/51nz+w79tjDk4B5zo1DoxLEgFAD2Ivw3Bz8KKgW7yXM1RYvD0Xv5
	 aGNu0xaP+BvUU53BE4lHHtzATQ+/eXnAKID7O4stzWMHG6coJHt11o68qz1zP2D3HbEVr
	 TjhCPSGyRbrT8pp/ymDBTpm3Bj41pVvFJvIYMoZBDlT62n9mNtAi1Ep6Xa20aWfFyez1c
	 GsxWeyIEYE2Z50zMJNceItmTy93y6tKdTkewGXXCXgJUujA82RtT6dXQOzyaDotLFEhQ+
	 /jdORcPFKv5kMHcQOBwmqlO5MDLiq/c7Z+CmidXMjuTLkBubYUXbUpQc+uAef1ygfWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798507854;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=1wnE/esfs5lwhF5PbBIoMtIUXnfyQTdxgs3dHHQfIWo=;
	b=NhC+sb0SKN21yA3/nvUrjX3/4EwHrvSob2Dvr6vwKBqjp8g2SIdALRzdo7QP/3X5Acpq
	 WTmc/byLAtaOy8gAQySapDP7Z1/ImVnw8Wom0YvQ9zI9k0L1Z1SN1df7UAK3wGFQXL5RV
	 cV6FVEAeeU2+PrcUTKVWzmWtuy7lArEZ1yUdB8/IRBpFWQXiYJVngdKjLfJJ/3UQiiKuf
	 HrdZDGHW5m9NRcjziHfSwtWbgpILrpBg/LslOZubdCBmALsYJp8kCHCN+ZzZN51loc45r
	 9L/MFCc24VqVia8ojQlHqzncAWiw1XWjLNc6I9iqpGvI87s3pt9PjvlvijrK9Ww5jhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OA2srC0Q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC568606A330;
	Tue, 29 Dec 2026 01:30:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OA2srC0Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 566731F000D9;
	Tue, 29 Dec 2026 01:30:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798507854;
	bh=1wnE/esfs5lwhF5PbBIoMtIUXnfyQTdxgs3dHHQfIWo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OA2srC0QwNhOOCe7H+E5nU/YwEQJZhOPvJ8lh38yhce1XfWyqqAC9y3Pc3yg7RS/J
	 H5wNcjJV4HCPrwnxiq35mbRZ48mnVgypQvlAb9Y5GF1Wo0jhlFs0Jo7jKx2nxASQBl
	 FwuKzBkgXCeO39P8zKxXNWYw8+AbwKDpxL/45pjI7rt5oWH0wtEsi4rvlmI4cGyjuF
	 adSGsZX55wUo6SHrSNDYs837jEP27Efwt3L5ud35zXjO9H7q8nDQpEmyU40NOcFLyf
	 ZMXmUroLm+gtuR8pGCG8logryAg8sqZAS7UhkKa+cmU7qPrmxcIy1yEzh9z1CCKPSk
	 w3Tl4ko14OGGw==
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
Subject: [PATCH v3 09/19] KVM: x86: Keep wbinvd_dirty_mask accurate across loads and flushes
Date: Mon, 28 Dec 2026 20:30:09 -0500
Message-ID: <20261229013019.4014719-10-tatashin@kernel.org>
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

When WBINVD exiting is available, KVM tracks the physical CPUs a vCPU
has run on in wbinvd_dirty_mask so an emulated WBINVD can flush dirty
lines before a non-coherent DMA device reads guest memory. Two gaps in
that tracking can leave a CPU out of the mask and let the device observe
stale data.

First, vCPU loads only record a CPU once a non-coherent device is
already registered. When a device is hot-added to a running VM, any CPU
a vCPU previously dirtied (including the one it is currently loaded on)
is absent from the mask; after the vCPU migrates away, the guest's next
WBINVD misses it. Second, WBINVD emulation clears the entire mask after
re-enabling preemption, which drops the current CPU even though the vCPU
can immediately re-enter the guest there without another load, and can
also wipe out a CPU added by a concurrent migration before the clear
runs. Both gaps can fail today while the missed CPU remains online, and
will also miss offline (or offline-then-re-onlined) CPUs once offline
WBINVD is deferred.

Keep the current CPU in wbinvd_dirty_mask by resetting it to
cpumask_of(cpu) while preemption is still disabled during WBINVD
emulation, and record the destination CPU whenever a vCPU is loaded on a
different CPU on WBINVD-exiting hosts, even before non-coherent DMA is
registered. Because the current CPU stays recorded across WBINVD
emulation, same-CPU reloads do not need an update; keep the non-exiting
direct WBINVD IPI gated on non-coherent DMA as before.

Fixes: f5f48ee15c2e ("KVM: VMX: Execute WBINVD to keep data consistency with assigned devices")
Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
---
 arch/x86/kvm/x86.c | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/arch/x86/kvm/x86.c b/arch/x86/kvm/x86.c
index 71f6c5ea50b6..3102d248c871 100644
--- a/arch/x86/kvm/x86.c
+++ b/arch/x86/kvm/x86.c
@@ -2568,11 +2568,14 @@ void kvm_arch_vcpu_load(struct kvm_vcpu *vcpu, int cpu)
 		kvm_make_request(KVM_REQ_PMU, vcpu);
 	}
 
-	/* Address WBINVD may be executed by guest */
-	if (need_emulate_wbinvd(vcpu)) {
+	/*
+	 * Address WBINVD may be executed by guest. Track CPUs even before
+	 * non-coherent DMA is attached, as they may already hold dirty lines.
+	 */
+	if (unlikely(vcpu->cpu != cpu)) {
 		if (kvm_x86_call(has_wbinvd_exit)())
 			cpumask_set_cpu(cpu, vcpu->arch.wbinvd_dirty_mask);
-		else if (vcpu->cpu != -1 && vcpu->cpu != cpu)
+		else if (vcpu->cpu != -1 && need_emulate_wbinvd(vcpu))
 			wbinvd_on_cpu(vcpu->cpu);
 	}
 
@@ -5502,8 +5505,8 @@ static int kvm_emulate_wbinvd_noskip(struct kvm_vcpu *vcpu)
 
 		cpumask_set_cpu(cpu, vcpu->arch.wbinvd_dirty_mask);
 		wbinvd_on_cpus_mask(vcpu->arch.wbinvd_dirty_mask);
+		cpumask_copy(vcpu->arch.wbinvd_dirty_mask, cpumask_of(cpu));
 		put_cpu();
-		cpumask_clear(vcpu->arch.wbinvd_dirty_mask);
 	} else
 		wbinvd();
 	return X86EMUL_CONTINUE;
-- 
2.98.0.rc2.307.g244b56dba8-goog

