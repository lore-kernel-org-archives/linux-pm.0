Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796134108;
	b=U1wbQnyjBhv0cnqrXu4H+Vu74tqoU6JTySMRx1iZHV1QBvFkT47xSl460ANKnL8u+Ens
	 6sajubv+D/RKUUTpLOcrNks/L/MKYiai2oHYg8EpFE3QAwz7qcGaQkvdEwDglP52C2FVW
	 JR3AUZv9+8TyBsbKAhLV25x7knAPyzDUPzCHP+pPnPhQxbMbidfTrHkPaZzCiH1FRhYIS
	 JcbulQzoFMMI5DEee0KO0bWmi980jhHqTkbNjcbX5edUvhgxFJ05KfKVA5Cn/LQ5gC5q+
	 MIVWh5X5MiTwe0F3+V37QwSWho2tsO2lbQcnB4TpcYlpbEQUsEorpBPPP6h3NnDnLcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796134108;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=sh6WxaCpoL4px38WpzEVYliH164d+Qnx9VFUunqnjfI=;
	b=wzlvYe0f4h7oeSDs12udtYOKtgdl2DsNrP/KmL8mEYrFDMQSXcm68iA5F6fAYn643dAJ
	 cHIkQi3PLN+8x79wIlfrgThQqyaV92B6wnslUoBsVFyIu0Vhlo0kJ+55RC7lEK9beqQBk
	 ORmUKVXlY6x0XCDWRU/uLs8AovtzdYq0laJUArThb2tug5DUooLZsvXVdiIatRP6RYZWv
	 VVBsCJT3Dzc4KsnkMKpkbU5kOb5loXTNFxXe3oqIRmzNtBImNTG/6zuknN+0he/DuhFM7
	 9IjONS9rP0FUI1yxHV2rNG83g+pFFQzqubpPWR3aMZ2TKXiNySc4BrjY8Bj0rT2pskA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rq66H1sz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10F84606A31A
	for <linux-pm@vger.kernel.org>; Tue,  1 Dec 2026 14:08:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rq66H1sz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9EDC91F0089B
	for <linux-pm@vger.kernel.org>; Tue,  1 Dec 2026 14:08:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796134107;
	bh=sh6WxaCpoL4px38WpzEVYliH164d+Qnx9VFUunqnjfI=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Rq66H1sz/X0E9is7wzF/NTJ0W54v2qhiNEpEq6EFy+fmEinPF8d0XnjdwPCqrukEj
	 UFMuaAfoSzfpzrh6rfhVdv9WFw4ZKo3kUjdXFvoi5sezpDmp2KewT5qN0DzdkgtIcE
	 w/1ytw5zqFPf2PvTPxiw6bdxfQWi/CYNgtODQYMz+OSpMd/Uymdfr7AQUc0ufUF03+
	 WHooGSJ3Y1IDPviuxtk4gVxebCj7NdGO76wVJcN6kBxm097bHGGUdDDg5X36rAnyGi
	 uR4Bk/WRWVp+d+2cmNxwtgg06bxuZtHC+MiL+P3uFa6ta8BnEq9flA/kPpKABzIFCW
	 FokD2nLVVk3/w==
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5c126f80426so11077570e87.1
        for <linux-pm@vger.kernel.org>; Tue, 01 Dec 2026 06:08:27 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHfZaoLkJygwZwAmLaBPSZphEoojXB/NdXoLbpaqNBEraRihonmcyn0iyUSutaTdTw0H6vU+xH+4w==@vger.kernel.org
X-Gm-Message-State: APuU4Z9TSfT8eyXbxlwkNAmwD1Ny3yfYvgnTyIqgHTOeEJLWC++hgESn
	7eo44ddeJAU2Id8ZmiQzvA2YaDmq1ssGmFoxr5QtrOSpXX9+XIY04yZBdZEYMWqtj1Bu2LfPF9j
	5jFSl1xEiT4t2JRMMQDlBlC//X3vnAno=
X-Received: by 2002:a05:6512:ac6:b0:5c3:3ec5:8ebc with SMTP id
 2adb3069b0e04-5c33ec590acmr3924937e87.49.1796134105970; Tue, 01 Dec 2026
 06:08:25 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <5129504.GXAFRqVoOG@rafael.j.wysocki> <3453261.aeNJFYEL58@rafael.j.wysocki>
 <CAPx+jO9=yQqQJ0BA-Yu6iNDqN0+b+NY1x18aJJ6VL3z9fYrKuw@mail.gmail.com>
 <CAJZ5v0hHX=Hoo2+0v6tqXaN0zwhtVQAyw0V4gGDBpbgWW_HgvA@mail.gmail.com>
 <CAJZ5v0hXKK0ACrA43hpQQ=d+WP5BDNECzctxUxMQyPbrE=yAqw@mail.gmail.com> <aw4WwwCvh_cbkKpu@google.com>
In-Reply-To: <aw4WwwCvh_cbkKpu@google.com>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Tue, 1 Dec 2026 15:08:13 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0hdk=zaiJw-kWZ0v6CdJJy=C2JOv4-Jojz6dNwXZ0hbhQ@mail.gmail.com>
X-Gm-Features: Aa3M54pgTNh1UUM3lsHAmNeKG8m_ZA0-pgCXtkzGuUjqvSiVLcZo9X8f5_kABek
Message-ID: <CAJZ5v0hdk=zaiJw-kWZ0v6CdJJy=C2JOv4-Jojz6dNwXZ0hbhQ@mail.gmail.com>
Subject: Re: [PATCH v2 2/2] PM: runtime: Call rpm_idle() in rpm_resume() for
 active devices
To: Brian Norris <briannorris@chromium.org>
Cc: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>, Ulf Hansson <ulf.hansson@oss.qualcomm.com>, 
	Linux PM <linux-pm@vger.kernel.org>, Alan Stern <stern@rowland.harvard.edu>, 
	Sakari Ailus <sakari.ailus@linux.intel.com>, 
	Linux Driver Core Development <driver-core@lists.linux.dev>, Javen Xu <javen_xu@realsil.com.cn>, 
	Andrew Lunn <andrew@lunn.ch>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 1:37=E2=80=AFAM Brian Norris <briannorris@chromium.o=
rg> wrote:
>
> + CC Javen Xu, Andrew Lunn for r8169
>
> On Mon, Nov 30, 2026 at 08:25:22PM +0100, Rafael J. Wysocki (Intel) wrote=
:
> > On Mon, Nov 30, 2026 at 6:24=E2=80=AFPM Rafael J. Wysocki (Intel)
> > <rafael@kernel.org> wrote:
> > >
> > > On Mon, Nov 30, 2026 at 6:08=E2=80=AFPM Ulf Hansson
> > > <ulf.hansson@oss.qualcomm.com> wrote:
> > > >
> > > > On Mon, Nov 30, 2026 at 4:08=E2=80=AFPM Rafael J. Wysocki <rafael@k=
ernel.org> wrote:
>
> > > > > Address this by rearranging rpm_resume() to call rpm_idle() also =
if the
> > > > > device was already active and drop the direct last_busy update ca=
rried
> > > > > out in that case as it is not necessary any more because rpm_idle=
()
> > > > > updates last_busy.  Also make the rpm_resume() kerneldoc comment =
match
> > > > > the new code flow.
> > > >
> > > > While I in principle agree with the change, I am slightly worried
> > > > about users that call pm_runtime_resume() and who call pm_runtime_g=
et*
> > > > quite soon after. I can tell if this is a common behaviour, but I a=
m
> > > > sure I have seen something like that.
>
> This can also be pm_request_resume(), for the record.

Yes, it can.

> >
> > Out of curiosity, where have you seen it?
> >
> > There are not too many direct callers of pm_runtime_resume() in the
> > tree and the majority of them don't do anything like this AFAICS.
>
> I'm not quite sure about the particular pattern Ulf mentions, but I see
> lots of sketchy code the more I look.
>
> e.g., the dedicated wakeirq stuff here makes me scratch my head some:
>
>   56f487c78015 PM / Runtime: Update last_busy in rpm_resume
>   4990d4fe327b PM / Wakeirq: Add automated device wake IRQ handling
>
> Commit 56f487c78015 seems to suggest it's relying on a non-zero
> autosuspend delay to avoid problems. (Very sketchy IMO.) I can't tell if
> those are actual functional problems, or if that was just a suboptimal
> behavior / performance problem.

Wakeup IRQs are a special case to some extent because they occur
during system suspend-resume while runtime PM is disabled anyway and
their role is mostly to wake up the system as a whole rather than to
wake up a specific device.

There are also other places where pm_runtime_resume() is called in
response to a device wakeup signal, but those cases rely on the
.runtime_resume() callback to recognize whether or not the wakeup was
genuine and do something to prevent the device from suspending again.

Resuming a device without taking a reference to it doesn't guarantee
anything in any case because user space may toggle power/control to
"on" and back to "auto" at any time which will at least start an
autosuspend timer for the device.  This way or another, rpm_suspend()
may run for the given device at any time and if it is not actively
prevented from suspending the device, it will do that.

> Or maybe some Intel soundwire / intel_component_probe() (with
> comments!)? And there's a lot of similar-looking code elsewhere in
> sound/.
>
> t7xx_mode_store() (drivers/net/wwan/t7xx/t7xx_pci.c) looks buggy too.
>
> I think those tend to use autosuspend delays. But see below.
>
> > > Did you check?
> > >
> > > I don't know how many of them there are, if that's what you're asking=
,
> > > but they should at least use an autosuspend delay.
>
> Even autosuspend delay is risky, as that's just asking for a race
> condition. Any such users need refcounts, or proper failsafes in
> .runtime_idle()/.runtime_suspend(). And it's quite subtle to get the
> non-refcount approaches correct.
>
> There are some strange ones that I pointed out here:
>
> https://lore.kernel.org/all/aweHkBnEGG5f8veE@google.com/
>
>     drivers/net/ethernet/intel/e1000e/netdev.c
>     drivers/net/ethernet/intel/igb/igb_main.c
>     drivers/net/ethernet/intel/igc/igc_main.c
>
> I think they're functionally correct (due to .runtime_idle()
> safeguards), even if strange.

Yes, they are, AFAICS.

> But drivers/net/ethernet/realtek/r8169_main.c is a similar one, that I
> believe is functionally wrong today, and possibly made worse with your
> patch.
>
> Specifically, see:
>
>   phylink_link_up -> rtl_mac_link_up() -> pm_request_resume()
>
> In that context, netif_carrier_on() has not yet run, and so
> rtl8169_runtime_idle() may still rearm its suspend timer
> (pm_schedule_suspend()). Because rtl8169_runtime_suspend() does *not*
> recheck netif_carrier_ok(), this means that 10 seconds later, we may
> runtime-suspend an active link.

That's correct.

> I believe this technically regressed with commit 8a3c76523e44 ("r8169:
> add support for phylink"), where the calling conditions for
> pm_request_resume() changed.
>
> I'm no netdev / phylink expert, but it feels like maybe the driver
> should be doing get()/put() in .mac_link_{up,down}(), rather than
> relying only on carefully crafted .runtime_idle() + pm_request_resume().

I agree.

> > > Also note that if the initial pm_runtime_resume() resumes the device
> > > and there is no autosuspend delay, it will suspend immediately even
> > > without this change.
> > >
> > > > Anyway, for these cases we may end up doing an unnecessary round of
> > > > suspend/resume of the device. Maybe not a big deal, but something t=
hat
> > > > could have a negative impact on probing/boot.
>
> If it's "only" unnecessary suspend/resume, I think we could live with
> it, or patch them up later. I'm a bit more worried about all the
> functional bugs hiding around the tree.
>
> > > If this adversely affects anyone, I'd like to understand why and help
> > > them to do the right thing because they are probably doing something
> > > super-fragile that works incidentally.
> > >
> > > To me, consistency in the core is more important than preserving the
> > > existing behavior to support such fragile cases.
>
> I agree, I think anything that's noticing this change is at best fragile
> and probably buggy. It's probably worth making sure we don't completely
> break obvious stuff, but I don't think we can maintain every fragile
> thing that exists today.

Right.
