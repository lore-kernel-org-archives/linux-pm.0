Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797341269;
	b=3DpID+VTd5JkV/OMA6Memu0/0XldJc5WZg7i1ORWGq66ywG1z0KDCXNWNSp1x84upF07
	 AQwh7c9zkVlKN3rDVrnLtsvioUiU20mJHCYKHNlE458UtI/oSvstoevAAeqA5vVY+iSp7
	 WasWTOBc2+tylY26jBcIa8Fwa5IZuLORE3AYw/CzZULloU/FhksaV66mycYUaL1o2gxxn
	 ablIMHjtFA3qcO3kDROHOx2C6l1c2xfz7XtIMUYcAnSJh5BwSuc+Jx5YxOnW7P1jSx4mR
	 DLFyBNZGGva2aV/Pf9SsQ1a9T/QbmO2IcriTxmpoJncxh+xjT2Yzw7Oi5wOl2NqZxkg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341269;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=JEy77K9udKbqH7f3RmDD7X7vFOH5xuUgT98f+ISZCHM=;
	b=t++fY3xtsUWXk3WAZ0x8QiCJmY/wVphZvOhAXEuD9I+08TB2u+MXxWjvJGQ5hKtqRLE/
	 E6f7s0mfoHstL5GzPu+qq4AuxMSGsnVNRRYYKqmrWVNP1scLoSCYCjpHwjb8LzrO0Uk+H
	 Kjc78ebZi+9I27jbPr9bqT0hCgZUvtR8QHe4VaAR6z31/VxJuLxqeFlqL0B0Lm+qVIS7G
	 7I1+YO5JXPNhg7OB4tTyAscgWX8ITw3olX+uTZK1dJk/1HbZvD3UfMZt/S749PmF1Yffz
	 TfDte3qAUsrzzS2dJO6Gtv3ENzEM+z1PoSrAyJSZpeGUj1mFbgdfOVwfhBf01pzMjHw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=omnnVNEm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDA35606A6A0
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 13:27:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDA35606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=omnnVNEm
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6c8208ceb8dso734988a12.1
        for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 05:27:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797341267; cv=none;
        d=google.com; s=arc-20260327;
        b=kzm7YrtOXH/oXoIyW7ZIlpXRRxWyYrq0xP2tOCuUKRlu641EFQfyYoNf3rwpHQy+6C
         PQpiauamAEconxpmcIh+jkBnfrAHz3rtoFTAZpMEI9iS6i5KEf4V2/4J7gBy+/MbuHna
         WdSYNax8VSwsHNd/XFCI/lIELSzfE5F3UcGLiX9OYT9PR6IWCFlg5kl40dafgfel0NWR
         D1ZoCEY2AlGJAYAw+Au6+SVWF0svPdV7i+dJFh0uZa129lA7iuulfLG4iVCi+kIraP+P
         +fpMvrjZ41bCT42uBT/WWv5DUBZ5aHuggDA93WobX3Gzn0OI6KU7/l86QuF8Fk5cG7ZD
         Q8DQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=JEy77K9udKbqH7f3RmDD7X7vFOH5xuUgT98f+ISZCHM=;
        fh=mQovLge4IvtPQn4v5DjoYdpS+vl5fLdPQi5iY4n/GDU=;
        b=VyeHhTWf5cxkvUF6204Df+OTnlO4+pZ8v03duveF6BQFAD0FU85NOH3dJTVMcEe3qZ
         6Xzbzxq+7oR3CVnj0xCyhs3X0LUibYIlZzZd4auCYdI36Lzwot7GphDFbbBmHkncYYbV
         vBWOUYGHtXV2q5XnvlT8crfAY71COejf3izXp8JkP7OZULKOZ1DDQhhYzcZb2+VtPaIa
         yTx8/ZjlsEH2mvT7+XcgbYytrwiWpnl3gWgSv3wvfY8nVw8PMAB5dQflzLTfVeIvyh8L
         g1cNL6SUh0rhQjhsluCrzUi4kjlhplARozVvUSaO3rt3X+yRPfPe11sFJIswJV96DO69
         5DNg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797341267; x=1797946067; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JEy77K9udKbqH7f3RmDD7X7vFOH5xuUgT98f+ISZCHM=;
        b=omnnVNEmAJ5NQfyKV+sUIupHMm3iD7E51+SQ+zZGF+EigAy5i7vvt23QNEM4o/r/jD
         JHOoRW0cqqU3zGjYXiaCAe0nGESdxH6Uv+VGHOn6LyuAE/zY190bwvhE49yZKwAz/no/
         H3zO+TlL6r9bfJ1XwRXFoDI8ZQ8/nG/IVz+SWMTRW03P8qjz6i/TK8wVO1FTai7V8PoS
         DEP3ZUE2OtqqYZN9ChuwAnUsTF8iOR+X7O5PdFs5N+Hk9OmcEFg6IFpM3X/By7w1jg0m
         HquTLRexLn5u+2rQU12xFeA9ImvSdhRuHdKM8WzhK6gdlbwSjhZp/7R3OrfIhlidxhht
         5pYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797341267; x=1797946067;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=JEy77K9udKbqH7f3RmDD7X7vFOH5xuUgT98f+ISZCHM=;
        b=sg8hMvS/FruGUbWk+5Yadg8H4ZjNdlWd0e7wfV2jnVcF7eQBtbFmwoi5bVhLvfChQp
         PttGsmSlVyIu0So62pMTgONfzl4r9ynNn5ZjKuR5XBa3Qa6ug+a3kRc3eATZ63hkcV1f
         QyT5O5nkw2xVQXyvxLTwuyb8EDeCLZg3ps0TyzNunuzy1icUeCQsYhC4kCmsDrF+PdBM
         RTUMTFu9u3srkqMJ+vhQjWT2aXpxvyKY/Ax4fLdvu57hHwqPD3dJnl1vn7vIe5PPXADc
         J/CqhPzWfDKO3dvvxPyB6Ke27eD1NSz/IeH2dHUnTBBGmdzzO4X4qSGg+8vIUUVuQQB0
         dY0A==
X-Forwarded-Encrypted: i=1; AL+hErFmF9YT2AGWCy/dZlIkUzEosJshtBspPBgDXIegG8AAKE7qezFCcQRZiMf7IJUJ9Ff8N6ChVH/Aag==@vger.kernel.org
X-Gm-Message-State: AB4q+uFMMlyBYtn4d8ATRY8iKw4tDr2imgqBc0djQZ6qQwwvFGInsSpz
	7N1wbLqTys6cNblSnZdC+4Sd+B2Q1LmInRpNBtr6f2y1gSUnl446JT9s4s3ZVlPKSlDn0YU7Ci8
	h5IFY9yQDHyuzGZXX5fdA/ofAYHx7aEz5GbcEeZ/neg==
X-Gm-Gg: AZFdTZcSX+Jnymn+b+lR82urnxA75ZTK0MHQPkutP9kbVx8Op3aPapt8UEwFb+8vR1E
	P6nEaUgEPdTj3PowtUZWaz8gCWB64STR+ApKz6+celBOpMoDSbXsOT9kUL0MRk6n0oqASWN5unL
	i0gPlgdfjHXofsZ/zUkQ0/Z03hv0uIOS+zeb7QJABX2j9xiXx7wxY0EN/5LGEmFY/ecEnyH4tiK
	TypbMSACXsmryVfDxOM7YaXK5dlbZxON66+ETU1z4mRIvk09Fi4p/uiWe+BCZkTm2+NsjrNIySK
	x81vCDWRlG/xD953wQGSqsqElLtuTSdw0OIEd9RG5VfHEEHZSq6AnWKBBJqCcdZq9omLuV4B3N/
	NkbD6iHsU3VnoW9klqT0Cn4hnu7Jvdq+sYJ8mi86yx9r7CZ2REU4QJfabl7ApLqb4wfzf+/saKm
	f+URSkCU4vQpbBXQ==
X-Received: by 2002:a05:6402:cd83:10b0:6bc:df72:a4c3 with SMTP id
 4fb4d7f45d1cf-6c7fb25ec9amr1108986a12.43.1797341267112; Tue, 15 Dec 2026
 05:27:47 -0800 (PST)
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
 <20261211141119.1442608-16-vincent.guittot@linaro.org> <20261215113049.GJ1925483@noisy.programming.kicks-ass.net>
In-Reply-To: <20261215113049.GJ1925483@noisy.programming.kicks-ass.net>
From: Vincent Guittot <vincent.guittot@linaro.org>
Date: Tue, 15 Dec 2026 14:27:35 +0100
X-Gm-Features: Aa3M54ppKppf8gg4sAw70It5yREzT3MwO6TUyLKMdjr2eLsObzhfbSU9g7sKSos
Message-ID: <CAKfTPtAPbwNTaj-=LDq5Z2ALuFVNN+jkoDOwj+zUe4evcVqDDQ@mail.gmail.com>
Subject: Re: [PATCH 15/20 v4] sched/fair: Add force push task mechanism for fair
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

On Tue, 15 Dec 2026 at 12:30, Peter Zijlstra <peterz@infradead.org> wrote:
>
> On Fri, Dec 11, 2026 at 03:11:13PM +0100, Vincent Guittot wrote:
> > When a task is alone on the CPU, it stays on CPU and can't be pushed to
> > a better CPU. In this special case, we use the tick to check and push
> > the running task on a better CPU.
> >
> > Signed-off-by: Vincent Guittot <vincent.guittot@linaro.org>
> > ---
> >  kernel/sched/fair.c | 77 +++++++++++++++++++++++++++++++++++++++++++--
> >  1 file changed, 75 insertions(+), 2 deletions(-)
> >
> > diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
> > index 312594284855..9599645b8cb5 100644
> > --- a/kernel/sched/fair.c
> > +++ b/kernel/sched/fair.c
> > @@ -10284,6 +10284,77 @@ static inline void fair_queue_push_tasks(struct rq *rq)
> >       queue_balance_callback(rq, &per_cpu(fair_push_head, rq->cpu), fair_push_tasks);
> >  }
> >
> > +static int active_load_balance_cpu_stop(void *data);
> > +
> > +/*
> > + * See if the alone task running on the CPU should migrate on a better than
> > + * the local one.
> > + */
> > +static inline bool tick_push_task(struct task_struct *p, struct rq *rq, struct rq_flags *rf)
> > +     __must_hold(__rq_lockp(rq))
> > +{
> > +     int new_cpu, cpu = cpu_of(rq);
> > +
> > +     if (!sched_feat(PUSH_FAIR))
> > +             return false;
> > +
> > +     if (!rf)
> > +             return false;
> > +
> > +     if (WARN_ON(!p))
> > +             return false;
> > +
> > +     if (WARN_ON(!task_current_donor(rq, p)))
> > +             return false;
> > +
> > +     if (p->nr_cpus_allowed <= 1)
> > +             return false;
> > +
> > +     if (is_migration_disabled(p))
> > +             return false;
> > +
> > +     /* If there are several tasks, wait for being put back */
> > +     if ((rq->nr_running - cfs_h_nr_delayed(rq)) != 1)
> > +             return false;
> > +
> > +     if (!fair_check_pushable_task(rq, p))
> > +             return false;
>
> I are confused; __fair_check_pushable_task() way early in the series
> seems to already check most of what you checked above, no?

__fair_check_pushable_task() check the basic condition that prevent
from baing pushed during balance callback like being current, donor or
throttled. In the case of push during tick, the condition are not
exactly the same.

Then fair_check_pushable_task() check if it's worth trying to slect a
new cpu like beign a short eligible task or being a misfit task for
now

>
> In general; repeating this list of conditions seems like a bad thing.
