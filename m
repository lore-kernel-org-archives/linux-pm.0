Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921378;
	b=xY3OZXNIEVTHf5Wce8czeRj9agu7sLJqFq9ACcIPkjoRyn//m/JhvyMmYzBHmEQmRVfL
	 w1t+5udW7IJn5Z0ROMjLOMYE+cJ6pyCqoqce0aXUbTJ5uvS/SllRfea/6b9IFzccGTlmN
	 M8Pa7sHYgNIeyPnlEsuHk4IN1vh5xJjGFxqFaGOzjTew6WQEQVLhT9Lb/9lEv9QRHJg7+
	 EtECka/FK86d1snKC5+eXZHbh2M+Wb0YUFpNCK497WOP07VUl7D3uP8Fffw/BLoXeadm1
	 11Gl0HqUVTGbNaQxzywxhpP4drg8sHoUAtlQYA6pW/8kPfhpuyRQpiIgLYSuLbWaQBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921378;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=9vHvjAy8ftPpQEw3H1lxcfHvUSpWxeTw5ZzwFdgomuI=;
	b=qcIEiilP59uQ4vuZCkCCoT6gGy2Y/tzD/uAocarkgk7KhdIySoaUVy58v2SXGVOX+rEo
	 VAfgVu0U2IAreZ33pUuJ935EqFS92fF6aZ79J+RewFOcJm3fD9q3MuLJTLdhd8fozqAZl
	 pDohFOLKkz8szM0eBy+oCMkDiQV5KgrXAfFZzFxksN1tjv78JRHvh16ya6b9yzgvIVXK0
	 HIjvutW2S305zFUHV71MX7EHlAtZ679JapqjnCh5/D7bGoMnh42NA9i3L6/gawjHDPEJ3
	 ZdZpTGGTaiklvDKMgl55TPekqFCjxN8hw143Oy4y+3NkOb7lXHxfJ1LIarNxASFaGhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=cQc3+wXn;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72471606A31A
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 16:49:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72471606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=cQc3+wXn
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-386bd881d39so4652219eec.1
        for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 08:49:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796921372; x=1797526172; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9vHvjAy8ftPpQEw3H1lxcfHvUSpWxeTw5ZzwFdgomuI=;
        b=cQc3+wXnPyAByIiwQAEucrrwEmg/8mh3fesbs1/wCXPweGpG3SrLLxTL4u1vUkBmjV
         oQbXfUZHU/jOVBVOWjdi/sjLW0rRhkAnkP5I9xYrHKc+Aelu8l2gWiEeQIQoJ+VWEmUE
         01r4ReTsjbaGxdrcbZQCIZ8Ze15Hdzg2VpfI8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796921372; x=1797526172;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=9vHvjAy8ftPpQEw3H1lxcfHvUSpWxeTw5ZzwFdgomuI=;
        b=fFVsaXWMYyXMzrpQd0cPFaqiHCydLRU96H2I8Rq0v6rbp1EpfOTZ+gyaUJ5ginty1q
         Ppz/jyZcAukVVKpDRkuorfvFUOH+bQEOcGjgnwLnUNG3RUmI6NrjWJIRN3OZOxzd//Is
         8wZHxIb+WK2rc7ZZGjR2/uwzDQFInWxRGc8Mbmp+sNm3bAHVCPWoenHTpFONLdLc+mFU
         Qu0bYm/p5fkBAyUfruaMCMCMwzis9jDwJINvD1b6b6s7JssXRO4BcPh+0MEXRzj8QHOe
         tjhTfYruf+QbM3fuZcIOfl7o76Q4rMQC6elPpTMXFDCVhZZzrMZmdop807fN6G+GRQ/J
         biUQ==
X-Gm-Message-State: AB4q+uFc2zccUsjzo9nOKPXTvwyPSeJSjs/5BOEswb42badBxnqMADHy
	8j3Z+1eQqQaDb1K9bwQUoQbW3BO7JhP+hQ921eXPgQwqPIiMWybpylKrMHWpZVK1Bk7CLa7eGwd
	F5bc=
X-Gm-Gg: AZFdTZdnk6WcWTbcYqN4HJmFaAti4oaGVxEf4k9OsLicq+H5MV35LkG31XA0L44ne6V
	VQV/oPwaxmH7bLveYF/cgR1XvM8J+1HVWEEIoDvJiceS5GwnV4oMVXa7IfEbQVSgE/xT3nYz+N+
	P0ePWzME9zqMt+uJVXFnDaMK030ka94UEpsE+M0e4U25YOIb41NVKiyKQVrzzXa33g7GxaNG/W5
	/nQ5anOt0PyDk6SsMKjfTqGRNh0t7E8XFmAcrT7+uxqEV7LUq1aov/WEz8W/wF2DAwD5a2WxSb2
	zTDFfJa2w/xJJRP0L+2ehiukHzXc1vXD3LnH6gl/8yP2sqnMaqH2aA8e6gVOyV28PfZ9ow28nGZ
	3iq74mhnI7j29irrpqQXAl4cCWHZn7T6mOR9ME/Uyho8wCZ3dtb7EAYCkSg1bTWVj/EblD2Rxsq
	T7aSR5T+pK54RKi8+jEyjMcJWu/fYMaTUHogMdz+Lpj8zeVJiVTxHw7ZQpJccS9UQc3Ru+zarfD
	LWB74IxcyWUIszP0WaCg4kZFeWOgL6mZdcA8U0r5BstItPTGaXDgZ1DP3EuWv5+/NJI8laTU9/v
	brrZUJDKPCWgaM6kaL9TdQePqXJvLgJWqiWlUeSTq9KsF3BJjwyIfFr80dKgTXlKVGmU
X-Received: by 2002:a05:693c:415c:20b0:387:48df:e851 with SMTP id 5a478bee46e88-389bc5cd73bmr6823685eec.36.1796921372419;
        Thu, 10 Dec 2026 08:49:32 -0800 (PST)
Received: from localhost ([2a00:79e0:2e7c:8:c8ed:69ee:64bd:cb1])
        by smtp.gmail.com with UTF8SMTPSA id 5a478bee46e88-389bef2620dsm21134779eec.6.2026.12.10.08.49.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 08:49:31 -0800 (PST)
Date: Thu, 10 Dec 2026 08:49:28 -0800
From: Brian Norris <briannorris@chromium.org>
To: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Cc: Linux PM <linux-pm@vger.kernel.org>,
	Linux Driver Core Development <driver-core@lists.linux.dev>,
	Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Subject: Re: [PATCH v1] PM: runtime: Check refcount value in
 pm_runtime_release_supplier()
Message-ID: <axrYGHBB5sDd983b@google.com>
References: <6056379.DvuYhMxLoT@rafael.j.wysocki>
 <axMWoYeF52j6xcP_@google.com>
 <CAJZ5v0j2iY_+6d-Pb+oL48BfbiAeXWEBdOhnWQ1_X9gSaAwWXA@mail.gmail.com>
 <axMntHtiGfqGBaoe@google.com>
 <CAJZ5v0jxNS2xx+Os2XfsQvGU-nc75zD2dwxVJefDY+g6QwOvcA@mail.gmail.com>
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
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAJZ5v0jxNS2xx+Os2XfsQvGU-nc75zD2dwxVJefDY+g6QwOvcA@mail.gmail.com>

Hi Rafael,

On Mon, Dec 07, 2026 at 10:05:04PM +0100, Rafael J. Wysocki (Intel) wrote:
> On Fri, Dec 4, 2026 at 9:51 PM Brian Norris <briannorris@chromium.org> wrote:
> >
> > On Fri, Dec 04, 2026 at 09:19:25PM +0100, Rafael J. Wysocki (Intel) wrote:
> > > On Fri, Dec 4, 2026 at 8:38 PM Brian Norris <briannorris@chromium.org> wrote:
> > > > BTW, I still think all this rpm_active logic is very strange. We
> > > > shouldn't ever need to increase the rpm_active refcount larger than a
> > > > small handful (approximately on the scale of how many DL_FLAG_RPM_ACTIVE
> > > > links are created with the same consumer/supplier pair), but...
> > >
> > > True (I actually had to recall what the original problem addressed by it was).
> > >
> > > > ...we actually can dynamically increase rpm_active forever simply by
> > > > calling pm_runtime_set_active() repeatedly.
> > >
> > > If anyone does that, they will get what they deserve.
> >
> > Haha, maybe. Although it doesn't seem all that impossible today;
> > consider system suspend/resume for devices that never go through runtime
> > suspend (e.g., .../power/control == on) in drivers like
> > dwc3_pm_resume(). It forces a pm_runtime_set_active() on the resume
> > path. Now, suspend your system INT_MAX times (lol) and...
> >
> > That pattern is even sort of in the docs:
> > https://docs.kernel.org/power/runtime_pm.html#runtime-pm-and-system-sleep
> 
> Yes, that was written before adding suppliers handling to
> __pm_runtime_set_status() which admittedly wasn't particularly well
> done.
> 
> > I think there may be some other similar paths in smart-suspend, which
> > could potentially apply to lots of devices.
> >
> > > > This feels less like a refcount and more like a bandaid over poor code
> > > > structure.
> > >
> > > So in theory, __pm_runtime_set_status() could somehow avoid calling
> > > rpm_get_suppliers() if the current status of the device is RPM_ACTIVE,
> > > but I had not found a good way to ensure that it would not be racy, so
> > > I gave up.
> >
> > I didn't think too hard about that one, but I gotta believe it's
> > possible. Maybe I'll spend time looking at it and come to the same
> > conclusion :)
> 
> When I look at it now, I'm not sure what the concern was TBH.
> 
> Since __pm_runtime_set_status() increments disable_depth, the only
> thing it can legitimately race with is another instance of itself,
> which is not prevented from happening anyway.
> 
> So if I'm not mistaken, it could check dev->power.runtime_status ==
> status right after checking dev->power.runtime_error ||
> dev->power.disable_depth and incrementing disable_depth, and jump from
> there to out_set if the status did not change.
> 
> Note that the dev->power.runtime_status == status check is already
> done there before taking care of the parent, so the parent is
> reference-counted only if the status actually changes, unlike
> suppliers.

I'm not confident in this area, but I think you're right about how one
could tweak __pm_runtime_set_status() to avoid unbounded refcounts. I'd
review/test such a change.

But the more I look at rpm_active, the more I feel like device_link
creation has some very strange non-refcounting behavior outside just
set_status().

For example, the following scenario is strange to me:

1) consumer is RPM_ACTIVE
2) device_link_add() with DL_FLAG_PM_RUNTIME (but not
   DL_FLAG_RPM_ACTIVE)
3) this leaves rpm_active 1 (no link-provided refcount); and so the
   supplier may still suspend (as long as stuff like
   'supplier_preactivated' doesn't prevent it)

It seems like maybe the expectation is that such consumers should be
providing DL_FLAG_RPM_ACTIVE? But then, our favorite
.../power/control==on means many drivers may find themselves RPM_ACTIVE
even if they didn't initially plan for it.
(Looking around, I see several drivers that add device links
post-probe() and post-pm_runtime_enable() -- in component_master_ops
.bind(), for example.)

Currently, pm_runtime_set_active() provides a (possibly accidental) way
to paper over this. But with your proposed change, that would no longer
work.

(I note that commit 70fb9a252317 ("driver core: Document limitation
related to DL_FLAG_RPM_ACTIVE") documents a somewhat-inverse limitation
and workaround. I find that excessively subtle too, to be honest...)

I feel like:

1) we could do even better to turn rpm_active back to a 0/1 atomic_t;
   it'd only require patterns like the following in device_link_add():

	if (flags & DL_FLAG_PM_RUNTIME && flags & DL_FLAG_RPM_ACTIVE) {
		pm_runtime_get_sync(supplier);

		if (atomic_xchg(&link->rpm_active, 1))
			pm_runtime_put(supplier);
	}

   (That elides error handling, and needs to integrate with the rest of
   the function. But it demonstrates the concept.)

2) DL_FLAG_RPM_ACTIVE and DL_FLAG_PM_RUNTIME have somewhat unclear (or,
   difficult to use) meaning, and perhaps could be consolidated. See:

   * PM_RUNTIME: If set, the runtime PM framework will use this link.
   * RPM_ACTIVE: Run pm_runtime_get_sync() on the supplier during link creation.

   But it's really not obvious that "runtime PM will use the link" has
   some gaping caveats for already-RPM_ACTIVE consumers; and so it's not
   quite so obvious under what conditions DL_FLAG_RPM_ACTIVE is also
   needed.

   We could derive this from the consumer runtime_status, instead of
   tracking it as an additional stateful/semi-refcounted link property.
   (Example reason: we should not allow an RPM_ACTIVE consumer to create
   a PM_RUNTIME link to a supplier without adding a usage_count to the
   supplier.)

   This isn't trivial to do, as it would be a noticeable change in
   behavior. But IMO it would still be good to simplify device link
   handling; avoid major differences for links vs parents; and avoid
   quirks like commit 70fb9a252317's.

Sorry if that's too much text.

> > > OTOH, I'm now thinking that it might be better to combine
> > > __pm_runtime_set_status() with pm_runtime_enable(), so there would be
> > > two "stateful" variants of the latter, pm_runtime_enable_active() and
> > > pm_runtime_enable_suspended(), but then there needs to be a separate
> > > way to clear runtime_error (if set) and system suspend/resume enable
> > > and disable runtime PM.
> >
> > I'll admit, I'm not immediately seeing the value in this.
> 
> There would be fewer possible ways to mess up things in drivers.

Maybe. But balanced against:
1) expanding the API surface -- we're adding *more* ways to do things,
   instead of fewer (and we might not be able to remove the old ways)
2) the conversion cost (getting everybody to do the new / Right(TM)
   thing)

But I haven't thought about it too hard.

Brian
