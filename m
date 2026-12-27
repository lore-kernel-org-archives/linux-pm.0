Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798393358;
	b=ZcyS7hXEx55l0LbGh+qfPlsniTzdHRRewX3jQipo8bbU44s14rRscyIO80bkNLqoVStS
	 wuPBpP0pKZ9TSdXOREsXltlIYxsUXNX52USpAtCA6vvyCHOBi6HRj0hLekcXNHb7GMtf0
	 E0mLfh+xrTS/9+Nx+2qbVA26n0aC+FpX0xX3LaY6qDDJOrnQrhT/S+q05E8ObUnuQ7BXW
	 MJNlb+pZDTDWynmasgF9Ey7GsB6VgnQo6MU+K9q+dmamW2uGNqLTiPLQnmtTb9fQql6+7
	 mo40rmq1hWX2Ok74IsoRgcKcTZplCKoddAKwWfRxoPKQrdLFHBLGxGGdc/7h3MoHRLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798393358;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=p/18dfaUrp4ZLIuKPD25PYQ7M7P8SwL4tYSvDF1kZcU=;
	b=rvdq8fH84gOfrqqW+JWcNshLN1t/TTSGV0U3ACkDfwfUR7yCIHIj0Mg82Q23NfPgazqU
	 LqJLWxQofJZkyEPAsRWVsFhmwYxlqjF1tTKcXLcJKhSUFFdN/3VxLoxlSXx8FIS6V/znV
	 iaNh/9tGnCSFpcUhd9kOS5XqH5kDUmemmpQg5Ws0Kb3bVanJSBNqrR8GZQtTnS0D/vj1D
	 cM/R3TxOg8GgVzXoC5Ke1nGGnUXKm9QNSmu5AMnQGuKd9OvsnvGiqFI0F32s/Ci7Hcj4b
	 SKTUBn/jtBC+IGCyB7nOqUmLjAGhSnnPwj7MEPNSjhBPRTAwdmHiurkHGzZklGVj5eA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d4bngc1d;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF8A2606A31A
	for <linux-pm@vger.kernel.org>; Sun, 27 Dec 2026 17:42:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d4bngc1d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B65C1F000DC
	for <linux-pm@vger.kernel.org>; Sun, 27 Dec 2026 17:42:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798393358;
	bh=p/18dfaUrp4ZLIuKPD25PYQ7M7P8SwL4tYSvDF1kZcU=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=d4bngc1d17G3a8RXZhuvgjfuVisJFGnUTto41bBHAneUb288SfNmU3sjyJ/9UDrax
	 qUpe+q6+j4vf3BxAQIzFz6evn47YoquVblz75VZ/VqQaWPrvRb6CCEJD1Cn+1r+Ua+
	 Yfw21Aijpyqf/f83Z8o7wslRR4DT1efxu+SSlHkRinRxF7edeWyBAKcIVboJa6vqcD
	 NJsLd0itHGuD+MziSpnrlWCHFX9yiU+tyrNzpgnQdeZb4GDMlSplBKxTymY8DltC+N
	 vJDdO9btURe/bceYCeGEt9BwZHfPknti/zIqnpbrUbOjV9vrny59Dojqh/HRVf2EjE
	 UkvxUo/dBnPuw==
Received: by mail-lj1-f176.google.com with SMTP id 38308e7fff4ca-3bed8664bbcso38667061fa.1
        for <linux-pm@vger.kernel.org>; Sun, 27 Dec 2026 09:42:38 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFPa+C2ev9TeEnb1Zxu/Q3bn+sbfuIWS3ABeiSZTgAHuHFX3k4iXXvPZ+sVFC1ofJWuk7vvBJ1okw==@vger.kernel.org
X-Gm-Message-State: AB4q+uE2TiYd3rrks2vlCfd3t9yE9odxePfkmHKNWldLXb0/pfsJGNqw
	FAESwCuKcAGdxAMFNJMz1SRCg7+F0nwK264M6YaFR46sK0Yz/7uJe2XHGIBxzU13A7dRn8SE1aG
	zX26m2a5sZM66dQf0yykycJfdw9HH/jY=
X-Received: by 2002:a2e:bea6:0:b0:3ac:e25f:3082 with SMTP id
 38308e7fff4ca-3c254b1f629mr42987111fa.23.1798393356481; Sun, 27 Dec 2026
 09:42:36 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <6056379.DvuYhMxLoT@rafael.j.wysocki> <axMWoYeF52j6xcP_@google.com>
 <CAJZ5v0j2iY_+6d-Pb+oL48BfbiAeXWEBdOhnWQ1_X9gSaAwWXA@mail.gmail.com>
 <axMntHtiGfqGBaoe@google.com> <CAJZ5v0jxNS2xx+Os2XfsQvGU-nc75zD2dwxVJefDY+g6QwOvcA@mail.gmail.com>
 <axrYGHBB5sDd983b@google.com> <CAJZ5v0gKe7cK=xg8dY8nxsm-VHeL1v-7JH+U4=j6LwCzbdQ6Sw@mail.gmail.com>
 <ays1n2e-6Psxl7HN@google.com>
In-Reply-To: <ays1n2e-6Psxl7HN@google.com>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Sun, 27 Dec 2026 18:42:24 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0gVcVi_gnB8vbdwu6gX7Ge7A_OYceiWCpW3cSsNkOK3vQ@mail.gmail.com>
X-Gm-Features: Aa3M54p8BvacF8mWca8hhin4_RSJwy6GoqdKv02AYX7IQi-VX9ssZ8uRdpgvb8I
Message-ID: <CAJZ5v0gVcVi_gnB8vbdwu6gX7Ge7A_OYceiWCpW3cSsNkOK3vQ@mail.gmail.com>
Subject: Re: [PATCH v1] PM: runtime: Check refcount value in pm_runtime_release_supplier()
To: Brian Norris <briannorris@chromium.org>
Cc: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>, Linux PM <linux-pm@vger.kernel.org>, 
	Linux Driver Core Development <driver-core@lists.linux.dev>, Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 23, 2026 at 3:44=E2=80=AFAM Brian Norris <briannorris@chromium.=
org> wrote:
>
> On Thu, Dec 17, 2026 at 09:16:09PM +0100, Rafael J. Wysocki (Intel) wrote=
:
> > Hi Brian,
> >
> > On Thu, Dec 10, 2026 at 5:49=E2=80=AFPM Brian Norris <briannorris@chrom=
ium.org> wrote:
> > >
> > > Hi Rafael,
> > >
> > > On Mon, Dec 07, 2026 at 10:05:04PM +0100, Rafael J. Wysocki (Intel) w=
rote:
> > > > On Fri, Dec 4, 2026 at 9:51=E2=80=AFPM Brian Norris <briannorris@ch=
romium.org> wrote:
> > > > >
> > > > > On Fri, Dec 04, 2026 at 09:19:25PM +0100, Rafael J. Wysocki (Inte=
l) wrote:
> > > > > > On Fri, Dec 4, 2026 at 8:38=E2=80=AFPM Brian Norris <briannorri=
s@chromium.org> wrote:
> > > > > > > BTW, I still think all this rpm_active logic is very strange.=
 We
> > > > > > > shouldn't ever need to increase the rpm_active refcount large=
r than a
> > > > > > > small handful (approximately on the scale of how many DL_FLAG=
_RPM_ACTIVE
> > > > > > > links are created with the same consumer/supplier pair), but.=
..
> > > > > >
> > > > > > True (I actually had to recall what the original problem addres=
sed by it was).
> > > > > >
> > > > > > > ...we actually can dynamically increase rpm_active forever si=
mply by
> > > > > > > calling pm_runtime_set_active() repeatedly.
> > > > > >
> > > > > > If anyone does that, they will get what they deserve.
> > > > >
> > > > > Haha, maybe. Although it doesn't seem all that impossible today;
> > > > > consider system suspend/resume for devices that never go through =
runtime
> > > > > suspend (e.g., .../power/control =3D=3D on) in drivers like
> > > > > dwc3_pm_resume(). It forces a pm_runtime_set_active() on the resu=
me
> > > > > path. Now, suspend your system INT_MAX times (lol) and...
> > > > >
> > > > > That pattern is even sort of in the docs:
> > > > > https://docs.kernel.org/power/runtime_pm.html#runtime-pm-and-syst=
em-sleep
> > > >
> > > > Yes, that was written before adding suppliers handling to
> > > > __pm_runtime_set_status() which admittedly wasn't particularly well
> > > > done.
> > > >
> > > > > I think there may be some other similar paths in smart-suspend, w=
hich
> > > > > could potentially apply to lots of devices.
> > > > >
> > > > > > > This feels less like a refcount and more like a bandaid over =
poor code
> > > > > > > structure.
> > > > > >
> > > > > > So in theory, __pm_runtime_set_status() could somehow avoid cal=
ling
> > > > > > rpm_get_suppliers() if the current status of the device is RPM_=
ACTIVE,
> > > > > > but I had not found a good way to ensure that it would not be r=
acy, so
> > > > > > I gave up.
> > > > >
> > > > > I didn't think too hard about that one, but I gotta believe it's
> > > > > possible. Maybe I'll spend time looking at it and come to the sam=
e
> > > > > conclusion :)
> > > >
> > > > When I look at it now, I'm not sure what the concern was TBH.
> > > >
> > > > Since __pm_runtime_set_status() increments disable_depth, the only
> > > > thing it can legitimately race with is another instance of itself,
> > > > which is not prevented from happening anyway.
> > > >
> > > > So if I'm not mistaken, it could check dev->power.runtime_status =
=3D=3D
> > > > status right after checking dev->power.runtime_error ||
> > > > dev->power.disable_depth and incrementing disable_depth, and jump f=
rom
> > > > there to out_set if the status did not change.
> > > >
> > > > Note that the dev->power.runtime_status =3D=3D status check is alre=
ady
> > > > done there before taking care of the parent, so the parent is
> > > > reference-counted only if the status actually changes, unlike
> > > > suppliers.
> > >
> > > I'm not confident in this area, but I think you're right about how on=
e
> > > could tweak __pm_runtime_set_status() to avoid unbounded refcounts. I=
'd
> > > review/test such a change.
> >
> > OK, I'll cut a patch for this, but not any time soon I'm afraid.
> >
> > > But the more I look at rpm_active, the more I feel like device_link
> > > creation has some very strange non-refcounting behavior outside just
> > > set_status().
> > >
> > > For example, the following scenario is strange to me:
> > >
> > > 1) consumer is RPM_ACTIVE
> > > 2) device_link_add() with DL_FLAG_PM_RUNTIME (but not
> > >    DL_FLAG_RPM_ACTIVE)
> > > 3) this leaves rpm_active 1 (no link-provided refcount); and so the
> > >    supplier may still suspend (as long as stuff like
> > >    'supplier_preactivated' doesn't prevent it)
> > >
> > > It seems like maybe the expectation is that such consumers should be
> > > providing DL_FLAG_RPM_ACTIVE? But then, our favorite
> > > .../power/control=3D=3Don means many drivers may find themselves RPM_=
ACTIVE
> > > even if they didn't initially plan for it.
> >
> > This is based on the observation that if the consumer is already
> > active when device_link_add() is called, it can live without the new
> > supplier, so it may be fine for the supplier to stay suspended after
> > the link creation.
>
> "May be fine"?

Yes, from the device_link_add() perspective alone, it is not clear
whether or not the link should be "armed" for runtime PM immediately.

The rule is that, regardless of the runtime PM status of both the
consumer and the supplier and whether or not runtime PM is enabled for
them, device_link_add() needs to be told what to do with respect to
runtime PM.  It is actually quite straightforward IMV, although the
documentation could be improved.

> I don't really get that line of reasoning. Yes, that may
> be true in some odd case, but I don't see why the existence of such a
> case means that links should behave differently before and after the
> next consumer-runtime-suspend.
>
> > The caller of device_link_add() is supposed to
> > know whether or not that is the case and use the flags accordingly.
> >
> > I generally think that adding device links with DL_FLAG_PM_RUNTIME
> > after enabling runtime PM for the consumers is risky, but then I don't
> > see why it should not be possible at all.
> >
> > > (Looking around, I see several drivers that add device links
> > > post-probe() and post-pm_runtime_enable() -- in component_master_ops
> > > .bind(), for example.)
> > >
> > > Currently, pm_runtime_set_active() provides a (possibly accidental) w=
ay
> > > to paper over this. But with your proposed change, that would no long=
er
> > > work.
> > >
> > > (I note that commit 70fb9a252317 ("driver core: Document limitation
> > > related to DL_FLAG_RPM_ACTIVE") documents a somewhat-inverse limitati=
on
> > > and workaround. I find that excessively subtle too, to be honest...)
> >
> > That piece of documentation is outdated AFAICS because of commit
> > e0e398e20463 ("PM: runtime: Drop runtime PM references to supplier on
> > link removal").
>
> I don't think that's true.

You are right, but now I'm not sure why that was added to the
documentation at all.

It would have been sufficient to say something to the effect of
"runtime PM references associated with device links are not dropped by
device_link_del() so long as those links are still there after
device_link_del() returns".

> Commit e0e398e20463 only resolved a leak
> issue when the link is fully deleted (kref from 1 to 0). But commit
> 70fb9a252317 was documenting the behavior when a link is "created" twice
> but deleted once -- i.e., kref from 2 to 1, where __device_link_del() is
> not actually called.
>
> That said, I'm not sure how important this particular behavior is, even
> if it's still very quirky.
>
> > > I feel like:
> > >
> > > 1) we could do even better to turn rpm_active back to a 0/1 atomic_t;
> > >    it'd only require patterns like the following in device_link_add()=
:
> > >
> > >         if (flags & DL_FLAG_PM_RUNTIME && flags & DL_FLAG_RPM_ACTIVE)=
 {
> > >                 pm_runtime_get_sync(supplier);
> > >
> > >                 if (atomic_xchg(&link->rpm_active, 1))
> > >                         pm_runtime_put(supplier);
> > >         }
> > >
> > >    (That elides error handling, and needs to integrate with the rest =
of
> > >    the function. But it demonstrates the concept.)
> > >
> > > 2) DL_FLAG_RPM_ACTIVE and DL_FLAG_PM_RUNTIME have somewhat unclear (o=
r,
> > >    difficult to use) meaning, and perhaps could be consolidated. See:
> > >
> > >    * PM_RUNTIME: If set, the runtime PM framework will use this link.
> > >    * RPM_ACTIVE: Run pm_runtime_get_sync() on the supplier during lin=
k creation.
> > >
> > >    But it's really not obvious that "runtime PM will use the link" ha=
s
> > >    some gaping caveats for already-RPM_ACTIVE consumers; and so it's =
not
> > >    quite so obvious under what conditions DL_FLAG_RPM_ACTIVE is also
> > >    needed.
> >
> > So it should be obvious.
>
> My point is that the docs don't make it obvious, nor does the API try to
> handle the non-obvious gracefully. It sounds like your point is: "the
> reader should know". I disagree.

Then perhaps the way to go is to improve the documentation.  Or see below.

> > If your device is already active and you're adding a new runtime PM
> > supplier for it at that point, you're doing something far from obvious
> > and you need to be careful.
>
> Is that actually documented anywhere? I don't see how a driver writer
> should know that they should be so careful. (And in any case, I don't
> think documenting extremely subtle behavior really helps here.)
>
> Practice shows that many people need to (or accidentally choose to? is
> there a difference?) add links after probe(), and that tends to mean
> it's after pm_runtime_enable(). That also means that they are
> immediately susceptible to these sorts of problems if they don't get the
> flags right.
>
> I like to believe that if we're adding knobs, and many people use those
> knobs wrong, it's worth reconsidering how those knobs work.

I'm not sure I agree with the point that device_link_add() in
particular can figure out by itself what to do with respect to runtime
PM and always get it right.  If it can't do that, then it needs to be
told what to do by its callers.  So this is not about "adding knobs",
but about allowing the callers to express their needs, so to speak.

You seem to be arguing that some callers don't really know what they
need, which may be true, but then is it really a problem that can be
addressed through technical means?

> I surveyed drivers (with AI assistance; I audited many of them) and
> found that the following lines create non-DL_FLAG_RPM_ACTIVE links while
> the consumer may be active (at a minimum, due to power/control=3D=3Don;
> others have this bug unconditionally):
>
>     # as of next-20261221
>     # 742bc5bf1c12 Add linux-next specific files for 20261221
>
>     drivers/gpu/drm/amd/pm/swsmu/smu14/smu_v14_0_0_ppt.c:1828
>     drivers/pci/quirks.c:5990
>     drivers/thunderbolt/pci.c:116
>     sound/soc/codecs/wcd938x.c:3361
>     sound/soc/codecs/wcd938x.c:3368
>     sound/soc/codecs/wcd938x.c:3375
>     sound/soc/codecs/wcd937x.c:2867
>     sound/soc/codecs/wcd937x.c:2874
>     sound/soc/codecs/wcd937x.c:2881
>     sound/soc/codecs/wcd939x.c:3355
>     sound/soc/codecs/wcd939x.c:3362
>     sound/soc/codecs/wcd939x.c:3369
>     sound/soc/codecs/pm4125.c:1550
>     sound/soc/codecs/pm4125.c:1558
>     sound/soc/codecs/pm4125.c:1566
>     drivers/iommu/mtk_iommu.c:1275
>     drivers/media/pci/intel/ipu-bridge.c:852
>     drivers/acpi/x86/lpss.c:575
>     drivers/iommu/arm/arm-smmu/arm-smmu.c:1491
>     drivers/pinctrl/core.c:1306 [*]
>
> Looking at drivers/thunderbolt/pci.c -- that one's fun, because it looks
> like y'all noticed the same problem in thunderbolt/acpi.c (commit
> f3380cac0c0b ("thunderbolt: Runtime PM activate both ends of the device
> link")) but not pci.c.
>
> It's also both common and subtle with component_master_ops.bind()
> patterns. Such patterns mean that even if the master component is
> registered in probe() before pm_runtime_enable(), it *may* actually bind
> afterward, when its sub-components are ready. That accounts for the
> problems in most of sound/soc/ and probably some others.
>
> Commit 07f4f97d7b4b ("vga_switcheroo: Use device link for HDA
> controller") is the origin of the drivers/pci/quirks.c bug and clearly
> demonstrates how non-obvious this is. By my estimate, we're just lucky
> the GPU drivers in question (the suppliers) have long enough (5 second)
> autosuspend delays that they don't break the consumers.
>
> [*] pinctrl_link_add(); this is a bit of a strange corner to hit,
> because it's *common* (but not required) to have an "init" or "default"
> pinctrl state, and therefore attach to your pins pre-probe() (good). But
> if you don't have these, and only attach to some other pinctrl supplier
> later, you can hit this bug.

Where "this bug" is failing to pass DL_FLAG_RPM_ACTIVE to
device_link_add() if I get this right.

> > >    We could derive this from the consumer runtime_status, instead of
> > >    tracking it as an additional stateful/semi-refcounted link propert=
y.
> > >    (Example reason: we should not allow an RPM_ACTIVE consumer to cre=
ate
> > >    a PM_RUNTIME link to a supplier without adding a usage_count to th=
e
> > >    supplier.)
> >
> > I'm not convinced here.
> >
> > If the consumer is RPM_ACTIVE already, why is the link needed at that
> > point, actually?  The creator of the link needs to know the answer and
> > that answer and what they need to do follows from that answer.
>
> That seems like a strange question. Why would they be adding a
> DL_FLAG_PM_RUNTIME link if they didn't expect runtime PM to respect it
> (always; instead of today's "sometimes")?

It's not "sometimes".  It is "going forward, but not necessarily right
away" unless you pass DL_FLAG_RPM_ACTIVE to device_link_add().

If you want it to depend on the runtime PM status of the consumer,
then there is an inherent race between adding a device link and
consumer runtime resume because runtime resume doesn't depend on usage
counters or child counts.  While runtime suspend may be prevented from
occurring, runtime resume cannot, so device_link_add() needs to rely
on the information provided by the caller.

If you want "always", use DL_FLAG_RPM_ACTIVE.

> I see many cases where the link is added "late" simply because that's
> the earliest point they discovered it. And they intend to use it
> immediately. Several cases (e.g., drivers/pci/quirks.c) even document
> their clear intention to use the link, and yet they still overlooked
> DL_FLAG_RPM_ACTIVE. (But, even fixing that is non-obvious -- commit
> f3380cac0c0b shows you need to do more than just add
> DL_FLAG_RPM_ACTIVE.)

I guess the problem really is that DL_FLAG_RPM_ACTIVE is not the
default and it must be used explicitly for correctness in some cases,
but people omit it if they are unsure.

So maybe it would be better to have a flag to prevent
device_link_add() from resuming the supplier and acquiring a runtime
PM reference to it when called with DL_FLAG_PM_RUNTIME set?  Something
like DL_FLAG_RPM_SUSPENDED?

> > >    This isn't trivial to do, as it would be a noticeable change in
> > >    behavior. But IMO it would still be good to simplify device link
> > >    handling; avoid major differences for links vs parents; and avoid
> > >    quirks like commit 70fb9a252317's.
> > >
> > > Sorry if that's too much text.
> >
> > No worries.
> >
> > Anyway, I wouldn't touch device_link_add() unless totally unavoidable.
>
> I agree it's a risky area. Maybe not even a priority. I'm not even sure
> yet what the best solution would be for some of this. But I'm quite sure
> the subtlety is hiding a number of bugs.

Fair enough.
