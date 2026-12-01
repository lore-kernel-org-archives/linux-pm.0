Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796136505;
	b=cdV0xo1oBtkE+xivPbo0W9Ac7MSGuA+G59JbcwoafNjNNTGe3KarYhicEQtHs3TRzMeY
	 ir3KgfkmX6OlWV7oQP3b6gpcbd0aU970cMqaGzphKkIifDNdybjxGcEf8b4Dlyf9JzY3X
	 sNqvxvID6v/kdGOD/BHNnBb7Ofa7SWo3e23mxW1TjpyyaURREmGFMpaATGUya9P/Lmzrd
	 M5u2RTEWXivDixzLCb1udzIVH6wvs6VCCZEqedxLC2MGRVB5mKO3q5DTgbTswDyXzOn3L
	 +Lwdw9AW3BazbbsYuURv1ZWBbXKMRrBma7qE9/ECmnTXLZwnwA1//fkJTm5X6/fi8vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796136505;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ZUO0RCCy1pmxmYv3YXmAk7lvGrnnvRwzd5P1IpFMilw=;
	b=YtSUN1pCDIBpPzYP2GGs7VPYS/NPfcDl8P3phGamEcmCaRkd7pIhpXhopzlya/Dx0vRh
	 lMXjjElspDUqb/YeCT6UebPoDkVVgRp/sFurH+FxAHNlgKPGMl5p4wzbmzPQWYelD1sGI
	 p/Rc+t19qy9LK/wGJKRr144YwYwaESDFTWd8CnFSwlLPipolfEHRMaIiz4Ih1DBatEqSn
	 Mw/+7U40UYbu9nLhYqcL1L7WgLZQ3+gbfk7XZYQEdGGrt9TRCEXpXnT9ekKYgooZf2xZX
	 +JdVJnf4SmS4P908y0LaQX1Trp/ivBLQROtuvP0pSow8XSr/UZTaZRzPs1ZLMwCrSig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YJe8W749;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07183606A322
	for <linux-pm@vger.kernel.org>; Tue,  1 Dec 2026 14:48:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YJe8W749
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8F1971F0089F
	for <linux-pm@vger.kernel.org>; Tue,  1 Dec 2026 14:48:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796136504;
	bh=ZUO0RCCy1pmxmYv3YXmAk7lvGrnnvRwzd5P1IpFMilw=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=YJe8W749R/0/RTYKzD5pOzW8ZSZBciYT2RDJKbbb8Hjg0lPTZpKo9gK/hC4ABti9Y
	 oyhSSZm8S+G4svePJXrNSc2v7PA7rCl95iUI8/0emsq/h9urka3OqAVwFkxrVZOa9O
	 l+RueQ/TRZNzdqOaOZJnvfzj5u+h+nlnaHUkM5KDjAYwU/Csk5TXaOjpkO+S/t2UUE
	 ZOd1eEqoiOsGx6hQ9rIRUEZhDDjFjcWZ9atqZQsZVFeC1YSshuWAHpMKn2TgTJimE5
	 d3afsPX/m0ZHUPdQTYcifTBoXG5a2nFM0B1AUeDcaN/aozKa3KLtauZhPD5YIVy02S
	 Yk9zfu2qFI17w==
Received: by mail-lf1-f54.google.com with SMTP id 2adb3069b0e04-5c14f3dab0cso6936763e87.1
        for <linux-pm@vger.kernel.org>; Tue, 01 Dec 2026 06:48:24 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEaMBq3LsYUsA0+MTZufm3oB5oh37o95td8ef55a9t4WaJ8HKcGoM13c1eprnfXY2Fej+G2jLn9ow==@vger.kernel.org
X-Gm-Message-State: APuU4Z/Sd8n+y80UVcuFF+OoX+KxYjLqwREZuR4okiurFuQM0UlqsdS1
	6yrZ2V7v8J2LU7tVN8bKtjnMRys6bf+K0UtIe3tkVNEQlRmuvTPvrML47t9sudz2U8skvIhIXcb
	yRYOX7bLE6jl/3TQLTHpGmbR6BrsgInc=
X-Received: by 2002:a05:6512:4021:b0:5bf:d9c8:6e8a with SMTP id
 2adb3069b0e04-5c1bc8c783fmr10241297e87.50.1796136503091; Tue, 01 Dec 2026
 06:48:23 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <4779892.LvFx2qVVIh@rafael.j.wysocki> <23323169.EfDdHjke4D@rafael.j.wysocki>
 <aw37DdotgnnweR5O@google.com>
In-Reply-To: <aw37DdotgnnweR5O@google.com>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Tue, 1 Dec 2026 15:48:10 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0i6FwYqueY+F=WuufMixtkjNdX6wVNfK=fJSC+tH288wQ@mail.gmail.com>
X-Gm-Features: Aa3M54oA6FV_PEfP6UuNv7hd1ckgJmn4FE2OW8R0r4wW6fvIXQlF8otVktMZxrM
Message-ID: <CAJZ5v0i6FwYqueY+F=WuufMixtkjNdX6wVNfK=fJSC+tH288wQ@mail.gmail.com>
Subject: Re: [PATCH v2 4/4] PM: runtime: Update stale pm_runtime_put_sync()
 kerneldoc comment
To: Brian Norris <briannorris@chromium.org>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>, Linux PM <linux-pm@vger.kernel.org>, 
	Alan Stern <stern@rowland.harvard.edu>, Sakari Ailus <sakari.ailus@linux.intel.com>, 
	Ulf Hansson <ulf.hansson@oss.qualcomm.com>, 
	Linux Driver Core Development <driver-core@lists.linux.dev>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 11:39=E2=80=AFPM Brian Norris <briannorris@chromium=
.org> wrote:
>
> On Tue, Nov 24, 2026 at 04:39:01PM +0100, Rafael J. Wysocki wrote:
> > From: "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>
> >
> > The pm_runtime_put_sync() kerneldoc comment still claims that it does n=
ot
> > update the last access time which is not correct any more.  Also the
> > suggestion to use pm_runtime_put_sync_autosuspend() or instead of
> > pm_runtime_put_sync() for devices with autosuspend enabled is outdated.
> >
> > Make that kerneldoc comment more up to date.
> >
> > Fixes: 26236a3e8803 ("PM: runtime: Update last_busy before calling rpm_=
suspend() in rpm_idle()")
> > Reported-by: Brian Norris <briannorris@chromium.org>
> > Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
> > ---
>
> We're halfway between recommending using the autosuspend() variants, and
> not. e.g., pm_runtime_put_sync_autosuspend() still says, "Prefer this
> API over pm_runtime_put_sync() for devices that use autosuspend", while
> you're (rightfully) changing pm_runtime_put_sync()'s recommendations to
> be a bit weaker. And there's even more in
> Documentation/power/runtime_pm.rst that suggests using the autosuspend()
> variation.
>
> But that's a larger thing to rework in the docs. We could either wait
> until we remove .runtime_idle() (so there are zero differences), or we
> could start changing recommendations to the rpm_idle()-based helpers
> (since they are a superset of rpm_suspend()-based / *_autosuspend()
> helpers) right now.
>
> This is more a request for input, rather than a request for you to
> change things. Perhaps I can take another pass at the docs, pending your
> input. In any case, this is a fine start IMO:

The documentation needs to be updated regardless of the plans to
remove .runtime_idle() and it need not be updated all at once.

I'd say let's start updating it and if we end up making more changes
to the code in the meantime, they can be taken into account as we go.
