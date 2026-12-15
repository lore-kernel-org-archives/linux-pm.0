Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797323235;
	b=1YnDUcC48V/FLQSixnvlpRdRoSxOzqISNjGhCl1tmu6/BHHMAncXo2g4W+H0F6ijtnYI
	 BoNTbgbg5IYvm/19+8VbvXmUB8ihJY6z3Z+uyWJ00kJAIEtJJQ3tE/NI3+U721+ehMHBq
	 drO8zXTz+EkXkY37R/JVRfYAZVPJp/GBNjwRLaPrsxEeviRYPYpe7IxWCLdWOV8qwmdTo
	 epps1crqFDbkcWH28Msb6AsIKtJtr3lH2KeJLLtVWGDqbKCoEhgy54dpQPMQzPud8tBor
	 TYbyGUSkvlhlxet1V2fh7DM6tJqB20XrkDr7hgdM6D8kFrhnF/p74bQUfIkF2bz0rmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797323235;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=4NdOd+j0bhRcoTrVWVsQ5x4ygzs4zufjkthzyXe9owE=;
	b=C9NKZPcG5MZFXKur7QvzrrUZLuH0bVPLwnqh7CxSKXOYTVT5liTl2XW4Ckcju+GRKBuh
	 IkjIbboRPrYi0LS75w59BlJRlFlO5d35WR4edleOjoV/hrTpnq9Mul7DYBB5GsjHnX7mP
	 IglJYYBrK6McBIqvTeoBV54SSjfPkan1dos3yl7gLZHVzWQgNUe675RVKWckXUgMrTZmE
	 PxlFgrWpIHH3V3lJ06cVZJaWW/ZYnqKn/pF0U9UlwgRorX0l8ZYci92RwjxCpsYn4+j8H
	 Go8BZjS6I7DzaVI3BoanLZIJPVMEOn1luNfGtN/4leZjqvtzxP5Ks6eFM+5ANIvvJVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="BueVo/gY";
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9585606A321
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 08:27:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9585606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BueVo/gY
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-49355a50d11so12462f8f.2
        for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 00:27:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797323233; x=1797928033; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4NdOd+j0bhRcoTrVWVsQ5x4ygzs4zufjkthzyXe9owE=;
        b=BueVo/gYNQVy0A4fAKaqaP+m2Jk5g1W0mY0j56YAusZhQvg56KLV6BUKFiCNtNeC10
         iU/iV20r6xTh3654RWNsQqby2XWyc2VHXVD3+i6qBj1qxzF17z34Mqb6VPbh9xXxRfTR
         nJAEnBoHaoeHRMaxLEQ8SsiD30HveHSOYxJtwtM4ycVcxbpbtKNuldnOcT19RWUfanum
         ltgOvGKj6zyvuBmODbGBsPha2hwCm21B2ejM3AghgGKKKUXv/U1ICQZkIacTU7IVNXY+
         kiydNTewlA+Ql4GEu6wYzGTAiJNDfEp1NWYV1DDapN3DI1SrhNUAdTVM/MgQ3r7+jbNw
         Qv0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797323233; x=1797928033;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4NdOd+j0bhRcoTrVWVsQ5x4ygzs4zufjkthzyXe9owE=;
        b=uygjlMMElQOHDvkDIAtxDu0x3JbjLmmO5Bo4JWgX8P/F3ywFAGCaKLQLh4Ioepk+gE
         JwcwPD/mDXWcqYwYiS5drPr5PE6cVqPAnIGkv2Kk5E/vf5C/GnckUMRYi11MaxeXt9dZ
         2dEpnw27Fvhv64RkfkfKoGHOJcZF+/SAJ56GXb6bFLMOnBJcUpDVmFyoKxBiGM5Oae8k
         8B94t/NX1KfNz3PPW2r9j9UBR4r53NBF/HkLODLTjCWw2QRKyexyNW/HUOtL7uW3ucFv
         3QTr6WzO1J+VkqmUV/i6YKFq2sfKBvD8kMVDuzcfyMd6CFly+1jP4Osc2hokd5Ue+fy1
         g++g==
X-Forwarded-Encrypted: i=1; AL+hErGa4A2tZVztrpWgXfdSD9DNDbaKctZjTZRgh2zTvACysy9k4M25RxRxVv5RTbxxrWYkojK3U0xIfg==@vger.kernel.org
X-Gm-Message-State: AB4q+uE/KqNR/zI1j6vNBz8Kg6NZ7Czvas/Yv9GVTf/stzJyXgR9W598
	kr2GG4IuiVGCblEHY08kvnk4TzNkAIGa4ocS9RGV137GcvUkgQHQQ/s7
X-Gm-Gg: AZFdTZecHWIwwgRxfcBjlPq1KSV8unbLfG1wXgWl5TOHftf9FHjkRv+bPM7Aheb6EBt
	zbZVY9SJTMc6yO7K338WPEZjiL9FYKAl4ZxRfebc7my5Mi80ZehUljJIRUedvMKZtGa5w96AHtJ
	VyLjL5BmN0yJj079ElnXbTzln3zcJUx9xydgLwqiR/S4vIRZsLgKpPQKMeL8fRW85v4nJSpeltR
	PnRrnE5OiVT7YUzf/SIfrTT1/uv+559hleVqTDFLiNT31qqJRyYxhRCbDrqT/AeAmsobugVec+W
	4iNjWlIXe7JyJR6DrzQvXEXFXNzZcPV1KC/jGaEPBHb6SveePN7a0pQWyVRfd830s+8V3qjTncv
	tkYNxvSHhkqmXml+BxXSu9B5GfZMAQEtkdZlUMHi4tq2xNSqsNgp1gBaMJ8qLmh6Yu/5NchBuKh
	TkeqxDBA3qIYzrwAckP3Q3+Cgzi+94DgVspgHuTYzjy+LOYRn9/sNnXIkBjtWji7ZKLYX8FhV2y
	JXdlHLD8rycw7gTm4Cm7i1tRE/h0ioJdHpQ+zbJlhMow/5KbcVypSPYwdIr5XkkveTz5zL8hMIJ
	lnyKJN7Ds7tMi/aXk2sexfR/O7Cnsn1ldU44+/ve8pH7RZinstREBlln+EhYN+IxasAIX20F4Yv
	dnmA=
X-Received: by 2002:a05:6000:2489:b0:4cd:6af4:aff9 with SMTP id ffacd0b85a97d-4e92530ccefmr2279667f8f.6.1797323233000;
        Tue, 15 Dec 2026 00:27:13 -0800 (PST)
Received: from scheduler.schedules ([85.100.68.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95ae5fbb6sm2673337f8f.5.2026.12.15.00.27.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:27:12 -0800 (PST)
Date: Tue, 15 Dec 2026 11:27:08 +0300
From: Kayra Cizmeci <kayracizmeci@gmail.com>
To: zhidao su <soolaugust@gmail.com>
Cc: Vincent Guittot <vincent.guittot@linaro.org>, 
	K Prateek Nayak <kprateek.nayak@amd.com>, Peter Zijlstra <peterz@infradead.org>, mingo@redhat.com, 
	juri.lelli@redhat.com, dietmar.eggemann@arm.com, rostedt@goodmis.org, 
	bsegall@google.com, mgorman@suse.de, vschneid@redhat.com, 
	linux-kernel@vger.kernel.org, lukasz.luba@arm.com, rafael@kernel.org, linux-pm@vger.kernel.org, 
	tj@kernel.org, void@manifault.com, arighi@nvidia.com, changwoo@igalia.com, 
	sched-ext@lists.linux.dev, qyousef@layalina.io, christian.loehle@arm.com, 
	pierre.gondois@arm.com, sshegde@linux.ibm.com, tim.c.chen@linux.intel.com, 
	elif.topuz@arm.com, qiliang.yuan@linux.dev
Subject: Re: [PATCH 03/20 v4] sched/eevdf: Reset lag at wakeup when prev CPU
 has been idle
Message-ID: <ayD4zAnI3elnFe_z@scheduler.schedules>
References: <20261211141119.1442608-1-vincent.guittot@linaro.org>
 <20261211141119.1442608-4-vincent.guittot@linaro.org>
 <ayAUZrRcVaOU1I3L@scheduler.schedules>
 <179731929377.1744988.9621805405919453119@mi-HP-ProDesk-680-G6-PCI-Microtower-PC>
 <CAKfTPtA_uxpTfm_F8rrhBL-yypKOukyyCU_OMWm0U60MtkvRNw@mail.gmail.com>
 <179732266065.1841082.8404506970906315811@mi-HP-ProDesk-680-G6-PCI-Microtower-PC>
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
In-Reply-To: <179732266065.1841082.8404506970906315811@mi-HP-ProDesk-680-G6-PCI-Microtower-PC>

On Tue, Dec 15, 2026 at 04:17:40PM +0800, zhidao su wrote:
> > It was the easiest and also fix the case when there are scx tasks
> > waiting to run. In this case, it's "idle" from a CFS PoV even though
> > we don't run idle task. But that's might be acceptable to inc the
> > idle_seq when setting idle task as the runnign one
> 
> Makes sense that moving the bump to idle entry would miss the scx case.
> 
> But with the vlag_seq assignment in tg_unthrottle_up() in place, the
> rq->curr == rq->idle path in patch 5 still runs before the vlag_seq
> check and clears se->vlag on unthrottle when the throttled cfs_rq was
> the only fair workload on the CPU. I reproduced this under QEMU with
> cpu.max=10ms/100ms: the task unthrottles with rq->curr == rq->idle and
> ends up with vlag=0 even though vlag_seq == idle_seq.
> 
> Should that idle shortcut exempt the unthrottle enqueue (or only apply
> to new wakeups)? I'm not sure whether dropping the lag at unthrottle is
> intended here.

It is not what I intended with the fix. Since we don't wanna
drop it. And in that case Prateek's issue comes back. So
my fix only fixes my issue. My tests didn't catch that
because of the RT tasks. I think a new flag is
needed tho if we wanna fix that while keeping this in
enqueue_task_fair() atleast. Vincent?


Thanks,

Kayra
