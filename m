Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797354288;
	b=URPQw3Az17he37oBGG3MFo1fSZQOg1YYZ6W5xzqPwpY6FKkSG7eBuG+5Bb1XrFpSke56
	 2vWswdA3tZzNsCrbu4ZIOgheZp3fKftnIL2tAWN7W26FS0jN9fNUovydt/0exhjOo3L7S
	 M7AN7YD9FCTEG1/dXeXjeiQXiXiutAVlBzehZp2vkPm8jt7DOQ4Cg6ELC+4kg7oEDGADy
	 qvNF8GpaZznq8YSY7qJg9POhDSv0T6Gs7KpZD07T6IGRt/hwjau9ksFwnGRtSY84dPMYb
	 gY8TRMKjBMiTxtgix4193oIKIU7eUQbI1TKQnyaL0bacJiAUvddEphOkV3VS8mLj53w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797354288;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:CC:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=xWtgPfaIiobPzUByqDzVWkmqo/JPXMhQV0KB3Kvf8BE=;
	b=eWlCb7bn58nOzr3DmsY3vyZJOxncw3YRZ7nLN/+dpUL22x9PHnQiKrbHNnsaA3aMnEHO
	 VX+QXUwGrUTHE36sWUltUZe0+QnSHCGu9aN6uNNTD1cDLpAWJChbWV06cIdv8zBuNw8jj
	 nrdwIFX0FECIQ6O3FJ+9z2e8MQ4DxpDLtOHHYZGy8YYQdsLFTATJ9aL/1479Re23qr3aE
	 0JJBfSGn6iBz4MiXcfPeZuxWdyc4tUr8nRuq4b/EnLbMAcj9OBjwwEEyUrU/b4CyIiGl6
	 XpBT3OfMSzHWXQD1xcHl3HyEBQPHZopsf6v1dRsgglrzNeTFlaTkW59WtDuZwBcurzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=layalina.io;
	spf=pass smtp.mailfrom=layalina.io;
	dkim=pass header.d=layalina-io.20260707.gappssmtp.com header.i=@layalina-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="gZzM/G5S";
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7F83606A31F
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 17:04:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7F83606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=layalina.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=layalina.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=layalina-io.20260707.gappssmtp.com header.i=@layalina-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=gZzM/G5S
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4a42b34e930so791453f8f.2
        for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 09:04:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=layalina-io.20260707.gappssmtp.com; s=20260707; t=1797354285; x=1797959085; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xWtgPfaIiobPzUByqDzVWkmqo/JPXMhQV0KB3Kvf8BE=;
        b=gZzM/G5SCIO6/n3VLtF/hSaipS29p652tStwQoXUzXtnHMQwhClDPVVcoTy1iSq9Hz
         9uKTw6MKa5FEXO7ALcnNsK4wtnOEhuRtwHu/10tS5TXOf3Teq3NYgpCBaDrXDGoEQBHI
         jV8+OMqJrBoEejKZ/hewTbLx6DvSy1pqGOys97LTRWmzqjowYHF34/7J75ZGdIRU6dqN
         I4qVY1ULk6lvs/TLRuFs3g62DK5Ck/oPAHAe5j+NDtcMb3CoHz7Xk1iqXIiu1j/U9HUw
         LHr+9C2LiQk6VkW3NGl/4D68InNr29GR3q05kM+hVEOaT5LHugwpzve3eQjit5RwObzY
         Uomg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797354285; x=1797959085;
        h=content-transfer-encoding:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xWtgPfaIiobPzUByqDzVWkmqo/JPXMhQV0KB3Kvf8BE=;
        b=ENPDrN20hX1B9RGwP4bdDoaY/fFcnly/sOe47s/WDigJnoS61XcHyMEPrgOob2XgNN
         +G8RtCcnsWJXvKrTpKZyp+H8g+AuubZQx43qh+Ugqj/gr79fNUUjxnwqSUTtuHSZi/xa
         FEQQXK5aZey6KMwAo20WZ/nRl5NKHSG6vOfjROGWcwBGn1YC2F+WYGcUQU3nmi8hCrim
         55b0p6tfqux4gsAdXi2sk/GkeJjWYKXWa4equkcXdjkIy0Dq7TRjKG4Hka3EYma2dG/q
         exWhFxKj6xgY9ay2bKC1KtTonkQ/iAVoxVsAvKOfJktabkZwRcDV9P+C/BK4vbA69g9H
         yj4Q==
X-Forwarded-Encrypted: i=1; AL+hErFiNksFEX0rKGyU1/U9UHslaV02Erw3kkdFhivgf5PJdohhri/or2ymS09MDjQ5U3tgyGUdB7y5VA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFzxTq7Q3rOR9VQuVJOXyKL12V6zx1DJijO+1LL9LaHNN7xtA4J
	UODKCKDHeQlhhmHrXOULH2OcgNGbGwYN9kuN6c8M4fEkQGlOr0e0C7AjAQDdy0R1PKY=
X-Gm-Gg: AZFdTZdIUGlI1ZatmcC2knlgYYKcTd2dwFWt8x6BYDsYOvfyrYwMFAq70Jy80m/UpDd
	ksj+EfGWk0NU2D74pTKjiR5EDFwPakRik1GfDFvr4haWtMWUpd1e4VFJoWEZl36qsNNCm3628o4
	WdsfMBiQS4CuTYUEzPcVJfNDpU5bz/MPdqIN80mXZ2YMf+wWovZBFKt1UQxNOJ7PrBAp0r4dmJk
	wfnZgxcYowrExZLMfFIYcW2FUBRwjR6hcUgu4FC1vITGy+6UYsMmObQGQ+pqZBkbCIicktTUHZ2
	1jhjSchoW2tmcSoSmWv/XLPmRFGb/IMiEaOSmHLi4bsmKL5idPshdQTpKpQpG+Ml/eK5QBDSZJ+
	k9TjccXqRQwxcA/VohOjXsfym4iwkv8WNL0wjjWl8+l5klWS1uIW8vhRLeCm8r4sJBDV1m/RXsz
	5BMiruszqg4bDcWBeAxxJsHP4gEmw/FCJhrx/FBe7x4rsfwcrip/cgRJUvqYvwoqf0ATulDNbfF
	8yWV0v00gv6eQokYZ5HtCUVpdhyOc1bIfJ17nyDbrsIrSxelnI43yCUDdJF5Di/olSTdId6yTgV
	Dl/AxLAsvmlid4vJK8sYTww0tDFxmnR9U0HiInPxyFalprcHegA/GsdkLknX
X-Received: by 2002:a05:6000:2789:b0:48f:d7cd:a5af with SMTP id ffacd0b85a97d-4e91d723fe3mr3762199f8f.0.1797354284591;
        Tue, 15 Dec 2026 09:04:44 -0800 (PST)
Received: from ehlo.thunderbird.net ([149.40.48.249])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e8f592bsm4516608f8f.25.2026.12.15.09.04.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 09:04:44 -0800 (PST)
Date: Tue, 15 Dec 2026 17:04:39 +0000
From: Qais Yousef <qyousef@layalina.io>
To: Vincent Guittot <vincent.guittot@linaro.org>,
 Peter Zijlstra <peterz@infradead.org>
CC: mingo@redhat.com, juri.lelli@redhat.com, dietmar.eggemann@arm.com,
 rostedt@goodmis.org, bsegall@google.com, mgorman@suse.de,
 vschneid@redhat.com, kprateek.nayak@amd.com, linux-kernel@vger.kernel.org,
 lukasz.luba@arm.com, rafael@kernel.org, linux-pm@vger.kernel.org,
 tj@kernel.org, void@manifault.com, arighi@nvidia.com, changwoo@igalia.com,
 sched-ext@lists.linux.dev, christian.loehle@arm.com, pierre.gondois@arm.com,
 sshegde@linux.ibm.com, kayracizmeci@gmail.com, tim.c.chen@linux.intel.com,
 elif.topuz@arm.com, qiliang.yuan@linux.dev
Subject: =?US-ASCII?Q?Re=3A_=5BPATCH_16/20_v4=5D_sched/eevdf=3A_Tr?=
 =?US-ASCII?Q?y_to_push_misfit_task_on_a_better_CPU?=
In-Reply-To: <CAKfTPtAMO629GOrWFRoSKoBh41-qW6Bmh3nXaVo=B1Z5Q2Kmpw@mail.gmail.com>
References: <20261211141119.1442608-1-vincent.guittot@linaro.org> <20261211141119.1442608-17-vincent.guittot@linaro.org> <20261215124419.GA2160990@noisy.programming.kicks-ass.net> <CAKfTPtB9xinMP+0EZEcKVDbt9m7u6Ge+q79Fvpi1pzcjs5OK7w@mail.gmail.com> <20261215135657.GC2160990@noisy.programming.kicks-ass.net> <CAKfTPtAMO629GOrWFRoSKoBh41-qW6Bmh3nXaVo=B1Z5Q2Kmpw@mail.gmail.com>
Message-ID: <834A744C-981D-4625-8E8F-4F1F2B7B5569@layalina.io>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: quoted-printable

On December 15, 2026 2:05:27 PM UTC, Vincent Guittot <vincent=2Eguittot@lin=
aro=2Eorg> wrote:
>On Tue, 15 Dec 2026 at 14:57, Peter Zijlstra <peterz@infradead=2Eorg> wro=
te:
>>
>> On Tue, Dec 15, 2026 at 02:30:49PM +0100, Vincent Guittot wrote:
>> > On Tue, 15 Dec 2026 at 13:44, Peter Zijlstra <peterz@infradead=2Eorg>=
 wrote:
>> > >
>> > > On Fri, Dec 11, 2026 at 03:11:14PM +0100, Vincent Guittot wrote:
>> > > > When a task is put back in the runnable list, we check if we shou=
ld try to
>> > > > push it on a better CPU, i=2Ee=2E when fair is preempted by a hig=
her class or
>> > > > the task is preempted by another fair task=2E
>> > > >
>> > > > Signed-off-by: Vincent Guittot <vincent=2Eguittot@linaro=2Eorg>
>> > > > ---
>> > > >  kernel/sched/fair=2Ec | 17 +++++++++++++++++
>> > > >  1 file changed, 17 insertions(+)
>> > > >
>> > > > diff --git a/kernel/sched/fair=2Ec b/kernel/sched/fair=2Ec
>> > > > index 9599645b8cb5=2E=2E1272226c7c3e 100644
>> > > > --- a/kernel/sched/fair=2Ec
>> > > > +++ b/kernel/sched/fair=2Ec
>> > > > @@ -10180,11 +10180,28 @@ static inline bool check_pushable_short=
_task(struct rq *rq, struct task_struct *
>> > > >       return false;
>> > > >  }
>> > > >
>> > > > +static inline bool check_pushable_misfit_task(struct rq *rq, str=
uct task_struct *p)
>> > > > +{
>> > > > +     int cpu =3D cpu_of(rq);
>> > > > +
>> > > > +     if (!sched_asym_cpucap_active())
>> > > > +             return false;
>> > > > +
>> > > > +     if (arch_scale_cpu_capacity(cpu) !=3D p->max_allowed_capaci=
ty &&
>> > > > +         !task_fits_cpu(p, cpu))
>> > > > +             return true;
>> > > > +
>> > > > +     return false;
>> > > > +}
>> > >
>> > > Ah, this is misfit stuff=2E But doesn't this wholly duplicate the t=
he
>> > > existing misfit thing?
>> >
>> > It's faster than the current misfit because it doesn't need to wait
>> > for a periodic load balance and it prevents cpu from being set to
>> > overutilized=2E We might even consider that the one in periodic load
>> > balance would be not needed anymore but we are not yet there
>>
>> The only 'problem' is that we're building a new CONFIG_HZ dependency
>> again=2E Because now people who run HZ=3D1000 will get more frequent
>> balancing over those that run HZ=3D100 and we're back at that game=2E
>>
>> That is, I thought we wanted to remove things from the tick=2E We spoke
>> about moving load-balance softirq trigger into a (hr)timer as well=2E
>
>Qais raised this while we were discussing moving arm64 to HZ=3D1000 by de=
fault=2E

I still have to review Vincent patches, but yes the check is important and=
 I managed to drop the need for overutilized with push lb=2E

I have these patches by the way to decouple from CONFIG_HZ=2E I think I fo=
und some bugs against hotplug, but if I get feedback it is sensible I can p=
ost v2 with fixes so that we are forever consistent ;-)

<https://lore=2Ekernel=2Eorg/all/20260517040740=2E444729-1-qyousef@layalin=
a=2Eio/>


--
Qais Yousef
