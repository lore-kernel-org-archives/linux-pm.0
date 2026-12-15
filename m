Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797356745;
	b=ONsQIDpn4mOgGCgxdcRMrD0ambwrJiGrVu5mwvkwPc9CnJIR0LYE3yK1dmYa5qVs6s4k
	 Z82WY4e2XP8iWNn4slQliw2w4Z8/Zzj6xfyYxQyplkaka4PPtjXZ57cMgRGxAd+0v0iMt
	 bibbD+x5iwQpnAkbSo2BNTwP1UaolnTupfsJRV4+Z6IjCBCo36awICdUrZjwAiSFl8t2N
	 nPdyQkwnJENnTRVZVhBIG31K0W6MqbAaOhPxL3w9DdJuMEDA2X+orf+fsBhdE8Plsn1io
	 lqFem+/zTyd17p4uXZUKsJ1Nqw2ec+EPqgmKbcKF4SVorf0SF2cEHqsVAHg/GvnXIPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797356745;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=G8f7jGb8JH5yimr5GQpcnZdvcG5heih1stfrHrShaus=;
	b=MCn/vh+KEbTZ/8/l1roAY7VS115gu1Zjz841MTN0Jd77NzosVKAqKopYbCmtgJKJyxpy
	 YS23pob3uGsLCMxUKlQ5Ca+YY/WSxYJs7zT16Co1vB/Au91C1K54oV11tw9D0s7eanB3m
	 rNzkURfickERbmEsvDoeMuQWAJiqYsGRC54J9mya9LqDYYwA6BW/aG7b/dVmcIZyLLj9o
	 wixXLqIeZniRGkYwjYiX6nL8nFkgbZSZo1GM3n244ygMHnRzaxcAmT8cPd1hY23MlKewE
	 k/Eo5Xz0Mh1+AsZubCPRsUOikvJtp57OKGBF8UMjrc4vrUucyvoiyC2njDXgbMIt6dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SpnXRhQX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A0E2606A31D;
	Tue, 15 Dec 2026 17:45:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SpnXRhQX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B342C1F00936;
	Tue, 15 Dec 2026 17:45:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797356744;
	bh=G8f7jGb8JH5yimr5GQpcnZdvcG5heih1stfrHrShaus=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=SpnXRhQXNnyqrOwtrw99MQjwbohMS0fd6vwH3/FzTfrxTHN8r+aK4KK/tmMpZQY60
	 2+SvRbc+BkKBD75l3YVR+N2Ffew8aFOFlwuhcMacVRxNtUFDgVX5UYqEy6j19DUEt1
	 PkklVm1YswuR/ZDokGEPzy0+FmROfI1q/fuiqKh69P8A7R1xERyhtg2nIkrdKa7TGk
	 wLAV5UMp+FvDauP3Ug0FJZMBy/S9VNGyB4GHQewxAr2c2wLB5DTSEguFGUHYBnEPDZ
	 SqQYkOyZmLTJdcsTKtA1KNsGtwJ2w2TrelfoO+MBf/cA5n8THuzmkHTiW0jEm413vZ
	 na6p4nCkHaKgQ==
Date: Tue, 15 Dec 2026 17:45:39 +0000
From: Lee Jones <lee@kernel.org>
To: Stefan =?iso-8859-1?Q?D=F6singer?= <stefandoesinger@gmail.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Ulf Hansson <ulfh@kernel.org>, Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Agustin Santiago Isasmendi <isasmendi.agus@gmail.com>,
	Navid Ghahremani <ghahramani.navid@gmail.com>,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, mfd@lists.linux.dev,
	linux-pm@vger.kernel.org, linux-phy@lists.infradead.org
Subject: Re: [PATCH 2/6] mfd: zx297520v3: Add socsys to the mfd host driver
Message-ID: <20261215174539.GE87716@kernel.org>
References: <20261120-zx29usb-v1-0-b0433258e51b@gmail.com>
 <20261120-zx29usb-v1-2-b0433258e51b@gmail.com>
 <20261202171205.GB98551@kernel.org>
 <nsvnPEOCQFCLVklhhR9zXQ@gmail.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <nsvnPEOCQFCLVklhhR9zXQ@gmail.com>

On Mon, 07 Dec 2026, Stefan Dösinger wrote:

> Am Mittwoch, 2. Dezember 2026, 20:12:05 Ostafrikanische Zeit schrieb Lee 
> Jones:
> 
> > > +static const struct mfd_cell zx297520v3_socsys_cells[] = {
> > > +	MFD_CELL_NAME("zx297520v3-socsys-reset"),
> > > +	MFD_CELL_NAME("zx297520v3-socsys-power"),
> > > +};
> > 
> > Where are the drivers for these?
> 
> The power driver is in the next patch ("pmdomain: zte: Add a zx297520v3 power 
> domain driver"). I'll mention it in the patch notes in v2.
> 
> The reset part isn't there yet, I plan to submit it in a patchset that adds 
> support for the Ethernet controller. I can do one of three things:
> 
> 1) Simply mention this fact in the patch notes
> 2) Remove it here, at the cost of an extra patch for adding the line in the 
> Ethernet patchset, spread across kernel subtrees
> 3) Send the reset driver in this patchset - although that will just move the 
> unused-for-now code from one place to the other

Either 2 or 3 is fine.  1 is not fine.

-- 
Lee Jones
