Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918455;
	b=Pjb4/WMid9igiULTwQzG+GEXNnA6y2RKHKVMw5lVwzoBFiYH+pKSNnJDkuTGctTVXuS3
	 R75f1pOuWteHHFth59iYqCu/KpVgcuQAukzxOqS2cIto78mxNkyO3hNSlITIzFxhbwXg0
	 c9AAdW8E8sMG0B3CXQtwpnDHXo51sQuILN007vBYJHfIq84zcoG/EsEMJ7OxqLjFkUvUI
	 ajN//ZvNMyr9Lu84UshwX+U7F8rPi2RIJ91jBPNjDZzehHmL+6AN9hFv23iJB9tm+M233
	 t4CnLYoLhOK5dcgRgJWOiOk8Oh76QS3AD7Rfjanj7vqcmgMkCeT+XfjWd1afCobIClQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918455;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=OTxMdpuHfyv4cevwdYS5FJota5lHpC9thCIkLLreia4=;
	b=VmDQACNzuipjJy1WYG+091vXLdn7Eo6tWv5XUDw7F12f7vqcWy2ENtsHhIGbRXl9jJvi
	 UThQ59eLPgt2GSQ9WhJc6VKsNwKndXRJOGrp35dPzZRRtYKTWrFHT/tKIC0VrzNjXiMmb
	 q/El6JNtbTnVGcvNyDzTs1b1QKxXjah8YtPsgMO1bB82NbDJFoLIGUlfy77B0qrqs7xxS
	 XkyUGgUGiQjH8DoYzNlMW6hdZ35NrnrjsNC0ogQuRDGQk13EqW/FiRMPo/QnLb+QXRcWa
	 6BzQ3SAjgRUun1gB1OaXIjiF1/+1M+8iCe4o/BJ/uOCSgTcQksOq0Ug1SXiUth18QFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b="ZUfq2/AU";
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=t0RVdhg2;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D986606A68C
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 16:00:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D986606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=ZUfq2/AU;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=t0RVdhg2
Date: Thu, 10 Dec 2026 16:00:51 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796918453;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=OTxMdpuHfyv4cevwdYS5FJota5lHpC9thCIkLLreia4=;
	b=ZUfq2/AUX1YAspl9c8tLky7isuZ9KTKFpm8Dp7RraaHvK8c6FmiM2LwjBU1YwFIvBnZnOw
	1x3Bw5GIRs/PTyrcBqwh1AbS+SiSDCPY9J8t1Uy7mDiDtetb7Wwj5RzxW5deDT/I5Q8GJ7
	jJ6/GKzTgZS08cDKLeD3KJ2Zw8LdRCO554xGhuSBKzANJLLqotHyVWU8P6f1vRrn241fNA
	Jzys+jn0Pmu4gSODHoXEK7uS9lHCCAenM711l5a9VVZ9QwHBEcorC3EfWh2YZKVKZ4ttlh
	9K5g1uy+27Sq252o+qAKvAlybK9TIyjwW9o6CV6TDF9Z7BhQtQ8EAaedTjGhIQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796918453;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=OTxMdpuHfyv4cevwdYS5FJota5lHpC9thCIkLLreia4=;
	b=t0RVdhg20teYOMoOEbWNXEaqjlf3r1vQvJkm0AITGBoY3wkMPUzHusbRpWeqkVkhGiwcdq
	JYu9t8PM8ZusZ8Dw==
From: "thermal-bot for Zhongqiu Han" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] cpufreq: schedutil: Run irq_work in
 hardirq context on PREEMPT_RT
Cc: Christian Loehle <christian.loehle@arm.com>,
 Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
 "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, daniel.lezcano@kernel.org
In-Reply-To: <20261125103451.1385246-1-zhongqiu.han@oss.qualcomm.com>
References: <20261125103451.1385246-1-zhongqiu.han@oss.qualcomm.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179691845150.3153827.7627389958706104680.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     4de12ac8db74c2d0a3d519b9f8bcb1a0c9d0af26
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//4de12ac8db74c2d0a3d519b9f8bcb1a0c9d0af26
Author:        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
AuthorDate:    Wed, 25 Nov 2026 18:34:51 +08:00
Committer:     Rafael J. Wysocki <rafael.j.wysocki@intel.com>
CommitterDate: Wed, 25 Nov 2026 14:15:02 +01:00

cpufreq: schedutil: Run irq_work in hardirq context on PREEMPT_RT

On PREEMPT_RT, an irq_work not marked IRQ_WORK_HARD_IRQ runs in the
per-CPU irq_work/N thread at SCHED_FIFO priority 1. The schedutil slow
path queues its irq_work on the local CPU, so the wakeup of the
SCHED_DEADLINE sugov thread is delayed until no other RT or DL task is
runnable on that CPU.

Meanwhile work_in_progress stays set, so no new frequency update is
queued for any CPU of the policy: one busy RT task can freeze the
frequency of its whole policy.

sugov_irq_work() only calls kthread_queue_work(), which only takes raw
spinlocks and is safe in hard interrupt context on PREEMPT_RT, so mark
the irq_work IRQ_WORK_HARD_IRQ, as commit f8d958880933 ("srcu: Use
IRQ_WORK_INIT_HARD for srcu's irq_work") did for srcu.

Tested on a Qualcomm SM8850 board running PREEMPT_RT, with SCMI cpufreq
forced into the slow path. With a SCHED_FIFO 10 stress-ng worker on CPU1
(30% load, 50 ms slices, 15 runs of 5 s each), sugov_irq_work() now runs
within 15 us of irq_work_queue() instead of waiting for the RT burst to
end (up to 212 ms), and the policy frequency is no longer frozen. The
irq_work latency below is measured from irq_work_queue() to the entry of
sugov_irq_work(). The cost is that the kthread wakeup now runs in the
irq_work IPI handler, as it does on !PREEMPT_RT. In a separate cpufreq
stress test with cyclictest (SCHED_FIFO 90) on all CPUs, this raises the
average IRQ work IPI time from ~0.5 us to ~1.3 us, with no change in the
number of IPIs, and the cyclictest per-CPU worst case by ~2 us.

  PREEMPT_RT                           before              after
  ---------------------------------    -------------       ----------
  irq_work latency on CPU1, max        130 - 212 ms        <=3D 14.5 us
  policy0 frozen, total per 5 s run    0.57 - 1.25 s       none
  cyclictest max, CPU1-5               13 - 16 us          14 - 18 us

On !PREEMPT_RT, cyclictest and IRQ work IPI duration are unchanged. No
lockdep or DEBUG_ATOMIC_SLEEP splat on either PREEMPT_RT or !PREEMPT_RT.

Fixes: b4c6f86ec2f6 ("irq_work: Handle some irq_work in a per-CPU thread on P=
REEMPT_RT")
Reviewed-by: Christian Loehle <christian.loehle@arm.com>
Signed-off-by: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
Link: https://patch.msgid.link/20261125103451.1385246-1-zhongqiu.han@oss.qual=
comm.com
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 kernel/sched/cpufreq_schedutil.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/kernel/sched/cpufreq_schedutil.c b/kernel/sched/cpufreq_scheduti=
l.c
index 50249cc..e9b6228 100644
--- a/kernel/sched/cpufreq_schedutil.c
+++ b/kernel/sched/cpufreq_schedutil.c
@@ -729,7 +729,7 @@ static int sugov_kthread_create(struct sugov_policy *sg_p=
olicy)
 	else
 		kthread_bind_mask(thread, policy->related_cpus);
=20
-	init_irq_work(&sg_policy->irq_work, sugov_irq_work);
+	sg_policy->irq_work =3D IRQ_WORK_INIT_HARD(sugov_irq_work);
 	mutex_init(&sg_policy->work_lock);
=20
 	wake_up_process(thread);
