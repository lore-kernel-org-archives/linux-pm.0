Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797341466;
	b=iAIT696vAUHSBpdiUsjoQqMCDsynnaH3ePakCWjMbBdvhtYS67nYOV4wyxzOnKi6g/o/
	 4ogkbkiK1VsXRdkPMeBoy34JR8h8vyL3ZdJzO6opHKulYFbFl0yNs/G7Q/rBCZ9U959FX
	 KRY4IK3VFi6hXLLlsiqC90K2e2ATwftlMqk9wwBC+L+9VMYUOHhKurcSoAfF3Of5gs2D9
	 I4QQRLGpNB5HhBsPfwU2djEfQHp7dQ/mrkoQ98IJ3LJB1TxDDNq3KlT64qNi3PzUYLV73
	 ze9/rcXkz+T+6kdK3mFmHfx7p0yXQ4taz6rscCQbAuFxW0fAyzEBU6yqX0ThEUqqZPw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341466;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=07GiIK4rmR5VD0ZpzxmEx05XKGMYrmFAasRdkyUBWjQ=;
	b=GwkY1tCfHDBh9RpsXGavdKoz58S35FYhD6joIsUjgM77JI7X+8Vtvr23oxt8G3NdunTf
	 8ZAIPebd8u4CEGHCC47qvcSjfPCQSK/OBosZQxYCKIAVVaos6FbpuKl6BEBZ3D2TGqeMj
	 z7Rngj/zmbS1i2jlxfRYpVbWDbuQ2YY6WfEBsRLuc5Wb+is/5I9b9z5YW13H47oN9b9yj
	 mcYiDDe9imrqndr/MXOkJuwRlpBCSY0B/QEgPCvwb3fB9UWQHDPIOAeiFdNa5gFre6uX+
	 wjC74Ff80M5sPOCPfvJbhpsWxSrAr0hBAj8ebv1zUVmUAezPa+wZMwUWAMglvhB/KVA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=CIkMbOGK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C329606A321
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 13:31:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C329606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=CIkMbOGK
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6b47c1a3c74so847019a12.3
        for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 05:31:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797341465; cv=none;
        d=google.com; s=arc-20260327;
        b=AXS5YOAc1EmbZJVjspRXAtAJwioV90voN2N1gZ1RUmwFTotzzU2rKLp2wcU8NK2n/p
         ACwoUx3tKZmXv642jB8e5BLDTBkmAjDf5OISuC11c85ShmcILuapMe/kDVlPBQSUdph6
         jUwRMXVl/6IvHZsiY9gmFeMSmysO/iiKHD9q0Zv9Fb4RXPR/qRlJfd8nbipGFf0YyAwg
         W0rbQ0RY7Oj0Gej9kvknitSim/UC1tz1HqACw9v6Eot+5VLdunyE/6mFVK2PNeJ7WAs7
         u/vfsKjM++B44wcMYKLl8GLJVMEkMsa9bTVbSURkk9O068wHt5WX+HGwANES+ZpjTIX0
         vxiw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=07GiIK4rmR5VD0ZpzxmEx05XKGMYrmFAasRdkyUBWjQ=;
        fh=51ElkmRTlzp2+0gWS8WcCqxcnMVSmIm2LTx5aZDXh2M=;
        b=Z4LbPsuUSWebxbab2YeyDAqxjWDzUN4nQtcxKIqlncPiC8R1fHBmt7rISJQI4aCfKh
         WOKmrNpl6uM6fUS1UqhALx0wbuwBwj/e71s6cwxQBONVuZke+ow8Fcy3CmWgm2VrNGyx
         SBxepHKBtjw7FQSOPBgYXHJVq9CcW5EE5ZtRJEgUbuVvxg32TdbKUT9bpZwU+zfrZGn0
         9Ki5VZBYN6z24LdSLyXkrRJ5ZBwqCiARCuAOz7n+Ect9d7wSxI84LV8Fyerf55MFjlqY
         NsVb4HeF2EJA3rgt8USeQ9KBfpu7lP6k9BPnpU7/ihFLQGG0l40wLAJGjx7T39GqBgRh
         NKVA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797341465; x=1797946265; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=07GiIK4rmR5VD0ZpzxmEx05XKGMYrmFAasRdkyUBWjQ=;
        b=CIkMbOGKbZhOA77pkg54Sd9EkX7wnEoBpYS0YsAljQQ9bAEn8lf6HhX63FYkzMszop
         zxTLbp8XFyB9/mQpKbCpjKqOifVNmZmybqx1RjBvzN7iRshOcmkcAglPeFdE9acW7nGj
         FSx/U31czDvFHy1WLmm3EQNNLJlsniHpfpm7uJY8Rs+IJdfD/RkhqCRU7ryk+zOtJizK
         v5MvK4Dpp4f5BUOJGkYV8Ivu/VLwTiL2IF8YNEs+9hQpnBml3hAHWpfB9yW4SKFkOWMT
         zrwELg0GQcq+o6InIh5uZbeIjXKr8ZIsqPZd6q2TjKWk2LnmX2XGT1XXQcHHUrILrK+8
         qpng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797341465; x=1797946265;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=07GiIK4rmR5VD0ZpzxmEx05XKGMYrmFAasRdkyUBWjQ=;
        b=h5M8NzGqM40ynLdF+HUYuUmPfC/1UpJPQxy+Ub2UU6PKaDCbr02aMPM/d0yqHxAkJP
         2isgYGobIGIH0PgoVNrUKscoGXCVRes/h13wfpex1067GiWBfUe16U/E8VpUky5XmFSF
         HuAGTpBhGjbIww3MSDMu46SGhV7YGP78VnZUtgWOdQaMY6ev7PbzL7RJS16jDVhbqgVF
         CLZWdtV+swL3eIKvzcBiX23I61DDx1SEADqVHSuvbTZa06CPY79yGKjECY9xkmzoAINZ
         3K/2x0U8IGt3CRGtpvspzbnVx87gYOUhzitYQhWYNQvyfbLbCEM/5AiyZWtfGPjuFABM
         84eQ==
X-Forwarded-Encrypted: i=1; AL+hErGbrHZxaJt8vEHnlEfz/IjvC+HtrPed3IfLvVDRu+fn8mjbC5Pt0onczbg0BTQLfdFcX4gHhXC/dw==@vger.kernel.org
X-Gm-Message-State: AB4q+uF2lBGSkzKVVKtwX90ZontIJyt046H2Q5kjeZs8YB03jbGL5uFf
	+2BrFvviy2BgSpZfZ2SH9VLiXW1fBFrkSPrTNuKbuzBxI1UlTxRoBzybWhNKLFoYaARypf29v2d
	/lO1tuJLNuMZtu/1GRBbI6XdX1F+jXJfL2rIz1ugtmQ==
X-Gm-Gg: AZFdTZcohnBbAf+LBFgCm+9d5As7DJWWe1Qsuz3m3hrCsv6MqSftWyut+Tp1HOPqZHt
	5bosBKrMlA6dWW10K0TAa7WwM3Z0rucNMY3BRO59AzO4IpKUJK/Tt7Mryqd0q/MaaRiIMD/gMGL
	HOYl1Hu5FkMPVfyGBG8hpF3W4Iv8CtKHMngC08e78Ha2dIIJNgB/A3ysVGevw/6hWYLUo7EefVm
	gCTaoO7M7nZDqedCjE3uk3d8yBcjJSxK98/cBjP9MG6GWzrgFJ0orCLrzeiK5wBLdyR21SFNIpn
	K7/tSzeZazXDChcjQyDMX5uH9S7FEncELV1+vZcCSggdzomRXOmjiCPKwuBxHbXh/wZZRDrV/Ya
	KXEA+8CyI/eBL/wk3N+AQPZFW8DDZIjDecIIK6uUFuzhTwv4Wnkk+L/ef/SqR33ha4ceZpgtW3c
	Lu1X3+s8Tr3Y9R0X0=
X-Received: by 2002:a05:6402:42ca:b0:6bc:ab23:6fb0 with SMTP id
 4fb4d7f45d1cf-6c7f9ec1d1dmr1464505a12.11.1797341464285; Tue, 15 Dec 2026
 05:31:04 -0800 (PST)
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
 <20261211141119.1442608-17-vincent.guittot@linaro.org> <20261215124419.GA2160990@noisy.programming.kicks-ass.net>
In-Reply-To: <20261215124419.GA2160990@noisy.programming.kicks-ass.net>
From: Vincent Guittot <vincent.guittot@linaro.org>
Date: Tue, 15 Dec 2026 14:30:49 +0100
X-Gm-Features: Aa3M54qhuChX2yTUu49v6XWjctvpi5vpmgj5aMQ-aSsxqsC0Zv-cf78rCev-lO4
Message-ID: <CAKfTPtB9xinMP+0EZEcKVDbt9m7u6Ge+q79Fvpi1pzcjs5OK7w@mail.gmail.com>
Subject: Re: [PATCH 16/20 v4] sched/eevdf: Try to push misfit task on a better CPU
To: Peter Zijlstra <peterz@infradead.org>
Cc: mingo@redhat.com, juri.lelli@redhat.com, dietmar.eggemann@arm.com, 
	rostedt@goodmis.org, bsegall@google.com, mgorman@suse.de, vschneid@redhat.com, 
	kprateek.nayak@amd.com, linux-kernel@vger.kernel.org, lukasz.luba@arm.com, 
	rafael@kernel.org, linux-pm@vger.kernel.org, tj@kernel.org, 
	void@manifault.com, arighi@nvidia.com, changwoo@igalia.com, 
	sched-ext@lists.linux.dev, qyousef@layalina.io, christian.loehle@arm.com, 
	pierre.gondois@arm.com, sshegde@linux.ibm.com, kayracizmeci@gmail.com, 
	tim.c.chen@linux.intel.com, elif.topuz@arm.com, qiliang.yuan@linux.dev
Content-Type: text/plain; charset="UTF-8"

On Tue, 15 Dec 2026 at 13:44, Peter Zijlstra <peterz@infradead.org> wrote:
>
> On Fri, Dec 11, 2026 at 03:11:14PM +0100, Vincent Guittot wrote:
> > When a task is put back in the runnable list, we check if we should try to
> > push it on a better CPU, i.e. when fair is preempted by a higher class or
> > the task is preempted by another fair task.
> >
> > Signed-off-by: Vincent Guittot <vincent.guittot@linaro.org>
> > ---
> >  kernel/sched/fair.c | 17 +++++++++++++++++
> >  1 file changed, 17 insertions(+)
> >
> > diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
> > index 9599645b8cb5..1272226c7c3e 100644
> > --- a/kernel/sched/fair.c
> > +++ b/kernel/sched/fair.c
> > @@ -10180,11 +10180,28 @@ static inline bool check_pushable_short_task(struct rq *rq, struct task_struct *
> >       return false;
> >  }
> >
> > +static inline bool check_pushable_misfit_task(struct rq *rq, struct task_struct *p)
> > +{
> > +     int cpu = cpu_of(rq);
> > +
> > +     if (!sched_asym_cpucap_active())
> > +             return false;
> > +
> > +     if (arch_scale_cpu_capacity(cpu) != p->max_allowed_capacity &&
> > +         !task_fits_cpu(p, cpu))
> > +             return true;
> > +
> > +     return false;
> > +}
>
> Ah, this is misfit stuff. But doesn't this wholly duplicate the the
> existing misfit thing?

It's faster than the current misfit because it doesn't need to wait
for a periodic load balance and it prevents cpu from being set to
overutilized. We might even consider that the one in periodic load
balance would be not needed anymore but we are not yet there
