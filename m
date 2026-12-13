Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.190
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797135028;
	b=49GpFkxy7KuwS+u8brPKirNH6aAuZu1L0jPazrTazP0TAPYxLMOnvvU7JH8Nghzc4K80
	 EjAXWD0zVABS6R0J7FZceO7OdqryhZCUTscmFKRW7YQinv7jg5QYf/oX1G9NiftD/GWOZ
	 aeE/LmpA161rczf4bD0U38j5CRe1iqmvHqrg8N1tET1j4YtOfxn/zv3DrU35Gf2OMwHSL
	 0Ah/McDxWya81UHO8ow2b6EG/j43HXgYiHK2OVfI/mDHGftNLgf3kkMFqqqpEZe5UXYjP
	 lHv4TXAvt8h10BLOXwwvrv/1962JCM1Eu5V2oOSmSH4TPkGGcyAWiZittpg/8dCMKkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797135028;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=j17FFpS1KWO/10xAeEQJplC6o4NPn9Lcxf1J3BbwO8U=;
	b=dMP6Za9BjEZ6uxZCV7FdCJ4+z1kkGE16NtDpWymBm9v/lYpPvMwjPZe936X+9t7OYGQy
	 ZFMblvEJFkSXm8HQ9YnGn+ag+QOtTJ/lCY4oZXJpVIa3RrShd7QQw03nc5/hLbaQBlelG
	 k/AvMe9mj3moU9Dug7TVlEvdkTM8xVz99mUXlus2qGDBalraZcUFHZ5/iT/Ns85LQQ1/f
	 pZ9zSyVweF+TCDhaytbIL4t+98ajNJ/Y53W8hFpxztUUMmi/AaDAsb1tGLGSYXR3iBJlQ
	 OBmZp73L4aSJLIZiRkhQnv3j4Vpbw6HmRzW1K8/F5DLX3HllwCHiQH8/BkVcRR8QBog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=k3C5jafH;
	arc=none smtp.remote-ip=203.205.221.190
Received: from out203-205-221-190.mail.qq.com (out203-205-221-190.mail.qq.com [203.205.221.190])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4304606A31D;
	Sun, 13 Dec 2026 04:10:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4304606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=k3C5jafH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797135020; bh=j17FFpS1KWO/10xAeEQJplC6o4NPn9Lcxf1J3BbwO8U=;
	h=From:To:Cc:Subject:Date;
	b=k3C5jafHpMm7BDLEjRq0pGm9NATA1idq4F/CYdsw8THmEbe4XiJv7WrugZiDrlN6b
	 ZG1KKeEn0nCPb+ZI9ePUtJAebqAYmt32bYEesjd//I5MwCI7ljO8CTbpVs9sO79uch
	 D9gNQfBJEr0Y+9XVJTc930swQPe+CmaQi1zikacM=
Received: from DESKTOP-6LNKCJL.localdomain ([111.199.66.152])
	by newxmesmtplogicsvrszc50-0.qq.com (NewEsmtp) with SMTP
	id 28C264C7; Sun, 13 Dec 2026 12:10:12 +0800
X-QQ-mid: xmsmtpt1797135012tmjyos2yy
Message-ID: <tencent_49A7C9EE12BAC91558421BF02168E42D6108@qq.com>
X-QQ-XMAILINFO: NoLc/2Jxb1KSmvcM5aTTyEkGKczfW+JWf30Y6bIdkG7OIJf3+P4DP8p1teYgyq
	 M3+tuE7P9oe3LKbhDMV6E120BZU3ij+t5vxz6YrdSJVe0Iq+fd2Ca1L4JGrEi/5FPZOwhKMZMPb6
	 LuVuxUyU/rho8hbk0Fqp1mZkS0PabX6q+9L4jJcruS+4SWyTHWGPAjf7kyoR/xYBdUw1WgPsPklh
	 7B6KaSkXr2+LXrh0yMZFIAjURl6Mk7oA/3CMNuqTUEXSYcwBB2cGJVDbVuFzjr9O1JpQ13csi1DT
	 25S3OC7/6X4yA1RFqio5gXD/Vop0Q7pky6c5PVM/jw81DFLqrE8oIIRFdzlGt6p1rz2kBqHRfQOV
	 EWIWWETwer0vzAvF+n1U5RWJrfWP4pm35frdgwzxoYPe8QtTnsN3Hx1JLWJRO55kPsvByNgAe1oB
	 yAN65afy8XH2y3YQjtvV8ddYIDXBFKQE4KieJ/9HNAn8g3AbdcaDqye3S8d+ttpDY7BFjwYxSoua
	 O5Ec7YH7twsgxvFp2Yqqk3K2lVTqN9taLYsCwVQBtUVx1lZBA7i1lUgp3MJDd/PqouaDe5ROHGmO
	 gCzuaONodmmOzb3TWwe2qLoT4YOGPRE2Rdy2cWyJ7/yvRlfBswx2xoYr1Gnv60Qd96fo9phVBY41
	 H5Su1EzFDhaSgzQByD2o4DTvtO6aaOEZOvJ03g5rpNFZD190LF2lNtUejtXygmobnNqbhayQscOf
	 rePDaE33JY+YHINF5b4DKOeLv/8kO0u77hLuPe3fcpPAErlv7byFeHAeQcHJasdhDtHwWnnBPuGY
	 YcuVzRVlh9FE6AtWaGu56XrzOrPpWYxVCzJIUW95eKfocgYcZgVR5YEWG0jxRNkOX0cwv7XLHLnA
	 kPKaRe1BIGMM7dGkK2QRov9R7cBj/CTBZhmMBEfjijtU1fv2mvZWP/2tFdhAlrIU5SeJk66iB3DC
	 8kfOgPuvxjS0kt+P1RsQaqoEyL8MfW3uNFM9r5S0tnrC+G6njcABeP00btCX6BjoBhyNYu9pq+JP
	 d7es7ccHNXZ2AcUENEL2lDLlzE5IfvMlxMG5oTg/f5+dJxKVd9YwDSFW2g7/FYPxr7djXWCETU3W
	 f/4rZu
X-QQ-XMRINFO: OD9hHCdaPRBwH5bRRRw8tsiH4UAatJqXfg==
From: Jingyi Sun <1045704958@qq.com>
To: Ingo Molnar <mingo@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>
Cc: Ulf Hansson <ulfh@kernel.org>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>,
	Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jingyi Sun <1045704958@qq.com>,
	stable@vger.kernel.org
Subject: [PATCH] sched/idle: avoid 32-bit overflow in cpuidle_idle_call()
Date: Sun, 13 Dec 2026 12:10:09 +0800
X-OQ-MSGID: <20261213041009.29726-1-1045704958@qq.com>
X-Mailer: git-send-email 2.43.0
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

In cpuidle_idle_call(), cpu_wakeup_latency_qos_limit() returns an s32
value in microseconds and NSEC_PER_USEC is 1000L.  On 32-bit
architectures where long is 32 bits, the multiplication overflows signed
32-bit arithmetic whenever the wakeup latency QoS limit exceeds 2147483
us (~2.15 s), including the default PM_QOS_CPU_LATENCY_DEFAULT_VALUE
(2,000,000,000 us).

When the signed 32-bit product becomes negative, widening it to u64
sign-extends the result to a huge value (e.g. 0xffffffffa94a2000 for the
default limit, or 0xffffffffb2d05e00 for a 3-second limit), effectively
bypassing the requested wakeup latency constraint in
call_cpuidle_s2idle().

Cast cpu_wakeup_latency_qos_limit() to u64 before multiplying by
NSEC_PER_USEC.

Fixes: 99b42445f4a4 ("sched: idle: Respect the CPU system wakeup QoS limit for s2idle")
Cc: stable@vger.kernel.org

Signed-off-by: Jingyi Sun <1045704958@qq.com>
---
 kernel/sched/idle.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/kernel/sched/idle.c b/kernel/sched/idle.c
index e0c10a5dbda2..0fa301b66b23 100644
--- a/kernel/sched/idle.c
+++ b/kernel/sched/idle.c
@@ -214,7 +214,7 @@ static void cpuidle_idle_call(bool stop_tick)
 		u64 max_latency_ns;
 
 		if (idle_should_enter_s2idle()) {
-			max_latency_ns = cpu_wakeup_latency_qos_limit() *
+			max_latency_ns = (u64)cpu_wakeup_latency_qos_limit() *
 					 NSEC_PER_USEC;
 
 			entered_state = call_cpuidle_s2idle(drv, dev,
-- 
2.43.0

