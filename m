Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.218.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796633429;
	b=v7R3KfNBwqGhKGCni3vG/Thm0LUJPXzcKuT0wEM+C7o4QkSWIJzGdDO0ngg4SU3iUbq8
	 96DzkXdJ/QVvtrk1Z620d4qu4sToyHS8nbI0jNqz5nK/uJDntV0jy91Ajk+r6ngi8Oz7M
	 32hHw2Sa/v49jvOGig1FjGMn0P6RTuMzJgyFTvGKmOdpImXADP69c6t9G1MvpUOcHQdf8
	 5TGhWFbDGaylSjqqOYrzaW2bTEXieWSmbN3s/JBlbJ8l/+3uSahO5KlMBk5m5uasfy1M9
	 GjUW/KelpL/zTv8R7dNruPq3rtgzLi2BDCBKHB/VpmQJP9oiLc9CTxj8KkYxJe0NRAg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796633429;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Rr5ilkDwn6FLNBDNPHmh41HgMa9tH7KYxdSy2w2Pa4o=;
	b=zoWPHiuIo3ui22lWUcIgUY5u8V06E4qxPYmTnmzTmjUDwv4lyDprYRENiF3IeMQvEC8S
	 Ur8zGmrZAWdjdWeM/8r/xbp6EVPocCTU2E3H0Nh8lIs7bKxwrEEkAEm5k9NEan5O4hYiq
	 0DGIfDqJn5K0gyh8pVHQnPk4EjaTAMQcTBuFEGGjxWQSFg2C4nUrxJhRulBDeAgDNpuLb
	 dIR/IuiiWr/fZMXTcpbbAmbE6pMpteDPPq2ZwGgDHGX+6V/J40RNEYaaOQs3J3/v8PhvH
	 MgCyxGSRRCRE9q3HSvo7Ugpyth0A3KdtfyIKYWkeaw7x/jtujs6wbmuZJTbPKcokFtQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MjxCE3qX;
	arc=fail smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4F07606A324
	for <linux-pm@vger.kernel.org>; Mon,  7 Dec 2026 08:50:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4F07606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MjxCE3qX
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c554563b826so214242766b.1
        for <linux-pm@vger.kernel.org>; Mon, 07 Dec 2026 00:50:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796633427; cv=none;
        d=google.com; s=arc-20260327;
        b=LOj3JKWb3f7CLLuciPG0iaSY0/7jpHc85fG5pOkY0CzBEiPfCc9BCks1PDyqbIQCst
         mGH8M4g5B/uysQXU0sc5l+WRWvfvf7wcZ4tlgzxPryBgydK9CHu/JhwzPFok+QOqv155
         4g42RNHBvvManD3RHO1+UEHd2Z0/msrcVojvf5aNgAoRptysCY/ZNA87CRklA9Fxn3GQ
         AQbeDp1rX5gixgX6Mhi7TvZWFJuXkDJNerwcASU61EY7HzUXZxgF+mvhsB+qMlNkezil
         KP2jL0kLiy6vuzTOOhl2nTvIKYOtWprh+9Mp5NsKB2yrMNuDD0bLc9y16U51HWWyfPX4
         GTCw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Rr5ilkDwn6FLNBDNPHmh41HgMa9tH7KYxdSy2w2Pa4o=;
        fh=dR6BYbfS3Q/BMPIWOpxPrtzi9Oy0V8lMO5W4OlqPR4A=;
        b=c/GIqteTv1ke3DGy5w5kMo1jpHShSCJxKDJIj+5v5jLg0a5hp8oBFq1BwvG6R702Vg
         TujNSkwjze3UbuxZIfcpNE6qEe6leuQefDu9swqjPpaq70ZhRgK2V3nyRuB/qb93aTOH
         s3khOc+n9eNVv0xpia43yJINKFrKl9ViTQtINJXyhmh11oe3ejkxJ2AaLI57KT2pSBRy
         8Bqv2dVHNxfxeaj6f+7Z2na4d4tuQcp+0ENRBu8fIZTJUGAR0aiZp12CvBVemMA67pcK
         U2bDm79RYQ/appNRuE0j5hqQEBKlb+sfAfhzldLHnMoYrF37gOEvthcpNW54xis4Y9mg
         +nDA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796633427; x=1797238227; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Rr5ilkDwn6FLNBDNPHmh41HgMa9tH7KYxdSy2w2Pa4o=;
        b=MjxCE3qXToMJeNG69+xsQgxyTF4VFUlF747rocVHEKVlth2co6hRgnivw/Mc/XOgul
         cQFaOpP1IAhferhhdv8LQ0lgO2TVstELux9FYyNjvnMVfkYsjqiKN8hczRAFCWvVBnNi
         TdMd14dq2FZ+kSfRmVb+VBGHk4vPRNIg1PaooWW/qsKqfJiVJkRBUrqzHMot2JeJb9ge
         3A7C63sBrRwQsXrJS30zcX3xkeV4PbKmHttmLuGrbM/XsRxgWOSuRuJrtfsA9Xl9a2Io
         vSm2XOttXoMz6PEmr+5u2ICvIsDIzHQQqF0MeOSnWSRieMFx0SRHCqkiHf0HIQFQCPWD
         yKXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796633427; x=1797238227;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Rr5ilkDwn6FLNBDNPHmh41HgMa9tH7KYxdSy2w2Pa4o=;
        b=ob4fE9p/bJ4fsYkrbcF+mnSbc+SRyfrX1+mLD1UVuerun5WHWLLe0vz65mU8hvA/DA
         HrUeQeOa4bBmQavbhNK96MSfS4blK4VTbGZ9aagwOA7PAJ5NyZEbwqIrQuj63kK4Taxc
         E5vds1w9PE7/fXc+veCGe61SRROa4tOtFUTOUl8Ktkyx2I+9b84VL7JIZHHTBGjS+Uz1
         RTMU5HhlidGEAN2mu6onwtqYkTMBU/wt/keISnJRtc0Aj64zyAPH7N1m7wxCjtUpxFMs
         H9LMJglb8mzx/LzzJ1BGFAwT29B7+UjSbWvA4xnUBA1rGJxpJ2WbQfxwyFH+zQqfesZM
         ucWA==
X-Forwarded-Encrypted: i=1; AL+hErFegqVmnomLDy+g5cLHX/8iiV3u7dknRen0OkGI273MdPguFmjA7RzX8XlbOJZokEg5E1YOTx2LpA==@vger.kernel.org
X-Gm-Message-State: APuU4Z88cuR9jp4+a/BvVieQsK11XvFvzJN83B5Sgto61/4y9TBMvsJk
	fGoS1AnEirsEc9EE/VUz/rrjOA08JeoZ3bEPfpLx5QMuxdgJFc9iDU4LiQhmPqvjmBoJ/KHbQJa
	KNkBrWpTmnBnjF+61MXVmLHeGKdgudOU=
X-Gm-Gg: AZFdTZdqymUC1kLVZjUJtFYWeAdxUa8KzS3WfADci65VcavPrP9UzXxLCvQ+kBvLcnT
	qTONACkVIq6jUmEUsAMmxFfRlT8WfmFaCGK1XcsAUftu56X+9O/7zcM7MeBQ7br0ZmDS7iw74CQ
	vsmVTm1waExI8XfZFv+/46Arms+4sQmd95JwlX0hC7Jg/KWaUmJFaMEQUcCrZdEmOyCdRL3GQAe
	5vm3uNBdciLSJMJ+rP2YlMoAzNa+64KQRilqDO6EHcrW96OWdsVM+OrvAz+aau8zfvJkNrfsTm8
	h7lISVc+qY5M2f8VYuD4lLnIeeHluIgQw+p09gyc4fYbl5GZIA5IVzcFHOMlGc7E/5hLWFHkAiq
	xhfhlDoGAlI7zdKaCrCYuvyIcSni+ObSjiOe9QTZpH0Qoh9YUgOovJH09IbQQR1Z/rxIpmXZdwi
	LJVD+lzizXwyX1/uRh0zagisHZ37fSJERhpMaRcU81bR0Fk/KTacFhi49Bk5cWruPGYjmxGxqRy
	OM=
X-Received: by 2002:a17:907:7b94:b0:c51:369a:4263 with SMTP id
 a640c23a62f3a-c5249062439mr847425966b.10.1796633427086; Mon, 07 Dec 2026
 00:50:27 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206-axp192-v7-0-0200fc77da53@gmail.com> <20261206-axp192-v7-8-0200fc77da53@gmail.com>
 <axTnsH2GJSzR2I9C@google.com>
In-Reply-To: <axTnsH2GJSzR2I9C@google.com>
From: =?UTF-8?B?TcOhdMOpIE1vbG7DoXI=?= <r4nd3l8888@gmail.com>
Date: Mon, 7 Dec 2026 09:49:50 +0100
X-Gm-Features: Aa3M54oAQ7GdoW-zSTzUx6t9FAqrsZHYJ51udLBtsbG5ph7K33ufQIOfrdXSafE
Message-ID: <CAGj8ho2r_pW2Se-NerE9hAyrZ84NmJ3kMouow2s=bUG0ZBN-6g@mail.gmail.com>
Subject: Re: [PATCH v7 8/9] Input: axp20x-pek: Add AXP192 support
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>, 
	=?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>, 
	Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
	Sebastian Reichel <sre@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
	Lee Jones <lee@kernel.org>, linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org, 
	linux-input@vger.kernel.org, mfd@lists.linux.dev, 
	Aidan MacDonald <aidanmacdonald.0x0@gmail.com>, Alex Bee <knaerzche@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Yes. The AXP192 cell passes the short-press and long-press interrupts
under the existing PEK_DBR/PEK_DBF names. So the driver still requests
both and with press_events_only each of them reports a full
press/release. If you'd prefer I can give them their own names
(PEK_SHORT/PEK_LONG) in v8 to make that clearer.

(I'm switching to this address for the series from v8 on.)

Thanks,
M=C3=A1t=C3=A9

On Sun, 6 Dec 2026 at 05:44, Dmitry Torokhov <dmitry.torokhov@gmail.com> wr=
ote:
>
> On Sun, Dec 06, 2026 at 04:09:00AM +0100, Moln=C3=A1r M=C3=A1t=C3=A9 via =
B4 Relay wrote:
> > From: Moln=C3=A1r M=C3=A1t=C3=A9 <matemolnar88@gmail.com>
> >
> > The AXP192 has no rising/falling edge interrupts for the power key.
> > It only raises short-press and long-press events, after the key has
> > been released. Add an axp192-pek variant that reports each of those as
> > a complete press, so userspace sees a normal KEY_POWER press/release.
> >
> > Set the variant info before the input device is registered, as the
> > interrupt handler now uses it.
> >
> > Signed-off-by: Moln=C3=A1r M=C3=A1t=C3=A9 <matemolnar88@gmail.com>
> > ---
> >  drivers/input/misc/axp20x-pek.c | 29 +++++++++++++++++++++++++++--
> >  1 file changed, 27 insertions(+), 2 deletions(-)
> >
> > diff --git a/drivers/input/misc/axp20x-pek.c b/drivers/input/misc/axp20=
x-pek.c
> > index a02cdabcf..739da57ca 100644
> > --- a/drivers/input/misc/axp20x-pek.c
> > +++ b/drivers/input/misc/axp20x-pek.c
> > @@ -35,6 +35,11 @@ struct axp20x_info {
> >       unsigned int startup_mask;
> >       const struct axp20x_time *shutdown_time;
> >       unsigned int shutdown_mask;
> > +     /*
> > +      * The PMIC only reports short and long presses after the button =
is
> > +      * released, not the edges, so each event is a complete press.
> > +      */
> > +     bool press_events_only;
>
> Does it still register 2 interrupts?
>
> Thanks.
>
> --
> Dmitry
