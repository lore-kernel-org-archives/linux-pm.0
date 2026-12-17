Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797489459;
	b=F5AvG3DTenK12vQarPyWfC7xD8O59yufH/oYtg1Ai/8cr/7ZrxPZ3AfaNRJexVCwaYgu
	 Mp4RUilDGwt0tuZjtOklhMUdIGvJRtg4PVCTvtq1CMusbTk09noA6Bmn3ivQk6dWCcHvF
	 SurO2vhjc7Svf1ve4n3U7LC1WySwQJjtDKJuU3iryRyGJNEKEbx5iCXJH8k0Xh5tPfBaJ
	 oJq8VD3y8c1cpZutXXOtQ60cLZ5tcRVPyd2Yc163hOpLZ+jHH4YgSeC8euUpL2mWks+l9
	 pAlfY/eVvznUNn0Ah4ss/nKpr5x+BK4sLKXszY4AujssSiDZfou3oYF/NfS23ixYU5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797489459;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vy4Afo+/ITZj1G8A/lqy5315/K2tW8CNt/rtcTLCbD0=;
	b=nJNBkX7htCzfrrra3i02UI+6Tra6teoChyV0Z3+quQayTWWqwFyIECy2Snj2CT5LMr4T
	 yIDYCuknvvZG1Eo5br7D5qp9bexW/BzybTPFQKXXsha+kKcN2FRri4MB0lnc39B+8Ooz+
	 d0muRPMPK0n3tlBsjtyoIrO6sFOl6hYlHymy2iLuOgtEtagyaS1p+UXVO+6ALflu2LjP1
	 GtJ+1HQYbksuqOxWbWkbhgMDMwt9luevhnuE5oxbicXTw7aXOZ8JBVkBKnT1lx/eMzcl3
	 d66eexg4tPi1tEjmQzZo7MeRbixa787x8CNEegAArIWkSAzW87Lk8Fh2uVsilrkmRlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AeRGfsVN;
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D451606A320
	for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 06:37:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D451606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AeRGfsVN
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-cd61cef87f1so185146a12.0
        for <linux-pm@vger.kernel.org>; Wed, 16 Dec 2026 22:37:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797489459; x=1798094259; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vy4Afo+/ITZj1G8A/lqy5315/K2tW8CNt/rtcTLCbD0=;
        b=AeRGfsVNJU+eFQyTY0iOWhiDOAXblP2HCntg7qwIubeE2ixazzL3GHyrau/YyJitv2
         O4P3n4XkmwxQiuFjTgKU/3/XIrIgLvO/stt9xC/BeIx2IsUoTFxMY8/f1CvFfLKbpxSd
         ajnTgBWsOevHmtqXBK2RuWGIw6iHuViajN/ozccLRZKvIhfWUkAZUvN+tDXn4gqOi0SK
         4DHPocrXg3gWOrJvVjc/GdorTMXMaG9QbTJxFBP8jbDO2qE9JpMu3wpndRALxeTHHrWA
         Kt1LzVR8+PBQUVb9ZwmMj2DQQ6/tz2cl9KLuG+LI/A3C/zV9mYqXUZjACqKwVQBUo2Yj
         eJkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797489459; x=1798094259;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vy4Afo+/ITZj1G8A/lqy5315/K2tW8CNt/rtcTLCbD0=;
        b=vr8BEAtchdy/5Rg1tGO6bxob8Mfc0E2ft0EWnk4NFfzZJllxIfxWLWWvSQiITZ189R
         eVtq74uw5mdc/Zyw9S+MHk3anp3+t8ud4ARKrS7GZSamd42nKeBAXjQ1zQ0hA6cSyHwl
         AOZgnX8isEqlMFj1mkxE5eE1vjdglrZWBEZjUsDEh13zm/BiuPJXjFtCRXZ3Hr5dUGB8
         v6IPd4TUvAvVX+BVDZ/I7cKSAIphX8KBw/9YwoqQPaI1G44DZ/3OrmoO8Kbt4lFX9jnZ
         LA37bubma9Pi82fp+noe2OiHumQ4voXo1L6n+Lsz/b0jAW8DqwQ6ZyGahXRdUEEBW/S6
         VmMQ==
X-Forwarded-Encrypted: i=1; AL+hErHatMIIF+3n32jruL3A4GEWj0gGq8XEM0CTI6LhoiwfiZ7/rzg5nrhrRQiJX2OTLX4XB4efz+ddPQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGWrxc6hBeK0ODfkkVAXoQLoOg74YeqZgHHMmjrjzMRx9yZlGew
	ZxLgoHREnvPJY67jj0pxrtRhwOltADoRHSlzInrNAy6RIzAi0hslvBD1
X-Gm-Gg: AZFdTZeIad+idIIxzxT5UZXUWXVMDgrcZnQucY9YPvqEPhHokCAP6lAjdWkgZCN8aXd
	hZ2N+yCS5qYPh/Xgss7MdVUNtT7GEKQzvG6QtZTgXlzMnWIFmY6LgsG7xR0E4Cbr1Xv35qbwCpi
	GPwW0itXX8j52MRkVr5z68g/vuZ+1IpHIRiqPYuIeloBGEyb1X5OS+SC8efJ92tbOEypVMb7fNU
	JPFznZY107LNrORXh9vV8Nl95zpdpIlj6hq1ISxw5Zn++hIToIwSKJyX37AjNtdkwvM/lPNV3T0
	CrgiblpjqARauzSxD4E302rEEcTPU6VihUWNefKLSwP1meUcr/6k/0s0Zjbp/IksZnFq018P5lN
	8alDkfsE+kAg0I85ZgJqhQ61KSjC+xPkQmsieF+cV1/jhieOSPI946MoEPXsU0rnRZvfYDsJsbR
	Ur6T8fSvmjWUJLyH5D3OARZsVC5pdCRPB0JsrCWwxkmUpd3vi/DUmMrjWsrCC2Rg7inyL92+/K7
	hKz4UPqLhUobnL2qivWjCs5RvweI5sj7gm6PllnwOvy6JllSreO20RaEAaNEKTP386DbBm5sIg+
	Pnbp124aWlADomr4bAdGnkaCo32lp1hstGBSVfc6WpPU1qJooGqF2VDXBB8TPlsTHkTai7wCUwF
	WsFysiQaOEjdqxnv3R3aU03YLoPDf
X-Received: by 2002:a05:6a20:748b:b0:41d:4793:bdf2 with SMTP id adf61e73a8af0-429e9a9b72dmr1003736637.89.1797489458574;
        Wed, 16 Dec 2026 22:37:38 -0800 (PST)
Received: from mi-HP-ProDesk-680-G6-PCI-Microtower-PC.mioffice.cn ([43.224.245.226])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3daf90c99sm4774582a12.28.2026.12.16.22.37.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 22:37:38 -0800 (PST)
From: "zhidao su (Xiaomi)" <soolaugust@gmail.com>
To: Kayra Cizmeci <kayracizmeci@gmail.com>
Cc: Peter Zijlstra <peterz@infradead.org>,
	Tim Chen <tim.c.chen@linux.intel.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	mingo@redhat.com,
	juri.lelli@redhat.com,
	dietmar.eggemann@arm.com,
	rostedt@goodmis.org,
	bsegall@google.com,
	mgorman@suse.de,
	vschneid@redhat.com,
	kprateek.nayak@amd.com,
	linux-kernel@vger.kernel.org,
	lukasz.luba@arm.com,
	rafael@kernel.org,
	linux-pm@vger.kernel.org,
	tj@kernel.org,
	void@manifault.com,
	arighi@nvidia.com,
	changwoo@igalia.com,
	sched-ext@lists.linux.dev,
	qyousef@layalina.io,
	christian.loehle@arm.com,
	pierre.gondois@arm.com,
	sshegde@linux.ibm.com,
	elif.topuz@arm.com,
	qiliang.yuan@linux.dev,
	zhidao su <soolaugust@gmail.com>
Subject: Re: [PATCH 03/20 v4] sched/eevdf: Reset lag at wakeup when prev CPU has been idle
Date: Thu, 17 Dec 2026 14:37:28 +0800
Message-ID: <20261217063727.4023795-2-soolaugust@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <ayKdfqM1CY_RKCeT@scheduler.schedules>
References: <20261211141119.1442608-1-vincent.guittot@linaro.org> <ayKY7iNsNdyvJZuC@vingu-cube> <ayKdfqM1CY_RKCeT@scheduler.schedules>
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

On Thu, Dec 17, 2026 at 01:57:41AM +0300, Kayra Cizmeci wrote:
> Let's say we have TA, TB and TC. That is by order their vruntimes are:
> 5, 8, 2. And their weights are the same. Now the V equals to 5.
> So the lags are again, in order 0, -3, and 3.
> So now the real lags are:
> TA = 0, TB = -3 and TC = 3. It is the same as above.
> So, am I missing something? Which is a good possibility, I'm writing
> this in 1 AM.

I think so, in the general case. I tried the same at runtime (single-vCPU
QEMU, cpu.max=1ms/100ms, three tasks on one CPU, v4 at be663060d1 + the
debug hooks):

- The saved lag is taken at each task's own dequeue, so the later-dequeued
  ones see a V that excludes the earlier ones and often get 0:
  saved=[-86285, 0, -3451] vs all-queued [-86285, -136183, -205603].

- At unthrottle each task keeps its saved vlag at placement, but
  place_entity's inflation moves V and the lags of tasks already placed.
  The final set differs from saved and the order flips in about 40% of
  the cycles: saved=[-9434, 0, 553706] -> final=[-123046, -123046, 553705].

One catch: the throttle task_work is deferred, so a task can run between
the throttle event and its own dequeue, and its saved vlag includes that
service. So "all queued at the throttle event" and "lag at dequeue" are
different instants.

So your "back to the original set" holds for the equal-weight empty-tree
case, not in general. I might be missing a path where the throttle is
immediate, but that's not what I got.

For this series the unthrottle path matters: the task comes back carrying
its saved vlag, and the idle shortcut in clear_entity_local_lag() would
clear it on an idle CPU. Skipping it looks needed; my runs are consistent.

FWIW, the same weight compression shows up with the series reverted
(parent 2d488b2acc): ~43/32/24 at 1% quota vs ~41/32/27 with the series.
So it doesn't look specific to this series - just an observation from my
runs, not a review verdict.

Is the equal-weight empty-tree case what you had in mind, or did you
expect it to hold more generally?
