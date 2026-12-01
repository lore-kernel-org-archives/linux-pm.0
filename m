Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796132232;
	b=AscLA7tfNdIFzrCo8pfY6T5i9pgN76Z9SFp3SInKNdVCttUxEjOTvzrw3/bRVt1XUvkT
	 btRLPqlPnKsXsMR6kMqx5p2EBHiubnGxMRix2zh0RgpdCEMpIvlDDSO28XMmSi0bL5zD7
	 B/Cm1bGzX82C60El7VAJ5oHPqug4JzPZOyt+wL82Ib14LmnMRjJ4FLZwRSspxDH6dPwX6
	 NbQIEX8thkVbVrd7e7V4JA5eJ5GI+pVCtN/OHFq+fxPYVZE1CjdYamCgaL/n1zJKkS2la
	 9kKEv4y2th7bXgB3i2TdksNBdb4HET35r3XWlkTcdtLEWK4IVpiHqe05ep8Cofe+g1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796132232;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Zg5xsA2MtJBryHvyT9DU6QjsX+ri3NAENppLMWa2BM4=;
	b=ZY+fw4FthNvwoPu2YSBqRfISk4rrNLPqA5CfWHD8etGLTjVoVI6vlNd2UO118JKHOK2B
	 Br1r8MmIdNZ/rlLj+ugwhQxA1T4+vWkiw+7On8UAwWuBo3EL/npOcJM6VBi8vbjPvuI92
	 LlOhZ15xkWCtHjDTslDRlTSIdLjTJ5AlY7b2BxquGFkYageWofQyJQO32nm0smJ5amcXo
	 Cin22DnsnBr2yXNDVkNRypyXTOzy97vc4zmSL4q/W8NVcSk9n1pZ1l48zkk8iRJM7b4wM
	 +uaeAUyi5po/VWs887Xf1a1tLxQjWIaPS2CHm6k5OcX03GISP+KBk3QPWfhSCn0WVOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gIjrup7c;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0358606A330
	for <linux-pm@vger.kernel.org>; Tue,  1 Dec 2026 13:37:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gIjrup7c
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F36F71F00893
	for <linux-pm@vger.kernel.org>; Tue,  1 Dec 2026 13:37:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796132232;
	bh=Zg5xsA2MtJBryHvyT9DU6QjsX+ri3NAENppLMWa2BM4=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=gIjrup7cqHG5EO07ZbA9mNzO4OIDmA0PNEBF/VfZ4DhLDTdxHotWC5m9xR6g00f9s
	 jx21Mua/LdDFOBkvtPd7kVLGdp4NvSLcbxNHQO2WlS1jl8zsSHSikYzADJksW8NkI0
	 RgTncN/BsopZW8XSddxoIO0tvCKK9mtX47PoGBwea9IUubGL+3zR7Di/2RVchVWovk
	 JMr+XLc+i2DkKE/tohjrGZ9vY99AYvuKMncqMAqVPy2MMVaokfWiYpXbodtUQwUfTg
	 3ZJZOGFFjBiWZcyHmxtFWPRRmDd0odfkwd/sbifPiSvoRMnYw3ZRPZdJeym10RhF0N
	 6H+9VZTTVN3Fw==
Received: by mail-lf1-f45.google.com with SMTP id 2adb3069b0e04-5c0a520df2eso11297351e87.0
        for <linux-pm@vger.kernel.org>; Tue, 01 Dec 2026 05:37:11 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEXFAK0ePqIFar9PKxXvzBvGmR2VIO8wAD6uzzbRUfqMmhSe+mOhiHyPk26/BOirCAY8cco79rgKw==@vger.kernel.org
X-Gm-Message-State: APuU4Z8Gc2o8fUkSS9EoEFd8+eiU+cBzjf+BO9k347LBme0a3GFjiGLj
	K3cHqFjn0C7bASg5zP3MHJOWCvZoVRCBSN0T7Zsqs2SiVN74WwXUOx8kE53nsSPleGSIUG2lmMf
	4bM+p4OaRe2kYOm3FHZGtT+NGeMPMGZI=
X-Received: by 2002:a05:6512:1293:b0:5c1:4bcd:c31b with SMTP id
 2adb3069b0e04-5c1bc848c6bmr11771354e87.23.1796132230500; Tue, 01 Dec 2026
 05:37:10 -0800 (PST)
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
 <CAJZ5v0hHX=Hoo2+0v6tqXaN0zwhtVQAyw0V4gGDBpbgWW_HgvA@mail.gmail.com> <CAPx+jO8optWjJzF_z_L7c2V3EWNQyZ8PJCYhzHyUd_z2VT_h2A@mail.gmail.com>
In-Reply-To: <CAPx+jO8optWjJzF_z_L7c2V3EWNQyZ8PJCYhzHyUd_z2VT_h2A@mail.gmail.com>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Tue, 1 Dec 2026 14:36:58 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0hp3_rdOJPKwBBUdTqW1x-kmcVKy0NL2LFKV59U6r4f+w@mail.gmail.com>
X-Gm-Features: Aa3M54qIi9NmspIgIa5Nfo3ZD7FkdYayft0jxBAcVXaGpdqXT3I0Pi-5-tzbyN4
Message-ID: <CAJZ5v0hp3_rdOJPKwBBUdTqW1x-kmcVKy0NL2LFKV59U6r4f+w@mail.gmail.com>
Subject: Re: [PATCH v2 2/2] PM: runtime: Call rpm_idle() in rpm_resume() for
 active devices
To: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Cc: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>, Linux PM <linux-pm@vger.kernel.org>, 
	Brian Norris <briannorris@chromium.org>, Alan Stern <stern@rowland.harvard.edu>, 
	Sakari Ailus <sakari.ailus@linux.intel.com>, 
	Linux Driver Core Development <driver-core@lists.linux.dev>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 10:16=E2=80=AFAM Ulf Hansson
<ulf.hansson@oss.qualcomm.com> wrote:
>
> On Mon, Nov 30, 2026 at 6:25=E2=80=AFPM Rafael J. Wysocki (Intel)
> <rafael@kernel.org> wrote:
> >
> > On Mon, Nov 30, 2026 at 6:08=E2=80=AFPM Ulf Hansson
> > <ulf.hansson@oss.qualcomm.com> wrote:
> > >
> > > On Mon, Nov 30, 2026 at 4:08=E2=80=AFPM Rafael J. Wysocki <rafael@ker=
nel.org> wrote:
> > > >
> > > > From: "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>
> > > >
> > > > If rpm_resume() actually resumes the device successfully (that is, =
the
> > > > device's runtime resume callback is invoked and does not fail), it =
calls
> > > > rpm_idle() to check whether or not the device really is in use and
> > > > possibly start an autosuspend timer for it or advance its last_busy
> > > > timestamp.  However, rpm_idle() is not called by rpm_resume() if th=
e
> > > > runtime PM status of the device is RPM_ACTIVE to start with, which =
is
> > > > inconsistent and may be confusing.
> > > >
> > > > Most importantly, if no runtime PM references to the given device a=
re
> > > > held when rpm_resume() is about to return, skipping the rpm_idle()
> > > > invocation means missing an opportunity to suspend the device that =
is
> > > > not otherwise prevented from suspending.  If autosuspend is used by=
 the
> > > > device, an autosuspend timer can be expected to be started for it w=
hen
> > > > rpm_resume() is about to return, but that will not happen if the
> > > > device's runtime PM status is RPM_ACTIVE to start with.  The next
> > > > opportunity to start an autosuspend timer for the device may not
> > > > appear at any time soon.
> > > >
> > > > Address this by rearranging rpm_resume() to call rpm_idle() also if=
 the
> > > > device was already active and drop the direct last_busy update carr=
ied
> > > > out in that case as it is not necessary any more because rpm_idle()
> > > > updates last_busy.  Also make the rpm_resume() kerneldoc comment ma=
tch
> > > > the new code flow.
> > >
> > > While I in principle agree with the change, I am slightly worried
> > > about users that call pm_runtime_resume() and who call pm_runtime_get=
*
> > > quite soon after. I can tell if this is a common behaviour, but I am
> > > sure I have seen something like that. Did you check?
> >
> > I don't know how many of them there are, if that's what you're asking,
> > but they should at least use an autosuspend delay.
> >
> > Also note that if the initial pm_runtime_resume() resumes the device
> > and there is no autosuspend delay, it will suspend immediately even
> > without this change.
>
> Okay, honestly I didn't know this was the case.
>
> I believe the device stayed runtime resumed until there was another
> explicit request arriving to runtime suspend|idle it.

Which may be triggered by user space via power/control at any time anyway.

> In that case, I guess the impact from this change should be rather limite=
d.

Yes, it should.

> >
> > > Anyway, for these cases we may end up doing an unnecessary round of
> > > suspend/resume of the device. Maybe not a big deal, but something tha=
t
> > > could have a negative impact on probing/boot.
> >
> > If this adversely affects anyone, I'd like to understand why and help
> > them to do the right thing because they are probably doing something
> > super-fragile that works incidentally.
> >
> > To me, consistency in the core is more important than preserving the
> > existing behavior to support such fragile cases.
>
> I completely agree, but just wanted to point out the potential risk
> for regressions.

I see, thanks.
