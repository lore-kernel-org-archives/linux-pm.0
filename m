Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434014;
	b=deFjK1bUyVQ/dz+a+mvuiiGh6dT/iY+jIoMEixtVflWAX+F+7kgDz23o98qrcbwW9e1d
	 x84h8NMj97FUqUKU0BTEzLt21LU8ldvZG+5P5TRYMLMnZ/rq4DMjTOWhNwhSp5v9AiNLS
	 CBJZ/Z2AYqApbYRXDBiXlV9u6WLS4i0itljlWY069dZCMFE5zl7XKZbyOtVBCMzqyzUAj
	 6xpjp9hiHVqhtId1rpWbv0EsXKwdjuIsqqSROrD7A3pH3tWKk3196aINIvGMnCHE6Yj5V
	 RKri9nieyF3ypPm3AHTodyNH0okiYIU8rC2kWrO9eJftoHI1NOUJIpjyaT87kNWZSTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434014;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=eIOVC+H5HgYL/u3mEw4cpYwATwk9belNN+m2YYuJRes=;
	b=K8QTurtUZk+OgbT/eCSOpciOxmCmrm8sX9QYavp/FxOO/CDr6OKxNj0N7yDZUAyyD2xk
	 yabwD45dBjxgRQSeXHOOmKGFwQjLUf6B5xMpLuH79K3iQ4UPb1lLkh5pBZP/Q7/DSR3ua
	 buiwMMlbfBCp512eQZVDcBUiU7j4w5Iem5jPNEX3AUBatKMazMluICHvtQbrNJh8vLk2l
	 q/yUqcOyvHUdZOspLTfoMXSBGXafWCzQV14PoKJtNJCTo8jXu9D94y3O/c2br6ViOtxQL
	 VL1dKiGdd3EdAo7xDFQbihYq0CR1yrmpEVQ850X3cmS3Z1Wgl5wQQb9EVIb5PelD/ZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ejQb/uNH";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAA1D606A320;
	Wed, 16 Dec 2026 15:13:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ejQb/uNH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D898C1F01567;
	Wed, 16 Dec 2026 15:13:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797434013;
	bh=eIOVC+H5HgYL/u3mEw4cpYwATwk9belNN+m2YYuJRes=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ejQb/uNH2FZURB8G94J7OpxqkKxUeG+AHZ9ooc1Fi2TQNzoFv9JyFgcDaV83Fjs+4
	 FV1uuQZcILt9sarQZuRMQAKLifKS4k2eehy5SCAwIXoarqUoezzBDvdDYb5EZ+JdRp
	 rsPQVBwViNv2liO5msrwg0upzBg+leUakMVUq6n6pVOluMkY94SulEyMWHjvGqugLo
	 WwRCtfWxhTNbiBPQml52wt8wY/sCrG/BEZUvHcn6fcwRgTwbGe6sHVYjw7z3VEwkN4
	 U98dYTeIrwhqI1MYYipbZqIG+Kdzyq8vK6RlQKuFKM999VQRT1KXZ6J5TcKcCWK4eT
	 8E/9MGA+hogRQ==
Date: Wed, 16 Dec 2026 15:13:26 +0000
From: Lee Jones <lee@kernel.org>
To: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Cc: Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Rafal Milecki <rafal@milecki.pl>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Jonathan Corbet <corbet@lwn.net>,
	Randy Dunlap <rdunlap@infradead.org>, Ulf Hansson <ulfh@kernel.org>,
	Benjamin Larsson <benjamin.larsson@genexis.eu>, mfd@lists.linux.dev,
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-clk@vger.kernel.org, linux-hwmon@vger.kernel.org,
	linux-pm@vger.kernel.org, Brian Masney <masneyb@kernel.org>
Subject: Re: [GIT PULL] Immutable branch between MFD, Clk, HWMON, PM Domain
 and Reset due for the v7.5 merge window
Message-ID: <20261216151326.GR87716@kernel.org>
References: <20261122-xg6846b-bcmbca-xrdp-reset-v6-0-bf2104a25095@kernel.org>
 <20261211090722.GH49569@kernel.org>
 <CAPx+jO_QBusehuKJ8WJHxBZwHLW-ev+41SQkUTToF-UsbfTBgQ@mail.gmail.com>
 <CAD++jLkAAPt5Zjc8FjaFrKwVXmo-GfsK_5gJpT0PeUPwMqs5DA@mail.gmail.com>
 <CAPx+jO8yNPnn3CHRj-+_FeSivOk44Vd-DEzgTE9P98vAKRaxMw@mail.gmail.com>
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
In-Reply-To: <CAPx+jO8yNPnn3CHRj-+_FeSivOk44Vd-DEzgTE9P98vAKRaxMw@mail.gmail.com>

On Fri, 11 Dec 2026, Ulf Hansson wrote:

> On Fri, Dec 11, 2026 at 2:16 PM Linus Walleij <linusw@kernel.org> wrote:
> >
> > On Fri, Dec 11, 2026 at 12:29 PM Ulf Hansson
> > <ulf.hansson@oss.qualcomm.com> wrote:
> >
> > > Alright, so it looks like you decided to pick up the bcm pmdomain
> > > changes as well. I still don't have anything queued for that, so this
> > > should be fine as is.

What's what happens when I see Acked/Reviewed tags in MFD sets. :)
> > >
> > > Rather than pulling this, I will just defer to queue anything for the
> > > bcm pmdomain until the next release cycle, to make sure we prevent
> > > conflicts.
> >
> > The driver is pretty simplistic so I don't foresee any urgent fixes
> > for it this year.
> 
> With AI, I'm sure one can find something. :-)
> 
> >
> > Maybe this was the first MFD driver with a power domain cell?
> 
> We have more I think, but usually it's better suited to use an
> auxiliary device/bus, at least if it's the same device node that is
> being shared.
> 
> >
> > I'm kind of used to Lee's large-ish immutable branches since there
> > are often GPIO and pin control in the MFDs. If I see conflicts or
> > new development I just take a deep breath and pull it all in and
> > put some fixes on top.
> 
> To me it is case by case, depending on how much there is going on for
> the driver in question. If much, it's better to get an immutable
> branch with only the minimal dependent parts.
> 
> >
> > The only problem is that all the other commits from that branch
> > end up in my shortlog in the pull request to Torvalds, but I usually
> > just write that in my pull request letter and that's fine.

Thanks chaps.  Let me know if you need anything else.

-- 
Lee Jones
