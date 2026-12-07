Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796672102;
	b=SA2udOSAyUGKy/x6TCjNds3mgQ8v1HUo9XlL+kTJ2SUaP+DUuz/kYkTJrYjAKljiwUlp
	 j0K7YBYX4juo7fPegEUwyWlmacvImacDm6i6gyITaTvGOIGMc7FQo1WloucmyMYrbt5ZI
	 cPX6XbMiquue+FE5i/tRJVIMrp/KTn/KKDDBvCmlrg0TsaUu6JzPJqR/4MAy4BqNIfx5y
	 5Jh+YQ7cfJgFKeVIuqeRbz9zy7g/WyqzxJpO2AyuqISfB/tYBIkF6AfYTG5Jd8nmh7iOz
	 vMRT2Kc80VqiXK9SIm8QX+1HVUtZJh80y/hZpLDCUqyuUA5xPnKLxwpR9SRQaigyXQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796672102;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=MOG/lti95T1sSRJdLyap+6+t7xWFBBdcrhChM9cyAUI=;
	b=RLiDUnaEwjQuq5RQEpW9LSqhqVeE6EaS9F4lT0mIGHxodtgU3HZ/r4bvw6JIVrtw2WFq
	 rC+1/HRT36bPk6LXRUoZNfF0S2SusMknYkqllXXwoR+vpCR5nrSuNcIqCKEWSAHK5cyWY
	 zAnw3yYNYsHjO+eMeIwoq6yKkr0AaHY7iixG9aza7pZpjRV5yAQtXhbANbTfSmduqKuH2
	 eCoLk2VagoHbCxE886VbP5ocPFYRRJTilRF+DVdWSUIEXgnCsDyEDhCGk2NW4/vt8lQML
	 z5qa4Z86rC958I1aEqKgBnjpk+c0qCkNmbwMQ1sWnfnWaDw579wjs8ya5IoN9tE1prA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Df1jiBCm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03891606A32F
	for <linux-pm@vger.kernel.org>; Mon,  7 Dec 2026 19:35:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Df1jiBCm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D68B41F00A13
	for <linux-pm@vger.kernel.org>; Mon,  7 Dec 2026 19:35:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796672101;
	bh=MOG/lti95T1sSRJdLyap+6+t7xWFBBdcrhChM9cyAUI=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Df1jiBCmEKGhUGSYN9+3FUEVUmQ55QnPkEibAkS5lmH9ntiMnxCCrhkcUI7vw/nEq
	 X0YVUn3iD3V2CFEwMe8dNy4jY5BnQMGMj5AXiD0/JLdlvkkJj3qzPtyce6ceB6FO7q
	 zdA4eDOMFFFYK+DzMSdiczeCaCPDcqoS4rwPd0bjpvLSWFI70cePLfCoI+SClAPyEf
	 NBGjFk2Vz17AaF+cetlYhcy4IMTIm9MNnNAyfiF14I/1roP3+6Tr/bs/Pei9HrCb+l
	 KBCYIaW2RFwB4BW7WJOhD5ExdtMrjogm1yAgyZVNNVSCKYuPV4gzC14AB8ZkkK9QSo
	 pumvZaWMnGwSQ==
Received: by mail-lf1-f47.google.com with SMTP id 2adb3069b0e04-5bfbc67991cso84829e87.0
        for <linux-pm@vger.kernel.org>; Mon, 07 Dec 2026 11:35:01 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFQWMR+frtGHCzC4s8gzr8hYo1Lx9ATK47pqySg7EJkoUBGk70xD0wU1jlNqF9kAvKJJd5tFVqO6g==@vger.kernel.org
X-Gm-Message-State: AB4q+uEMO8GR/iinehm9j7w0ejRGrzl3jDErpKXOwQnsz078eG6gBJFL
	v6vz7wU4kYBgC1E9zqneoR60gHsE2spwvM7Wc5GCZDveS0Csuu0x9KQKaU2S+xQjIRq9YXImvDo
	VnW8pfaZ9bb2yH4x/8NHCs1RsXrxi01M=
X-Received: by 2002:a05:6512:12cb:b0:5c3:aa1a:5200 with SMTP id
 2adb3069b0e04-5c3aa1a560fmr18659e87.30.1796672100303; Mon, 07 Dec 2026
 11:35:00 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261120181620.12648-1-sumeet4linux@gmail.com> <CAJ9orWRRs7DFk7dKkYoJAzGJpoP2S2ofYZedW+XT882N1QKoHg@mail.gmail.com>
In-Reply-To: <CAJ9orWRRs7DFk7dKkYoJAzGJpoP2S2ofYZedW+XT882N1QKoHg@mail.gmail.com>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Mon, 7 Dec 2026 20:34:47 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0h-UMdEZKPBvwFLjLcBBia5aXRPSQc-honMLVE0GTmLZg@mail.gmail.com>
X-Gm-Features: Aa3M54ouombiYmsekDe5nku094Eg1FApjzOU8GgeksiSoSeRKKzzz6g-s9inWUU
Message-ID: <CAJZ5v0h-UMdEZKPBvwFLjLcBBia5aXRPSQc-honMLVE0GTmLZg@mail.gmail.com>
Subject: Re: [PATCH] thermal/debugfs: Fix truncated cooling state transitions
To: Sumeet Pawnikar <sumeet4linux@gmail.com>
Cc: rafael@kernel.org, daniel.lezcano@kernel.org, rui.zhang@intel.com, 
	lukasz.luba@arm.com, linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 5, 2026 at 9:35=E2=80=AFAM Sumeet Pawnikar <sumeet4linux@gmail.=
com> wrote:
>
> Gentle ping for review.

It's there in my linux-next branch, it looks like I've missed sending
a confirmation email for this one.

> On Fri, Nov 20, 2026 at 11:46=E2=80=AFPM Sumeet Pawnikar <sumeet4linux@gm=
ail.com> wrote:
> >
> > cdev_tt_seq_show() can truncate cooling device transition labels
> > in the trans_table debugfs output. The largest packed label,
> > "65535->65535" needs 13 bytes including the terminator. A W=3D1
> > build exposes this problem as a format-truncation error.
> >
> > The buffer was sized for an assumed maximum cooling state of 1024,
> > but the transition identifier reserves 16 bits for each state and
> > does not enforce that assumption. The signed identifier was also
> > shifted directly, which can sign-extend the upper state when bit
> > number 31 is set.
> >
> > Decode the packed identifier through a u32 and size the buffer
> > from the largest representable transition string. This prevents
> > truncation and prints both state fields as unsigned values.
> >
> > Issue reproduced and verified with a W=3D1 build.
> >
> > Fixes: 755113d76786 ("thermal/debugfs: Add thermal cooling device debug=
fs information")
> >
> > Signed-off-by: Sumeet Pawnikar <sumeet4linux@gmail.com>
> > ---
> >  drivers/thermal/thermal_debugfs.c | 11 ++++-------
> >  1 file changed, 4 insertions(+), 7 deletions(-)
> >
> > diff --git a/drivers/thermal/thermal_debugfs.c b/drivers/thermal/therma=
l_debugfs.c
> > index da02d8f179b0..107569d12965 100644
> > --- a/drivers/thermal/thermal_debugfs.c
> > +++ b/drivers/thermal/thermal_debugfs.c
> > @@ -322,14 +322,11 @@ static int cdev_tt_seq_show(struct seq_file *s, v=
oid *v)
> >                 seq_puts(s, "Transition\tOccurrences\n");
> >
> >         list_for_each_entry(entry, &transitions[i], node) {
> > -               /*
> > -                * Assuming maximum cdev states is 1024, the longer
> > -                * string for a transition would be "1024->1024\0"
> > -                */
> > -               char buffer[11];
> > +               u32 transition =3D entry->id;
> > +               char buffer[sizeof("65535->65535")];
> >
> > -               snprintf(buffer, ARRAY_SIZE(buffer), "%d->%d",
> > -                        entry->id >> 16, entry->id & 0xFFFF);
> > +               snprintf(buffer, sizeof(buffer), "%u->%u",
> > +                        transition >> 16, transition & 0xffff);
> >
> >                 seq_printf(s, "%-10s\t%-10llu\n", buffer, entry->count)=
;
> >         }
> > --
> > 2.53.0
> >
