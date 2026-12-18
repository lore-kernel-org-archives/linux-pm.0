Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797575594;
	b=kXU+StJS0n4i0jIEt3u7SZiavC4t97SV0FaOGGijNMFrqNT35rO/kfDMOdDoe15a37hn
	 Ud3yMi3XVC7m1lMlzLU2gF+YA9WrLH7FQZsFOvXCCsFDZWGxdmY7K2YtCzbb2M9/U3z5m
	 GHpzLKwDl1cchRZY3M5+e/8ZvTMwlPHTJxSDcQPqWtQR79cL5AZXtjN4yEbCgCqX+35k4
	 d1U3q1FbkMsJMIpY5qp8TVdT3Sk5JLdRNTrZ9UbvAvF88CkeRtgSw1I9kINAiy8pfaYaf
	 DcplSpz/PzXAiYRcK1c6MIbydxW7ON15WFMsTJIl+7FtRas5FGdr0quxip9fTIG7mPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797575594;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=jdD6hiMa1kVC72yG7U1pPqEvqbqd4dIsOEwUmmtptaM=;
	b=OXeGaSjJrphh3FzPuUvWolVXZHON35+le7bVh72KaV+sM/M64oEPuKGNZVJI2sXlpvuf
	 t0A5ANPT0IMz69iRhjNNDis9ug6aoHXijg+agXbtzolZ12B4It8FsgOW+ZPy3UyEBCXpP
	 3lW/g09zOMvSv63Q35aZ5DHaGRwJGBezh8Tpo+PoeJ3SwTnPmrcCXk4Ah8RDhVhQkrNrg
	 Z2Nq6QBaZrIhfg0gsAxd5YwknuGZsfFRKAPtt6dlI5VYtmF6N7mFd3Qmk6zp0ihUV5otA
	 wi2NcynFhlBTGuP6jJAII/PO9XZKrL1gEfYE/+/moiysA7UaDOMnG+DWdsrIl2RgeHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tle.id.au;
	spf=none smtp.mailfrom=tle.id.au;
	dkim=pass header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=fIJ3TJCQ;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAE78606A32F
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 06:33:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAE78606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tle.id.au
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=tle.id.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=fIJ3TJCQ
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-386ab9ab619so2686980eec.1
        for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 22:33:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tle.id.au; s=google; t=1797575593; x=1798180393; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jdD6hiMa1kVC72yG7U1pPqEvqbqd4dIsOEwUmmtptaM=;
        b=fIJ3TJCQKmdtDvnmqEKIPLV8xWv7zJM+zGLKO3W4w5Mk67av19JmpMRTS8dHvyaeYT
         yUL5bLZ6Q24NaOfYJmoWxum848C9DqnR+qhIRZ8f2ZpfI/Q3zIcb67SWAWvmEhYpwFTF
         zh/bC3FtzWGGx7+uHYKBFi8AUvjV3xeld7Ru/VCcnvvuZNbrCYSrKBYe3i264QkRbWAZ
         O+VhScg9FThJMv99+nu/io2oF6sBtFMzYlv+I0GZkF9I7s/c3w7Ock14FRH8GLoTMPh5
         hM6ZQ7PXvicfYteABKZPqldvpq2BwY98DbR2EGGLuEeCp8soCCx5g9EHIzjAcowt/7IB
         o8qQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797575593; x=1798180393;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jdD6hiMa1kVC72yG7U1pPqEvqbqd4dIsOEwUmmtptaM=;
        b=TiRCW5YLquhGx2n8d6TKDnHoD246YzCuTTcvjOpoGzSUkQY9NPsYVYyk+FFWkuI6IW
         1Jx55xUSKjZusirpwnj3rvQ8Wfe5/SzA8AJa9UnNuJ1Cu7AC9TSxjmR7VEsZ86XL6grf
         7dzq+0uUeOgfYGpFiR8KELP1d23BDpW2QA5iEschTVodNatEVWFpQxUPzpF+HVSagrC9
         /+hXz1FyEH7w6EvF3MYAkbTg6P+EVBIgNLtjr+1l2WLREMKXerjbKSCyD8AKRw8TiUvl
         lmKBDbEOT0jUsUIRstjBUNV/x02CHK9GNineCcYpW4QUI0evoT3c4dUnWKBvejHmOglG
         4Qtg==
X-Forwarded-Encrypted: i=1; AL+hErFQoQLkfdRDh/Yw3MzCMGqYEd1TJLTxihul7sFZAaaUdsFxjTfZScR8MyggI5s/xgnK1nuKB3/yYQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEKM2MSc7ricvTSyZzBBv4bEfrks8pKjoul6EsZHjFVFWNSSZHV
	2CAuAxRSrxG+dk+z8YhMo/08KRRQ94HZ3kLbNwD/DG7HYm8HHuCIMV7nSqmAOg+Ezhk=
X-Gm-Gg: AZFdTZdyJfeLv+7ls0bHqrnn0lCRlMOkQmy6DKjadm/sb/mK7gV2UyrKF3Jl/9ti4rm
	TiS6EYi/Vr5iOhqnBtYRPafhcNWLc6Gk1h8LOOYYaJlBMfdq5XKuV2X3hbVvSPS7zVOJ1t+zCcT
	+8n8EmiK1NyKz+9M1kVJIpw+330dndTHL2RTvMC1gDYMlonXAOUjFwa85sSYbC/F9hNupONUQhl
	OuQCFhMBOqPe9frxFNBI80hL2+3PKDUI9loDBfjEQGf7jdeuWyndwN9fxx0dhg677ivAm/eIk9v
	HesuOSmvK3+Qozqqmr6wo+3/7MMuJi4twEsuNVed6ZwpNlLQDHyWpJp17FCIKHsOI7mtIiDIpxa
	UxTv2w5z3Bc1YqL7xaUWqe1GAdsIeyJMDCglo0Ww+zdZAIhuyJBBozFsWnXoqo+BPOPj8ZHy0gv
	NE0t8kIzMnOQHyi0xtuPLnAp30yteu7YokU9G/uESKInTWiGq3ysHRcZY2GVraObgPwshoM+I0f
	5bOn0JaFGLtqTZSOlS0ehWKfF4ravzW/pBlZ9yEAs3XEXynHAn7KHkUYKihZfUntAmEZLT91bZn
	xlIZ5QncWPiKOBWlcvR/++sQWREyHIK8M4KVeaja6l61QHsQrIPE+1Iu66BVG57x7nu1U2fIhKz
	Zy+o2ePOjoixECf5wKniZyXKpORXy2rSO4jtWJPoRK1t3cI7UFAWfbMSuTqi82TQ+rhKd6EO9jQ
	7e9gkZ5qYijrBG5YvG
X-Received: by 2002:a05:7300:8c14:b0:386:548e:e533 with SMTP id 5a478bee46e88-38a7266bfcemr5555851eec.18.1797575592702;
        Thu, 17 Dec 2026 22:33:12 -0800 (PST)
Received: from MacBookPro.lan (2403-4800-34cf-9200-e193-61f7-97ff-4985.sta.dodo.net.au. [2403:4800:34cf:9200:e193:61f7:97ff:4985])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a30a7csm24857304eec.17.2026.12.17.22.33.07
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 22:33:12 -0800 (PST)
From: =?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>
To: linuxppc-dev@lists.ozlabs.org
Cc: Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	Christophe Leroy <chleroy@kernel.org>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>,
	stable@vger.kernel.org
Subject: [PATCH] powerpc/swsusp: Load restore_pblist through the right register
Date: Fri, 18 Dec 2026 17:33:01 +1100
Message-ID: <20261218063301.42146-1-8@tle.id.au>
X-Mailer: git-send-email 2.50.1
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

swsusp_arch_resume() loads the address of restore_pblist into r11 and
then reads the list head through r12:

	LOAD_REG_ADDR(r11, restore_pblist)
	ld	r12,0(r12)

r12 is not set at that point. It holds whatever its last user left in
it, and what happens next depends on the build.

In a little-endian kernel with a distribution configuration it held the
address of fw_suspend(), the last function called through a pointer
before swsusp_arch_resume(). The start of that function's code is taken
for the list head and the copy loop faults on it:

  BUG: Unable to handle kernel data access at 0x3842f4d03c4c0119
  NIP [c000000000153870] copyloop+0x0/0x10
  LR [c00000000033d690] resume_target_kernel+0x190/0x230

0x3c4c0119 and 0x3842f4d0 are the addis/addi pair at fw_suspend()'s
global entry point.

In a big-endian ELFv2 kernel built from pseries_defconfig it was zero,
and the load itself faults:

  BUG: Kernel NULL pointer dereference on read at 0x00000000
  NIP [c000000000144540] swsusp_arch_resume+0x10/0x20
  LR [c00000000033d568] hibernation_restore+0x1b8/0x280

In the same kernel built for ELFv1 it pointed at a zero word. The list
was taken to be empty and nothing was copied back at all.

Before the commit below both lines used r12. Read through r11.

Tested in a QEMU pseries guest (TCG, POWER9, radix, XICS) on
powerpc/next, v7.4-rc4 based, in those three builds: hibernate, power
off, boot and resume. With this patch the copy loop runs to completion
in all three. Resume as a whole still does not work on that
configuration: it then stops at a tlbie that a radix guest may not
execute, which is a separate, older problem.

Fixes: dab3b8f4fd09 ("powerpc/64: asm use consistent global variable declaration and access")
Cc: stable@vger.kernel.org # v6.1+
Signed-off-by: Trung Lê <8@tle.id.au>
---
 arch/powerpc/kernel/swsusp_asm64.S | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/powerpc/kernel/swsusp_asm64.S b/arch/powerpc/kernel/swsusp_asm64.S
index f645652c2654..d977cc44a6ce 100644
--- a/arch/powerpc/kernel/swsusp_asm64.S
+++ b/arch/powerpc/kernel/swsusp_asm64.S
@@ -140,7 +140,7 @@ END_FTR_SECTION_IFSET(CPU_FTR_ALTIVEC)
 	sync
 
 	LOAD_REG_ADDR(r11, restore_pblist)
-	ld	r12,0(r12)
+	ld	r12,0(r11)
 
 	cmpdi	r12,0
 	beq-	nothing_to_copy

base-commit: 18aa406c518c80e1665c73b7295b7c7a4e296a17
-- 
2.56.1

