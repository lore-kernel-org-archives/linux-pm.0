Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797980724;
	b=z4+aKWBHQMJTT3s0JI6ilILoovrKPthqGDtYlvsbmML5qGCM629C63nScfWX87X8I6S+
	 aneAUgM4TB57yOPPSlb3rbpz8mV3RB5zYPce3uC0NDHoXD74zwdomseAO/lSZqHh0W6CF
	 zB8A4vN3jkLF4sy5Oii5ItT/sD5cxfwzXo3JM1qSH/6jzctiW9A4uADzfOBm9LbUWHCgU
	 J7aP199FccPUAcGh+TwJi4xOrfkhcVQ3mntC33XestrgoIsp1HZGUehC3nhNjC0qO/j/N
	 7fSDOLkZ5EwOsg55iwntjKouM2pSqxEJ/4YXhZwr9BrP62HYFNyVS0eCKFCbdLIgpoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797980724;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=d3zs0KJi1NNola6zMenvytNThEn8P1yhnYGeIHmBWjw=;
	b=uf/HEM4RWeBrOyGMYdSPWTwGc/q5XCkSII8zksFcRjnrHskaxZtxIWppRBKHzgd9QilP
	 weYQuycbS/ae7voAPljdUoVFb76VHWlTzK8FIdOm8F/OU0q/Zhug2pTWZPrQN7k0wxE53
	 8K/hv3GcRuZ4eVSRW9A0Ttsi8cMn0qyX2MaPksllYh6LBUfakBDsUDa6D7geoTBUiYK2L
	 3TzUq53IrbWh7irycSefGKSiroDp0H1OOSa91aB4d3E23Dyjh3TWN/mHwdvcTJa+Nb+TR
	 rUjLu8Jan2LXJqK91D+liqAcmGJMxGLrQ/IDqQPZcqVmBcSuWby2QC42jAVJ6G09HqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tle.id.au;
	spf=none smtp.mailfrom=tle.id.au;
	dkim=pass header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=ZKXQ0BJV;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0C8E606A336
	for <linux-pm@vger.kernel.org>; Tue, 22 Dec 2026 23:05:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0C8E606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tle.id.au
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=tle.id.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=ZKXQ0BJV
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f715e64388so8963785ad.0
        for <linux-pm@vger.kernel.org>; Tue, 22 Dec 2026 15:05:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tle.id.au; s=google; t=1797980723; x=1798585523; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=d3zs0KJi1NNola6zMenvytNThEn8P1yhnYGeIHmBWjw=;
        b=ZKXQ0BJV30Dx4A/tIaTJNbAgdz/k4sZkKNEodmoGOmCI/Rsfm94W3gB/O6aNRHJZxF
         I4fEpRB1um97kvbq1wOjFk0kPnwTrKpWynWu8SkI/1e9hxpFmLPmb9V9QWcVKv6ITmNU
         CqguBaE7dfk9T6kxYnByOMwu0VFXEXKkNJxrbRsKpqK6phJjUjtmXu+zrSVd+AUFtJY+
         mwDbj2spji2NEKQKyuqLCF92lJ5lDPGJ+p2eau6W5floy0kc3OcD2gGbAJBnaQLNMgnA
         5Eavt2nH4+beAAvEVUfVEQWhsQBmAx//FYinqq7jMSQ0jmli2AvVLxJBJchiHh1IMO/m
         GuIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797980723; x=1798585523;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d3zs0KJi1NNola6zMenvytNThEn8P1yhnYGeIHmBWjw=;
        b=jFNbM9hjX0XhpQdymJq1HMr0aTO79D6T0TG4HwTJnWiiybGuGVVVv+18EFEdm20hQH
         /i2/xjcfyQ24muDsBUgwgsTmht4KfooHdRTsLGmDZGz7jeeb1q2ZrNfRh4T+waOkv6+e
         SUTyAh1tC8+yvQP6hfwxJvcp2Uuv9+Tak0SOd61Z0oqbnB/tbNsdWgpLc8aRY2JJlpYv
         dNmL0ZDytz36TgMHopwJYFJfnJiKoVP+fSQ+PQG5bQh/LVtzQtH4ASZprER5ZW+u85i4
         zcON3Hz6f8LkJCFxGQr4iXGSHsQDd5MLFtQGaeTotFsPqXYh5uTicGyr/FRbkrCvVNU1
         iRaQ==
X-Forwarded-Encrypted: i=1; AL+hErF7/EiAbnuUZS8dkx+pxqmQR8aNHk+2DmoiChPV7f6e8+yVyVnuaxLbFE2v2xZJMGUh4mezfdKhUQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uG4ZZEECdw4sOC7K2jcW51KyOCQf+/0yeczUtaGZas9HB3mnY6D
	CKPI4P3hALIMXzZAI2YhAUt/Hh4HLtM0405IXRBo+h6XiZ+Ieu8F6GCQBR4xU2kN7Gg+8dV898B
	lBWJQoM1wmw==
X-Gm-Gg: AZFdTZeydeaHsTyZ2J2CUQHpAIRQCs3TSvQjPF3tZSkoYAkaPSHxMOTeLx7hKQfS4VA
	sqMBiyiZCA6EqIFW40gYMfS6xuv2tJO17QkxXivymxda6vXZybCEp6MVsOO2YbzvxkuKH6LqWKd
	/d1ETi9teO5t+y2YsKtr5omon+Ri6upLzAZn6TrPfY4lWJF2Yoz1dwJnZFsvAmsG3NbFQDG/4xe
	sph3cWqX9sxXEixTDrlmqeQpPSCMnQ46upoSg8YFeIHj4BurUix+s13d5exM4uTKeT8zM5laxSO
	6ROtKxFoy/xGl+A5DPJL0y97sFxJve00hToRy+wsoEmMiFms6tfi3k7v8Okje0+KmY3fYnhX2wA
	IOFuO4yHM08HwNhr5FZWT8AZiUwNFGaxjqRP8rCryNLyVbKCy9vHaD8L1Zt/ZG5cgXQXKlJfc9+
	lGLbj1Tw8w5VNcC+zn3zj9nMQ3Nb+vmhWClm/ria8Mb4PNLnz98tgo5mX7ywjy6nhNgGrWJGk5B
	YNX36eLnzxducy+ZDmVKWiSF4wnKReYO+PK3407pKq2RbeucQTzQYKkdeZ7uyARiphCZTM/gmpa
	pPP396wWEs6WJKuNyhWICbX0t6AYIt4cnmfe4nEFLaz5P1X2H0gSSnGN7S7lsAwEZaal0O8fQm+
	15gg5cRVXhDt4wzuZh/yhi8omt0XmR4P9uhJ8C1cOZ5iXlZpWZShoDWJ66e29u3vh/q54Z0P45o
	EIPDMqwQ5YARnfTXs=
X-Received: by 2002:a17:902:f78b:b0:2f7:5a9a:f26c with SMTP id d9443c01a7336-2f7722e98c0mr30303195ad.37.1797980722883;
        Tue, 22 Dec 2026 15:05:22 -0800 (PST)
Received: from MacBookPro.lan (2403-4800-34cf-9200-a4e5-8a22-4475-4a35.sta.dodo.net.au. [2403:4800:34cf:9200:a4e5:8a22:4475:4a35])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212454sm79063215ad.19.2026.12.22.15.05.18
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 15:05:22 -0800 (PST)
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
Subject: [PATCH 5/6] powerpc/pseries: Unregister the boot CPU's DTL across hibernation
Date: Wed, 23 Dec 2026 10:04:44 +1100
Message-ID: <20261222230445.35663-6-8@tle.id.au>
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

The hypervisor writes the dispatch trace log by itself, at the address
it was last given. For a kernel resumed from a hibernation image, that
is the address the kernel that loaded the image gave it: the image has
other things there.

For the CPUs that are offline during the resume, "powerpc/pseries:
Unregister the DTL before the VPA on CPU offline" takes care of it.
This patch deals with the CPU that does the resume.

Add syscore operations that unregister its DTL before the low-level
hibernation code runs and register it again afterwards. They run on
both sides: in the kernel that loads the image, so that nothing is
written while the image is copied into place, and in the resumed
kernel, which registers its own buffer. Registering restarts the log,
so restart the vcpudispatch_stats reader's index for it as well.

Syscore operations also run for the partition suspend in
pseries/suspend.c, so the DTL is unregistered and registered again
around that too.

Only the log that the kernel registers at boot is handled. Without
VIRT_CPU_ACCOUNTING_NATIVE the debugfs and perf interfaces can register
a log of their own, with a buffer that this code does not know. After a
resume such a log is still marked enabled, but the hypervisor no longer
has it and nothing is written to it. That is not changed here.

The VPA itself stays registered across the resume, and the hypervisor
goes on writing to it. That is all right only because the boot CPU's
lppaca is allocated from memblock early in boot and so sits at the
same address in both kernels as long as they boot the same way. It is
the same assumption as in the real-mode copy patch, and as for the
paca, whose address in SPRG is not restored either. Nothing checks
where these are.

The DTL is registered at boot only with VIRT_CPU_ACCOUNTING_NATIVE=y.
A QEMU guest built that way, 4 CPUs, under KVM HV on a POWER9, with
the rest of this series applied:

  without the offline patch and this one:  0 of 3 resumes clean
  with the offline patch alone:            7 of 10
  with this one alone:                     8 of 10
  with both:                               26 of 26

The failures are oopses from corrupted memory, in various places.
Under TCG the same guest resumed without either patch, 2 times of 2;
QEMU does not write the log there.
Signed-off-by: Trung Lê <8@tle.id.au>
---
 arch/powerpc/platforms/pseries/lpar.c | 52 +++++++++++++++++++++++++++
 1 file changed, 52 insertions(+)

diff --git a/arch/powerpc/platforms/pseries/lpar.c b/arch/powerpc/platforms/pseries/lpar.c
index 9965ead1e93c..1669ce5d61d7 100644
--- a/arch/powerpc/platforms/pseries/lpar.c
+++ b/arch/powerpc/platforms/pseries/lpar.c
@@ -18,6 +18,7 @@
 #include <linux/delay.h>
 #include <linux/seq_file.h>
 #include <linux/stop_machine.h>
+#include <linux/syscore_ops.h>
 #include <linux/spinlock.h>
 #include <linux/cpuhotplug.h>
 #include <linux/workqueue.h>
@@ -677,6 +678,57 @@ u64 pseries_paravirt_steal_clock(int cpu)
 
 #endif /* CONFIG_PPC_SPLPAR */
 
+#ifdef CONFIG_HIBERNATION
+/*
+ * The hypervisor writes the dispatch trace log by itself, at the address it
+ * was last given. For a kernel resumed from a hibernation image, that is the
+ * address the kernel that loaded the image gave it, which is some other page
+ * of the image. So unregister the log of the one CPU still up before the
+ * low-level hibernation code runs, and register it again afterwards. The
+ * other CPUs do the same as they go down and come up.
+ */
+static int pseries_dtl_suspend(void *data)
+{
+	int cpu = smp_processor_id();
+
+	if (paca_ptrs[cpu]->dispatch_log && dtl_mask) {
+		lppaca_of(cpu).dtl_enable_mask = 0;
+		unregister_dtl(get_hard_smp_processor_id(cpu));
+	}
+
+	return 0;
+}
+
+static void pseries_dtl_resume(void *data)
+{
+	int cpu = smp_processor_id();
+
+	register_dtl_buffer(cpu);
+#ifdef CONFIG_PPC_SPLPAR
+	/* The log starts again from its first entry */
+	per_cpu(dtl_entry_ridx, cpu) = 0;
+#endif
+}
+
+static const struct syscore_ops pseries_dtl_syscore_ops = {
+	.suspend = pseries_dtl_suspend,
+	.resume = pseries_dtl_resume,
+};
+
+static struct syscore pseries_dtl_syscore = {
+	.ops = &pseries_dtl_syscore_ops,
+};
+
+static int __init pseries_dtl_syscore_init(void)
+{
+	if (firmware_has_feature(FW_FEATURE_SPLPAR))
+		register_syscore(&pseries_dtl_syscore);
+
+	return 0;
+}
+machine_device_initcall(pseries, pseries_dtl_syscore_init);
+#endif /* CONFIG_HIBERNATION */
+
 void vpa_init(int cpu)
 {
 	int hwcpu = get_hard_smp_processor_id(cpu);
-- 
2.56.1

