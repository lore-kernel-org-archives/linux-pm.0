Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797960697;
	b=ReZq2XJhyIOVPjLmxnjUDXX8kocbkFJ2Bcl2mgnMblOPeGKnyirgoXv26/WqtC7lnaGv
	 PKQSWpSjq47kLEpypvtR0AOp9GlDY8AmLTEYnoWSybfvLn44RzJVhUQkzWXEtej+/7GEu
	 W3TPj+EzfEvJiyJaPEJ+3+YLQ5I3fU7Lja3zGuWpNR7tWN6OIJ/IJklfZ3cBZw7ho7mZj
	 QJ5kx4vMWesEwGcu2I2GYBtMzVShsCcCQhUpTp351y5uy2Otzy8F4B4d9exOS80LF5jPL
	 S4OgT8qZ8SJ48QBZwwN/uVLEkZEVrL/wqW5XqCmoIi3R6l2lmIEfcP87J3krQv2xRyQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797960697;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=QbhPG9EILSkqisB8cnBKBbaFs/QKqw0n2oRMiHZLvl8=;
	b=AtwNjLHRxrl2cMz/sgCqoXzy3ufL5XrkNmX9E9eqvvE6a8gjj2uU5KYDBNhb/waS6GAb
	 61VAfnuBNfQCVdbWnqsa09ky8qLnvFPrxQK9Y7fwWNczi2CqAwX38fKYFOE6VtdnSoAN6
	 1U3qZw7rbRUG1rbX1aWIAlgsDl5t+cYP+kEAFcL3RKIbeD/w8w49BOotEY+vVGqm+mYhm
	 6Ejv7m9aneHmPpQgh4eWDIzsj7JEvNxSi6fUmVvtgwrjqjdo+ZQkZ7FMxnFB9qZbA7/FY
	 TPQgVOnxwvYyTEAYW6Pji7ekbg1FztS8TJBpTSsfkNXc9lZVJd6DpxjdTvTvfX+BCfw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=LcLagoEP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DD37606A338
	for <linux-pm@vger.kernel.org>; Tue, 22 Dec 2026 17:31:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DD37606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=LcLagoEP
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6baa6f27904so1176530a12.0
        for <linux-pm@vger.kernel.org>; Tue, 22 Dec 2026 09:31:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797960696; cv=none;
        d=google.com; s=arc-20260327;
        b=WVqF6X5ov4EPkMZXhpYLwUO66OZ8KF6ouefYbszFemGV1Ig3tM7xa8sgSZq7qABtgQ
         RTnVw5EQ+m99AN4FGM5Ixf5rZi4upuzCHMmZnEMjm8rbcl824Of1TFMfJeldlKUMmeXZ
         h5rOwRaPCckfzP/xXIL9Ec+BY/ATePSDW0yjVgJkEwHKB7VDhsYXzLYpudfiadObMwZr
         QC7BeYFJYx7mT3dg5YTdMaVLG2ts2V2CkS4VQPDgHKIOAjlkwdHMuqPJTVtyAWIvO491
         RCNLofNlG0lL+tzdYaAXyFjkdAryqcR5aboDFw6c/DH5g0Q/W/oPxjwXkgmO7ETvbvGO
         iJMw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=QbhPG9EILSkqisB8cnBKBbaFs/QKqw0n2oRMiHZLvl8=;
        fh=atELgo9cT/ZYyMVWPtWQYavT/eiqRHO1MwNT7pwy4Nk=;
        b=RgHVTElCCxQNxNZnRQ1Mw9h5Icj57awjrFn+zJrNM1AmLF/7QQXtM8P8DMfMEnFYY9
         Hwqb34Dw1Tr06H2U5o2MhYQCiZk3aJ20IAOmf/MgHEgJp38qwL/7a1lQWuYsSuCyrkJ0
         oxHfiUOhd40p7A3x2ogSc6v2ieDZqRZr2pK5nNFhjRr0C/b4ygWnoNkXe6gFx6KozO4t
         hY7BXBqU3e/UD3CCb/l52J1mo+J6S/jYMhDb+TxtU0uEmXWWy+BiK6QUpHobcDNb7iCO
         8XCS9y05JrPArBpxRtTxpSQGzIPEaz1pIPKP8EDG6ZIiHMy2SbQw1GIoZp8lTm49kokG
         NUHQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797960696; x=1798565496; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QbhPG9EILSkqisB8cnBKBbaFs/QKqw0n2oRMiHZLvl8=;
        b=LcLagoEPfUMxE7iz+BXD8zZd0ZC2Yn6lmWG/dUbZStxqdXGbJZnwh5pUCANA+vLxmO
         SJ1oXwya3wFnNCfHvTCjCMkrADZ/1avb6buD1OBXwrUqieVIaLWQ5VcbW+kszPx6OZrx
         B8wPz9Nb92/4LvLaSbcTlwKl4JRNjNQIiOwReI7H3983mdkq2aw2yQ2UGkjTmw+9MC79
         oVayf6KnfX8QVaV9OLzBBKyUfi9OEeKhvhzt5YtUpWtREofsafMSkEBFXgpu02flO0U6
         PBR4dMi7iwwJsRAll79H1evjOXW4VmV7UjEdwWsj3tx0bvZyT2zlP1Vb7lqcIPqoVlU4
         XSyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797960696; x=1798565496;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=QbhPG9EILSkqisB8cnBKBbaFs/QKqw0n2oRMiHZLvl8=;
        b=MnkDZpyiUCUzLZoYLXemgAXz915aVNSMB9mNlzjnZt7Jj5E/oBAub4UslBOC/2fxnK
         a7fTTITAGouXzQPXrY/0Cg33i22Hq9Q+ZgHBs3vU6GSmhxOt2spBQXTw2ZNm6WHT/S5/
         vqHqti6Ub4vYGlbiQ5hkb3eIGHKL/nbAU/VoLUJvCEXwZpSnKCbaGJS5FU9mExnl05gi
         vZM4U1+GnZlcivhKsohTPTxmD9B1HEwwhCmvUU8d+Yg2gpkuSHizDxxbyCQGQ4QTjP0p
         MQ/gxvWGKMYewZnUnir2pTTfSqNO2Pq+VUPy0EDFnzkNtn81TOUHxjeRG52b95VdzeNQ
         SjEw==
X-Forwarded-Encrypted: i=1; AL+hErEX9A1MbmQVyFDBuMU+FowRGNlotr5UeNaFvZXhj/syYaLeC9gNx3AUoFK68rAm/3WdODCzQ2IAjw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHAMfX/apcLJrZ9EfP/EGvyFxor1xpuQbi5IMfxt9lS7XwEp0iI
	PH2E3hfRinGBBjizbb/JSTnCEoPilCdr9z525IWL/tNBN2f56BA+pLUtrrX8+LxjDgFrwZYw3Lp
	CcS3wMpWCmNxhl+3B/ivtEKTWDqfi95fXtVz4rk/Bjw==
X-Gm-Gg: AZFdTZetpLIW8uNTXmren3YV5hxKpCOUSOMAxzWSaQoRbO21Rkf2fjLV/VJj5SSyLlt
	g86dvafYXFkRiLnpuYjk8PYPTgNjzxwK5DLl6ho+Mip2KtXI57J4iM6vvi/yn9siwDRz/lg/SYI
	xqkU9oNJhpffDqbZMx9qlsSt/OuUsx8Da7yvKXZKuIY8TMzVkjb5G28AL5+blMy030YruBFfz/7
	04mb7sSq/cY1UUW5iJ/vbbcRv28Ca+N1YDUfqueZe8GqlFuD6oeAuXRZh96qWzW1IjkVW/h1aWH
	4z5Ovu4+1cVvZLHP4ggEjh3GQbDXfmEdH121WGdicSMNSwyF47T9A0fsftt7vzcGrisGYrUnx+3
	+PVvRrUStA+LVNqFA8hG2+NdErXl4PHtq0qEOPItyX5PeEfHBdk9JyKUw9OXlCZM3v8bRSokc+0
	v7eFg0FHWP5a8j9jQ=
X-Received: by 2002:a05:6402:5111:b0:6c4:998c:5281 with SMTP id
 4fb4d7f45d1cf-6d2fed38241mr1785321a12.7.1797960695645; Tue, 22 Dec 2026
 09:31:35 -0800 (PST)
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
 <23499135-871f-40bf-a23e-ba79c2bddfce@arm.com> <CAKfTPtCWRDC2wFAcSqn9Wdf=k3EZ+mFry66nGKfqJPQhqih+-Q@mail.gmail.com>
 <790450a4-5f3e-4fe3-8b42-0eaba0cdcf47@arm.com>
In-Reply-To: <790450a4-5f3e-4fe3-8b42-0eaba0cdcf47@arm.com>
From: Vincent Guittot <vincent.guittot@linaro.org>
Date: Tue, 22 Dec 2026 18:31:23 +0100
X-Gm-Features: Aa3M54rwBgB00Ln44gsOqhJFQXiV3lK1UumJS86FQyaWwuv0kXKnJJMfja9oOmI
Message-ID: <CAKfTPtCkHa38A4dhMpHFnD-LUAzN3hFB2KmOxFGJNsGFmoW28Q@mail.gmail.com>
Subject: Re: [PATCH 00/20 v4] Improving latency of short slice tasks
To: Lukasz Luba <lukasz.luba@arm.com>
Cc: qyousef@layalina.io, christian.loehle@arm.com, sched-ext@lists.linux.dev, 
	changwoo@igalia.com, arighi@nvidia.com, tj@kernel.org, 
	linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	kprateek.nayak@amd.com, vschneid@redhat.com, mgorman@suse.de, 
	bsegall@google.com, rostedt@goodmis.org, dietmar.eggemann@arm.com, 
	juri.lelli@redhat.com, peterz@infradead.org, pierre.gondois@arm.com, 
	sshegde@linux.ibm.com, kayracizmeci@gmail.com, tim.c.chen@linux.intel.com, 
	elif.topuz@arm.com, qiliang.yuan@linux.dev, mingo@redhat.com, 
	rafael@kernel.org, void@manifault.com
Content-Type: text/plain; charset="UTF-8"

On Mon, 21 Dec 2026 at 18:57, Lukasz Luba <lukasz.luba@arm.com> wrote:
>
>
>
> On 12/21/26 17:21, Vincent Guittot wrote:
> > Hi Lukasz,
> >
> > On Fri, 18 Dec 2026 at 19:14, Lukasz Luba <lukasz.luba@arm.com> wrote:
> >>
> >> Hi Vincent,
> >>
>
>
> [snip]
>
> >>
> >>     * Mainline EEVDF already gave a large reduction in wakeup latency.
> >>       For the 4 threads, p95 fell from 2585 us at the default to
> >>       748 us at 500 us (-71%) and 380 us at 100 us (-85%).
> >
> > Yeah, setting the slice already helps improving latency
> >
> >>
> >>     * With the series, p95 for those threads fell a further 31% at
> >>       500 us (517 us) and 23% at 100 us (292 us) compared with
> >>       mainline at the same slice.
> >
> > Good to see further improvements with this patchset which should cover
> > more use cases
>
> Exactly what I was looking for.
>
> >
> >>
> >>     * The series had little effect on mean board power above idle
> >>       at matched slices. The difference from mainline was +0.2 mW
> >>       at 500 us and +1.7 mW at 100 us. On both kernels, shorter
> >
> > Thanks for testing the power
> >
> >
>
> No worries, I will get more of those soon-ish. You know the limitation:
> those power numbers are from 57 tasks of rt-app, which is quite
> artificial heavy floating point math computation, mainly in processor's
> registers w/o big impact on data caches and bigger context.
> My goal is also to check the migration cost in a more 'data' heavy
> workloads, since this side-effect +78% migrations worries me a bit.
>
> [snip]
>
>
> >>
> >> Looking at all 57 threads, the difference in migration counts between
> >> kernels was already visible at the default slice. These are mean
> >> sched_migrate_task counts per run and the A55 share of task runtime.
> >>
> >>                     Migrations/run          A55 runtime (%)
> >>     Slice (us)    mainline    series      mainline    series
> >>     ----------    --------   -------      --------    ------
> >>           2800      6721.1   11642.5          71.5      78.0
> >>            500      6817.5   11974.9          71.8      77.8
> >>            100      6686.9   11892.5          72.2      78.4
> >
> > The increase in migration can be explained (at least partly) by the
> > handling of several short tasks waking up on the same idle CPU. With
> > the patchset, a short slice task that doesn't run at wakeup because
> > another one wakes up on the same CPU will be migrated to a better CPU.
> >
>
> You are right, I went through that path suspecting those idle cpus and
> here are some test results.
>
> ------------------------------------
> Results are at 500 us slice
>
>
> Each row has all patches up to + including the one printed.
> (e.g. comparing 17/20 with 18/20 isolates the FEEC change.)
>
>    4 tasks   SensorService, CameraData, ispout_2 and DisplaySync.
>              Only these four requested a shorter slice.
>    All 57    All rt-app tasks, including the four above.
>    A55       Share of rt-app CPU time spent on the four A55 CPUs.
>    Power     avg board input power above idle, in mW.
>
>                      Wakeup p95 (us)
>    Through          4 tasks    All 57    Migr/run     A55     Power
>    -------          -------    ------    --------    -----    -----
>     06/20             800.0    1728.8      6871.8    72.4%    515.9
>     07/20             819.6    1723.6      6786.9    73.1%    507.0
>
>     17/20             814.5    1751.9      6666.6    72.9%    510.5
>     18/20             526.5    1624.8     11836.4    78.1%    513.6

The rework helps to improve wakeup p95

>
>     19/20             579.8    1624.4     11748.4    77.8%    520.9
>     20/20             487.7    1575.1     11835.2    78.1%    512.3

and taking into account slice further improve the p95

>
>
>
> I counted sched_migrate_task events for all 57 tasks. At 500 us,
> the number of wakeups was similar (37,025 vs 37,006 per run).
>
>    Migrations per run                17/20      18/20     Change
>    ------------------------------  -------    -------    -------
>    Between A55 CPUs                  457.5     3498.5    +3041.0
>    A55 to A76 or vice versa         6059.2     7344.6    +1285.4
>    Within an A76 pair                 33.5      827.0     +793.5
>    Between A76 pairs                 116.4      166.3      +49.9
>    Total                            6666.6    11836.4    +5169.8
>
>
> It loosk like we are mainly migrating inside the clusters,
> not that much cross cluster migrations.
> (we have 3 clusters: 4xA55, 2xA76, 2xA76).
>
> Here are compared 17/20 with 18/20 at each slice. The 2800 us row
> uses the default slice for all tasks.
>
>                 4 tasks p95 (us)     Migrations/run     Power (mW)
>    Slice (us)    17/20    18/20      17/20     18/20   17/20   18/20
>    ----------   ------   ------    -------   -------   -----   -----
>          2800   2873.2   2731.0     6805.7   11752.2   491.7   512.2
>           500    814.5    526.5     6666.6   11836.4   510.5   513.6
>           100    371.0    304.4     6856.9   11851.7   511.2   528.2
>
> The migration increase was present even at the default slice. At
> 500 us the power difference was small (+3.1 mW).
> The differences were larger:
> - at 100 us (+17.0 mW)
> - at the default slice (2800us) (+20.5 mW).
>
>
> So as you can see the power extra cost is very small, for these
> rt-app tasks. Although, in some other scenarios we might see a bit worse
> power. This would be an interesting trade-off because having
> e.g. ~800us wakeup at p95 vs. w/ v4 ~490us at p95 looks very
> attractive (w/ only < 1% power cost).
>
> Let me know if you have any particular experiment in mind.
> I will try to arrange it...

Thanks a lot for all those tests.
I'm preparing a new version that will fix a few more issues compared to v4
