Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343263;
	b=elnNkOu+gL25ngEeeejLdw+aWXttIHoXztc1viwm58916dFnaNnmjnGzOhkWLK9Jkh2L
	 3YZndFD2G7SVNfbGQwD/CUmBPSLGDY8BerVTLGjbTZprWC1iY9HRQRvYQgteOBKMOMM88
	 uruBmrBR6jSKlaNpQIoOSdxa6uJA1F/zZXq2vwksMRpu06A3HoHyB8EPb9xCCARyccOOL
	 tSWPs7Wj2IB729Oi1gvtqa6QjI0eoRam3FAY5SF0INaRgW4PCYliUfE79BRhxM0fawVvK
	 6bPVNyyveXl0EL02RYHq0hv7lzd16FV+SoBQpfrFeqHovpTB5SiTJ+dkKqLR5gZbnoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343263;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=r+LTbSQF+Eg41KT6teDHhOPgCc2F856VC1YCZsp42uU=;
	b=vHysnYzVId/W7EOxHSXShmGIoKIP7SaDZ05zg0bWaSNp/GIEBw2umDGLZ51ckc7SUuE0
	 QXmtknVKkb2mqjRnPcbH+xRcbQVTZpdzhk3FPEhFO3/An6u3yBe6bgRrKPy110yeYJR91
	 liL+x2XbvkhUZvNQfDqub2KfhSziBO8b1q+Xe6atCBaZE9ayKB9/LzaN9ZQN2yPZX1Dr8
	 6jGD/c1WamVVokigTd1Xw3B/rw9NYQj/gqaURst/12+M0O0OUkkpuESYD9/vjhxBO5+qI
	 g0MJQPi3z4UUPgTNrjcg4ExZTihHeVfvW4btJIslsfzRh1Bmb0mNld6tLH+5j0Xwzpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EWbSqth9;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9037A606A31D
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 14:01:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9037A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EWbSqth9
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bbe5374f4fso737005e9.1
        for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 06:01:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797343262; x=1797948062; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=r+LTbSQF+Eg41KT6teDHhOPgCc2F856VC1YCZsp42uU=;
        b=EWbSqth9Aem05z2Pnag1MXkX5Y/jYwJDBWbjhZaFOR+9i3iVA7jfbMY49OTVWWJMGK
         z2vjayxwQOf7mN3OIe1uml1w8hnWZf11KoLCGAPJCwLytt3kvVkqjqa7zfI5SK3K2yBJ
         tQ6VZMyQT1y2p3UJaGOAQqRdY27j6RpxTHuk/kRWcmWWxpLuMKrS+3dmiAmIlgluGwNg
         3Rzi5Abr+d6MOQDvbs25aF3It4CW/ZT9YzXZXHe9Jn3iDLyT0YZpAjb9UCSzf5NdJYDX
         7HvbhIzEA1+FODfFP5CAgFMoune+/pkwGsYrRNsNwsJa94BszJxMEnr1AMFct6XsXiKS
         Omeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797343262; x=1797948062;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r+LTbSQF+Eg41KT6teDHhOPgCc2F856VC1YCZsp42uU=;
        b=ZJesL0Ba3monAoC08BNZqxrWL6+GS/cIU+WYyJrhdeVnTFYW+C9Oc1dFA72dF1gjXb
         Cc9XGMaBHm70RLxU+ASlF1Ttail76BiVWzL6XSnh5MmOqCD1CAp35NRvZ/10fW/NVEV9
         apHPYJA4wQIp7uGlIO0NcLzUXZWZpzdjXDzxIEUxbj7tNU1WCoFY7JQ+heggx9lFZrhe
         e+9Uy2gbo2/7LzLCvMWZcoCS9sX5r3/yuPaj9MLU/54Szm24gC/BVtiC0J+xPVJv2IGK
         Vg9KKr/6Y4B4/jstmQlChMd/s74w6ca/CMusGCuvACou0KMJJ6FlFtHHcRejOokdKLU7
         2SHA==
X-Forwarded-Encrypted: i=1; AL+hErEQaoOW0wHC55/IopuyuE3ym4EC23oQgcEg+e6BKjLmtgMQPzwiiubFSQkJBbq9IiIyOwfg8vpcXQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFPFFeX1JRhPOeqdBY7Oc2fW+tK2L5LwK/tuSvhzAMt0QdLTWPE
	rHHjhCSi+WQEHiOfEekvE3ATxmtRGzXOSCTP/x7c5PKWWgUUKawx1ezc
X-Gm-Gg: AZFdTZdlHYjajOuady4d9czJ4aBrr2faTKsKFkcURul+M7RVqoxroS/5eCU/84SylDb
	5AE0Y0Ruy+aJ4f2asd2qknafYkLPGe20RvPgJ+hVTG2sxZuSMcL2DA299WDWbOvy174ftu/XmlT
	WT24qMzepkfUhBlUKTQMjHCFszZD6nQ9U0a2ULNEzdM3bImRH4qbh4l+yyKHyDxIcdMgues/sLU
	PGh19DLdtOIImSTtaFQiXH9q33wgOS8akiKXFRCGmb7cdHIqlaHn+dmRHWuuedBfqBPTAoSURf1
	WZBTYcNx11C8ELturTUYKY2YRAUamMoNXpIi38EjnEyEUoO2nX0nqpzgYw5iqZzLlN9OyqeuCqy
	JxlGdl9A5ZksG92VyWiOA63z1zF5XkTdabVtHZodAC75tjgyLfzAhm1ypjyE9wdpMJaOqEzoKHu
	MwOBesW0Eb3IRSWMG5FBTkUvHrteUqdCLVyj5cCfaMOCiUevKJERGOFEBPtqabmWASmUgLAYtCP
	e7ip+JRraFrXJGR2cDugMaEnxTCziivCZhcINHjCNahkWI6oKSG4JHFMftMwrF0oktpgYRqA9WI
	BKXWItF9BFPh5YywxlFjnsKGps+8l9I8ztItSMpWkJX76NMjquz8JdIPzppEMQE=
X-Received: by 2002:a05:600d:e:b0:4bc:3a46:f6fc with SMTP id 5b1f17b1804b1-4bd8c17e646mr32473255e9.1.1797343261695;
        Tue, 15 Dec 2026 06:01:01 -0800 (PST)
Received: from scheduler.schedules ([85.100.68.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8977c55dsm77041325e9.3.2026.12.15.06.00.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 06:01:01 -0800 (PST)
Date: Tue, 15 Dec 2026 17:00:57 +0300
From: Kayra Cizmeci <kayracizmeci@gmail.com>
To: zhidao su <soolaugust@gmail.com>
Cc: Peter Zijlstra <peterz@infradead.org>, 
	Tim Chen <tim.c.chen@linux.intel.com>, Vincent Guittot <vincent.guittot@linaro.org>, mingo@redhat.com, 
	juri.lelli@redhat.com, dietmar.eggemann@arm.com, rostedt@goodmis.org, 
	bsegall@google.com, mgorman@suse.de, vschneid@redhat.com, kprateek.nayak@amd.com, 
	linux-kernel@vger.kernel.org, lukasz.luba@arm.com, rafael@kernel.org, linux-pm@vger.kernel.org, 
	tj@kernel.org, void@manifault.com, arighi@nvidia.com, changwoo@igalia.com, 
	sched-ext@lists.linux.dev, qyousef@layalina.io, christian.loehle@arm.com, 
	pierre.gondois@arm.com, sshegde@linux.ibm.com, elif.topuz@arm.com, 
	qiliang.yuan@linux.dev
Subject: Re: [PATCH 03/20 v4] sched/eevdf: Reset lag at wakeup when prev CPU
 has been idle
Message-ID: <ayFGYs8LuRNTorAg@scheduler.schedules>
References: <20261211141119.1442608-1-vincent.guittot@linaro.org>
 <20261211141119.1442608-4-vincent.guittot@linaro.org>
 <d576a9e3f2885540895860b644f88e9272921e3b.camel@linux.intel.com>
 <20261215103723.GA1925483@noisy.programming.kicks-ass.net>
 <179733908188.2077884.4981915008191500893@mi-HP-ProDesk-680-G6-PCI-Microtower-PC>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <179733908188.2077884.4981915008191500893@mi-HP-ProDesk-680-G6-PCI-Microtower-PC>

On Tue, Dec 15, 2026 at 08:51:21PM +0800, zhidao su wrote:
> > Strictly speaking, a single fair task will, per definition, not have
> > lag. So resetting lag on a change to the only remaining task is no-op.
> 
> True for the task being re-niced, but what about other tasks sleeping on
> the same CPU? They hold the previous idle_seq in vlag_seq:
> 
>   - the only runnable fair task calls setpriority() (DEQUEUE_SAVE)
>   - __dequeue_task() sees rq->nr_running == 0 and bumps idle_seq
>   - a task that slept before that wakes with vlag_seq != idle_seq and
>     clear_entity_local_lag() clears its positive lag
> 
> I reproduced this on the v4 series in a 1-vCPU QEMU guest. Three
> setpriority() calls by the only runnable task bumped idle_seq each time,
> and the sleeping pr/ttyS0 task lost its lag:
> 
>   DBG idle_seq_bump cpu=0 pid=67 comm=test seq=0 flags=a
>   DBG clear_local pid=28 comm=pr/ttyS0 reason=seq vlag=19612 seq=0 idle_seq=1 flags=9
> 
> I also ran the control with the idle_seq increment skipped for
> DEQUEUE_SAVE; the same guest run kept the sleeping task's lag across
> its wakeups:
> 
>   DBG keep_local pid=28 comm=pr/ttyS0 vlag=19612 seq=0 idle_seq=0 flags=9
> 
> This transient dequeue doesn't look like the CPU going idle that patch 3
> describes, and v3 explicitly skipped DEQUEUE_SAVE here. Shouldn't
> __dequeue_task() skip the idle_seq increment for DEQUEUE_SAVE, or is
> dropping sleeping tasks' lag intended? I might be missing a reason this
> transient empty rq should count as idle.

FWIW, looking at DEQUEUE_SAVE alone is not enough as Prateek said
earlier in one of the versions. Class changes use it too. And in that
case we need to really increase it.


Thanks!

Kayra
