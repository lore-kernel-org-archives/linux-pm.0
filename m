Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797259670;
	b=OEbDc6WjdQV+clTa5oHOCPASFKVvYx7T/uukNtHmxenhmAASrJwC+8INUSSZAccGogkO
	 QJxU6ZLSFlghvbmLw67JOvZOLb21sT3xDHeYUNjS57nhDU42I+H4JdPSvzsB6RCnH8qje
	 wjSCrIFdt5uy1yB4b71XkpX2ldrfkpG4k2KprZlHFmH1fxX2hCZoucpt82gz0X/PQYp4t
	 I28ZTOXYnTOQC8Jd380Q/WdNQHjkNY0ksoFTkrXbXnt5+sbtQrmrjLw737T940gD4KjlG
	 0WyVF8aTv6NmMVRXKhLa2AIoTskHYVlCaRjwGhegurE3Zwlf8U8DNM10gNFBJiQxJSA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259670;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=0VWs9cMD3dM1h1t9lwWEInwhRJyHNFRoht2iN5GKdq0=;
	b=SwVlD5V40ypMAZKXgHeXDXv7ajQZVNXkvXCeAccNIJgKhmaS0qVYJJ4wFHkYKc4e29Y6
	 ounhp0jy1wa6AVWHmIKvGNk1e2TooAH6i0C0x9D5/rWHYeic5rIYaMLcGj01IQOID2X8D
	 ZSOgiwRZfhLhCp6b4+RmZFrcMPoAgh8HE2MhdoWA/5YOZIpPVqay6h9s2omJfm/AsZija
	 5uvitPgIsg5mmW7Q/+xoxAaBzWg6GjE5xs6xaE1myrW4DqXehj1sj/Z5oOsm+T6F1KG9Y
	 VVMg21Uk8w2Ja6tWVQ826yZUA7BBkDia8+4SBuTk50vwMhlres3LMiYTPNWAvdA/xmQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=mEFXdw1K;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BA71606B882
	for <linux-pm@vger.kernel.org>; Mon, 14 Dec 2026 14:47:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BA71606B882
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=mEFXdw1K
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6b167ffd132so5782130a12.1
        for <linux-pm@vger.kernel.org>; Mon, 14 Dec 2026 06:47:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797259669; cv=none;
        d=google.com; s=arc-20260327;
        b=Vmtm32I+U0XfgjjZDRTNgoC5DaCIBnKBgMbzbZA7NJl/A15oFimJmLCdV71r0L3hYk
         2CxTtDQ0AQYRGTAlJzdj+D0rnX/NTlwxXLyp+dtMqcf5zmw+/UwCOzOzrJiaOrQ1a9hI
         3kjw4992ev7DSXGnvw4UAYVNEmEyHf8BWei9r6KQ5Xwgnuwj1q2dtrqQihTAVfTbsQfB
         O/ZxYqtdgwiHh26KAfPSLw8Y9usT4/MD6gUBe3K6p6OkWtPAA2M0nzvf3PlYtpW/OsiR
         d18ynyjZF5svSd5NrQ4/I1YwUGMTcySn5GwSVOaFXny6/+KzfpdLfyjq/uC1NBkSmDh4
         L8jA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=0VWs9cMD3dM1h1t9lwWEInwhRJyHNFRoht2iN5GKdq0=;
        fh=GJQ9H5iIEl7lD3D6sOoqJYOPe/Q6NFf66nYvKhjqdO8=;
        b=DRBfzQftNRkQiAqTHtSMPd/m6gpLhFxelgOFpc7MLIrsmE3JG/rfGfYwPlA1NasI1E
         3BDY+Oukrn/+QeSTqMVf3KEFL2/26sXXlG6Q/LcQyH2qhHwZ1lJeOz4ri+p3Fc1qScFx
         Jaq8AZaIaMQJyZGKBf/G5IX5aherL+nhGhl5pic/vQzAgRZMl9NZ13lQblQ9CxYM2eNt
         R1aGsrhqz9lzywrWFXv1BMP0YE8Flu2yklWyw0taDOg+pxo+zEHXClbU/RDyflbx/UDa
         nAj8JB2to+qr129totrspCxV2Ig/0u/YLZSt+902b6BiJ2QeSLuxp3aCKHbMyYWK+YCd
         ffKg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797259669; x=1797864469; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0VWs9cMD3dM1h1t9lwWEInwhRJyHNFRoht2iN5GKdq0=;
        b=mEFXdw1K7IPbRqrBZh2aZ7Wn+piKVLDdgiG7T7hNozYZrz+dul9lnyV9B+KORZ/eJo
         B9N+1vV72LWUoWuvaPkUqVnO8CnDVpqxX2dPC3f95v/0PP5fFPMnTaQeZUCTcCWFztKc
         fZmE7qHjvtxH4usLSzYKyPVn/V3vd061Ji0IId8van8hjFN0DnsfsZzoSkRKbW1rISZe
         E8UBpQyUkl/eDv5BHKx9dH/ydjlkWG9gv6gtv44xj0ZS8MvphzEmLXL+bIYa5q/qBZKL
         ti1NGmLq91UUGtMWMqw1zjOJTlCek0/6XN06jRpn0RwGTk5mM/WUULUtCqh9Za31GMrZ
         t+Zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797259669; x=1797864469;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=0VWs9cMD3dM1h1t9lwWEInwhRJyHNFRoht2iN5GKdq0=;
        b=Ox2dtnZXfWqtkUQ8ErrIQ2vBjYK2Ey7HAGsXcEYE/t/kh45Mkt4CFLlbXG9gCLOXwS
         9FlGj5OlBLtMMnm0XRYvxDz/v6AD7UAS0FqIbXIbjmtkzuIaSoyBBRMiJtJGaqKO0rtP
         cTQjotFKiag4PQYmfi7xZE+jlGe08u+eYWb0A5fDp3wF7fLVqT4bGrEy2DJU2OnIfofJ
         1gtisDSi2CqvGBOBsKujRhWGoXvUrkW1djqQRsBpSaG7VwSj+8FKbWiqJCW6z2MpKCeq
         XFPgzXi9sMuh6TaVqke1h/rxT2xVVv37p1S2/74igJdEewdaTGYoRMg9QHpsdBf5z3zJ
         viBA==
X-Forwarded-Encrypted: i=1; AL+hErFQNeRwvKxzG9J14Gal/lLvRJ26p3saydWEKcYeVZtfgv9wplx8vRJCJ2fppxe5E/y85keLe5pSsA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFLcOFFzJ3dJPasxuzOYxjz6QqtaoD6YmCz2SBHdwwmmMOzQuh4
	BenJkVTisgGOOO0xWjHtopIzq4zngnLLc0hijzuRvJs4vWFCpI6TtP2cCHU856KdPuR69sAUR5t
	gvhnYjoIOkk9wN9yUubLzwuT9jlmiqL+Jqi1lQjloTA==
X-Gm-Gg: AZFdTZcpa1Vv2IyqVipMaRLh6lxY519HH+nLEaa2tpr+M2iPsjrVQLcekLYzTqmDWLd
	Eqlx1ZRb7zTrdEy5SMQ9k9fCL5GqmnbQI42abr0aaCzq5nt5RIwf4lBMyfP64UMEMz5gOBrCs70
	gCRvsTHlgL2k4E7oPf/zBhq/rG3qkXl+0rK6AUBEPElkPgFQXj2ugan6GNjK73OewPy5jOcS7Lv
	A1Dwbp3P15rj75I7rzKwwailp705IuMVzZ8CiPjBOFiSbXiqEkJSKkNgTW12U8UM+K5T3R6+dvd
	Su0zkYPUss1arg3z6ee/OML0Xk4In9yIolsJNpWTTkuJrSo8vNPdAqsBAQpTDiKS5EM1VWC4y6B
	jp3A1R2mzTVYMCnS6OicpKSrZ1B5x/1Zt2XkiVMG1XOsF3JUxJBZCYxyMNDuexDiftLepilNlSH
	cJHb+hIgRPGMAGp5Q=
X-Received: by 2002:a05:6402:c4c9:20b0:6b7:d22b:c3ed with SMTP id
 4fb4d7f45d1cf-6c36c952f28mr2689832a12.27.1797259668664; Mon, 14 Dec 2026
 06:47:48 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211141119.1442608-1-vincent.guittot@linaro.org>
 <20261211141119.1442608-13-vincent.guittot@linaro.org> <179706986197.2893341.108827878066098104@mi-HP-ProDesk-680-G6-PCI-Microtower-PC>
In-Reply-To: <179706986197.2893341.108827878066098104@mi-HP-ProDesk-680-G6-PCI-Microtower-PC>
From: Vincent Guittot <vincent.guittot@linaro.org>
Date: Mon, 14 Dec 2026 15:47:36 +0100
X-Gm-Features: Aa3M54rQ-u0SuLScCwYCmmJOS_NdyLHdfrvz1rm5XU9BbaQhRQI8DpRrF18ukEU
Message-ID: <CAKfTPtD3otskBWYMVgQMFTNnQNnXxc=niyAJE6+AznKkvyDEyA@mail.gmail.com>
Subject: Re: [PATCH 12/20 v4] sched/fair: Optimize push task mechanism for fair
To: zhidao su <soolaugust@gmail.com>
Cc: mingo@redhat.com, peterz@infradead.org, juri.lelli@redhat.com, 
	dietmar.eggemann@arm.com, rostedt@goodmis.org, bsegall@google.com, 
	mgorman@suse.de, vschneid@redhat.com, kprateek.nayak@amd.com, 
	linux-kernel@vger.kernel.org, lukasz.luba@arm.com, rafael@kernel.org, 
	linux-pm@vger.kernel.org, tj@kernel.org, void@manifault.com, 
	arighi@nvidia.com, changwoo@igalia.com, sched-ext@lists.linux.dev, 
	qyousef@layalina.io, christian.loehle@arm.com, pierre.gondois@arm.com, 
	sshegde@linux.ibm.com, kayracizmeci@gmail.com, tim.c.chen@linux.intel.com, 
	elif.topuz@arm.com, qiliang.yuan@linux.dev
Content-Type: text/plain; charset="UTF-8"

On Sat, 12 Dec 2026 at 11:04, zhidao su <soolaugust@gmail.com> wrote:
>
> >       new_cpu = select_task_rq_fair(next_task, prev_cpu, 0);
> >
> >       /* Task doesn't need to migrate */
> >       if (new_cpu == prev_cpu)
> >               goto no_push;
> >
> >       new_rq = cpu_rq(new_cpu);
> >
> >       deactivate_task(rq, next_task, 0);
> >       set_task_cpu(next_task, new_cpu);
> >       raw_spin_rq_unlock(rq);
> > ...
> >       rq_lock(new_rq, &rf);
> >       WARN_ON_ONCE(task_cpu(next_task) != new_cpu);
>
> p->pi_lock keeps the affinity mask stable across this window, but it
> does not cover cpu_active. Hotplug can clear cpu_active after
> select_task_rq_fair() picked the CPU, and set_task_cpu() only warns on
> !cpu_online, so __set_task_cpu() commits it and the task is activated
> on an rq that sched_cpu_deactivate() has already drained and
> balance_push'ed.
>
> Check cpu_active before committing:
>
>         if (unlikely(!cpu_active(new_cpu)))
>                 goto no_push;

Good catch

>
> is_cpu_allowed() would also do, but it is a static inline in core.c;
> either move it to sched.h or use the check above.
>
> The check above builds on tip/master with the series applied, 0
> warnings. 100 hotplug rounds with 100us slices on 4 vCPUs did reach
> fair_push_task(); no warning was hit. Code argument, not a crash
> report.
