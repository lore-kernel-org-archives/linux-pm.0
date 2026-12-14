Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797257531;
	b=GddZGcLJctTK0KuWe90zAVnpLWmUo8AHbRQGm1pwaDxGQe6PVl3Nj0eJ5oUNWcld9lR3
	 ap+vJFH4Cgg6NU/FbtW9nc72z/Wj9a3xeqFt+0+0OXUqXWl592jBG30X+Ofxl4OiZ0vco
	 DrfA2UfYno5HiGwroKoEf4U3UH3En7npnpaGpqt1c/NErTjp/k1RgGpWh+uykG7ewjsS0
	 nqARmx0n/u+VHVP2v6BuZfzZifSGjRQWU5gxFsCXehgokXy/rnPtGR4z+H+sEyayb3ThD
	 q5n/wQCQtpyOGjDIsNvhJSSoBppLZEAjovBNFN673jWwClX6U/Xpj06F5Q7L1EzmJ8Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797257531;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=v8EozZFtTMnxwINqBDneYK0jjcFiL5FD5yjOAoYwsOo=;
	b=m9D46k2znOnQz3m2Ir8E8ljWutwLAd+lTqjKtRg5wYyty7w0W8ixiRj4AMm6N+zbxDF7
	 9qx9Sphan83ZUyPiBMirvuSYUxvqFclwhNqP1I7kLLLcUno8vCHXMviJIKPCjLAeKP8Xo
	 GGzPTRsEij7yCIhDpqlmyseAIn6HKzMZuhbPRtYLLtCyr55wjdt2AN6n5X8zqpdiBMaXQ
	 V2El/3vnMbRiBJGjemE6palotXDY9gst1uRJBKXAeCf5RQhZKz9Jo2xZ7u7HjxgNmBrRY
	 6QKMjHe5Qj/CObrl0ts6utCxjJRqhwPt8QJbKQjQ70Wrzniv/9fm33bbnJRov65IotA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=SB5vfwAe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94D90606A339
	for <linux-pm@vger.kernel.org>; Mon, 14 Dec 2026 14:12:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94D90606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=SB5vfwAe
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6c2fa8129ccso3271601a12.3
        for <linux-pm@vger.kernel.org>; Mon, 14 Dec 2026 06:12:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797257529; cv=none;
        d=google.com; s=arc-20260327;
        b=DtsOwWMiAf5JbppuIwbanp1zgpJLeUKBwoeAHeCgBrQWujU2LgJn5UhwIwNFD+A5pg
         1z4E8gIyXTcig9vhwCEZro2PEmwNm2dp6ipzDyqSiydHjWB9pCN3GM1concDB3Yrqnp5
         PtSeytu061meGw/imkdUfChwr254nFiyhj0KIpM3vatYSq7KkcPVJ8yke7ilgnRMkzGT
         fjdx+jv2JtR3FpKPMglADQtUVr7qv2/5VQoesJ7f9CTQncDeeZRFZv7ZNEHiN2qA4sCM
         FWDhMBwlp9kn4YvKWZgpyyXiGpVe7JFutf8fmuxvdNviQKdqP1+QOw3ysZlzLLEAXwLD
         m83Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=v8EozZFtTMnxwINqBDneYK0jjcFiL5FD5yjOAoYwsOo=;
        fh=KLnmm3LqG+grxhG/i0OXTXAMenZqeO9X97ED6an4nDI=;
        b=oG93qH4aalFJssaMctjU9Wvw7JDPO9u4xpEIkcLX2dnQy8qVwLWKzVLfmmX11D0MAT
         BjlldF4GYnle64KgdB30UKN60c/IFcPN3QgXPqUuGd9cwO+BuSKoEzeiSG3Y6uuAmf0X
         WH0aZkjO9x/7PZaZJINSiIoDK6Tz4LMjsh4WIo3DmDsfehTrjT+wNthhKNjM3r7s0CJZ
         ZIBk/BCa4PLUf9iwHdbtU26Wh4IpNDsGZylGBG9HyUpHdc2Ck3yYHe+gfKS/I0w1npRm
         ixYcc99NJIqWMIL475cHqa9KO/Ae3uEH8jfb+JgHc+Li0s6G9jdB+iNevdneD8cDhG/+
         6gSQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797257529; x=1797862329; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v8EozZFtTMnxwINqBDneYK0jjcFiL5FD5yjOAoYwsOo=;
        b=SB5vfwAeUntLSDDPwYnPaesv4I088euwyDCBfKYLdvkkMuKjEAYFztyX6Lv7O2GHcB
         DtLXM8XbaF9/6mAXyj1+1aD2ed608+t3ikPSa/mqQg2b5w/0+NoAt1cKz23whz4vOng7
         5Pm6R3sYp8DLjNKjtBbfn2s+AVRwSAu4EUsvM/gNpLFDSfJZoH7RTpN/uJ/yz+nJRyLi
         pq8GVpbJPCKjJWUb7k34Ihn/lUqO9NgUxWNWDrNiZOqQb2FwYRJdJP2t8Q9NtMOsH2ud
         vRDjuyznKiZb1b6ZXpxPKxsotQ309FqtgAVvDkfc2OQV61CW3MVLjA4TlHppp/65rbQc
         GW9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797257529; x=1797862329;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=v8EozZFtTMnxwINqBDneYK0jjcFiL5FD5yjOAoYwsOo=;
        b=KDNoyap1gFBUSzBV43fGDklusBrotcd2E2xqM65KUpaLLkwoPrem8SZa1p+Rn6vGEX
         1XQ7PGb3GwRByXDwq5Ex+Kf6lr4ovgqUHe88Pr1UadS0goC2Mv2dc4eKbDhnX4799ctU
         J8zzBLvl/YflLAZTP9/nkDiTw41aWINfly02LrVcDHUWFhlzKTl8JG0Y4/6itMj7FA7o
         8EGXAIF5EtU6vQRjPOFT8FUkCq9a/a7Awn1hmllQIoCYJCP67NiuTAWKZh50TsHN8aDL
         A3utBoCMIrFBdXbVrsLIsK0SHbJ9qPqQiW/FxZVAC/Imf5bwvUcQ4czQ+gznRnT3urGZ
         WO5g==
X-Forwarded-Encrypted: i=1; AL+hErGXHt+A0SQA45OTToAASZ8ARH9I/k3PZWO2ELSW3SgHHZFdLnUDkz31hJzv5BeqHg1e7yAf1MLtFw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFovyz58XZ+p3/V3V4f0c44fRyCnk2CBE2D2z2ZjcxrSWpbeAUE
	u/bSirqx1s/nbD18gzXWITwelzDJM8CeYJaTcQDuopotqYjPp2y/ThIm/YTHAOi96lJDgnnpuVl
	HwukSOKjbmG7N/sJdPwZ+LTCmRRJmjXZyexBRBITv2A==
X-Gm-Gg: AZFdTZc4oIMt7P1K+KTvJ/hh8Oy8eQgcDF8Kcw3rX/rewmy82bX1jpOltXXeiU+LNV6
	N/EiTc9/1evvS4r9zSiMMgG4ShVPF5hGNrW3rBYJAlLaB4CHvXClvbzxGGcEEzS/TcJ6mHqm/W5
	gxSXLDQt8zP9KJLK0uKKhrZDqMpO13l67e8xzenSkZYGrXUC/HmAGzGyW+mD0yMDmMsE9TmXaY6
	KlAhDtTHmGhnhHhrbvyH/dJePUBGo4Wb6ZKcnFbXiYC2VG3IBARQiImBN5ckQsfdrNirPpU/0fT
	YtnTYYsBcbrXbuoW90n3LCmp1JnF9T6eoryIIAFygTe97wPlNQ3OhEg19P+5HR2BagU6gQO8B2g
	utuTNZ5wcRHYfuZx4Hnv98gU+yYc4mRXZMt8SooKFhaxLZZ5TxYsWucEm9+aaQMjY3ois7g==
X-Received: by 2002:a05:6402:210b:b0:6bc:786e:7cfb with SMTP id
 4fb4d7f45d1cf-6c36ce33cbdmr3411751a12.33.1797257528636; Mon, 14 Dec 2026
 06:12:08 -0800 (PST)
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
 <20261211141119.1442608-18-vincent.guittot@linaro.org> <e21b4201-5727-4f96-85e5-d7661ffbd78b@arm.com>
In-Reply-To: <e21b4201-5727-4f96-85e5-d7661ffbd78b@arm.com>
From: Vincent Guittot <vincent.guittot@linaro.org>
Date: Mon, 14 Dec 2026 15:11:55 +0100
X-Gm-Features: Aa3M54qmxKSqJwBOIWku1nhXSpcRT7k7dahZpmOQP9_wNN65GOxRFeptnnCZ9kI
Message-ID: <CAKfTPtA9sASa8Cp2dBkcER9Vu+Ptt+jafuoSSLWKH0f9XW1NpQ@mail.gmail.com>
Subject: Re: [PATCH 17/20 v4] energy model: Add a get previous state function
To: Lukasz Luba <lukasz.luba@arm.com>
Cc: qyousef@layalina.io, christian.loehle@arm.com, peterz@infradead.org, 
	kprateek.nayak@amd.com, sched-ext@lists.linux.dev, changwoo@igalia.com, 
	bsegall@google.com, rostedt@goodmis.org, dietmar.eggemann@arm.com, 
	arighi@nvidia.com, void@manifault.com, linux-pm@vger.kernel.org, 
	vschneid@redhat.com, mgorman@suse.de, mingo@redhat.com, 
	pierre.gondois@arm.com, sshegde@linux.ibm.com, kayracizmeci@gmail.com, 
	tim.c.chen@linux.intel.com, elif.topuz@arm.com, qiliang.yuan@linux.dev, 
	tj@kernel.org, linux-kernel@vger.kernel.org, rafael@kernel.org, 
	juri.lelli@redhat.com
Content-Type: text/plain; charset="UTF-8"

On Mon, 14 Dec 2026 at 13:48, Lukasz Luba <lukasz.luba@arm.com> wrote:
>
> Hi Vincent,
>
> On 12/11/26 14:11, Vincent Guittot wrote:
> > Instead of parsing the entire EM table everytime, add a function to get the
> > previous state.
> >
> > Will be used in the scheduler feec() function.
> >
> > Signed-off-by: Vincent Guittot <vincent.guittot@linaro.org>
> > Acked-by: Rafael J. Wysocki (Intel) <rafael@kernel.org>
> > ---
> >   include/linux/energy_model.h | 32 ++++++++++++++++++++++++++++++++
> >   1 file changed, 32 insertions(+)
> >
> > diff --git a/include/linux/energy_model.h b/include/linux/energy_model.h
> > index c909a8ba22e8..89cf109cbca6 100644
> > --- a/include/linux/energy_model.h
> > +++ b/include/linux/energy_model.h
> > @@ -224,6 +224,26 @@ em_pd_get_efficient_state(struct em_perf_state *table,
> >       return max_ps;
> >   }
> >
> > +static inline int
> > +em_pd_get_previous_state(struct em_perf_state *table,
> > +                      struct em_perf_domain *pd, int idx)
>
> Please generate the comment with description of these fields.
> We have that style for our API in the header.

Ok

>
> > +{
> > +     unsigned long pd_flags = pd->flags;
> > +     int min_ps = pd->min_perf_state;
> > +     struct em_perf_state *ps;
> > +     int i;
> > +
> > +     for (i = idx - 1; i >= min_ps; i--) {
> > +             ps = &table[i];
>
> This one is a bit dangerous, since we always use our
> internal stuff to avoid some mistakes in API.
>
> I would recommend to compare 'idx' with the 'pd->max_perf_state'
> before the loop, just to make sure...

Fair enough

>
> > +             if (pd_flags & EM_PERF_DOMAIN_SKIP_INEFFICIENCIES &&
> > +                 ps->flags & EM_PERF_STATE_INEFFICIENT)
> > +                     continue;
> > +             return i;
> > +     }
> > +
> > +     return -1;
>
> Hmm in the scheduler code we would check against 'i<0'
> error, so I would suggest to keep the style for this header
> and 'return -EINVAL;'

Ok

>
> > +}
> > +
> >   /**
> >    * em_cpu_energy() - Estimates the energy consumed by the CPUs of a
> >    *          performance domain
> > @@ -375,6 +395,18 @@ static inline struct em_perf_domain *em_pd_get(struct device *dev)
> >   {
> >       return NULL;
> >   }
> > +static inline int
> > +em_pd_get_efficient_state(struct em_perf_state *table,
> > +                       struct em_perf_domain *pd, unsigned long max_util)
> > +{
> > +     return 0;
> > +}
>
> That is odd, since 0 would the valid state for existing EM.
> Why we cannot return the -EINVAL ?

Yes probably

> Do you need this in fair.c even if there is no CONFIG_ENERGY_MODEL?

find_energy_efficient_cpu() ->
find_pd_cost()->em_pd_get_efficient_state();
em_pd_get_previous_state()
and find_energy_efficient_cpu() -> find_pd_cost() are always compiled
but behind the static key sched_energy_present

>
> > +static inline int
> > +em_pd_get_previous_state(struct em_perf_state *table,
> > +                      struct em_perf_domain *pd, int idx)
> > +{
> > +     return -1;
>
> I would prefer to align with other functions there, so:
> return -EINVAL

ok

> I can see you check 'if (i < 0)' so should be OK with this
> error code.
>
> Regards,
> Lukasz
