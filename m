Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.216.248.207
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796726544;
	b=XTpRCpBOLv7FSnvuywAugrlNE20gYD4gW8kYZFAYdcmOn0B71mQWQkMCHL54JmBINvtd
	 HlryDVmnAd8CRrbkq9ANY+eEEBAeElzRXSZ8nEQxWxIZG2VgE70NVF+7cNl17Ghq1ip6e
	 e46ZeKNQxiNqQN/2OzOpuOt85PUkWG0fhjMJvdtQk+QN7y+5ZLAJMqo+acXdhy9y4OkdZ
	 BwV/pDFXZo6mAoPkAK14FWf++Ke49aF2OQKX59e+lX9WP7mChCrR17Q92VXOFJLro2IzR
	 FtmI9JyJnUb1cJ63tORb+DPUIiN6nHiLZnx9YQi9VAiikz/QCmrnx7ykWzGlRSTPWlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796726544;
	h=DMARC-Filter:From:X-Lima-ML-UUID:DKIM-Signature:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XDRHVGe1sazeJFWOR/uCTDlYlO9RrvWzYRd+fMD2WGs=;
	b=DV7nNS+/cgm1cn5w1cf8L+5UzVy9rmsApCOsGKHXCpZQiHoQmk5KAtIiifYwmH06vajF
	 8WHU0KL2AL8M9163qdXlvUUn/MmAD+zvRG0U/GaqaFp/bfGH3LYMEXb6Ch3OcFfdyAGQg
	 Y8VkH1sNUpihTS5+U8pLlHjcnx0rsFgTi6dTJcKIdk8fdEx20eOS5+wYhByGPM2tDy4eH
	 NR/FdjxEZ0VEnjkDvGiIS7eIQ/sywqYSs2cxmMUj7ISyYFL4H/MMAVR6PvRAUk/LL/G/M
	 pQZY7C8yHGZPoupNvWF3MUJ+E+37DyXsAOHJ0gI1qB3SN0ZPxKYNrdh6l3UqKGzgWcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=deq.rocks;
	spf=none smtp.mailfrom=deq.rocks;
	dkim=pass header.d=deq.rocks header.i=@deq.rocks header.a=rsa-sha256 header.s=securedbylima-20251205 header.b=EsvghiQz;
	arc=none smtp.remote-ip=91.216.248.207
Received: from mx5.mail-out.lima-city.de (mx5.mail-out.lima-city.de [91.216.248.207])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42C03606A31D;
	Tue,  8 Dec 2026 10:42:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42C03606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=deq.rocks
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=deq.rocks
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=deq.rocks header.i=@deq.rocks header.a=rsa-sha256 header.s=securedbylima-20251205 header.b=EsvghiQz
From: Andre Eikmeyer <dev@deq.rocks>
X-Lima-ML-UUID: cb572c5a-e983-4b7d-839c-ff1d2d1c1979
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=deq.rocks;
	s=securedbylima-20251205; t=1796726531;
	bh=CUo3KpginsyMFbrVfC25z0dJThEb2SDvtsEd2MESWbo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=EsvghiQz2Sh9RzGXGS40uLzqZFAwODjBKJD/7u6OmfmnDisl3PgjJTcqY5g3DTgtT
	 P0SLT6iwNsaJ6dgxqg9YQIMVaY67LbNYxqsR+MQR6u9+pbi1rlb4ME84bF9lvFBem/
	 N0/moyCu5hjSUXxqZZ+vjF6+mb2X/DjPLUnznQTbkL2xx0QbTeh5j208dCFcFvW8ZX
	 gTAdjuvWBlVDn/7rJ+1zoFBbX37KpacjNDo5+aOrK3XE8OD39RXif/yF8RFdPYVD/H
	 kaOBberqnBil3uv3iJ8To3dDnrw1OMxq9od9xbSZ1yXlOabXNqwAJ401WjKGaJg2jt
	 jftbFJ2dxaykg==
To: tglx@kernel.org,
	mingo@redhat.com,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	x86@kernel.org
Cc: hpa@zytor.com,
	linux-kernel@vger.kernel.org,
	rafael@kernel.org,
	linux-pm@vger.kernel.org,
	lukas@wunner.de,
	yu.c.chen@intel.com,
	Juergen Gross <jgross@suse.com>,
	Chris Paulson-Ellis <chris@paulson-ellis.org>
Subject: [PATCH v2] x86/cache: Restore AP cache state while bringing CPUs online on resume
Date: Tue,  8 Dec 2026 11:42:08 +0100
Message-ID: <20261208104208.125856-1-dev@deq.rocks>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <58e11487-296b-4c95-b2e3-fbe60886a971@intel.com>
References: <58e11487-296b-4c95-b2e3-fbe60886a971@intel.com>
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

On resume, thaw_secondary_cpus() calls arch_thaw_secondary_cpus_begin(),
which sets cache_aps_delayed_init. cache_ap_online() then skips the MTRR
and PAT setup of each AP as it comes online. Once all APs are up,
arch_thaw_secondary_cpus_end() calls cache_aps_init(). It runs one
stop_machine() rendezvous in which every online CPU reprograms its MTRRs
and PAT.

The rendezvous goes back to commit d0af9eed5aa9 ("x86, pat/mtrr:
Rendezvous all the cpus for MTRR/PAT init"). The SDM requires all CPUs
to rendezvous while the MTRRs of one CPU change. Back then the handler
reprogrammed every CPU in the rendezvous. One rendezvous after all APs
were up was cheaper than one per AP, so boot and resume delayed the AP
setup.

Since commit 0b9a6a8bedbf ("x86/mtrr: Add a stop_machine() handler
calling only cache_cpu_init()"), the handler reprograms only the CPU
that is not online yet, unless the delayed setup is active. CPU hotplug
takes this path. cache_ap_online() runs stop_machine_from_inactive_cpu(),
the online CPUs wait and only the incoming AP is reprogrammed.

The delay assumes that the APs come out of S3 with usable MTRRs. Some
firmware, including that of the Intel Macs, leaves them in a state in
which the AP runs uncached. Each AP then goes through its whole bring-up
uncached, one after the other. Resume takes about 3 minutes on a
MacBookPro16,1 (Core i9-9880H, 16 CPUs) and about 30 seconds on a
MacBookAir9,1 (Core i5-1038NG7, 8 CPUs).

Drop the x86 thaw hooks. Resume then takes the CPU hotplug path, and
each AP is reprogrammed in its own rendezvous as it comes online. Boot
keeps the delayed setup through native_smp_cpus_done(). The boot CPU is
still restored by cache_bp_restore() in restore_processor_state().

On systems whose firmware keeps the MTRRs, this costs one rendezvous per
AP instead of one for all. Chen Yu measured the same approach in 2018 on
an 88-CPU Xeon server. The AP bring-up on resume went from 2.36 s to
1.76 s on average.

Chris Paulson-Ellis reported the same on a mid-2015 MacBook Pro and
proposed to set up the APs right away when the MTRRs of the boot CPU
changed across suspend. This patch does not add such a check. It
removes the resume special case, so resume takes the same path as CPU
hotplug.

Tested on a MacBookAir9,1, MacBookPro15,1 and MacBookPro16,1. With the
patch the 11 APs of a MacBookPro15,1 (Core i7-9750H) come up within
60 ms.

Link: https://lore.kernel.org/all/20180319041843.28218-1-yu.c.chen@intel.com/
Link: https://lore.kernel.org/all/20260204-macbook-pro-mtrr-resume-fix-v1-1-25fc4326d06a@paulson-ellis.org/
Link: https://lore.kernel.org/all/aoCJGj8HixmJ9oaZ@wunner.de/
Suggested-by: Chen Yu <yu.c.chen@intel.com>
Signed-off-by: Andre Eikmeyer <dev@deq.rocks>
---
v2:
- Explain why the AP setup is delayed and why the hotplug path covers
  resume (Borislav, Dave)
v1: https://lore.kernel.org/all/20261111123747.49446-1-dev@deq.rocks/

After this patch set_cache_aps_delayed_init() is only called from
cacheinfo.c. I left it exported to keep the change small. I can make it
static and drop it from asm/cacheinfo.h in this patch or in a follow-up,
whichever you prefer.

 arch/x86/kernel/smpboot.c | 10 ----------
 1 file changed, 10 deletions(-)

diff --git a/arch/x86/kernel/smpboot.c b/arch/x86/kernel/smpboot.c
index dcbaf3f27..bb3fc9a7c 100644
--- a/arch/x86/kernel/smpboot.c
+++ b/arch/x86/kernel/smpboot.c
@@ -1251,16 +1251,6 @@ void __init native_smp_prepare_cpus(unsigned int max_cpus)
 	snp_set_wakeup_secondary_cpu();
 }
 
-void arch_thaw_secondary_cpus_begin(void)
-{
-	set_cache_aps_delayed_init(true);
-}
-
-void arch_thaw_secondary_cpus_end(void)
-{
-	cache_aps_init();
-}
-
 /*
  * Early setup to make printk work.
  */

base-commit: d40169131a939bd22f44888ff15c5ba96d59cdd6
-- 
2.56.1

