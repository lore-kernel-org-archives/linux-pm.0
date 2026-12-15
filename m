Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797340260;
	b=GYLQ59QaQ0yFcJRKchAPvvNe9wiWHthITT4qoUlBiJQX02kvVtqQgZTlpsUJVZabVenr
	 T8wScCJkuw4IRhKugX0wQg+23nqbWT2ugzj7aDqjQTV1B0YOhvFBnNeQ8qeNPmeGFBt0t
	 N/WuyevjtZAmMN68PWFJTVyZKU04+sqzvpTA+RDUyYeNSR+iFBXWVYNnnoCYaFe+zX9bm
	 d+jTSCYmxlMTMMFnzB87jUG+rTScXBOTJXoHTSuphlr+nTj3IkDkRXf+/lgfcDnMPlpkf
	 f0zyoyu28+qKFSqKTV/k8dzVRwHJrDVOZOID+48LVF+ejV4/wR6IsLMQclrEarRJtEQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797340260;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=vji7+6vV37TgUbH748O+IO30DsJ/zlTtDW8VQHZNU5I=;
	b=Je8XqnTLMRe+5x43ZFzlahEuy9meAHCMicAEZXGUzbQsUUhu90Xgh1+7XA4BhoBR91Db
	 W8/4ogDSsW9noPn8ujH61w2Ek2DGi7uvxEq49y6k28S/5bi9J1xUhNy2E5gpUfhFLvAav
	 JbT88DB6hTd/iCRfR3SV8FrtwQ5StJ2us8sxLGKLs7RgQarD0SdZF/FOwUabvBBmnWtFA
	 pL92S3NJ0DUXtWPshz0IX+92n+69TMyj6pHgBPIGgtrh8Xp8VHu7iyXN7nIl41BxduGF/
	 6Q7DD5OnygCTlStWh3/Kz1ktnk1qkTTnEogyB+oY8DFrkM5cQU4/X2TuWb2inlnpHRg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=hn2JceD7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19542606A31D
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 13:10:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19542606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=hn2JceD7
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6b8a2518f7cso710674a12.2
        for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 05:10:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797340258; cv=none;
        d=google.com; s=arc-20260327;
        b=MaQUK3lyufvkX7yyFIfcO+rkBEvZTGxbdyYUvoZLomejbDmFUqE3ZYh/KHJamaEXpo
         q90hNS/5ohpgzCDeVu+uBO9pXqxTO/4qdk483G8KI513KXzP5skEfEEvOJOTPpwqe6NL
         UGtLI6kLUb1ZxAyD7go1TgTwTvLqL7vwtc9DchmjnSRNgoZkl0tdOtfgqC3EL2zpPSPb
         /ws5EICbeMdfoPZC3NPHWpeA+oLyJPzJmjXiQv+cyG3cFjdpkRe4seUGXCJhjz4UK9YX
         TmKq1InimMUig0AdUed87KB2l8B+DgB8MS/EQYwNHxulGiaMRDyD+GtCyimp1XOi9yx3
         OGGA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=vji7+6vV37TgUbH748O+IO30DsJ/zlTtDW8VQHZNU5I=;
        fh=1zEyPEHcqbgBgcistGtPojxV1WMIqMx5qSfJGjgcL+w=;
        b=DUDXDE0Bpyn6gPTVruVFv7JEhRvPiDW1h6b6V1MgZ7pHQ91fhgeXIcutg13br76P0P
         IDNld9NMZLNTHHYngrAj66BLoMhvDBXTDlisjAfSfIyHt8D93Yn1TJ5lGXyfKriM+UKw
         iK8IErvk9zthHBgfFMcMgmKoZR/0Rdys4ZLljULdGU4zU2MLGUKSMH1EhIMCxj7SpwZm
         V1SIvCcr70F7CAXj0EpFJ7urtZtMYYk1MVi8ZsDQ3sksb3sZ31G/co6CLFbcRKnMs6+2
         Vn5ZpeHmFzotNkvjimVocCd6ca8nGg8+4tW2HT6+ZUV81Nu5As0nA2Y3nGyZDtyZIzG/
         d+NQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797340258; x=1797945058; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vji7+6vV37TgUbH748O+IO30DsJ/zlTtDW8VQHZNU5I=;
        b=hn2JceD7nCAomNBM2sJAGJElwJKty+GihyqFTWunjZCI2z4PTCsFeYhQbdTPx2gzoO
         1l3aN9Fm7SuQEhGKYlHB2zY64BoFzP1ni3+R/NO/qFhWjlbte+lNVN1qngU6z8tbHXuM
         6XVMjLfih6ch1d7PpVVLRn+izg0hBS4A8CEaUNYqdc5Klk7Th4xEK2lpSm/vA92aCVAq
         YaCHCAplQjscdcUDDZbZsBDPJQLuwMmXa3mX2EYYRj0uc+mQ0vCuwdeBkdMlEGdU13Iq
         yF/278cdbH2bNTX7alA96fSNKoBFjmYCDjQ2LM3zHTyAYmMWhMzTa9YB2yNj7UmZGAJH
         FGQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797340258; x=1797945058;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=vji7+6vV37TgUbH748O+IO30DsJ/zlTtDW8VQHZNU5I=;
        b=vpF4nzK0jMBNKtPP8SjzEfi7RNlBGKJaVun/KC29gSRJ8T+873mqubd12PO/8T7O2S
         pNnN1WYZNvoXyzkH3Ovkdzjbg6ZDOy+uTRyXvsiVwPa0TS12O7A4rbZ7kw/KcNpOOAE6
         50oZUCDy+A8Fxr6/lQHQRS8fcOphm99UQHoyoERKI82NW4C/1RUQb1q8PprSeZlfa+lE
         yFpettDD00plZCb+sEqiTdDPasBdgtTrwCc8N1HDH6hA3zGkiZwJkigUe4rVgfTcU768
         yV20JTED6+Vhj4FafCl0ikIgB7CExf4bzSeqeDZRJxUH5Rkl95vlig28JTGDcTUM7/vD
         RKTQ==
X-Forwarded-Encrypted: i=1; AL+hErGC4mjkYlKSKf7Yfk44sBFStKFihO/I9XwGynT9/cnuwmMWhNKqqsN8GGfeh3+ByKR0jLo5dYRAaQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHjQ9dQ128JbLsD6KbCywyC6krB+xPYgNtIPbcN/mR4/Ao/6+zg
	pKvrpvYxmGFq1vbtkG6qbpUnv/kVMxAx+AmAr02IpO7siA7gESiB12s4N/hMEb/D+lPUSFh8bI5
	J3eUy8DC+oFstiJMCR9FWzeYc67VQwcSw8lSXSnJEKg==
X-Gm-Gg: AZFdTZciD7kX/A7wsWCwnQEVbC6vUXjSrHOamoHbI/WCCF8Xzq9B+cnfnyOzarXtK/x
	r5Tj5XWKIRsfQrAPwzj0lniYiu/iOBZA9NJsS+cax83JUqyoVcqmZBzQ8NRl6pOsTxgxizbkKID
	lU01yJmnsFDmI5mqHGAIZcfgCYBYkPDXximablOn9UqAbKSsn20H6qMoKaKOTARz5nMuq5EAo2X
	fdTNptzKXM/qfd3RP9OFB+wFA40a767+0gPDMZvSfds5SinEp6A5CFH9nPlKrksv7+Wo3/0a1RM
	tRfjWIgKOCfTAlGQvIVSU/c0aMT7vKWI/5y8WS3rhCE4kNc+SF/2Ltu5vHfxAwLRgYfnfblXpS4
	SucPOk/GFcun19scQU16fOzNvsIHtbDdtEMq4K1fQ85KGBckifVNVNTe1qiwdOdE82uNuMRoagt
	M9b+3V/A4HjQT0pA==
X-Received: by 2002:a05:6402:4594:b0:6b6:eefc:ae7a with SMTP id
 4fb4d7f45d1cf-6c3c214d658mr5066617a12.4.1797340258371; Tue, 15 Dec 2026
 05:10:58 -0800 (PST)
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
 <20261211141119.1442608-12-vincent.guittot@linaro.org> <20261215111355.GC1925483@noisy.programming.kicks-ass.net>
In-Reply-To: <20261215111355.GC1925483@noisy.programming.kicks-ass.net>
From: Vincent Guittot <vincent.guittot@linaro.org>
Date: Tue, 15 Dec 2026 14:10:44 +0100
X-Gm-Features: Aa3M54r8mZkk75HniZjC0FXpIXDLAo1oXXejp17UdZGaPQEp1UTlXrLCZsqOeFg
Message-ID: <CAKfTPtDba_LTWPBSuE0LkvS=-BYqw=kgVnZtsT5J7impbbaqWA@mail.gmail.com>
Subject: Re: [PATCH 11/20 v4] sched/fair: Add push task mechanism for fair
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

On Tue, 15 Dec 2026 at 12:13, Peter Zijlstra <peterz@infradead.org> wrote:
>
> On Fri, Dec 11, 2026 at 03:11:09PM +0100, Vincent Guittot wrote:
>
> > +static inline bool  __check_pushable_fair_task(struct rq *rq, struct task_struct *p)
> > +{
> > +     if (!task_is_runnable(p))
> > +             return false;
> > +
> > +     if (p->nr_cpus_allowed <= 1)
> > +             return false;
> > +
> > +     if (is_migration_disabled(p))
> > +             return false;
> > +
> > +     if (task_is_blocked(p))
> > +             return false;
> > +
> > +     if (task_is_throttled(p))
> > +             return false;
> > +
> > +     if (task_current_donor(rq, p))
> > +             return false;
> > +
> > +     if (task_current(rq, p))
> > +             return false;
> > +
> > +     return true;
> > +}
>
> Still think something like so on top makes sense.

Yes, will add it

>
> --- a/kernel/sched/fair.c
> +++ b/kernel/sched/fair.c
> @@ -4675,7 +4675,8 @@ account_task_enqueue(struct rq *rq, stru
>
>         account_numa_enqueue(rq, p);
>         account_llc_enqueue(rq, p);
> -       list_add(&se->group_node, &rq->cfs_tasks);
> +       if (p->nr_cpus_allowed > 1)
> +               list_add(&se->group_node, &rq->cfs_tasks);
>  }
>
>  static void
> @@ -15568,7 +15569,7 @@ static void set_next_task_fair(struct rq
>                         set_protect_slice(cfs_rq, se);
>         }
>
> -       if (task_on_rq_queued(p)) {
> +       if (task_on_rq_queued(p) && !list_empty(&se->group_node)) {
>                 /*
>                  * Move the next running task to the front of the list, so our
>                  * cfs_tasks list becomes MRU one.
