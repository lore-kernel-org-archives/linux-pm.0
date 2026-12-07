Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796677519;
	b=f8XCtdlEmXwjaE8A7ulzIXM1GH3AQKLghtp1rTSA4c478hq9XDGkDg2mSqVSSVj/tDka
	 xJh5WHayEUeATV3H+JsLvSbAzvHI5IZtreJvLeY8YwhqOkwMuv/Yd9xKqDiNV5Tv8iFTF
	 0VB2+Hga3N9CwSC9bH8Pfhailn5M1PfkpxpALjgcB2fCENAyd/yzMl/yV7aaqGs3ququl
	 dy8gEUo5Nc43qwjkjdatO6Rvv7ISedmAMlZBcBcAHsUF6j176ASi7WWudB3VMy7gE7a8v
	 hAoFF6l634FjuFo6mOUyV6+e4UmAaKrJ1tGLFHiL2sha2DPa8LcHaqr++4lUr1eG5+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796677519;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=3IeLRlFdpwkVnjo+4cvPmFZyxlTIuS89G6JnklJPxLc=;
	b=jOiRLZ85D6AtqMhKBfzEsOM3w0tElgzWLPImMTpSfGlKq5s2nrIwAiCnbBMKUu38Zi+6
	 drxRhP3LOn86AUAcxLO4nv6r0Y9StE/wNraOXL9oQyQbDOA+lGrKNVjA2IFOeeiEyj6JY
	 IWPhdelK9JlCQn6qKSvzHInVDY1NDZU8ss8rZ0liYVYqQIGzYEoVWn+Bl2wc8OK4BAJ+t
	 LZP4crBnrS4jIJya/8j5rOmbpno5AMqrrGYJGIwQckN5ymZ4w/cThT9rWBDb6c5OE5I2m
	 i0IoJpMthu1UdzTSxWHpSPCt7eYtm5Ppvmldvp2fcYU7b9h3a/ev/RJlO5VbJPApQUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="a/hhHNp4";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BA5E606A32F
	for <linux-pm@vger.kernel.org>; Mon,  7 Dec 2026 21:05:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a/hhHNp4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AADBE1F00A07
	for <linux-pm@vger.kernel.org>; Mon,  7 Dec 2026 21:05:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796677518;
	bh=3IeLRlFdpwkVnjo+4cvPmFZyxlTIuS89G6JnklJPxLc=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=a/hhHNp4TVijZ/cXnjWCIFf8CjcjzyYwRziCHnRHb1sTl7JPEqaCrCfUQq3GMhqOj
	 1wx3c+naqZUQl1TdRXLw56aBUjDnxGgW76Alal/xm07vkVmhMaRlmVzaTrlkdX4QPS
	 mnHs2U9QczV58qD2Nk7A7uiWg34Jwt59d0FD9K9oLYGTPj1VTHCitGWTJHo6xnRl8m
	 x7K+8BPIB7MirlnGPVU9LxkJh0DITjoSBBba5g4bnYbbIW0jYXuZhic8YjmBbRjke9
	 z7xAAobnzWyas2zDcfhLSUWRebSjzOZt2/RifWTcITKU6HBT4pCapaCc0p4t+7I9Ad
	 hJPZbLjoMJ/bQ==
Received: by mail-lf1-f54.google.com with SMTP id 2adb3069b0e04-5be53e5fce1so4511854e87.1
        for <linux-pm@vger.kernel.org>; Mon, 07 Dec 2026 13:05:18 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErF27ZY3MERIuyjg7tzhCsniF46dcSPu2h2de+vq6S3g3xP3EV4BQf/QukJFWXKycrvsac48oEOmuA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFskILGVXWWTCzTgL3V7pe0HR5FoC+TjA8sTU8iO9buGFp9esdi
	5fR07nhO8ceyuaX+HL4eqwoIK8IkXDRE05LyY2nMn+qgElK7ZM5bxi/w3lw+INlPKvEKj2SgwE6
	19DqCf9JTshYhIqHJCN9uoewGjmgmv4c=
X-Received: by 2002:a05:6512:3407:b0:5c3:a845:c336 with SMTP id
 2adb3069b0e04-5c3a845c4b4mr308178e87.32.1796677517070; Mon, 07 Dec 2026
 13:05:17 -0800 (PST)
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
 <CAJZ5v0j2iY_+6d-Pb+oL48BfbiAeXWEBdOhnWQ1_X9gSaAwWXA@mail.gmail.com> <axMntHtiGfqGBaoe@google.com>
In-Reply-To: <axMntHtiGfqGBaoe@google.com>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Mon, 7 Dec 2026 22:05:04 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0jxNS2xx+Os2XfsQvGU-nc75zD2dwxVJefDY+g6QwOvcA@mail.gmail.com>
X-Gm-Features: Aa3M54oR-uL-rVxYzBGzKUuGvyI7-bnlK67RBZUUJZKykycpkr-ES-27T5Tke3A
Message-ID: <CAJZ5v0jxNS2xx+Os2XfsQvGU-nc75zD2dwxVJefDY+g6QwOvcA@mail.gmail.com>
Subject: Re: [PATCH v1] PM: runtime: Check refcount value in pm_runtime_release_supplier()
To: Brian Norris <briannorris@chromium.org>
Cc: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>, Linux PM <linux-pm@vger.kernel.org>, 
	Linux Driver Core Development <driver-core@lists.linux.dev>, Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 9:51=E2=80=AFPM Brian Norris <briannorris@chromium.o=
rg> wrote:
>
> On Fri, Dec 04, 2026 at 09:19:25PM +0100, Rafael J. Wysocki (Intel) wrote=
:
> > On Fri, Dec 4, 2026 at 8:38=E2=80=AFPM Brian Norris <briannorris@chromi=
um.org> wrote:
> > >
> > > On Fri, Dec 04, 2026 at 05:05:44PM +0100, Rafael J. Wysocki wrote:
> > > > From: "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>
> > > >
> > > > If the device link's rpm_active refcount becomes saturated or
> > > > underflows, the loop in pm_runtime_release_supplier() will continue
> > > > until the supplier's usage_count goes down to 0, but that may allow
> > > > the supplier to suspend when it is in use for reasons other than th=
e
> > > > consumer dependency.
> > > >
> > > > To avoid that, check the refcount value, expected to always be grea=
ter
> > > > than 0 when read as an int, and break out of the loop immediately w=
hen
> > > > it becomes invalid, instead of checking the supplier's usage counte=
r.
> > >
> > > So, erring on the side of "hold reference forever", instead of premat=
ure
> > > drop? Seems OK, especially for something that should be extremely
> > > difficult to hit.
> > >
> > > Reviewed-by: Brian Norris <briannorris@chromium.org>
> >
> > Thanks!
> >
> > > BTW, I still think all this rpm_active logic is very strange. We
> > > shouldn't ever need to increase the rpm_active refcount larger than a
> > > small handful (approximately on the scale of how many DL_FLAG_RPM_ACT=
IVE
> > > links are created with the same consumer/supplier pair), but...
> >
> > True (I actually had to recall what the original problem addressed by i=
t was).
> >
> > > ...we actually can dynamically increase rpm_active forever simply by
> > > calling pm_runtime_set_active() repeatedly.
> >
> > If anyone does that, they will get what they deserve.
>
> Haha, maybe. Although it doesn't seem all that impossible today;
> consider system suspend/resume for devices that never go through runtime
> suspend (e.g., .../power/control =3D=3D on) in drivers like
> dwc3_pm_resume(). It forces a pm_runtime_set_active() on the resume
> path. Now, suspend your system INT_MAX times (lol) and...
>
> That pattern is even sort of in the docs:
> https://docs.kernel.org/power/runtime_pm.html#runtime-pm-and-system-sleep

Yes, that was written before adding suppliers handling to
__pm_runtime_set_status() which admittedly wasn't particularly well
done.

> I think there may be some other similar paths in smart-suspend, which
> could potentially apply to lots of devices.
>
> > > This feels less like a refcount and more like a bandaid over poor cod=
e
> > > structure.
> >
> > So in theory, __pm_runtime_set_status() could somehow avoid calling
> > rpm_get_suppliers() if the current status of the device is RPM_ACTIVE,
> > but I had not found a good way to ensure that it would not be racy, so
> > I gave up.
>
> I didn't think too hard about that one, but I gotta believe it's
> possible. Maybe I'll spend time looking at it and come to the same
> conclusion :)

When I look at it now, I'm not sure what the concern was TBH.

Since __pm_runtime_set_status() increments disable_depth, the only
thing it can legitimately race with is another instance of itself,
which is not prevented from happening anyway.

So if I'm not mistaken, it could check dev->power.runtime_status =3D=3D
status right after checking dev->power.runtime_error ||
dev->power.disable_depth and incrementing disable_depth, and jump from
there to out_set if the status did not change.

Note that the dev->power.runtime_status =3D=3D status check is already
done there before taking care of the parent, so the parent is
reference-counted only if the status actually changes, unlike
suppliers.

> > OTOH, I'm now thinking that it might be better to combine
> > __pm_runtime_set_status() with pm_runtime_enable(), so there would be
> > two "stateful" variants of the latter, pm_runtime_enable_active() and
> > pm_runtime_enable_suspended(), but then there needs to be a separate
> > way to clear runtime_error (if set) and system suspend/resume enable
> > and disable runtime PM.
>
> I'll admit, I'm not immediately seeing the value in this.

There would be fewer possible ways to mess up things in drivers.
