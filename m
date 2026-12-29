Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798507844;
	b=eDHdpb+DKEt2Cc51kt77qXZXqT5ECI89HBcyogVZ1YX2z0lHZIvZUCz04qolYDim6uB+
	 RdIM35rzjooKNico0XdwLQHF9K/70mLt9hSFEiVSYtC8wIeTIMO4Ts2OFt/S9/fi945Co
	 0d3qj0bctCVpPxqpBHzyxfUbZvAvExlPrHFfXlNOlTnjY14owmPsjsI54Xzdcn5vlWvc9
	 Fv3Zd09g1RIiwVXUiuACeRRnqommeWIAoGQTk7F4j8PZxGUNqeWSvVRlpMcODv6z1B5mC
	 FoED9ODiZ4ipE0JLm9Mp4VNMi3EfB1i8/jc1qoXfFoROjfGiBtwpU15TShmiHDh+6zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798507844;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=WIFPy4pCDaVsz+qfDAney7ALOZoXay6Wo0vrDinl1VI=;
	b=YzhzVlIBhWcurC6Z5dSiynwDCENKMqemxb/V7ef/BTjC6xt/1Kn8XMPhiacbGT7uBAM8
	 jvJK6thAl6c1tPPCB0TH4TPfwPN68euSqhNcFX3K+gwEjf8Afyci/dGCLB4d7emIGzUSt
	 X0HZZu56vYc9J576Mwji8yB3Yq0qdzkjU8n0wY4ja7o+w1FpVtCcSxlfvHpb6uWyrK/pN
	 sxZJ0xvIEfFXpzOOnT1AajDIlvSyg4c+142nSi53JL81ebZG9OlTXRmWAvO8mrq9dHoW+
	 VCp4VHUm9sxztmogIcWlPbqr1RxIl6MOvNJFdkze0T/UzyYTMZiQF28saLzNCXSfJpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LpNKyBGy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB438606A68B;
	Tue, 29 Dec 2026 01:30:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LpNKyBGy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8FE291F00AEA;
	Tue, 29 Dec 2026 01:30:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798507844;
	bh=WIFPy4pCDaVsz+qfDAney7ALOZoXay6Wo0vrDinl1VI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LpNKyBGyLUZ94GyQLcwd7Xs2+Q/FVDGyXDnPfxvvpHbBz1ReubM78TIIwpXBC8ZLF
	 yDDUnR2g72kC0xmnbgNMDB+zERuihH04YwJhczNYOOZLB72LI9blnP/8LJO9QLeIBl
	 +sYEuxxzS/2aCrqBsyubv3Z4EsDn1rwEokhGIjnhz8O31L7a/BOIqbnW+G9OrV6Vjj
	 573JT3uKaw8vRcD1wsixsYqRnAgDn1GkxttClfczKb5DsgFtXFR3TsX2oz7AV/hr8f
	 PKPAkSnoKbwQ2ZUh3YK4LGWiUjeKb/OHPZQYVbXkS3jSMU8kZmW2wJJ5/gPhxIiDI2
	 kY/DFUpMRuyfQ==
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
Subject: [PATCH v3 06/19] x86/smp: Flush deferred WBINVD before system suspend
Date: Mon, 28 Dec 2026 20:30:06 -0500
Message-ID: <20261229013019.4014719-7-tatashin@kernel.org>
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

Before the system enters suspend, offline CPUs parked in MWAIT must not
retain dirty private cache lines that could be lost across a sleep
transition or missed once firmware takes over. Although the offline
hotplug hook skips deferral when cpuhp_tasks_frozen is set, that only
covers CPUs taken offline during suspend itself; CPUs that were already
offline beforehand (such as via sysfs or nosmt) stay parked with WBINVD
deferred.

Register a syscore suspend callback when deferred WBINVD is initialized
so any remaining deferred offline CPUs flush their caches before suspend
proceeds. Using syscore_suspend() also covers hibernation and
CONFIG_KEXEC_JUMP, running on the sole online CPU with interrupts
disabled and propagating a timeout to abort suspend.

Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
---
 arch/x86/kernel/smpboot.c | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/arch/x86/kernel/smpboot.c b/arch/x86/kernel/smpboot.c
index aff74511d019..c78eee9cc8b6 100644
--- a/arch/x86/kernel/smpboot.c
+++ b/arch/x86/kernel/smpboot.c
@@ -67,6 +67,7 @@
 #include <linux/mc146818rtc.h>
 #include <linux/acpi.h>
 #include <linux/rwsem.h>
+#include <linux/syscore_ops.h>
 
 #include <asm/acpi.h>
 #include <asm/cacheinfo.h>
@@ -1685,6 +1686,20 @@ void arch_cpuhp_online_unlock(unsigned int cpu)
 	up_write(&mwait_dead_rwsem);
 }
 
+static int mwait_dead_syscore_suspend(void *data)
+{
+	/* Sole online CPU with IRQs off; no lock needed, polls via udelay(). */
+	return __smp_wbinvd_mwait_play_dead(NULL);
+}
+
+static const struct syscore_ops mwait_dead_syscore_ops = {
+	.suspend = mwait_dead_syscore_suspend,
+};
+
+static struct syscore mwait_dead_syscore = {
+	.ops = &mwait_dead_syscore_ops,
+};
+
 /* Called only once intel_idle registers (Intel-only, always mwait_play_dead). */
 void __init smp_mwait_wbinvd_init(void)
 {
@@ -1698,6 +1713,8 @@ void __init smp_mwait_wbinvd_init(void)
 	    !cpu_feature_enabled(X86_FEATURE_SELFSNOOP))
 		return;
 
+	if (IS_ENABLED(CONFIG_PM_SLEEP))
+		register_syscore(&mwait_dead_syscore);
 	static_branch_enable(&mwait_wbinvd_supported);
 }
 
-- 
2.98.0.rc2.307.g244b56dba8-goog

