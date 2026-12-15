Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797319304;
	b=nlOq3PwES7L6/91oHoxIeHjYmYMbpR9a668mwhdRpEmLDRsG0YPCMrFqmEXDnvhK3V73
	 lHZV2XforxGanCuL2GIEHZs7swYYp83Aka2KLpBhII7lne/snvrFzBUAUjnQsrVDJPtSQ
	 beDFGtJX1aQyJedG+wGW6n27hZq7frggp5F4t1nKoHcDjgntHfgPnlk+HVLdz/pRRvzmJ
	 6tK0xpKDwlfCmymTFD7phMjqS2m0IWOIREaQ2R1fz/C15Ho1rOcvmvjdcLkA6EAVMJeQB
	 Jry+FR0QZZn+xVUMlJSF9pyiLu1c3mo2cpk835sJLlGr9IRzIUc/cvn3pVNKwBrfGfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797319304;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:MIME-Version:Content-Transfer-Encoding:From:To:Cc:
	 Subject:Date:Message-Id:In-Reply-To:References;
	bh=SHxunfjWSBkigXrQzzw7N89sqJIsdYH+d5S+7kfdczU=;
	b=JXggYMirI6bSuAQSCVJJehcEqMlA2DMWmSdO09l6QtznZSmu60jksabwunIrQPkN3eX6
	 lmUYBm7lNM9aHLQrKEbP2f5zxcxUrTgO/v3zuK0U+CSvKtPoZkZnWEdzQKA8NRgkGTkHw
	 sYw0dgfTtG7gtHb4jXVCqnV7PEvk6PJEWn5ZZF/xsC/GpNKYlWvTRSWRpn15PDfxU4uyI
	 jOh3wwtrfH8JEpNRvWS1jO3kWW28AgTyrSBvJjmiAuOHcVGYgtrjoeYRKoxhsd2E6Ih0i
	 XAkXjv0dHs63uawjIbKsVFhffXO1o1zXLk6gh1whpSaqFrXl0Wk1q31yuAsqC9OsDAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y4fK70UF;
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB34C606A32F
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 07:21:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB34C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y4fK70UF
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8dfe501002eso301936b3a.0
        for <linux-pm@vger.kernel.org>; Mon, 14 Dec 2026 23:21:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797319303; x=1797924103; darn=vger.kernel.org;
        h=references:in-reply-to:message-id:date:subject:cc:to:from
         :content-transfer-encoding:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=SHxunfjWSBkigXrQzzw7N89sqJIsdYH+d5S+7kfdczU=;
        b=y4fK70UFrSm0bcNB4ThMSM0Gasm5BME7Mb7e/PUbyGYSbsFhELhpSUJHnyEqlRS5bB
         Oc8+uq9BjgJhatlfBs47ap039ADdkklcUwhTpsN1e0eoGny5woSg1Wq1/J7BkmNABMjD
         7g33gRrn0lf1HymvjVwqjWRZqx7zs7VkXIG2q0k0BK+eTOxMShzYMzevkqZubKPC+L75
         D3UXXxp8lEHTN/TszYZX0l0PIqXWpBQqDlyU248lcUhj7Kplo1Bzkin83yY62GGD3vgV
         wWcbzNSVWhRRaYpexYZRSzH2h/Nvd8fy/btHJ+VXaYJGM7cTbcU0TLQgrFURn2WcqI7M
         Yw4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797319303; x=1797924103;
        h=references:in-reply-to:message-id:date:subject:cc:to:from
         :content-transfer-encoding:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SHxunfjWSBkigXrQzzw7N89sqJIsdYH+d5S+7kfdczU=;
        b=GoilueX9alBlVxN6FLEujz2VoRzO6kR2GYA5ErWFmgKk2qvtdSOJjovOaOsDsXbZZK
         rK+U83rVlhwxOgDbuqM67+pzJ/xvXa80ZRwGtfOl/cZ4usrlDGJgv4eG4CzJ2foyu+PU
         t8o+fbGinMvRj2zdppbYG6CMhZPyNSFaHxZIo5Z1kW4t0YKvGjRIPlhvNuL9BxEV2Mod
         o0hW5OVioS5saMjWZ3RqC/R/dcKs7KcUkWDkdPWFmYEFHJ8NMK8kG4dK1XE8KzWYP0+o
         4fexh9A1lYT2/1ctoo1K7QSPPz/pllG/UI5Q8xBR1h1kKI8SfhtpNZpI843g0bPFiz3f
         9kZg==
X-Forwarded-Encrypted: i=1; AL+hErFhc0adKy87GC/iYgeSIOouK5BUJ1GVyxL4F5/trG9iINNlmK92vASvL9PW/ZsaM8ipuAzTxZw8hQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHuOxMkVBZ7LzTB5vx9tFtOOKs/+4+tzM5XiQqVZprTkAbgWN8X
	YjlMitL/froBITSo1Be8Xh1vrw12wzFlyNskOGXaNk2TzDxgMkm/AWE1
X-Gm-Gg: AZFdTZdJyWBRq9yTK6UVw2T2BKT5p7Y5R5ZgLOWDh6javci8E9HUmzEJRd40/nikzbt
	ATlUnYCm1Kkzo6o/lw2iSjqyIcbpa9eLOrvG4DnPgLNCPtIGw39vDC5o3Dp3vnaWZ8X66fd2aRk
	0FydtH8mstqnNQOL/reUt4QPf/8/vavGnSwluzm3kubNlXg1jNO4fL00ZyAtNTVZnPnc517Z0DB
	W6cnvQar3JpR9qxpfgA2if6vD2fGereJT3ycLBEC9AW5oXaJXjk6MJCMEI6F2kkOwBsqt/tFm/g
	aIjFM8ORGbNMVUNiRy74LRXxxYJlByQCS3X871SsAddllSqzSfFayLrDh5EGJSI0tujDtCAk7ZZ
	6UlMeJCyrSmbXGXtQI34SsQcTy1ktTxH4iEaUMJVfTT3R9LOLFdnc/7hWtd/KzspEUKBgswMDLG
	XCLa0jKC6/n1GC9EnVqneX+IjC4duTG3OH51vPq6mAa2XVipo7SN4qKDCpBIOTTLxzXnvovxI5z
	/hXyYlWKQM50Dlo/CGNZSK9F2POy1J8gyMP7dqs6bGxiGiMrGf4Hc6jaa/zbNI1Sb+r4tKOy/e5
	IzbmhBg+IbFpmwGRWG5BCR8NnBxZV1LusotCJG2X70f2gB8CyPdtoMTteeMBJqsYNREN3E8ksg=
	=
X-Received: by 2002:a17:90b:280b:b0:3b7:e592:9817 with SMTP id 98e67ed59e1d1-3b9313192c3mr1377143a91.34.1797319302909;
        Mon, 14 Dec 2026 23:21:42 -0800 (PST)
Received: from [127.0.1.1] ([43.224.245.226])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7970579fsm1038794b3a.20.2026.12.14.23.21.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 23:21:42 -0800 (PST)
Content-Type: text/plain; charset="us-ascii"
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
From: zhidao su (Xiaomi) <soolaugust@gmail.com>
To: Kayra Cizmeci <kayracizmeci@gmail.com>
Cc: Vincent Guittot <vincent.guittot@linaro.org>, K Prateek Nayak <kprateek.nayak@amd.com>, Peter Zijlstra <peterz@infradead.org>, mingo@redhat.com, juri.lelli@redhat.com, dietmar.eggemann@arm.com, rostedt@goodmis.org, bsegall@google.com, mgorman@suse.de, vschneid@redhat.com, linux-kernel@vger.kernel.org, lukasz.luba@arm.com, rafael@kernel.org, linux-pm@vger.kernel.org, tj@kernel.org, void@manifault.com, arighi@nvidia.com, changwoo@igalia.com, sched-ext@lists.linux.dev, qyousef@layalina.io, christian.loehle@arm.com, pierre.gondois@arm.com, sshegde@linux.ibm.com, tim.c.chen@linux.intel.com, elif.topuz@arm.com, qiliang.yuan@linux.dev
Subject: Re: [PATCH 03/20 v4] sched/eevdf: Reset lag at wakeup when prev CPU has been idle
Date: Tue, 15 Dec 2026 15:21:33 +0800
Message-Id: <179731929377.1744988.9621805405919453119@mi-HP-ProDesk-680-G6-PCI-Microtower-PC>
In-Reply-To: <ayAUZrRcVaOU1I3L@scheduler.schedules>
References: <20261211141119.1442608-1-vincent.guittot@linaro.org> <20261211141119.1442608-4-vincent.guittot@linaro.org> <ayAUZrRcVaOU1I3L@scheduler.schedules>

> +		/*
> +		 * Do not clear lag in clear_entity_local_lag() for
> +		 * an unthrottled task. It was throttled so it was
> +		 * waiting for CPU even when the CPU was idle.
> +		 */
> +		p->se.vlag_seq = rq->cfs.idle_seq;

Setting vlag_seq in tg_unthrottle_up() fixes the cross-CPU counter
comparison, but it misses the rq->curr == rq->idle path added by patch 5.
clear_entity_local_lag() tests rq->curr == rq->idle before it looks at
vlag_seq, so if the throttled cfs_rq is the only fair workload on the CPU
and the CPU reached idle while throttled, the unthrottled task still
loses its lag. I tried this in a single-vCPU QEMU guest with cpu.max:
the unthrottled task is enqueued with rq->curr == rq->idle and its vlag
is still zeroed despite vlag_seq == idle_seq. If unthrottle should
preserve lag as Prateek suggested, either the idle shortcut has to
exempt this enqueue path, or clear_entity_local_lag() should know the
task was throttled rather than sleeping (e.g. pass a flag / check
p->throttled before tg_unthrottle_up clears it).

For idle_seq itself, Tim's two cases suggest !rq->nr_running in
__dequeue_task() is an incomplete proxy: it bumps on transient sole-task
dequeue (sched_setattr/nice) and misses a fair task sleeping while RT/DL
runs, where the CPU only goes idle when RT/DL leaves. Advancing the
sequence when the fair class actually fails to pick a task would cover
both, though the forced-idle case Sashiko pointed out (rq->curr ==
rq->idle with fair tasks still queued) needs excluding.

One thing I'm not sure about: was idle_seq tied to dequeue rather than
the idle/pick transition to avoid a specific race, or is it just where
the counter was easiest to bump?
