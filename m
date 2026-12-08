Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796692850;
	b=y9tmBKqd3Al3c2UDf+EbA8FUUjoycpRfEQ+BQY6S8ikHPbzkzFFTNdznqbjt09MoKm6s
	 V3HGDOcU0ren1R80vIw5aB0NA21PYCR2Gc09uN5GC12KYfLu9az7Za0/5RjB44eMcK6Bf
	 LarwKjK70mOqOrZl02Ttts6jw0hc6VNJOSP8kwPr7IjsbLiBwmN5vARGniHWCu0PZGiaz
	 3swwsS5NzKf97Q8jd+WE/x9OKWRm9n5Hm99auv3HWVs6/ylvWJF2D40bcGy6rRi1fJlsY
	 2REKPejyNWOwyEn66AtnZn6TZvgs8ADpAAXEp1j4G2hwiP58ecQLhthKaSe53RxqiEA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796692850;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ocHNtklOND1oPjQ0LSP/swaL1khDdM/2MIjjRjBD3fY=;
	b=3tZC2aHbCTJaYJAZ6NTCeJJfm/MQtpDrLAgRgLGj33aWG12pLa4I6ieB1MXaU44A/4JE
	 lT0QJ5wYJ26KqIYJ2gI9zOvHQ0yq5lPng8HJzMqkRQpIM+RcJuX5vqPd3ZjOq2Jn+rZY6
	 fMb+RjwgfT660HeP7UEGMnYzMDgETxn0q5YSXX3pd+Sl88Xr630cpCJBXyRc4lWzUZqsU
	 c0DEHkO5BrAC+MC/EU+5W1aUWoZ2km1WqHwTPB6B9Vlv7QG5x5EyD3DGNIPLOnxVxNBUr
	 rycx9K013PHM4vK5H3S3+mGDdemxbEL41luroOWkQtesNlNLn5vsJ4RCIadywtHGVLQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=IrxF7Xvj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85B40606A330
	for <linux-pm@vger.kernel.org>; Tue,  8 Dec 2026 01:20:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85B40606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=IrxF7Xvj
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c5572d0ab22so91498966b.0
        for <linux-pm@vger.kernel.org>; Mon, 07 Dec 2026 17:20:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796692849; cv=none;
        d=google.com; s=arc-20260327;
        b=k3XTNwnPMwl3gdLLXm6AQZOuMlvpmrn5aG+MdQrxXxqAQoYbHPVU72k6ciHO4pyJyM
         e78yFTsPrzA4RrHjm2CA+C0lUbV6RueoKsuI0JXGvAjtxd4f4Icfxl/x8HO5rfZ6hqR9
         XhUn5nA/pblhJIWGsFU5InKPglr1OpqZsZWKGssl4eoZh6mARLh5tA5JYyyzMTQ05+VR
         z3/JfmfO5REe9rmAOO5x09vVaL3XoZXs+DdWDLIrYRaYJnbPXge90PEdM4f/GAPQcqVO
         Nbz2oEqqnTZQWsapDC8Z/RTh6hHBXE9UZsgZv9sjO06GmK632UAKvhfoboo7teSFFWeb
         Pspg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ocHNtklOND1oPjQ0LSP/swaL1khDdM/2MIjjRjBD3fY=;
        fh=1uET3QTvDB30JStv//dcGFgd08kqXFTGLuM4ASMkquw=;
        b=IgzkR/9X8aBDYktztj8R6dMcReL17dKoaLKrctv24hyyYh7NdzGVTmApsOmgZo2ke7
         Q2+P+4Qgxs9mFTwNOEa/QgGBw69V9bZigE4DRXfqxyNWdm/ygun71n+SXhSaMwsV9ufI
         JPz58OufoFDJ073bZAwtdoVp7dL9aXvXZa1ilSzFK49sdLHRUJm43joJWAyXj19rCc3X
         WgjuxVg25mvirnnq6JTOX6VfKGIU2Hg18GM+u7wk1uO6W0jKAluJcn8dWiC+RkLujzTY
         LoPR2rgsNQZ1+CNoT0XMBMQNbjx87lYWg0k6+dOIW1RQf6U0VCnx1Q9MazNEb14RLs67
         McIw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796692849; x=1797297649; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ocHNtklOND1oPjQ0LSP/swaL1khDdM/2MIjjRjBD3fY=;
        b=IrxF7Xvj13Uu0ahzO1PKxpmWBPdVRK0ICfqbHpfZTwzr5pJsbhOtHOVIEhENNEG7W8
         eF4UXekfWAEVAD4sPmZ68FX2A9Q27FieNyoVwIjPb6/YmM4I/MJHl5zGGMS38O0JZZhV
         4z/o29J6vkvkXjQHYyLbKnf3tpqj+m+eB7pEl/sivjb5OO0ybYXd01nZwKpXIXh+Miod
         VBTFUevoquYRpSx/G3oZBKSKJtBrMMaHQE5NBAnGyI/IJMVgABL7vpuKjknps7HF/4rR
         msWP8x4dH9VmyrUXq0uDZfZ0DtoHiHrsNlIdfw82kpwAD53nvz2bfZeUbsJBnk0AHsx4
         zY1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796692849; x=1797297649;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ocHNtklOND1oPjQ0LSP/swaL1khDdM/2MIjjRjBD3fY=;
        b=gPdsaV/fUuINd4h491ZzB6qswP76NMeYS9/7bO502vwGVwtl66JNa/OAeiqFQwFRWP
         Zlu4DuYU8r4L9piwotRw7lnQYLGofRfJKhQMdviUFqhJYJ/3P+9py5i9VnvjMs6HZAf4
         6TQdxFZT9XXaGoQM+HGw426uuGWzpMKp2Ved5SD9XZuBAdvt1O4yk7hCWGb71cB2mFa1
         vLmneHhwZZ04qPOjqLtf9MpVJKMjq2+lXeXC422MFabW8Wgo5byN2Ob6WA1oQtkuJgbF
         kjSg0ywoS67ahlMuJVnXPAdpA4sVZ0gU8omZXy6EkfGBWp2QZDhi/kv+VvMjMy6rPrpp
         tVXA==
X-Forwarded-Encrypted: i=1; AL+hErHI42aQ4gWafinM34Jjfao8lBQguaQCjlVpEoCadJ6AKCuN2ZRx1L4XJVFZVg4NpTX6KNyaabw7Kg==@vger.kernel.org
X-Gm-Message-State: APuU4Z/OyLJjQ9bUEwz15WzMrwtiYBEuc1hyLXL8xklRCafdrxX1dcAD
	650+/ZKXrzMVpSYShkXaKWNmEv7mqsHrwBLWZ8iPQaaPfSQKj300qq397UqaUae5XFksDbfhaxU
	h0i4FxtthyYCmIIZOfmc5purQuLVtMRe8Uyr5YgCwTuMaOc4mR/FSqb7bRTk=
X-Gm-Gg: AZFdTZdx0a/f58cD+SpqjvqvxrnjsYjXfyTC37hJs7u96GTYxh/G9LNI77fGlsrtPWa
	GiTv+wGjedTyCC4wUhPkuImr95siMG+u99D5gWgHj/dBkjBdBlqw6xcwE1SOttIFOj+RlIKzqGf
	AK/ZnKz0C4QGO8wR2UiDG0Ktra94KWsU0dbySebZl2dXFKQdPn1v+7ku3J7n1/JXt0JdJBhR6ox
	JLfkV3fAGUmH9xCCIlzE6GUzPPYW6n+WsrFGp5s2brhXx3fcss2PljgZch+i0xnMyDtzzGV6KvL
	zOzjK7Qe7fgS+HiN+jcZbboh3Gv/LAEDKZZpmjmUOZtFNyZYovMmL4cGD4VgEpJC6pRxMNmcKy4
	RJ+kV7/4H6F7K/7d6k/IE6KW6SR9eKOQXZBF/4PCfIlfTsXZFfH9PubsQrJy1855Fw7Ca3Aw=
X-Received: by 2002:a17:907:728f:b0:c55:678c:5cf0 with SMTP id
 a640c23a62f3a-c55678c5ea5mr222531666b.13.1796692848584; Mon, 07 Dec 2026
 17:20:48 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201061304.2825419-6-wusamuel@google.com> <87ik16kzg0.ffs@fw13>
 <CAG2Kctrb0jgLONPzxjFtpE0O-dBtLTxh88oj8HXhLFC6gMeKqQ@mail.gmail.com> <87a4mgk6km.ffs@fw13>
In-Reply-To: <87a4mgk6km.ffs@fw13>
From: Samuel Wu <wusamuel@google.com>
Date: Mon, 7 Dec 2026 17:20:37 -0800
X-Gm-Features: Aa3M54raGqk3JXg4X5kwYdPipUC7XnxU6Y5eSteZDOdNfwGCj5BHgpywf1PXAvU
Message-ID: <CAG2KctomkCODFiqH9Q=c=p6Um-4UrHdr9YPkpcPhw-kS9KD5cg@mail.gmail.com>
Subject: Re: [PATCH 0/4] alarmtimer: Reject suspend earlier when alarm is imminent
To: Thomas Gleixner <tglx@kernel.org>
Cc: John Stultz <jstultz@google.com>, Stephen Boyd <sboyd@kernel.org>, 
	Miroslav Lichvar <mlichvar@redhat.com>, linux-pm@vger.kernel.org, rafael@kernel.org, 
	kernel-team@android.com, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 3:35=E2=80=AFPM Thomas Gleixner <tglx@kernel.org> wr=
ote:
>
> On Mon, Dec 07 2026 at 12:10, Samuel Wu wrote:
> > On Sun, Dec 6, 2026 at 10:59=E2=80=AFAM Thomas Gleixner <tglx@kernel.or=
g> wrote:
> >> On Mon, Nov 30 2026 at 22:13, Samuel Wu wrote:
> >> >   alarmtimer: Bound wakeup source timeout on suspend abort
> >> >   alarmtimer: Extract alarmtimer_get_next_delta() helper
> >> >   alarmtimer: Reject imminent-alarm suspend in PM_SUSPEND_PREPARE
> >> >   alarmtimer: Hold wakeup source on resume for imminent alarms
> >>
> >> I've applied the lot on top of other changes which fiddle in the same
> >> area. So I had to adapt them. Can you please double check whether I go=
t
> >> that right?
> >
> > Thanks for rebasing and applying the patchset Thomas!
> >
> > tip/timers/core mostly looks good to me, except for how
> > freezer_expires is cleared in commit 182ec6e98482 ("alarmtimer: Reject
> > imminent-alarm suspend in PM_SUSPEND_PREPARE").
> >
> > The clear moved from alarmtimer_get_next_delta() to
> > alarmtimer_pm_notify().
>
> On purpose. Because otherwise your resume mechanism which evaluates the
> next delta would miss the freezer expiries, unless I'm missing
> something. If so, we can happily keep it in next_delta().

Agree. freezer_expires needs to be reset before the freezer phase sets
freezer_expires, so pm_notify() is the natural place for that.

> > However, I see that alarmtimer_suspend() can also run after
> > PM_HIBERNATION_PREPARE when using the "hybrid" HIBERNATION_SUSPEND
> > option. So alarmtimer_suspend() can see a stale freezer_expire from
> > the prior suspend/hibernate cycle.
>
> What a mess.

It complicates things...

> > Some idea like this in alarmtimer_pm_notify() should do:
> >
> > if (mode =3D=3D PM_SUSPEND_PREPARE || mode =3D=3D PM_HIBERNATION_PREPAR=
E) {
>
> I don't think that works because HIBERNATION_PREPARE runs early before
> hibernation freeze and then suspend_devices_and_enter() comes way after
> the freeze and therefore does not provide a valid

Admittedly, I'm not as familiar with hibernate as suspend, but these
should be the relevant pieces:
1. alarmtimer_pm_notify() =3D=3D> clear freezer_expire
2. freeze_processes() =3D=3D> set freezer_expire
3. hibernation_snapshot() =3D=3D> snapshots & write (takes seconds)
4. suspend_devices_and_enter() =3D=3D> reads freezer_expire

  HIBERNATION_SUSPEND does steps 1, 2, 3, and 4
  SUSPEND             does steps 1, 2, and 4
  HIBERNATE           does steps 1, 2, and 3

Because userspace tasks stay frozen from step 2 onwards and
freezer_expires is an absolute timestamp, I don't think the long gap
in step 3 would invalidate freezer_expires.
