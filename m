Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797980708;
	b=SsyEzLD4mX0vygfFNtjEyvbsK50K3GiG2wVSfevHCqJCZeqIYfI2sGxjn30Gbxj2KeeQ
	 KnFtQFgGs/9RcM/YzbNuYko03y9ipmroEU5Z0Xh8dKXQlUEyGyDgVVLAFRqdIwkx3u2EV
	 g/iNfnZwiuKFJuJlXwFqKe9eJMkmUHcQM9j3wn/l6L7B3FpYG6l3epNhgf5+jbNDkxy+g
	 90ciy3HrbMaDRpwmS8PQ+BuhJBMUX380pi4Xgp4BjO2acCF2w0klwvSkpq+vzlIWZSSvC
	 CtS/ynL0FLKzy6yXv84Bg4GeePJd0ZrywAcdkn9gqjANtQ+Us3F3gk8UGTihbP/DdYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797980708;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=xPKNfDs4aKeXFKNkQf6Brlrene2sFnO8oyb+tu795d4=;
	b=r0Hx+nuag268ZtSNZbCZBYsB6Kyqp9vupSpZ3RH/YtR7rABbxmc/U9daX+4wXh4VX77u
	 CzHeBBV9b9rC1pj2C7QlaatdmQ5ACeBA8W8aZZ0WhqPraw4XiyKolo+KMZA5KX+eEU+5q
	 9xhy+vbGdS4BPHz1cV22My8Gg0WZp0aYyw+zVeN0Wl9vvlYn5T0G6Ja/pgXjULU5oRLL1
	 QEXYS4/WoTS79izuiVeXdBISM7VU85IynUoxRjeV7Z9EucI2uQOdGG2kgtiVxwuFSAAZ0
	 DTHTBdHrAGqlCY53yWoBdFUk49k1j9eAhPGX9T9WIRFxPUBDNAqjE0L6E1iwCoacHbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tle.id.au;
	spf=none smtp.mailfrom=tle.id.au;
	dkim=pass header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=dxInXU5l;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2421606A336
	for <linux-pm@vger.kernel.org>; Tue, 22 Dec 2026 23:05:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2421606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tle.id.au
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=tle.id.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=dxInXU5l
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f1d18fbb98so9019455ad.3
        for <linux-pm@vger.kernel.org>; Tue, 22 Dec 2026 15:05:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tle.id.au; s=google; t=1797980707; x=1798585507; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xPKNfDs4aKeXFKNkQf6Brlrene2sFnO8oyb+tu795d4=;
        b=dxInXU5l+X+0zHSwMzsoiQCpM5AMGh+5rC/HA3BbcJnyLhirowVlOi8RyLiM4VjPji
         8mh/Ag+onJmm16rLF2lokqKb2BkJs8Tfq/1vlcNkBDGMzrTw+Z3lnRwyzIYUpX47x60S
         BaxdsDjI5kWt6gcti5dHcS/QDyiZNQUOYa5xde1rwhX3b6GMHpy4Wc/cbAogYuQf1/0a
         A6h3YS2sx9yAdtHDMiyg0UQYvofBkX2GyHhWDMmD5BnVSGw2fGHw1hJ+VVqm5AVil7uf
         pCf2NJqDdNlP0ZBTQJ2U6JcjM7RMxrrxCy10ynqu0IEvQYnJnyWWJyRXS3SUWQJRKsbh
         ufmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797980707; x=1798585507;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xPKNfDs4aKeXFKNkQf6Brlrene2sFnO8oyb+tu795d4=;
        b=BRWPW+CQR4Bdd0cz54ULfrVAvR+BS4E8p+O9ihnc/8HcWujv5ZVGmNnyZCRoGOT6vO
         s8AlfdEnzeuiMDrBP95Q9h32C8v8DaR8N/ZIWiIjyJbSsMU27+zlztLXRVZtR8188eA0
         2KSCEPcDwkXEuY1DFutaxbgxTHJXadV14Lh2Cax6DMmbPAD/awhKZNXJDxUFrrQjwn9e
         OIOCuoEetzxTSltGEiNYGXBUM9XNfrvTGTYJ7POd6E3dOnV6hiz3rqC/sODP4+TZHdoc
         rbT8Vh1GKzMpgei3CKG8EwMd6Q4RQhL0qKbHqbx+I8sMMPOQb3siXIwjknfUO9WdBahg
         gDcg==
X-Forwarded-Encrypted: i=1; AL+hErG5Dr2+KYZ2NQ1DyakgWfFtdatMvNGn/Io0W7eXUKl4Bh6z539ro2WRzZpQvkwojq4RUlmdOk19fg==@vger.kernel.org
X-Gm-Message-State: AB4q+uEtHfV+e2g3L6lQtHIVVHm3otl2JmdF2Wzh+SdsjeSJKCQ5rFMw
	KpHVwH5lkCKkoxsAP7T8PEJM4d7Z4Yiru1n6NEOM2Ty3geLGkUtmr/+JCXsXvV8P1Pw=
X-Gm-Gg: AZFdTZdywrcPBNEvDR1c412ZxMznw1l0ZevlNo8UFCvnwYodgancf7P1YPiae1P53h7
	oPIZMo8dnzsrvU0fns1Yed3+CvbPbBdAKuL5CfdSFCbVeibvDc+jXBoK9ILi7rUFc6kVuBIDSp8
	frO7J7lpP+vrJGuGfemrB6M2uw4ZiUL8TjtWnA8GV6i4mx9lRPSHI2rbzI8DZDeo2KXrvafTC6h
	nSjivLk4foyxfqtjDj2d5eovYkfUZlrGGnrIJMO995u2l5dKLiy7VzVi01qKn2OBfy3Xa6QiYWb
	aFVYVTi8cK7vTzv1ukpbL/rYtFTwtjoUs4DQNrfjUYIImuUnGxLM9lHEPOFDR+2scCsrPyW4AYG
	9n8UyXtVnZzVNRU32EU4mpPi5UvaAa3bjubIXGJAy9Fj4B3ole2m8u2iVyXGe7q+H1kaBr3Tryu
	n/xDiJR8RZYqClWWOXd+BLSsqaYiS9mK4PvS0kZMNAFcTUOMgq/BGT2hsjIO57xot9wZCKftMeL
	e2bhqUYGjl1TyISbvpzbKzpVQKKPeAexqg7Rh5u5t9slR0quaxoX/YIItSZRsDIO0b2sm0fyL0Z
	6nybIX/2ZOk8PO0buECiSJmnhT7Z222+HO4NpwukckyVAxH8Qcsz6sndCCrmbvpJlUgdOCjSLkR
	giZOJtv3JBZQmrILnQK903m5E9Xli0WVgyMOVc+3h4xaNmtbTQxyled5kqkQkP3sKBcp6NizuVG
	+6yOgUWSZh3NtIQmo=
X-Received: by 2002:a17:902:e5c4:b0:2f0:39c6:8ec8 with SMTP id d9443c01a7336-2f771d4aa5amr33411395ad.2.1797980707148;
        Tue, 22 Dec 2026 15:05:07 -0800 (PST)
Received: from MacBookPro.lan (2403-4800-34cf-9200-a4e5-8a22-4475-4a35.sta.dodo.net.au. [2403:4800:34cf:9200:a4e5:8a22:4475:4a35])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212454sm79063215ad.19.2026.12.22.15.05.02
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 15:05:06 -0800 (PST)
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
Subject: [PATCH 2/6] powerpc/swsusp: Restore PID on resume under radix
Date: Wed, 23 Dec 2026 10:04:41 +1100
Message-ID: <20261222230445.35663-3-8@tle.id.au>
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

The copy-back in swsusp_arch_resume() runs in the context of the task
that loaded the image, in the kernel that loaded it. Under radix
nothing afterwards sets PID for the task that resumes. Printing both
in do_after_copyback(), in a QEMU pseries guest, gave this in 8
resumes out of 8 (4 with TCG, 4 with KVM):

  PID register 1, current mm context id 6, task init/1

The kernel puts PID right at the next switch to a different mm. Until
then every access to user memory, by the task or by the kernel on its
behalf, goes through the wrong PID. With this patch left out of the
series, init was killed with SIGSEGV on its way out of the write()
that started the hibernation, in 8 resumes of 10 under KVM HV on a
POWER9, and in none of 10 under TCG:

  PM: hibernation: hibernation exit
  Kernel panic - not syncing: Attempted to kill init! exitcode=0x0000000b
  [...] get_signal+0xa18/0xb70
  [...] do_signal+0x78/0x3f0
  [...] exit_to_user_mode_loop+0xbc/0x8f0
  [...] syscall_exit_prepare+0x20c/0x500
  [...] system_call_vectored_common+0x168/0x2ec
  ---- interrupt: 3000 at 0x100e0178

Call radix__switch_mmu_context() for the current mm. It is done in
do_after_copyback(), which is the first C code to run in the resumed
kernel, and not next to the 32-bit switch_mmu_context() call in
restore_processor_state(), which runs later.
Signed-off-by: Trung Lê <8@tle.id.au>
---
 arch/powerpc/kernel/swsusp_64.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/arch/powerpc/kernel/swsusp_64.c b/arch/powerpc/kernel/swsusp_64.c
index 6cbeea748d3b..160005f13718 100644
--- a/arch/powerpc/kernel/swsusp_64.c
+++ b/arch/powerpc/kernel/swsusp_64.c
@@ -9,6 +9,7 @@
 #include <linux/irq.h>
 #include <linux/sched.h>
 #include <linux/interrupt.h>
+#include <linux/mmu_context.h>
 #include <linux/nmi.h>
 #include <asm/mmu.h>
 #include <asm/tlbflush.h>
@@ -19,10 +20,16 @@ void do_after_copyback(void)
 {
 #ifdef CONFIG_PPC_BOOK3S_64
 	/* Drop the translations of the kernel that loaded the image */
-	if (radix_enabled())
+	if (radix_enabled()) {
+		/*
+		 * PID still has the value of the task that loaded the image,
+		 * in the kernel that loaded it.
+		 */
+		radix__switch_mmu_context(NULL, current->active_mm);
 		tlbiel_all();
-	else
+	} else {
 		slb_flush_and_restore_bolted();
+	}
 #endif
 	iommu_restore();
 	touch_softlockup_watchdog();
-- 
2.56.1

