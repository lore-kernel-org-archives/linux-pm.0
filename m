Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796783174;
	b=qDiLRkbseEw5Dn2Jcstd3xAiNPykpfhO3/0MR7h8j05hzz90e9EpIXWqKztwu60MrIEl
	 FIQ4qeTx21qXRJQv06Oo46pm11rl1C+QetTuvUvtQ7Olc58rhQmwgyT9gP2lEB24/BAC9
	 i5rM6UkF5xwag7M9/VE6lcPRigt6Qsg5t113Agot2bglepxq6rXH1bo512dTpoyCBS/z8
	 tQFcC+RwDWllrs9XZoFxwhpeIsaw0FseCGDTWiODs4e5vZQUeHycmRWAG/68lPY0Dwtyy
	 n7gMkBT35NUIaWRVMur9u8t5Vp6oKlzYfyv/8d6EcS4G0e01qo1KpG84IEBlOuZcTfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796783174;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date:Message-ID;
	bh=b/0VW1N5vVWU1aEnr5GFrVDQ/NmMVLhnJmd8qhYOlFs=;
	b=2cCTqXC/WL6A80FCGmpo00+TY5FeB/EbD0+WjCP/Xb6d5gkAf02bXLEx2UqPosNstPfd
	 0dddavLtdYnLK+Tom9sKF+jfxmPnt9EwjRCWlbbE1DHHpuXa4e8+twOtAGo5ckDnNMT4w
	 eiEF+L7/Nt0Ht2d023x4E9CeJDtljWEKT7hNboB2yJTZZPlZTbkCymjlcqIzYlS5Du3mX
	 /oIlmn2IgLbLjLsqKrd6aujT4n3BaKBlZYRB7juqO38bFyWzJuWwht1c8zSlPX34hhnCE
	 vlxyWfzQ9TEdnHKzc9HQBM5vPxfi/t/R8zPUcmleeF6V2HZdl9MsGV+mvoAyKv7OCqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IVVQfIbk;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A43CA606A31D
	for <linux-pm@vger.kernel.org>; Wed,  9 Dec 2026 02:26:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A43CA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IVVQfIbk
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f04bea9a93so4411775ad.3
        for <linux-pm@vger.kernel.org>; Tue, 08 Dec 2026 18:26:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796783173; x=1797387973; darn=vger.kernel.org;
        h=message-id:date:mime-version:content-transfer-encoding:content-type
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b/0VW1N5vVWU1aEnr5GFrVDQ/NmMVLhnJmd8qhYOlFs=;
        b=IVVQfIbkLM1qF9HDSg3IRGMRTMDFvrW2fHrlsKw+981AzRdd/8iEug5tGQnPvCIuKz
         XVHBcuzkzEeH+YDbyoao/soLoa09ou9iZp6jybHRrBIyEizNBNkgyqp5GCG7AY+sGLEL
         WQ46F9+UtmgMnLFeVpQpuVER3/uwOb9U4lS+sbsjcqRUWJEbw4i6lFEdOBCkF4XbYY57
         3qBT+bpvYyklmnhEpqWFS603/EwTwnHWyzMkEDGgaCt1vTEWmp7z7uk4YMjQmmUKxdii
         /5Ks7Z/xeygM5Eqw4ydsYQUOkkk7j7gvCit2+o+0LorXel70HH8Vgl1MfsyLFcgxxR6+
         6oog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796783173; x=1797387973;
        h=message-id:date:mime-version:content-transfer-encoding:content-type
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=b/0VW1N5vVWU1aEnr5GFrVDQ/NmMVLhnJmd8qhYOlFs=;
        b=bgH80LPs3jKu98NYUlr8Z3fPLMLuPmZntXXk/bMlcUNAZ+lslMcLjHlwuhySlTDI9U
         uCSv5CBBoLm9yJulSPtGW3csIHLx7Ft405JUzzHoKenMe8TtSGETH+z9mlzzBHp/vqu+
         qI2R29UKSRJdc4MfQqrPT10Prl5C8ONqm587wvFUVBpw7NeG37jT2C1eB3wFts+JHlu5
         0i8HJmgrwb9yeQdhv3u0bgSJsdbg5+rW+sINUnUPWj/qELTdrXMMtZwFQd/p+kYOCUhE
         8PoWRedt4zYqZkxf0i4hAuHYDBT1F1tTcujJZzW+0i88jXpL6HuvBtmnwrWSGU00hoVD
         9wKw==
X-Forwarded-Encrypted: i=1; AL+hErHbgSw1FHEGduKdTvTHANKdrcxeRH6tWIJ5pdYNRoSzirhiwSTH10xXOdb0Puj7Nt6iddBZ8RVFVQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFxqcq/nI1RqTImJTJyC/0vGQ0zqYgy53+bpvoWEU40hbx9fkuI
	5172d+sUcmMwmSYaU1wMNpI6Q2ybBdJf5A0tSEu1koxchjxoFGU0FVwJ
X-Gm-Gg: AZFdTZflAkWbBwzq0ZWPtLdUg5kElXt8ZWJB+TCpc1GcFJZiQIXBrHAWJhPa0mjd5gi
	5KNAw6s8REw0kFN7rvckQ07EBJCZpxHnTZe1238Al97vJY9m/qM2eMI1fM7o0+67OSJX9rdypIk
	ZlO9hLumQ3WVQU0kfKoWgTyBs4XG7+SODa16FUtLTmH7i4dEGGXQriwVxU1OCNRpfoLs+Wel0Ew
	z4AObk1GZBnsKKjTUKUex65Ob80haaoBpgmH46vCQpLSsxB/pgCLpuee21CVB+j61204LWPM1kR
	05tQ4iy2GLcPAjBKHPFubY12l4OPz9cnmKayD+0yOufasZ0jke3TPXyk2mcvsB5bI7/l6DBrw4o
	vtEgpUXtshcNfPns5gIASnZ287cJotx2oYD4VK9to50njKOFMSf8/yCl7xmTg4ZQjApZE0ruB8f
	CP8a/U3jgFxLQmkLTn5Q5MR+JpLD7UPMHZe+Isa1eomcea+jwQwu3IpIiiaUNyISgpcVMB6c8c2
	sIum6K57v4rPmwIC3TgC/rG6+7Y1OGEU2RMSS2+AGQXoSSjIHE3T5OO2z36TAd349E0gWqN4sNw
	WbjvswwYh6exa31NsEwOVUoKYBB8k53CXkWY2QuDhxd27eq58OdA+g==
X-Received: by 2002:a17:90a:c88d:b0:3ac:9c37:9426 with SMTP id 98e67ed59e1d1-3b86f38ca64mr1705472a91.31.1796783172949;
        Tue, 08 Dec 2026 18:26:12 -0800 (PST)
Received: from [127.0.1.1] ([43.224.245.235])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bdc440esm6766997a91.10.2026.12.08.18.26.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 18:26:12 -0800 (PST)
From: Liujie Xie <xieliujie92@gmail.com>
To: "Rafael J. Wysocki" <rafael@kernel.org>,
	linux-pm@vger.kernel.org,
	Peter Zijlstra <peterz@infradead.org>
Cc: John Stultz <jstultz@google.com>,
	Todd Kjos <tkjos@google.com>,
	linux-kernel@vger.kernel.org,
	Liujie Xie <xieliujie@xiaomi.com>
Subject: [QUESTION] PM: runtime: priority inversion while waiting for an
 in-progress runtime PM transition?
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 10:25:43 +0800
Message-ID: <179678314342.2040957.11224958491818700368@gmail.com>

Hi all,

We see a priority inversion in the runtime PM wait path on Android
devices, and would like to ask how the community thinks it should be
handled.

When a task calls rpm_resume() (or rpm_suspend()) synchronously and
finds the device in RPM_RESUMING or RPM_SUSPENDING, it sleeps on
dev->power.wait_queue in a prepare_to_wait()/schedule() loop until the
task running the callback (the "worker") updates the status and calls
wake_up_all(). Nothing in this path records which task the waiters
depend on.

The worker is either a pm_wq kworker (async request; pm_wq is per-CPU,
so the kworker cannot migrate), or any task doing a synchronous
resume/suspend. It may be a low-priority task, while the waiters can
be SCHED_FIFO or latency-sensitive threads. When the worker is
preempted, the waiters stay blocked.

On our devices this happens with the GPU SMMU (arm-smmu), whose
runtime PM state is shared by every GPU client:

1. A SCHED_FIFO render thread waited 28 ms for a pm_wq kworker running
   an async suspend. The kworker was runnable but preempted for 28 ms,
   and RT tasks occupied 25 ms of its CPU in that period.
2. A SCHED_FIFO render thread waited 112 ms for a CFS app thread doing
   a synchronous resume (no workqueue involved). The worker was
   preempted for 109 ms.

The CPU time of the callbacks themselves is well below 1 ms. The
traces were taken on Android common kernels (6.12 and 6.18 based).

Proxy execution and rt_mutex PI need a blocked_on relationship to an
object with an owner. A wait queue has no owner: the waiter sleeps
until a condition becomes true, and any task may make it true.
wait_for_completion() follows a similar pattern, so this does not look
specific to runtime PM.

My questions are:
1. Should a generic mechanism be considered for wait queues, similar
   to proxy execution, so that a waiter can boost the task it depends
   on? Is that feasible without hurting the performance of the
   existing users?

2. Or should this be handled only inside the runtime PM core, e.g. by
   tracking the task that set RPM_RESUMING/RPM_SUSPENDING and exposing
   it as the owner of a blocked_on relationship?

3. Or is this not something the scheduler should handle, and the
   problem is rather in the driver's design?

Any comments or suggestions are welcome.

Best regards,
Liujie Xie
