Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797312227;
	b=pSbVfOe19KmhYhfp6654cG84G4YeKzFwOonHZmc/6HlEZbyat7/Z6sxIcjDO7JrXsuFX
	 M8uxvJXLn0QwAZHIYAnkg8bMpcnHsWXJirMEIOsRPnnayD7ycw701As+UEyaXhUIbeRRg
	 fl71Sjcs4GXqkKLG0ggreaifA1uW6SD2E/Q6MjDwabSI09b0XEJumJT6At1xHK3GjBLnC
	 CMRcPb3RBsvlcAK7TR0IAkuE0TgajUUd3XBYLkCFM9UIpKgBCCJ86l7ZigG5BJ81PiCl0
	 cHxomp3DNbcsdPP/nhMC7YTJz8NRbR0ivIwj+hAEQhSY1jUTH7drNINhDsUoyYMWz+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797312227;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=JprgQ1QO6V/NOxu/i1wQZa9Ehc3uCVIccawO2y7RoW4=;
	b=c88AABu+77j+PPE3fEdaeyRUY9lhCzp46GJh7r002pdYkQYfuZNphCOCFWmnvbj1DgJJ
	 hTbT6Nvb96zbZnHCuT8P5srwUjjlr+pz74WAzjL1zMXxaVycSaYhkpYRwF0fFIaQZJeun
	 RuT/xLS85t+CmVsVarijP8WRDYoLr0jmqxOmtxHesLfZMssUsCHwYK+Ckua4rgKMGSYVP
	 kYt6zrJuJ3Frqgwy7O8OGIo8VQuEruXE4xR2XBxDxGQYE3NElcJH3R4WeFysuQm6JherE
	 A4oaijwyFejH/39peM+UbxpiYVQOflVr3gE6et9MFLo77/aftG2IaglFDJbZbq8Hq0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sifive.com;
	spf=pass smtp.mailfrom=sifive.com;
	dkim=pass header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=hFvenABC;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7454D606A31D
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 05:23:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7454D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=sifive.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sifive.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=hFvenABC
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso820618eec.0
        for <linux-pm@vger.kernel.org>; Mon, 14 Dec 2026 21:23:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1797312226; x=1797917026; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=JprgQ1QO6V/NOxu/i1wQZa9Ehc3uCVIccawO2y7RoW4=;
        b=hFvenABCwXdvsTRcpFO0LryuRVe8W/BSrnOfOydbtyP1XC8drl9NYkwt+Ri6kBKyJx
         pqRlA7hNYeqX3O3/Yujao4N2hiRa71pl0PMVmxVen1I1T706Q5QYfg7Uo2m7F6bYXjIl
         XpVEVm6hYilYXCE2Su0dX0jgJEzy7Haz1v5RT5T0cy8AachAdUQ58qX8kC/38ws9v100
         04ECPmp+ln3ZUTO8lDcvMV33J2XmXcuFD5pq87dSMSxL2rOI78kva+XN8DFqZf4XWHTn
         rwNAIBB+FrfkIMyQ1BHsdqEgS5PHA2DuEXDjjBoGerNzMfI8Rgm0fQ9LMg1+dpXbuw1y
         DUag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797312226; x=1797917026;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=JprgQ1QO6V/NOxu/i1wQZa9Ehc3uCVIccawO2y7RoW4=;
        b=OkWP0VxV0gTPyp3o/Ip2sJz9i/263vXj+xs3TD+gKkt7+M8Y4Ks4fY65gySbgxnDDG
         3fT4+0NcxAkd7cTRqRavasrtMN82tENfnbKE5v+WqSECIkDe5ILE3bBJTZ2hndeSm5YW
         Zg7AEb5OJ/py/XrrcxVC3zgLaHUuHxFhtEZ/CQsVgHgodrr+GFyzvpgA13ndrVYI3XCD
         sEJkLROf47UKfw4+oFXyDpNmFB2WCZZZ8gGlnSgUOkP67js6xB1DZq4IGHV5KS4/dEfo
         623QRsSclZaKgBfAOEkxUhE1A2BuOLSCJpniYhxiDNdAQZHBbILXtV6vnYl5L3PRlUl9
         jYrA==
X-Forwarded-Encrypted: i=1; AL+hErE5R1hIUxDeSO/flZasL9amB5LQ0W6IZ7DaBK6LEc4tAbFS1yGuMIzUFvk6ekOSSRDDP5kZhWfr4A==@vger.kernel.org
X-Gm-Message-State: AB4q+uF8J1lH6vGGGgtoCcY3H5GCXhVyZ3npYCQJZkwsy+KkJVW1pEcS
	rSKP/Sd3h1xe22n/OvKMUnKUoo+hyi1hOzOu/Qo7FekXNGepMHT8gacAwwWG3CqlJE7R3y8P10Y
	Ye7U5PqI=
X-Gm-Gg: AZFdTZf09Wj0gw3OYziFKko8zNtUgPiHd+hV0sLPjdk12G/V+mvi57NqPSN8SM1tjCl
	1vgedOYKGJ62cUGWmne+/zyraRMmWSYtfKnPWXXXSL6pcrPqT2D6Vkb4Gd1CyTkQv1BQsGY9x9H
	szGuS/4L1kvtxp/6c8IqTYk9d0HLbPlbIRZqb17QqxCdo+4nJJ6IrHSo8rfHB0+nufbxgvrAXL+
	oIgsFZz0VAjPecPPDWlSQZwbrWg382picsF4XJQNFbHSQDa43uIgoAJ8dL+yGA/+XPSJwTuVOlT
	t0Bt/65XFhglH58nRjetQtHS0TmBUKSA++rTeC8qQ8pEEz7HaObCOyJ81XaEo4vC6soP8BxRal2
	HuisQN1QYFoAfXyY64mYyE99wav5fQAYbrEdlqBPw2ZTQjHOYFmmnn3rJ+3Y0e3zgnEXWk3C1Q7
	B4/vBVNYo58VwRrz25a0rG+URKIgjFbrMSvR0ZMUapfKq/7IJfvXsdjok7EKhsus2+PQYn4GGUJ
	4S5TjJpiAbt2VXYiFOQLYz8ygDHgM8Oy/XjzmVjhPgO7GZsKDsm0aO8ftCmvCNUuGfHW51p/13k
	/rLSZHr65HG5DaPi667PYC0H3LvWzA8IQjaN3dAerIGXiYzWoNENgB62+0TQUhIHg56hwQ0=
X-Received: by 2002:a05:7300:2d07:b0:386:a915:8b97 with SMTP id 5a478bee46e88-389fc953553mr10654417eec.27.1797312226347;
        Mon, 14 Dec 2026 21:23:46 -0800 (PST)
Received: from sw07.internal.sifive.com ([4.53.31.132])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a3a2d9sm2064379eec.19.2026.12.14.21.23.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 21:23:45 -0800 (PST)
From: Yong-Xuan Wang <yongxuan.wang@sifive.com>
Date: Mon, 14 Dec 2026 21:23:43 -0800
Subject: [PATCH] riscv: use Zawrs to implement TIF_POLLING_NRFLAG for idle
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-zawrs-idle-v1-1-d242983a42ff@sifive.com>
X-B4-Tracking: v=1; b=H4sIAN7OIGsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0MT3arE8qJioGBOqm6ahVFKmmlyaqqFsZkSUENBUWpaZgXYsOhYCL+
 4NCkrNbkEZIJSbS0AMxOG4W4AAAA=
X-Change-ID: 20261214-zawrs-idle-f82df5cee836
To: Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
 Anup Patel <anup@brainfault.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Christian Loehle <christian.loehle@arm.com>
Cc: greentime.hu@sifive.com, vincent.chen@sifive.com, zong.li@sifive.com, 
 linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
 linux-pm@vger.kernel.org, Yong-Xuan Wang <yongxuan.wang@sifive.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797312225; l=3900;
 i=yongxuan.wang@sifive.com; s=20260424; h=from:subject:message-id;
 bh=hFg0N/yt5n4hEAyBXUHtsI21vuDxjXjeg4FDEdMHUFQ=;
 b=i0uAKgfDqFLBFO8gy35WCChxCa/cu9DLkExQLedkGo04wN8mzShfV5nNpahOJjxzYHrYQoNu2
 XMRSTd3Q7u0CZsp6+X7Qc8LRHnVJk77i1afHX8jYk9tIi6P+eXlafEx
X-Developer-Key: i=yongxuan.wang@sifive.com; a=ed25519;
 pk=+8NCHB1ZJvZthQAmZspOAaqjo+/snaW8mFSiDx45HxY=

A CPU sitting in cpu_do_idle() currently always needs a real IPI to be
woken up for rescheduling, even when the only thing that changed is
TIF_NEED_RESCHED being set by a remote CPU.

Use Zawrs (LR + WRS.NTO) as a MONITOR/MWAIT-like primitive: take a
reservation on thread_info->flags and sleep on WRS.NTO until it is
invalidated by a write or a pending interrupt. Combined with
TIF_POLLING_NRFLAG, this lets set_nr_if_polling() skip the IPI and
just set TIF_NEED_RESCHED directly.

Falls back to plain WFI when Zawrs isn't available, either because
CONFIG_RISCV_ISA_ZAWRS is disabled or the hart doesn't implement it.

Signed-off-by: Yong-Xuan Wang <yongxuan.wang@sifive.com>
---
base-commit: 52318cf0fa6e095371c3a93715fb7634ce71ac46
---
 arch/riscv/include/asm/cpuidle.h     | 49 +++++++++++++++++++++++++++++++++++-
 arch/riscv/include/asm/thread_info.h |  3 +++
 drivers/cpuidle/cpuidle-riscv-sbi.c  | 11 ++++++--
 3 files changed, 60 insertions(+), 3 deletions(-)

diff --git a/arch/riscv/include/asm/cpuidle.h b/arch/riscv/include/asm/cpuidle.h
index 71fdc607d4bc..f4b64f51930c 100644
--- a/arch/riscv/include/asm/cpuidle.h
+++ b/arch/riscv/include/asm/cpuidle.h
@@ -10,7 +10,43 @@
 #include <asm/barrier.h>
 #include <asm/processor.h>
 
-static inline void cpu_do_idle(void)
+static inline void riscv_zawrs_idle(void)
+{
+	if (!current_set_polling_and_test()) {
+		unsigned long *flags = &current_thread_info()->flags;
+		unsigned long tmp;
+		/*
+		 * Add mb() here to ensure that all
+		 * IO/MEM accesses are completed prior
+		 * to entering idle state.
+		 */
+		mb();
+
+#ifdef CONFIG_32BIT
+		asm volatile(
+		"	lr.w	%0, %1\n"
+		"	and	%0, %0, %2\n"
+		"	bnez	%0, 1f\n"
+			ZAWRS_WRS_NTO "\n"
+		"1:"
+		: "=&r" (tmp), "+A" (*(u32 *)flags)
+		: "r" (_TIF_NEED_RESCHED)
+		: "memory");
+#else
+		asm volatile(
+		"	lr.d	%0, %1\n"
+		"	and	%0, %0, %2\n"
+		"	bnez	%0, 1f\n"
+			ZAWRS_WRS_NTO "\n"
+		"1:"
+		: "=&r" (tmp), "+A" (*(u64 *)flags)
+		: "r" (_TIF_NEED_RESCHED)
+		: "memory");
+#endif
+	}
+}
+
+static inline void riscv_wfi_idle(void)
 {
 	/*
 	 * Add mb() here to ensure that all
@@ -21,4 +57,15 @@ static inline void cpu_do_idle(void)
 	wait_for_interrupt();
 }
 
+static inline void cpu_do_idle(void)
+{
+	if (IS_ENABLED(CONFIG_RISCV_ISA_ZAWRS) &&
+	    riscv_has_extension_likely(RISCV_ISA_EXT_ZAWRS)) {
+		riscv_zawrs_idle();
+		return;
+	}
+
+	riscv_wfi_idle();
+}
+
 #endif
diff --git a/arch/riscv/include/asm/thread_info.h b/arch/riscv/include/asm/thread_info.h
index 55019fdfa9ec..21551379a9db 100644
--- a/arch/riscv/include/asm/thread_info.h
+++ b/arch/riscv/include/asm/thread_info.h
@@ -116,6 +116,9 @@ int arch_dup_task_struct(struct task_struct *dst, struct task_struct *src);
  */
 #define HAVE_TIF_NEED_RESCHED_LAZY
 #define HAVE_TIF_RESTORE_SIGMASK
+#ifdef CONFIG_RISCV_ISA_ZAWRS
+#define HAVE_TIF_POLLING_NRFLAG
+#endif
 
 #include <asm-generic/thread_info_tif.h>
 
diff --git a/drivers/cpuidle/cpuidle-riscv-sbi.c b/drivers/cpuidle/cpuidle-riscv-sbi.c
index a13e90bb43bd..6574007a0bec 100644
--- a/drivers/cpuidle/cpuidle-riscv-sbi.c
+++ b/drivers/cpuidle/cpuidle-riscv-sbi.c
@@ -304,8 +304,15 @@ static int sbi_cpuidle_init_cpu(struct device *dev, int cpu)
 	drv->states[0].exit_latency = 1;
 	drv->states[0].target_residency = 1;
 	drv->states[0].power_usage = UINT_MAX;
-	strscpy(drv->states[0].name, "WFI");
-	strscpy(drv->states[0].desc, "RISC-V WFI");
+
+	if (IS_ENABLED(CONFIG_RISCV_ISA_ZAWRS) &&
+	    riscv_has_extension_likely(RISCV_ISA_EXT_ZAWRS)) {
+		strscpy(drv->states[0].name, "WRS.NTO");
+		strscpy(drv->states[0].desc, "RISC-V ZAWRS idle");
+	} else {
+		strscpy(drv->states[0].name, "WFI");
+		strscpy(drv->states[0].desc, "RISC-V WFI");
+	}
 
 	/*
 	 * If no DT idle states are detected (ret == 0) let the driver



