Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797993892;
	b=ta/wOoxYBpEOSENxzVog7rbeK3scbZdi4XRt3K9aPDUG62trGIvzM7DiFj5Fnc0OWc7w
	 fUSvtIyCGEEDgZYAiDhPdj/Wzc59JQR7lZ/OXZyx1SMd3dBXWNele0SVGGlsMM4sJLYwa
	 IE8sBc0uDO+UPXmb1DXQROdHf7NSNTFGgQkVCf00aX+wG/u0T9EoZi7ZzWf3su853xXnM
	 T4yvsPn8WbHA3g+EnHW/Mg1gZzfGB3WjDdahYb1tRvpF8tES6+U6ABsVzGqYXNLlgmJTt
	 yTCrMZ6RR8M4R5m/LoFeRjrcp37bVHvDVFXZajyGIehRictAc8Y3XUdkdB3CGAAJ7Nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797993892;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=mkvpUWUTFnibxMMT10HLPyJfsaTma4qw4+gy466W1n0=;
	b=aIxlPirUuO+PiVqj7My4I46wksjRitAUnimXT4j7hKnLkpXVEOd2vPQMI2kuQamws497
	 KcyL+6O1F1fasa+9Nk0BNa5igrcOszOUDDTieHzGDAa5bI6Q7FRapbhPQRwDP9MH/wboO
	 il8OBep2HBz1w8+qL6iMWiBvtQkI+9MT6bpirkbaAinM1qRT6wIMz0leTjFxAs+apIiSB
	 gkupMPme26pMaKKm1m3WB/FgOJ+CTZSR2x1crM5KtPZ4JkTVK9QY0FVaLyRJmkgu+jV0o
	 dkX8UQ3Q1hMOV8LXhNy2vCbL3I83P+r8GS0aZuf4DRIGbrxz2IsAUHvNfPkWYSFZUjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b="SX/AoqyP";
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 805D6606A333
	for <linux-pm@vger.kernel.org>; Wed, 23 Dec 2026 02:44:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 805D6606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=SX/AoqyP
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-387486ad5abso2526978eec.0
        for <linux-pm@vger.kernel.org>; Tue, 22 Dec 2026 18:44:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797993890; x=1798598690; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mkvpUWUTFnibxMMT10HLPyJfsaTma4qw4+gy466W1n0=;
        b=SX/AoqyPeWNxQq4Wf/xlvdDLL35JkBuhyXPjDtQl9E6at/gumF18az9nWB6ljnJcty
         FUXdEdHqs2E1M0ApMj1/S1WNyrra9mlJoLxFTHhkimLGh3u911I+SZS56/L8toqPvalh
         2Pu8s2tcR7WgVVG4B+BP3El05UVBQHzeuNv0Q=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797993890; x=1798598690;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=mkvpUWUTFnibxMMT10HLPyJfsaTma4qw4+gy466W1n0=;
        b=f9O3Mj99aWWlyLae6wl4BPl/XMOtPs5lQF75PFaKNtB7lwyS8ygZV5ELDmXSGPhbu0
         tH+PTvaiaL9uU5NPKm+WmP2MtYx30GBRB+4OakT7tmLs60pHdhxvaoVaQrvSjmDcISDd
         nw0qr5t+b0GpQXZF6HvRlo0ykize5XNq+taNJeDLdIKGfP0pJa9cBw07BemWHpFR8fpn
         2/Ehl0zUhkXsSbLzwdGqxV31cVvW+GkhtyWEm6FpHd91Iq0aXSrZjWIcH219RK7p6CQM
         2ykq7xNgO8549Ie8hIlP3kDHkO36RPXwLKahnWoyGEHjQs38RrP1tMDU3Mr+wrNFVzr+
         oeTw==
X-Gm-Message-State: AB4q+uE96ovapGLqmujHwgaWzU0z2f/UD9TSKiCF5HUcCNeR6maeWOZc
	IuDueGhrrD/DGEYZlxH8We4mCTl2WO9CrIgetfSHiSkXDUB6wDamHuaOEGcJxJp5aw==
X-Gm-Gg: AZFdTZexGL/t5wM2bGQBxhr5OtJV8k+A7b2sx8Ly+qO1DGd0IE+HUxoSA1yKyZzND1R
	HQAH4FV7l14kDomAAyVuub8CLcNh05dAz6vWPgrU2iWNzWE+57IZcVXaviuMvGXXQW/WvpQhEDb
	qcJdg9vXjiSSMb40MQbbphltMsbDtWfOHGk6Sfwmyygsx2I4UKvgMp/MiHjsk6Ygj7MZ5ZGU8i1
	jPaYj1s4viUUZv1satgwISaCHtJcT0Zo7OGtmle36UKY/pSAKxkkf/8vmLdOUOoMXkmHczUbdpc
	mcRiRv856Jdgy7JdVArqbtkdWf7/4YIRUruKhJmFQPgJVuwza/qtKhDtn7kR5tGU2IWGAVzjU8I
	Njh9YyzgBfymx6IJCCQN+r/FvL9n58MBEX6eY9EWjRv5T+m1S0ENbUKANAZsNuQ8IrUD1VtQvG3
	sE9NMK0gdgOCFoTqQbwfUM77SbyWg1W2u+j8lBZgVizSHFJtiObH+iUBf+wcSEjn68L2Ro807Li
	I5OwUgaEJTrk1hhwaRdLRIqswmIXBlth6Q5GHFJ8vEivNQDnq3XlvnBYCraGFJRDwM6E2V6/XgS
	sh2oinUf6MXHM2ES97FbjLFgQGtR/4vqMWxxpKdFfTAvs6heHXCgtrAqGvg3Ciw5nzJ7aSO6GYi
	4JqUvjmkDTuwFPWG8caumf8pRpKHzF7E4EpkH
X-Received: by 2002:a05:7301:e8e:b0:374:ba43:ae2e with SMTP id 5a478bee46e88-38b277e6468mr6670809eec.14.1797993890449;
        Tue, 22 Dec 2026 18:44:50 -0800 (PST)
Received: from localhost ([2a00:79e0:2e7c:8:d16c:2aff:53c7:8949])
        by smtp.gmail.com with UTF8SMTPSA id 5a478bee46e88-38a9a300b51sm37889134eec.8.2026.12.22.18.44.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 18:44:49 -0800 (PST)
Date: Tue, 22 Dec 2026 18:44:47 -0800
From: Brian Norris <briannorris@chromium.org>
To: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Cc: Linux PM <linux-pm@vger.kernel.org>,
	Linux Driver Core Development <driver-core@lists.linux.dev>,
	Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Subject: Re: [PATCH v1] PM: runtime: Check refcount value in
 pm_runtime_release_supplier()
Message-ID: <ays1n2e-6Psxl7HN@google.com>
References: <6056379.DvuYhMxLoT@rafael.j.wysocki>
 <axMWoYeF52j6xcP_@google.com>
 <CAJZ5v0j2iY_+6d-Pb+oL48BfbiAeXWEBdOhnWQ1_X9gSaAwWXA@mail.gmail.com>
 <axMntHtiGfqGBaoe@google.com>
 <CAJZ5v0jxNS2xx+Os2XfsQvGU-nc75zD2dwxVJefDY+g6QwOvcA@mail.gmail.com>
 <axrYGHBB5sDd983b@google.com>
 <CAJZ5v0gKe7cK=xg8dY8nxsm-VHeL1v-7JH+U4=j6LwCzbdQ6Sw@mail.gmail.com>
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
In-Reply-To: <CAJZ5v0gKe7cK=xg8dY8nxsm-VHeL1v-7JH+U4=j6LwCzbdQ6Sw@mail.gmail.com>

On Thu, Dec 17, 2026 at 09:16:09PM +0100, Rafael J. Wysocki (Intel) wrote:
> Hi Brian,
> 
> On Thu, Dec 10, 2026 at 5:49 PM Brian Norris <briannorris@chromium.org> wrote:
> >
> > Hi Rafael,
> >
> > On Mon, Dec 07, 2026 at 10:05:04PM +0100, Rafael J. Wysocki (Intel) wrote:
> > > On Fri, Dec 4, 2026 at 9:51 PM Brian Norris <briannorris@chromium.org> wrote:
> > > >
> > > > On Fri, Dec 04, 2026 at 09:19:25PM +0100, Rafael J. Wysocki (Intel) wrote:
> > > > > On Fri, Dec 4, 2026 at 8:38 PM Brian Norris <briannorris@chromium.org> wrote:
> > > > > > BTW, I still think all this rpm_active logic is very strange. We
> > > > > > shouldn't ever need to increase the rpm_active refcount larger than a
> > > > > > small handful (approximately on the scale of how many DL_FLAG_RPM_ACTIVE
> > > > > > links are created with the same consumer/supplier pair), but...
> > > > >
> > > > > True (I actually had to recall what the original problem addressed by it was).
> > > > >
> > > > > > ...we actually can dynamically increase rpm_active forever simply by
> > > > > > calling pm_runtime_set_active() repeatedly.
> > > > >
> > > > > If anyone does that, they will get what they deserve.
> > > >
> > > > Haha, maybe. Although it doesn't seem all that impossible today;
> > > > consider system suspend/resume for devices that never go through runtime
> > > > suspend (e.g., .../power/control == on) in drivers like
> > > > dwc3_pm_resume(). It forces a pm_runtime_set_active() on the resume
> > > > path. Now, suspend your system INT_MAX times (lol) and...
> > > >
> > > > That pattern is even sort of in the docs:
> > > > https://docs.kernel.org/power/runtime_pm.html#runtime-pm-and-system-sleep
> > >
> > > Yes, that was written before adding suppliers handling to
> > > __pm_runtime_set_status() which admittedly wasn't particularly well
> > > done.
> > >
> > > > I think there may be some other similar paths in smart-suspend, which
> > > > could potentially apply to lots of devices.
> > > >
> > > > > > This feels less like a refcount and more like a bandaid over poor code
> > > > > > structure.
> > > > >
> > > > > So in theory, __pm_runtime_set_status() could somehow avoid calling
> > > > > rpm_get_suppliers() if the current status of the device is RPM_ACTIVE,
> > > > > but I had not found a good way to ensure that it would not be racy, so
> > > > > I gave up.
> > > >
> > > > I didn't think too hard about that one, but I gotta believe it's
> > > > possible. Maybe I'll spend time looking at it and come to the same
> > > > conclusion :)
> > >
> > > When I look at it now, I'm not sure what the concern was TBH.
> > >
> > > Since __pm_runtime_set_status() increments disable_depth, the only
> > > thing it can legitimately race with is another instance of itself,
> > > which is not prevented from happening anyway.
> > >
> > > So if I'm not mistaken, it could check dev->power.runtime_status ==
> > > status right after checking dev->power.runtime_error ||
> > > dev->power.disable_depth and incrementing disable_depth, and jump from
> > > there to out_set if the status did not change.
> > >
> > > Note that the dev->power.runtime_status == status check is already
> > > done there before taking care of the parent, so the parent is
> > > reference-counted only if the status actually changes, unlike
> > > suppliers.
> >
> > I'm not confident in this area, but I think you're right about how one
> > could tweak __pm_runtime_set_status() to avoid unbounded refcounts. I'd
> > review/test such a change.
> 
> OK, I'll cut a patch for this, but not any time soon I'm afraid.
> 
> > But the more I look at rpm_active, the more I feel like device_link
> > creation has some very strange non-refcounting behavior outside just
> > set_status().
> >
> > For example, the following scenario is strange to me:
> >
> > 1) consumer is RPM_ACTIVE
> > 2) device_link_add() with DL_FLAG_PM_RUNTIME (but not
> >    DL_FLAG_RPM_ACTIVE)
> > 3) this leaves rpm_active 1 (no link-provided refcount); and so the
> >    supplier may still suspend (as long as stuff like
> >    'supplier_preactivated' doesn't prevent it)
> >
> > It seems like maybe the expectation is that such consumers should be
> > providing DL_FLAG_RPM_ACTIVE? But then, our favorite
> > .../power/control==on means many drivers may find themselves RPM_ACTIVE
> > even if they didn't initially plan for it.
> 
> This is based on the observation that if the consumer is already
> active when device_link_add() is called, it can live without the new
> supplier, so it may be fine for the supplier to stay suspended after
> the link creation.

"May be fine"? I don't really get that line of reasoning. Yes, that may
be true in some odd case, but I don't see why the existence of such a
case means that links should behave differently before and after the
next consumer-runtime-suspend.

> The caller of device_link_add() is supposed to
> know whether or not that is the case and use the flags accordingly.
> 
> I generally think that adding device links with DL_FLAG_PM_RUNTIME
> after enabling runtime PM for the consumers is risky, but then I don't
> see why it should not be possible at all.
> 
> > (Looking around, I see several drivers that add device links
> > post-probe() and post-pm_runtime_enable() -- in component_master_ops
> > .bind(), for example.)
> >
> > Currently, pm_runtime_set_active() provides a (possibly accidental) way
> > to paper over this. But with your proposed change, that would no longer
> > work.
> >
> > (I note that commit 70fb9a252317 ("driver core: Document limitation
> > related to DL_FLAG_RPM_ACTIVE") documents a somewhat-inverse limitation
> > and workaround. I find that excessively subtle too, to be honest...)
> 
> That piece of documentation is outdated AFAICS because of commit
> e0e398e20463 ("PM: runtime: Drop runtime PM references to supplier on
> link removal").

I don't think that's true. Commit e0e398e20463 only resolved a leak
issue when the link is fully deleted (kref from 1 to 0). But commit
70fb9a252317 was documenting the behavior when a link is "created" twice
but deleted once -- i.e., kref from 2 to 1, where __device_link_del() is
not actually called.

That said, I'm not sure how important this particular behavior is, even
if it's still very quirky.

> > I feel like:
> >
> > 1) we could do even better to turn rpm_active back to a 0/1 atomic_t;
> >    it'd only require patterns like the following in device_link_add():
> >
> >         if (flags & DL_FLAG_PM_RUNTIME && flags & DL_FLAG_RPM_ACTIVE) {
> >                 pm_runtime_get_sync(supplier);
> >
> >                 if (atomic_xchg(&link->rpm_active, 1))
> >                         pm_runtime_put(supplier);
> >         }
> >
> >    (That elides error handling, and needs to integrate with the rest of
> >    the function. But it demonstrates the concept.)
> >
> > 2) DL_FLAG_RPM_ACTIVE and DL_FLAG_PM_RUNTIME have somewhat unclear (or,
> >    difficult to use) meaning, and perhaps could be consolidated. See:
> >
> >    * PM_RUNTIME: If set, the runtime PM framework will use this link.
> >    * RPM_ACTIVE: Run pm_runtime_get_sync() on the supplier during link creation.
> >
> >    But it's really not obvious that "runtime PM will use the link" has
> >    some gaping caveats for already-RPM_ACTIVE consumers; and so it's not
> >    quite so obvious under what conditions DL_FLAG_RPM_ACTIVE is also
> >    needed.
> 
> So it should be obvious.

My point is that the docs don't make it obvious, nor does the API try to
handle the non-obvious gracefully. It sounds like your point is: "the
reader should know". I disagree.

> If your device is already active and you're adding a new runtime PM
> supplier for it at that point, you're doing something far from obvious
> and you need to be careful.

Is that actually documented anywhere? I don't see how a driver writer
should know that they should be so careful. (And in any case, I don't
think documenting extremely subtle behavior really helps here.)

Practice shows that many people need to (or accidentally choose to? is
there a difference?) add links after probe(), and that tends to mean
it's after pm_runtime_enable(). That also means that they are
immediately susceptible to these sorts of problems if they don't get the
flags right.

I like to believe that if we're adding knobs, and many people use those
knobs wrong, it's worth reconsidering how those knobs work.

I surveyed drivers (with AI assistance; I audited many of them) and
found that the following lines create non-DL_FLAG_RPM_ACTIVE links while
the consumer may be active (at a minimum, due to power/control==on;
others have this bug unconditionally):

    # as of next-20261221
    # 742bc5bf1c12 Add linux-next specific files for 20261221

    drivers/gpu/drm/amd/pm/swsmu/smu14/smu_v14_0_0_ppt.c:1828
    drivers/pci/quirks.c:5990
    drivers/thunderbolt/pci.c:116
    sound/soc/codecs/wcd938x.c:3361
    sound/soc/codecs/wcd938x.c:3368
    sound/soc/codecs/wcd938x.c:3375
    sound/soc/codecs/wcd937x.c:2867
    sound/soc/codecs/wcd937x.c:2874
    sound/soc/codecs/wcd937x.c:2881
    sound/soc/codecs/wcd939x.c:3355
    sound/soc/codecs/wcd939x.c:3362
    sound/soc/codecs/wcd939x.c:3369
    sound/soc/codecs/pm4125.c:1550
    sound/soc/codecs/pm4125.c:1558
    sound/soc/codecs/pm4125.c:1566
    drivers/iommu/mtk_iommu.c:1275
    drivers/media/pci/intel/ipu-bridge.c:852
    drivers/acpi/x86/lpss.c:575
    drivers/iommu/arm/arm-smmu/arm-smmu.c:1491
    drivers/pinctrl/core.c:1306 [*]

Looking at drivers/thunderbolt/pci.c -- that one's fun, because it looks
like y'all noticed the same problem in thunderbolt/acpi.c (commit
f3380cac0c0b ("thunderbolt: Runtime PM activate both ends of the device
link")) but not pci.c.

It's also both common and subtle with component_master_ops.bind()
patterns. Such patterns mean that even if the master component is
registered in probe() before pm_runtime_enable(), it *may* actually bind
afterward, when its sub-components are ready. That accounts for the
problems in most of sound/soc/ and probably some others.

Commit 07f4f97d7b4b ("vga_switcheroo: Use device link for HDA
controller") is the origin of the drivers/pci/quirks.c bug and clearly
demonstrates how non-obvious this is. By my estimate, we're just lucky
the GPU drivers in question (the suppliers) have long enough (5 second)
autosuspend delays that they don't break the consumers.

[*] pinctrl_link_add(); this is a bit of a strange corner to hit,
because it's *common* (but not required) to have an "init" or "default"
pinctrl state, and therefore attach to your pins pre-probe() (good). But
if you don't have these, and only attach to some other pinctrl supplier
later, you can hit this bug.

> >    We could derive this from the consumer runtime_status, instead of
> >    tracking it as an additional stateful/semi-refcounted link property.
> >    (Example reason: we should not allow an RPM_ACTIVE consumer to create
> >    a PM_RUNTIME link to a supplier without adding a usage_count to the
> >    supplier.)
> 
> I'm not convinced here.
> 
> If the consumer is RPM_ACTIVE already, why is the link needed at that
> point, actually?  The creator of the link needs to know the answer and
> that answer and what they need to do follows from that answer.

That seems like a strange question. Why would they be adding a
DL_FLAG_PM_RUNTIME link if they didn't expect runtime PM to respect it
(always; instead of today's "sometimes")?

I see many cases where the link is added "late" simply because that's
the earliest point they discovered it. And they intend to use it
immediately. Several cases (e.g., drivers/pci/quirks.c) even document
their clear intention to use the link, and yet they still overlooked
DL_FLAG_RPM_ACTIVE. (But, even fixing that is non-obvious -- commit
f3380cac0c0b shows you need to do more than just add
DL_FLAG_RPM_ACTIVE.)

> >    This isn't trivial to do, as it would be a noticeable change in
> >    behavior. But IMO it would still be good to simplify device link
> >    handling; avoid major differences for links vs parents; and avoid
> >    quirks like commit 70fb9a252317's.
> >
> > Sorry if that's too much text.
> 
> No worries.
> 
> Anyway, I wouldn't touch device_link_add() unless totally unavoidable.

I agree it's a risky area. Maybe not even a priority. I'm not even sure
yet what the best solution would be for some of this. But I'm quite sure
the subtlety is hiding a number of bugs.

Brian
