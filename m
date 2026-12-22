Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797980729;
	b=fGrqnwbjvLlwhnSRVl3u/npSQtYghNAbGJwykMW2jZ97UsOFyFe9BukZouT2DIn4a5mK
	 nAXESkU59y2ZsbOMauQ6jzYHUqA/Hey6TvQU1MKPcHqKNE5o7j0kcFamg/yLzOMfyxEkS
	 6h0ar4bzzVqIRNgYFqda+7zE+JBfysranr9XM+lHqsCrrG+izefHBDvXmAu0yZea1ppE5
	 2LlTp59e+BN2qhepamqUjb2Vpj2xqNu7EkdgFGmglJT25f5SVKL4n5bAMElIxpnUizEjK
	 dkwvqw0E3IlRIQysvy9wnAeT3G+hY5xi+pUYZK3yXGsb/N8M0z6cgdvqtlysNUo6+zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797980729;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=ICzuDNJkMD58Zbnqk40iYJ8yeggPPZc1hUQlZbCK1gU=;
	b=Ak+D2ph8alqoCCyU80KSfstDRglw+8KvbcROiGeLRAsBYpsnEixAl/qY4EvJXF0YJgnl
	 S5x73Nitjms9/vtkBl7BjjR7BuFmNWxW4AWdiE0JozKA46cLFUgRDZpcuiBwPEGAFiQ22
	 pDP5OqrqCJGsrTxeV7S9jfA2EIxMC5QtiBfPL2J31do8WXRhALKlCoItvm+jIjyRjJuPO
	 rKft1gLJZazIqupFlUnDx30XEsE9/FkBlGpnBUgPBfn9ip7WANgxyOI97kRy8eGhnyhzJ
	 w+9Mg/xfcvjRD/5j3+BWRNXxdkYsPq93GB1vy89a2yQor26K9fNrzR/bPxo0oZMJNMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tle.id.au;
	spf=none smtp.mailfrom=tle.id.au;
	dkim=pass header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=Cf5EEryP;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E799606A336
	for <linux-pm@vger.kernel.org>; Tue, 22 Dec 2026 23:05:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E799606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tle.id.au
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=tle.id.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=Cf5EEryP
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f738ca2b60so7054005ad.2
        for <linux-pm@vger.kernel.org>; Tue, 22 Dec 2026 15:05:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tle.id.au; s=google; t=1797980728; x=1798585528; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ICzuDNJkMD58Zbnqk40iYJ8yeggPPZc1hUQlZbCK1gU=;
        b=Cf5EEryPZgR3jfFwYX2jGc+hN+uSls9zuqX82Og0MnnS0/vR+dkXEoZVfBg7i3reMl
         nwu0lefIhd3hnY2h+5CTdUjALiqw4GRwFz44Hg741CAcEdu/oaPcsch01w5UzbW7sJ5C
         GZ6QZL6fXwF5bjwg0iARyAfyfVeW/7cvRaWqsxHzHY8E+Z3NDYiQy5k/oC5fT1xdkYva
         43kTIppoXZiKWbpcON/MkU2gJ4wZlos1GsUdxhjmNglOzt6LG+ecsRrChUhUAZlcM/KW
         yscqHLrdyx2Q6Y92vMgHUUli7AtOTucfb9cCBRcYnptxdbqBj8pGJzuGS/WQJOVrmZOx
         o9ng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797980728; x=1798585528;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ICzuDNJkMD58Zbnqk40iYJ8yeggPPZc1hUQlZbCK1gU=;
        b=zMAsvYvb4IumoAOteflyF8t/2mQFrQHAVn6RWtIE0IUyPGWnIh4vByyRk+Bq0WyxPr
         7JFc/xZ8aoPNn003z7ZNYbbP8CsX+fGw7o4Om3+4qtfh5x6fmiM8SdnI+LGkLPM9jLa+
         hqEB2pD6chnpRv627FHQMuBFIvu19wInoq6yDSmsndhXvh/OLLxcGkV0Z4Ku5i2GF4JU
         6S4zv2bXzyAsdoPf/1Hi0UocNzuzV1flAM47RiQH+OBhXWgt5wimEg9CULJso3OxUdYG
         42ikYqxYBx4dX1Yg+/LiL0WNH2Q4RkU/BLOnkLdqdGprlwVyCWMmab77mShuNF9aRtc7
         bogg==
X-Forwarded-Encrypted: i=1; AL+hErGsrE+YHwmO6wViSqyHiptBPgS+O6vU4FhPKUQnnrsnBhalVLTwWVZiq8FLSMYCvr+pGM1nZpJmOQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFAzBQgO0iPQc/xmebxRTkdCjsysH7kdiQ4lHgQOTfMewc3zq/u
	e6TEgLAPpIgrg2Mggj2YVzkxsI3UyhKNypZtU6Q71ZYMijTFdzkzycGyF8vf5eb6Zf0=
X-Gm-Gg: AZFdTZc7OCq1EeHWMJUF6lEptM85o70rhCEMDKviNpX7uEULlJUnLVyCR0CJDPXnPKX
	ozdM6srOKiG1ZBAQmVji9fK7s93SYDxF8LLbxfgYglhMlE+/lPw18SDRLA3kUIbXE//T1dxx3eb
	fiHqL+VU3qDj9SJ8M6+a3iDR2U+LiwOTq7GX9jsXUdP3ApYYglx5327tZlpDslFGJ0alk7l1DwC
	sXdmemRsvnXhDclZPy5zYHHAzn/ZOPQZ5XHNMV68IoZNXJKxeF1t7O5GwiLUlXtsWRll1O9OWgo
	O2I9gywoFcwACI6MOnPBEpc2QEpAWGrfIqcwUAsnQvUpb3ydmYyisIhfnBxY8GOProq4HBNhder
	KCcU/D/kSbZo5zPHRZTWrdB+ciZKPQOUuNU9Hv73ExG7jal3EUdBYqKg541gx4EWOziIqbuFY4O
	at9tMvAu/FHXx+kXWmLihKlqA0u6ALee6W7GOHo6D5mNoZmXCEUFTUi7EMlsu+ifddE/9hMFk3s
	vNEEYkbbWWp2i4/MmaCTnP3HlQK9oCyrWZIcPgKxiefONHrq0NZAdYMeTAyPYw2zC8SL548DfiJ
	+9dvvOFgY3+EYh3DZfpXbRBNlEPgSHEdGld8ITYl/+9w8oPhLrVFBxHJ6k7K5CXeG5GUgd425Qu
	zs8yB3HijNmqdN59UIipzmIC4kkrSWPUXPc/01Rg2AU5fdC/K0DpI2OzJFoA4XyT5wNyN5fv5FK
	/ysZOPP53IlwI7sDE=
X-Received: by 2002:a17:902:f687:b0:2f1:95c8:a70c with SMTP id d9443c01a7336-2f77237ad7emr26985385ad.17.1797980728138;
        Tue, 22 Dec 2026 15:05:28 -0800 (PST)
Received: from MacBookPro.lan (2403-4800-34cf-9200-a4e5-8a22-4475-4a35.sta.dodo.net.au. [2403:4800:34cf:9200:a4e5:8a22:4475:4a35])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212454sm79063215ad.19.2026.12.22.15.05.23
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 15:05:27 -0800 (PST)
From: =?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>
To: linuxppc-dev@lists.ozlabs.org
Cc: Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	Christophe Leroy <chleroy@kernel.org>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Laurent Dufour <ldufour@linux.ibm.com>,
	Nathan Lynch <nathanl@linux.ibm.com>,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>
Subject: [PATCH 6/6] powerpc/swsusp: Don't restore the timebase in an LPAR
Date: Wed, 23 Dec 2026 10:04:45 +1100
Message-ID: <20261222230445.35663-7-8@tle.id.au>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261222230445.35663-1-8@tle.id.au>
References: <20261222230445.35663-1-8@tle.id.au>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

swsusp_arch_resume() puts the timebase back to its value at the time
of the image with mttbl/mttbu. That was written for the PowerMac G5.

In an LPAR the timebase cannot be written, and the resume takes a
program check at the first mttbl. In a QEMU pseries guest, under TCG
and under KVM HV alike:

  Oops: Exception in kernel mode, sig: 4 [#1]
  NIP [c00000000015395c] nothing_to_copy+0x60/0x104
  LR [c00000000033d710] resume_target_kernel+0x190/0x230

Skip the write in an LPAR. The timebase then differs from what the
resumed kernel last saw, by any amount and in either direction, so
make up for it: swsusp_arch_resume() passes the timebase saved with
the image to do_after_copyback(), which has
hibernate_resume_timebase() move boot_tb by the difference so that
sched_clock() stays continuous, and restart CPU time accounting with
vtime_reset(). timekeeping_resume() already copes with the
clocksource having jumped and reprograms the clockevent.

Nothing changes outside an LPAR: the timebase is still written, and
nothing is adjusted. Whether writing it is right under OPAL, where
only the resuming thread's core gets the new value, is a separate
question that this patch leaves alone.

boot_tb loses __ro_after_init for this.

running_clock() subtracts boot_tb from the virtual timebase where
there is one; this patch does not try to keep that continuous.

With this patch a radix guest resumes: all CPUs come back and its
NVMe, network and USB storage devices work. It is the last of the
series for that reason: the two patches before it deal with what
would otherwise damage the memory of a guest that got this far.
vtime_reset() is empty unless VIRT_CPU_ACCOUNTING_NATIVE is set.

Tested in QEMU pseries guests only. PowerVM and the PS3 are LPARs
too, and are not tested.
Signed-off-by: Trung Lê <8@tle.id.au>
---
 arch/powerpc/include/asm/time.h    |  2 ++
 arch/powerpc/kernel/swsusp_64.c    |  7 +++++--
 arch/powerpc/kernel/swsusp_asm64.S |  9 ++++++++-
 arch/powerpc/kernel/time.c         | 23 ++++++++++++++++++++++-
 4 files changed, 37 insertions(+), 4 deletions(-)

diff --git a/arch/powerpc/include/asm/time.h b/arch/powerpc/include/asm/time.h
index 7991ab1d4cb8..95047392ad3f 100644
--- a/arch/powerpc/include/asm/time.h
+++ b/arch/powerpc/include/asm/time.h
@@ -33,6 +33,8 @@ extern void generic_calibrate_decr(void);
 extern u64 get_boot_tb(void);
 #endif
 
+void hibernate_resume_timebase(u64 saved_tb);
+
 /* Some sane defaults: 125 MHz timebase, 1GHz processor */
 extern unsigned long ppc_proc_freq;
 #define DEFAULT_PROC_FREQ	(DEFAULT_TB_FREQ * 8)
diff --git a/arch/powerpc/kernel/swsusp_64.c b/arch/powerpc/kernel/swsusp_64.c
index 562ea7e51f55..7124d8215521 100644
--- a/arch/powerpc/kernel/swsusp_64.c
+++ b/arch/powerpc/kernel/swsusp_64.c
@@ -14,10 +14,12 @@
 #include <asm/mmu.h>
 #include <asm/tlbflush.h>
 #include <asm/interrupt.h>
+#include <asm/time.h>
 
-void do_after_copyback(void);
+void do_after_copyback(u64 saved_tb);
 
-void do_after_copyback(void)
+/* @saved_tb: the timebase when the image was taken */
+void do_after_copyback(u64 saved_tb)
 {
 	/*
 	 * SRR0/1 are not part of the image: they hold what the kernel that
@@ -38,6 +40,7 @@ void do_after_copyback(void)
 		slb_flush_and_restore_bolted();
 	}
 #endif
+	hibernate_resume_timebase(saved_tb);
 	iommu_restore();
 	touch_nmi_watchdog();
 	mb();
diff --git a/arch/powerpc/kernel/swsusp_asm64.S b/arch/powerpc/kernel/swsusp_asm64.S
index a9d7646799b5..94b5abdafc97 100644
--- a/arch/powerpc/kernel/swsusp_asm64.S
+++ b/arch/powerpc/kernel/swsusp_asm64.S
@@ -254,7 +254,12 @@ END_MMU_FTR_SECTION_IFCLR(MMU_FTR_TYPE_RADIX)
 
 	RESTORE_SPECIAL(CR)
 
-	/* restore timebase */
+	/*
+	 * Restore the timebase, except in an LPAR, where it cannot be
+	 * written. hibernate_resume_timebase() makes up for the difference
+	 * there.
+	 */
+BEGIN_FW_FTR_SECTION
 	/* load saved tb */
 	ld	r1, SL_TB(r11)
 	/* get upper 32 bits of it */
@@ -266,6 +271,7 @@ END_MMU_FTR_SECTION_IFCLR(MMU_FTR_TYPE_RADIX)
 	mttbu	r2
 	/* set tb lower */
 	mttbl	r1
+END_FW_FTR_SECTION_IFCLR(FW_FEATURE_LPAR)
 
 	/* restore registers */
 	RESTORE_REGISTER(r1)
@@ -322,6 +328,7 @@ END_FW_FTR_SECTION_IFCLR(FW_FEATURE_LPAR)
 	sync
 
 	addi	r1,r1,-128
+	ld	r3,SL_TB(r11)
 	bl	do_after_copyback
 	addi	r1,r1,128
 
diff --git a/arch/powerpc/kernel/time.c b/arch/powerpc/kernel/time.c
index e00dcda8240b..ff7ff16bdd56 100644
--- a/arch/powerpc/kernel/time.c
+++ b/arch/powerpc/kernel/time.c
@@ -56,6 +56,7 @@
 #include <linux/processor.h>
 #include <linux/mc146818rtc.h>
 #include <linux/platform_device.h>
+#include <linux/vtime.h>
 
 #include <asm/trace.h>
 #include <asm/interrupt.h>
@@ -137,7 +138,8 @@ EXPORT_SYMBOL_GPL(rtc_lock);
 
 static u64 tb_to_ns_scale __read_mostly;
 static unsigned tb_to_ns_shift __read_mostly;
-static u64 boot_tb __ro_after_init;
+/* Moved by hibernate_resume_timebase() */
+static u64 boot_tb __read_mostly;
 
 extern struct timezone sys_tz;
 static long timezone_offset;
@@ -682,6 +684,25 @@ notrace unsigned long long sched_clock(void)
 	return mulhdu(get_tb() - boot_tb, tb_to_ns_scale) << tb_to_ns_shift;
 }
 
+#ifdef CONFIG_HIBERNATION
+/*
+ * Called after a resume from hibernation, on the one CPU that is running,
+ * with interrupts off. @saved_tb is the timebase at the time of the image.
+ * In an LPAR the timebase cannot be put back to that, so it has jumped,
+ * forwards or backwards. Keep sched_clock() continuous across the jump and
+ * restart CPU time accounting. timekeeping_resume() deals with the
+ * clocksource and the clockevent.
+ */
+void hibernate_resume_timebase(u64 saved_tb)
+{
+	if (!firmware_has_feature(FW_FEATURE_LPAR))
+		return;
+
+	boot_tb += get_tb() - saved_tb;
+	vtime_reset();
+}
+#endif
+
 #ifdef CONFIG_PPC_SPLPAR
 u64 get_boot_tb(void)
 {
-- 
2.56.1

