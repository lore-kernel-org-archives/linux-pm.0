Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796416743;
	b=k5bg+CEYmRHwVz1Ml1SF+VHEWU6RWJe1DeWRyK2rLmZPtdLYJXq8XOm7IsIJkXL7qFmS
	 aHB2MMJ4eXpMZWcJw9klESwgf1rFh8C2EpJ2E5D07HnCKZAGnWuEBegXd6QaRWzVRtCf0
	 kSYnGn5j7uGm7ewCjSDPtscw503yrF7Mi5PXKwBkcVO+jU7E3HGp1ud7tOITSLBEbiEXy
	 N0AIW04qzsUMUG0bkgCETFVtcPxH0Nvkim980BphAf1xPYCLadGJ0p0STFU4Qg1WcMQhq
	 Ms0EPvcN+CRBDhY9P7bd69cPtN3jZmCahVfJmgzf2Z3uS6vqY2veoDDao+NPbKE5bAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796416743;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=jgdzXzlEp92OvU3CEyBnxcnmyAFzSC3eif1ye+0vfNI=;
	b=oSbouDgsvruKMaZfMzO72xDm3N1jOFhxMv2voGFPwZcTwx/0tvb+HS8xAh3lQGpEarNe
	 v3Ojnq0iGtkLaPWYJyzKw4t3pp67zUumd8XTB+dOm6EpTbAWoDuESUGaI6sTjFO2cOn5W
	 TqwLu2juQU6rnUpg4CkrgVpDXqBc/vgAv0to06PoemvgvPNX84onJnY9+YpwzPp/BQI5Y
	 kqN2AL25fMpj/9pyRKCQv0jVYzJTpNnVkCbftqdcF5/34Bqz2Yrh7W3fEW7EcZSVTmdPw
	 10cMIPxvhZ7MU3BkFKxGl5uq0R6Eo6OC7ht+5IwZfAXmTDr17LotpZJALzX4368L6rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lan0+jIq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6890606A322
	for <linux-pm@vger.kernel.org>; Fri,  4 Dec 2026 20:39:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lan0+jIq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5DF441F0093B
	for <linux-pm@vger.kernel.org>; Fri,  4 Dec 2026 20:39:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796416743;
	bh=jgdzXzlEp92OvU3CEyBnxcnmyAFzSC3eif1ye+0vfNI=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=lan0+jIqW3lhWp/qveL9VzJAyZvx8X++IdRWNiE+RY55Y62Za1KdryxYese+d4UBH
	 NoIz0Q7ePhiXk7mQUNSMUBRPnDcnseyUCdIt/i7CiTBQzhhvOSgvDYGdl4rAIsu123
	 /GC3yFpPFiBl4TDPEzOrSx2gNY7TGQgnE5CK7u6ZHoGjuNiOw5ZZnv1CVGRrtWYSV3
	 V+OM7zjah56urgEHn9bljHqVREYc3hxdkOIqwNQa0257Z7Azf2oRh+U/8ZCpdApYOj
	 7pviQGJnUquUwGIs/lnWTDtNVahGwTUrZ4740dEMIq+gc9jbArHra2XuH0Nw3jKOP+
	 i26VfGejLIx0w==
Received: by mail-lj1-f171.google.com with SMTP id 38308e7fff4ca-3afea669a82so11557151fa.3
        for <linux-pm@vger.kernel.org>; Fri, 04 Dec 2026 12:39:03 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEkQeJ79Y6/usxgVhBQl4Ueaueu3r4/ctKKBPzfky49w3szuLDwCYpFnd76oYzavEJGHcrspTtOeQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z9tw2IsoPKE+7IBBfksBk2/9IbTT6CsULQH2BwoKFdxuMiebK80
	LD66w0/rlp0nMpKs1euRYb7fRaleOl8LGbt+6BuG+bTUHs0Wd2V9Zq06K6j3xUYrOOFPJ9GNf7M
	ErcCREJZtiwP8/WlylgnXaJNIQlA0z6w=
X-Received: by 2002:a05:6512:304b:b0:5c3:3ab4:a3f with SMTP id
 2adb3069b0e04-5c38619f135mr769781e87.39.1796416741920; Fri, 04 Dec 2026
 12:39:01 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130221208.104391-1-dechen@redhat.com> <04b9cac1844cf6028c89ec53fb5d140f3f173b7c.camel@linux.intel.com>
In-Reply-To: <04b9cac1844cf6028c89ec53fb5d140f3f173b7c.camel@linux.intel.com>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Fri, 4 Dec 2026 21:38:49 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0g5zSCizRuQ4eL+4p53eFJvWCV9tnPNKCdQ=A-j-EADoQ@mail.gmail.com>
X-Gm-Features: Aa3M54rHMQXgTdGSYVNbkZ6m17825oLHP7th8cBK6vRn21svQfQQzox6EJ_LA4w
Message-ID: <CAJZ5v0g5zSCizRuQ4eL+4p53eFJvWCV9tnPNKCdQ=A-j-EADoQ@mail.gmail.com>
Subject: Re: [PATCH] thermal: intel: intel_tcc_cooling: Add Meteor Lake and
 Lunar Lake CPU models
To: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>, Dennis Chen <dechen@redhat.com>
Cc: Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
	Lukasz Luba <lukasz.luba@arm.com>, Sumeet Pawnikar <sumeet4linux@gmail.com>, 
	Mateusz Gwara <mateusz.gwara@secunet.com>, linux-pm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 3:41=E2=80=AFAM Srinivas Pandruvada
<srinivas.pandruvada@linux.intel.com> wrote:
>
> On Mon, 2026-11-30 at 17:12 -0500, Dennis Chen wrote:
> > Meteor Lake and Lunar Lake support programmable TCC offset via
> > MSR_IA32_TEMPERATURE_TARGET, like other recent client platforms, but
> > they were never added to tcc_ids[]. As a result, intel_tcc_cooling
> > fails to probe on these platforms with -ENODEV, even though the MSR
> > supports it when not locked by firmware.
> >
> > This was reported upstream in "TCC cooling on Meteorlake" and
> > confirmed by Zhang Rui, who posted a patch adding these IDs, but it
> > was never merged. Arrow Lake, Panther Lake, Wildcat Lake and Nova
> > Lake
> > were subsequently added in separate patches, leaving Meteor Lake and
> > Lunar Lake as the only recent client platforms missing from the list.
> >
> > Add the missing INTEL_METEORLAKE, INTEL_METEORLAKE_L and
> > INTEL_LUNARLAKE_M entries.
> >
> > Reported-by: Mateusz Gwara <mateusz.gwara@secunet.com>
> > Link:
> > https://lore.kernel.org/linux-pm/163ff391dc6d4f828ecff95e87f5003d@secun=
et.com/
> > Signed-off-by: Dennis Chen <dechen@redhat.com>
>
>     Acked-by: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>

Applied as 7.5 material, thanks!

> > ---
> >  drivers/thermal/intel/intel_tcc_cooling.c | 3 +++
> >  1 file changed, 3 insertions(+)
> >
> > diff --git a/drivers/thermal/intel/intel_tcc_cooling.c
> > b/drivers/thermal/intel/intel_tcc_cooling.c
> > index 75f6fbec2530..158bc047a6f5 100644
> > --- a/drivers/thermal/intel/intel_tcc_cooling.c
> > +++ b/drivers/thermal/intel/intel_tcc_cooling.c
> > @@ -65,9 +65,12 @@ static const struct x86_cpu_id tcc_ids[]
> > __initconst =3D {
> >       X86_MATCH_VFM(INTEL_RAPTORLAKE, NULL),
> >       X86_MATCH_VFM(INTEL_RAPTORLAKE_P, NULL),
> >       X86_MATCH_VFM(INTEL_RAPTORLAKE_S, NULL),
> > +     X86_MATCH_VFM(INTEL_METEORLAKE, NULL),
> > +     X86_MATCH_VFM(INTEL_METEORLAKE_L, NULL),
> >       X86_MATCH_VFM(INTEL_ARROWLAKE, NULL),
> >       X86_MATCH_VFM(INTEL_ARROWLAKE_U, NULL),
> >       X86_MATCH_VFM(INTEL_ARROWLAKE_H, NULL),
> > +     X86_MATCH_VFM(INTEL_LUNARLAKE_M, NULL),
> >       X86_MATCH_VFM(INTEL_PANTHERLAKE_L, NULL),
> >       X86_MATCH_VFM(INTEL_PANTHERLAKE_R, NULL),
> >       X86_MATCH_VFM(INTEL_WILDCATLAKE_L, NULL),
>
