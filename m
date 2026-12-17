Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797494180;
	b=iyS6Dcv/UueNeKCUk0Ebo8P80RLmTH3KJ93PujVTUMbqJBUjMv9QbLemkSaVp1dK61fP
	 U4pBOdduY5sayzy9nSu92FRapjVTwvyBq0O/ZWs/xCLoY8K3Ks68+dI+0flPUGsJnOLRL
	 RlsRxcZoz0DhZ2B+XpUMoXN4t7Cx9s4cRFqzZmQK97mUBJtyiO3UelqQI/bjc+E1VVwnx
	 1FIhFzt+Shl4F0d/x+FP3egWNxaGrSMkvUrDmZMR0oBkJunVC2kXSL0gfOr6Q6xCP1o/B
	 bONZPBZa4vUNgXtr7p7DfV3rmEr89lxoNqaXTH3ghmZgYZ2FhK2/6aqaXpB4Hbr7LoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797494180;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3MrLID4IDmvMTThz580OMZ4VX+MJOVxRa9MLKilQwe0=;
	b=2HazzAhHrYMVwiOJmgT7Vg7b+/lOOFijbt/Xf8tevEG7Hk1ivdwrE/QVTY2XB0/DrJI/
	 RjUKPnm6z2l3Cf4FO7rjkb6cs5s/Pr3D34Ew01u8ZNtbsg+cypRvnD2Kzkz4uv0L6IZes
	 ZITbwIL08nyEqrUDcqRVS5Dk58Gwh9qJ9xE4kTNrRDFmXbORCVMSVgB0df2eQu48AduHj
	 EYQ00fjEeQnbWBSwU5v7v18Ta8yvxM2DroNo725k0XHTipPLnc0HdJpkVkafrJ/KpWLoH
	 npjtaTF3wbEOJ7iuGIiii+rguTBI8BAGOe1PGMvusUCOPK+aJjbpe3YvxUO/3SW95LQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZxUxOS3v;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D84AB606A31D
	for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 07:56:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D84AB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZxUxOS3v
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b83df6b9baso239505a91.3
        for <linux-pm@vger.kernel.org>; Wed, 16 Dec 2026 23:56:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797494179; x=1798098979; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3MrLID4IDmvMTThz580OMZ4VX+MJOVxRa9MLKilQwe0=;
        b=ZxUxOS3vuZiKO/PMoXHl43qW+b+Xe5uXXg5oSewfgr7WqEx8n8GJbsZNGvjBxRT+On
         u/2Psy9tbfBWHyI2/OqKDaqFfWf4uGp3AhTDoXcHe6eE2o3ngATQaebAXN2bgkdqNW70
         bkzRKyqSI1Pt1OvWv3vWDTHRTaJgm/7AwwYdAgmN1pQOK+FL603NjkK0+PeGIQqxq9lI
         cJl9au1ss+dT6F1dXJ1DZDaUErw7vUveEfEUDOt7hHBqonPJQQXXjZxgvf7/+ZkC7jnV
         B+DCo+NMuDKFT1PKSeVkGmK91FjtmO44ivJ3oC4zzDjSWBoCyfkmCLXjT7VCtfvSaHlE
         Qlhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797494179; x=1798098979;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3MrLID4IDmvMTThz580OMZ4VX+MJOVxRa9MLKilQwe0=;
        b=IzDK6EoSZ5cmtFpgsADyxpRVdcVCT5aNEjaZsXRnygfdfbDYPz8sB/UmuYPxwGxWUP
         wWslgS2uNsoRBHD4hHMUJurhEwnNkYmZ+ZMc1P9BWq3knltjGJNr92vpP1WZF6rgUFQu
         WD0kjabIPVsJloPs1Aa0ZXraz+EdRXGvtX/tbxxfApErn9RYNvIBmIBXEzSqs+HsaXQN
         dbNGkISXiXegr8p+GJzInWiyAOVenrGS56d0CLOAb+51V2/JzUD3gVz5tfr5Tm75c9Mv
         1WC3bYKaQ2Vhv6aMkgwDz9JLfGnTaHbx8HzkB7LvvwYJjVHzOHsMl15Fq+YaC2NmuIri
         T7AQ==
X-Forwarded-Encrypted: i=1; AL+hErHNq5RqACjfjKrnCKNZSNM+0YBvCk7b+viGQF835nJemHZL7yU3zrtW0LdcOA3XEcBQNDoTQ0T6UA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHHPJwrj/VDOEiYcwn/4f6ILMyc2XEaO2VZ4nwcpZC7PSyBth/l
	loC0Ureen+/ydT/YenrePEcdE+hyUw6KKK7MBVa2+6aYIS2W/TE6uU4v
X-Gm-Gg: AZFdTZcg9J0axlGK9YvHteCzwkQvGPR/rFfKDZ3b8eR2GAwcciNFK9XCW1Y+SX294Xy
	KP1Af1YQebDh/8R5sc29AckCZur2XN9hk2xL7T5ICI0rDXys0KRNE0XwPZCMGVigRMiKvyiD4r+
	44m3GEaNA0SdTun4mQ7ifg062gg95Jw/QazNuFzQkeEdyDT8ZGmQ/2Xo2PaXBhRvLHAs0MYT7pT
	i/kEn7ysIQz1NnVBerTXBq0FpQm2RtxJaLIflEwP7XJEM2lyl6dA5xNtWWh8UVZ4kpMFFvmp+Wh
	kTKwnbaz0qH68ogE0fyROMxZAoDsA4zwqCJkfb2tulhvyoAXWlfmzERIGVeZ3FQXE+h5xsJtIs7
	EiOeyo9L5H6RCgS9cPQci2eiB57xE9z7kL6ab9aeD9p5NXDKCJyJEcJCoVTYwNjj2KG6prd21hK
	GwVQDWM384Bqbzhn6tuWpf0VqSQxDj6puGm9zqSXQIhYEvyJCOK8oJwQ2hmni4792GsvJ6WHftf
	2vc6sdjr3Cqs/e58O+SuHgnTxRK/0vmL2Cf6XjFoBX2AyMN7fEeziuhCVxXWSiz15vKka9l+LRK
	zb0KOHSQ/XhAjvgW48fe9tM9brrPAWcmKDyo3x33xTnNEBIjequGMV6gWBdT
X-Received: by 2002:a17:90b:590d:b0:3b4:691:d073 with SMTP id 98e67ed59e1d1-3b9701eb56bmr790858a91.55.1797494179180;
        Wed, 16 Dec 2026 23:56:19 -0800 (PST)
Received: from iris.. ([36.24.96.102])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b970a5a0dcsm1888469a91.3.2026.12.16.23.56.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 23:56:18 -0800 (PST)
From: Yangxi Xiang <xyangxi5@gmail.com>
To: Daniel Lezcano <daniel.lezcano@kernel.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>
Cc: Lukasz Luba <lukasz.luba@arm.com>,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yangxi Xiang <xyangxi5@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] powercap: dtpm_cpu: Move freq_qos_add_request() out of RCU
Date: Thu, 17 Dec 2026 15:56:08 +0800
Message-Id: <20261217075608.3828158-1-xyangxi5@gmail.com>
X-Mailer: git-send-email 2.34.1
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

__dtpm_cpu_setup() calls freq_qos_add_request() inside an rcu_read_lock()
critical section. freq_qos_add_request() calls freq_qos_apply() ->
pm_qos_update_target() -> blocking_notifier_call_chain(), which acquires
an rw_semaphore and may sleep, triggering an RCU read-side sleeping bug:

  BUG: sleeping function called from invalid context at kernel/locking/rwsem.c:1573
  in_atomic(): 0, irqs_disabled(): 0, non_block: 0, pid: 94, name: busybox
  preempt_count: 0, expected: 0
  RCU nest depth: 1, expected: 0
  locks held by busybox/94: 2, on CPU#0:
   #0: (dtpm_lock){+.+.}-{4:4}, at: dtpm_create_hierarchy+0x1c/0x100
   #1: (rcu_read_lock){....}-{1:3}, at: dtpm_cpu_setup+0x197/0x3b0
  Call Trace:
   __might_resched+0x13f/0x250
   down_read+0x19/0x160
   blocking_notifier_call_chain+0x26/0x60
   pm_qos_update_target+0xcb/0x180
   freq_qos_add_request+0x6c/0x90
   dtpm_cpu_setup+0x1ff/0x3b0
   dtpm_setup_dt+0x37/0x90
   dtpm_for_each_child+0x53/0xb0
   dtpm_create_hierarchy+0x77/0x100

Read table[pd->nr_perf_states - 1].frequency into a local variable under
rcu_read_lock(), call rcu_read_unlock(), and then call
freq_qos_add_request(), matching set_pd_power_limit() in the same file.

Fixes: e20b7a8172b5 ("powercap/dtpm_cpu: Use new Energy Model interface to get table")
Cc: stable@vger.kernel.org
Signed-off-by: Yangxi Xiang <xyangxi5@gmail.com>
---
 drivers/powercap/dtpm_cpu.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/powercap/dtpm_cpu.c b/drivers/powercap/dtpm_cpu.c
index 21355db..fe8db6f 100644
--- a/drivers/powercap/dtpm_cpu.c
+++ b/drivers/powercap/dtpm_cpu.c
@@ -196,6 +196,7 @@ static int __dtpm_cpu_setup(int cpu, struct dtpm *parent)
 	struct em_perf_state *table;
 	struct em_perf_domain *pd;
 	char name[CPUFREQ_NAME_LEN];
+	unsigned long max_freq;
 	int ret = -ENOMEM;
 
 	dtpm_cpu = per_cpu(dtpm_per_cpu, cpu);
@@ -232,10 +233,11 @@ static int __dtpm_cpu_setup(int cpu, struct dtpm *parent)
 
 	rcu_read_lock();
 	table = em_perf_state_from_pd(pd);
-	ret = freq_qos_add_request(&policy->constraints,
-				   &dtpm_cpu->qos_req, FREQ_QOS_MAX,
-				   table[pd->nr_perf_states - 1].frequency);
+	max_freq = table[pd->nr_perf_states - 1].frequency;
 	rcu_read_unlock();
+
+	ret = freq_qos_add_request(&policy->constraints,
+				   &dtpm_cpu->qos_req, FREQ_QOS_MAX, max_freq);
 	if (ret < 0)
 		goto out_dtpm_unregister;
 
-- 
2.34.1

