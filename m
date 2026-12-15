Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797322672;
	b=XhiWKBaYYmMYOrgHeNZHMxIKnWPnQYHOZMeXvfZLJYRkNSzT696/TFGosv7GnlkHKiZB
	 Nv7Ipi6+Lt5W4jSsyjs5uBIwNimhjepiFB+h9P6uqY+29Rm/g1Zsmi/YEHFeJhaf3qZTC
	 iMGyhskfMaL4QyUhR8v/t2e55wZLoqIgPiVX832CwW8TiZMHnFi4eokJ2EtmKaSRCfaYW
	 RCgKO25P47MV/LXtQnpnzrFICTBO/E/whyte46VYsXmQ8ImxYGZsCEu7SEYtzJc5kjGQh
	 MBk7dyglnF4YbXywFxbA257O4mlXVOe0HqgMSxdKzglag9SsFVYiXFuxq4o9BUtkhzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797322672;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:MIME-Version:Content-Transfer-Encoding:From:To:Cc:
	 Subject:Date:Message-Id:In-Reply-To:References;
	bh=uEbSzShvg99hPUM/zEpE52+7CmGYsbAluiTyu3iP5ho=;
	b=GHum1T58b34BBg51QT4K7j8Kvh1qu2opvIIx6JmSwo/tdmb1YEtVbQVBz5ckyeOmf+nf
	 lE7t9Uh+irK5mzoFAr8ghQ6IgXAciOy5+TIjjGow+WXzFV80JVdhj9sVkn56AIMSOFFmD
	 rq6udroA+CFyI2R+q204INg+ksRveahrgxNTN/QlgqzpJIYUe6nFpbPI68+EaCNx6eTdq
	 ttrysQxtt6ANWvnrIYUe/vtqKGM5prHNjBXoiVFH0Nq/tfjK0jN26PmNmFuSQ590O5L9E
	 h6aSXkJT6abWQvF/Okkbo3XzieWyKcjKiAXeDVUodR4HKrBHb+2AYVidaKeMMjVarfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FFmLz341;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD5FC606A321
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 08:17:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD5FC606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FFmLz341
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f052ae3c86so2697205ad.1
        for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 00:17:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797322671; x=1797927471; darn=vger.kernel.org;
        h=references:in-reply-to:message-id:date:subject:cc:to:from
         :content-transfer-encoding:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=uEbSzShvg99hPUM/zEpE52+7CmGYsbAluiTyu3iP5ho=;
        b=FFmLz341WY5WRVqw9SvB0yLSgoQNOFRXp0sm0NgtFuJCWPCDykAe+pBWoTYIfTEwHS
         FolH0ucSIAzyoY+xJUNq9XzFPGLX0IC+HukNYHWbDBEfrHkpwSPRMOqH6BhZAqUdM/hd
         kRnESeIzvHrCO75QkEcCv5khH4pantrQDB6fyNTkYlPACIvjFfr31dV3Yr2PM7pmzWxl
         2s8SE+qitRegvDbWaMd5w0I13RmHAa586M2b0T8ddJ1rR2XCoh9IXh8zjt6UDMl++FIz
         dZc7RVvc7H39VibHqu/XwP5c7tINppSLhbCMbFXpphEvXuiIduW6303trS1JpRQXSrrg
         2zow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797322671; x=1797927471;
        h=references:in-reply-to:message-id:date:subject:cc:to:from
         :content-transfer-encoding:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uEbSzShvg99hPUM/zEpE52+7CmGYsbAluiTyu3iP5ho=;
        b=J4dohcXu0Hs0PYInAjNUU5ygHwUFRNRccWJoUXYXFIK+6FAFDKvWsi+CBKLB0kour1
         f70cHH5FH8FlkMPrT9a8s/ZgrdOe1aIUshGy4cPZpFmRopNE/QJXqOlfqQh5eGZdig10
         xUGOR1tdWTSXpFhjTSjGqkkR49y2EjpPqYcp3bG0QFhETmLibD2/ChURZECO5R8o28+G
         PjOh9rg6hR0ayF4VCiTWFz+Ch4cKGrqtXMHJ8dFmUOO8+AOH3ZFK0wSHRoGXh3ypZHZy
         d8IPWCJ5L6n09YHjv5kneWJrlBWSXqgvdwgv0u82A+OyPZPSJdHaEaPM3i5saRBSt0Lj
         nAgQ==
X-Forwarded-Encrypted: i=1; AL+hErF4JH70SkdZNVUYvULl5fUIjXNB4tkGqwl3z2CwRSl/ymAOMadOFV6TE1fxoRUoWKYu5ruIRkabOQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHMwzh9EadAHVtLcMfbwW0Qg4nfekvivA3wI3v+xM3I6+zswxs2
	2/x15tcz7Gl/s0qw5lnyK4EyqOasKXS9e0kLWLlJSIxVcg37t4i0ohgX
X-Gm-Gg: AZFdTZfHIj+ijUogekezm7+PSjOPDBMkddV/p12+BTsmvuPnmP2CgePCSymw58NvZZN
	ohCgoEdXDF+oLEIPw1JjSb3lx2zqL+QmxSJRxNSnLUm1KshmvUkxCUzLxlpc8AXHiDMvsXqK5wF
	gr/6PorqNsFk9u7Rkqa3A3qgo4VGaErpfgr/MjmWcVSvdsdmDHgGR0ZZrYlvzxWIkyK7YeOIv/s
	ajwvlrNHOZ0HwC1quyZsVUXqI7Pd5xXXhzBQNTqgfIBnZqD6d4yDZAaIMI4MgJiyzOrIgWJC4i3
	tziMrQwhIsxyvSYnGdE1Q5ot9BevFWxMiGPNsWc6th/EHqAOsPq9rkAAhFLrfH8YuEsBgjDr/yk
	lV6gs6MQF8oelrgGDdXdO0xjMw7gvAEH8mo7NK5mJWyBmY1v4aBdDTm01uXHOXwc1RNJ9ZwQv3r
	238h0JFoByqzADAFrENR78Az5K7r053GgU48j3HIerLJ8N/5ukdNu0XdFs0lbinfbdP3cnZgXBl
	NG6GJg3EOTr6VB9QHBpVl2DBtF9GtzAVL5OaQQoNo6jigkT1Cn4/ZAwTEGVfi9tNHaU/jSZ5UlY
	pZ4b54/BAb88+k4encEVPVpVRj9f/ELvROYIx21zjJBEEuphkxwC
X-Received: by 2002:a17:902:da86:b0:2e2:d09f:d770 with SMTP id d9443c01a7336-2f4a92cf467mr79017835ad.26.1797322670871;
        Tue, 15 Dec 2026 00:17:50 -0800 (PST)
Received: from [127.0.1.1] ([43.224.245.226])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509baeff3sm10947765ad.54.2026.12.15.00.17.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:17:50 -0800 (PST)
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
To: Vincent Guittot <vincent.guittot@linaro.org>
Cc: Kayra Cizmeci <kayracizmeci@gmail.com>, K Prateek Nayak <kprateek.nayak@amd.com>, Peter Zijlstra <peterz@infradead.org>, mingo@redhat.com, juri.lelli@redhat.com, dietmar.eggemann@arm.com, rostedt@goodmis.org, bsegall@google.com, mgorman@suse.de, vschneid@redhat.com, linux-kernel@vger.kernel.org, lukasz.luba@arm.com, rafael@kernel.org, linux-pm@vger.kernel.org, tj@kernel.org, void@manifault.com, arighi@nvidia.com, changwoo@igalia.com, sched-ext@lists.linux.dev, qyousef@layalina.io, christian.loehle@arm.com, pierre.gondois@arm.com, sshegde@linux.ibm.com, tim.c.chen@linux.intel.com, elif.topuz@arm.com, qiliang.yuan@linux.dev
Subject: Re: [PATCH 03/20 v4] sched/eevdf: Reset lag at wakeup when prev CPU has been idle
Date: Tue, 15 Dec 2026 16:17:40 +0800
Message-Id: <179732266065.1841082.8404506970906315811@mi-HP-ProDesk-680-G6-PCI-Microtower-PC>
In-Reply-To: <CAKfTPtA_uxpTfm_F8rrhBL-yypKOukyyCU_OMWm0U60MtkvRNw@mail.gmail.com>
References: <20261211141119.1442608-1-vincent.guittot@linaro.org> <20261211141119.1442608-4-vincent.guittot@linaro.org> <ayAUZrRcVaOU1I3L@scheduler.schedules> <179731929377.1744988.9621805405919453119@mi-HP-ProDesk-680-G6-PCI-Microtower-PC> <CAKfTPtA_uxpTfm_F8rrhBL-yypKOukyyCU_OMWm0U60MtkvRNw@mail.gmail.com>

> It was the easiest and also fix the case when there are scx tasks
> waiting to run. In this case, it's "idle" from a CFS PoV even though
> we don't run idle task. But that's might be acceptable to inc the
> idle_seq when setting idle task as the runnign one

Makes sense that moving the bump to idle entry would miss the scx case.

But with the vlag_seq assignment in tg_unthrottle_up() in place, the
rq->curr == rq->idle path in patch 5 still runs before the vlag_seq
check and clears se->vlag on unthrottle when the throttled cfs_rq was
the only fair workload on the CPU. I reproduced this under QEMU with
cpu.max=10ms/100ms: the task unthrottles with rq->curr == rq->idle and
ends up with vlag=0 even though vlag_seq == idle_seq.

Should that idle shortcut exempt the unthrottle enqueue (or only apply
to new wakeups)? I'm not sure whether dropping the lag at unthrottle is
intended here.
