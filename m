Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796688355;
	b=cK/rX8W8PN+b8ikNgu2i0HZPJS9bSVWxirE5SNKpL2vRbfyVT/JgCp6kt2RYLuJ+cYJe
	 DpXcxRY9tiOkotioLeVe0omMiupRX08X3ir6taBX684ZHr9TOSGK6c6cBcXcK76o07stp
	 Y/WeJJCEUH6MkxEUbW4GtrZaFWyQup+YFcgcARvBiLxBWJJUroXbWhULdy08hvm+d81DX
	 kAyOjFz3tL4/7S8vmRxpNU3KmPuHz1eOp2LUgQ10khVpHYadzJTX/KZ9zurZHqxtmjNw1
	 Rr77NJ8ojtk45DUtj9rfKKCdbGvvHoDFGthD2og4vsOkvB5xzLOLSiXxyldoR0mJJew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796688355;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=cjIr6Eg5HGJzOmRshpLGfLy7RxtXCxV1C/Er3kwRQPk=;
	b=p17dgE+5dqtrswB3G/mc5O/nsWemwgbhs1yXhdI0PzFHMDsYIn2K0QonSysXake+eYKJ
	 SsN3lgR0Z7aac3HQfHIkf8MPRwITwlRNsM9B9txTA7lO4F8W6RgqD7y3QAoZX+AqxVJLI
	 C6nlH5wqpfJA5D41Gd6GZaWep2NYd22BlEjKfevCFWZztGFSPnLKi/5aNd+ruxOD23gwP
	 22Xag1k1ZrSFk6RGU0H0cq2qlHPUvNP5NY2IxdgKVT4vfbt1o1vymL44ltQO9IHUFQ8w3
	 dH69fREIIg3+vxkZa+BGdvDhvIwngbbreROoEmGkREWyagtofRbSKTmXw4HFk2fcUKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JjumOZaZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79207606A32D;
	Tue,  8 Dec 2026 00:05:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JjumOZaZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 06C261F00A04;
	Tue,  8 Dec 2026 00:05:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796688355;
	bh=cjIr6Eg5HGJzOmRshpLGfLy7RxtXCxV1C/Er3kwRQPk=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=JjumOZaZXbdbh3JOJBgkm9a8tNspPQUsbcBzrTMWH4BkIgoimEcxRA5JREwZUrrev
	 VGbbKYaCpQirDOUrZGWJKw+XzXXpug3epkZq156Gm7undrSKYPaLllKtFigOhglrQO
	 DOHYtS8TngBXv892jo8RkDqaxr4aOclTfY/1OMduRXfYDH4q+ZGWVV1t3iS3KbHGcH
	 tg/uCnKXYMuF2HMCwaWLAlkwjicmxZuCwTJrUXywPtHEDZd+waMlDu25r4ZXobEE8J
	 2OYSesdHNjYWaWi3na+Ncg3MBMdGTSTCavAigwb9ml32e3MlSWhh+L3OOKq3NEKZV/
	 So/e4tZ+3D4uw==
Date: Tue, 8 Dec 2026 00:05:50 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: Bartosz Golaszewski <brgl@kernel.org>, Cosmin Tanislav
 <cosmin-gabriel.tanislav.xa@renesas.com>, David Lechner
 <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy
 Shevchenko <andy@kernel.org>, Chen-Yu Tsai <wenst@chromium.org>,
 linux-pm@vger.kernel.org, linux-iio@vger.kernel.org,
 linux-renesas-soc@vger.kernel.org, Lad Prabhakar
 <prabhakar.mahadev-lad.rj@bp.renesas.com>, Geert Uytterhoeven
 <geert+renesas@glider.be>
Subject: Re: (subset) [PATCH v2 0/2] iio: adc: rzt2h: Make POWER_SEQUENCING
 dependency optional
Message-ID: <20261208000550.5a423ce5@jic23-hlaptop>
In-Reply-To: <179665663201.71065.13161175594880949024.b4-ty@oss.qualcomm.com>
References: <20261126081155.501493-1-wenst@chromium.org>
	<179665663201.71065.13161175594880949024.b4-ty@oss.qualcomm.com>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-pc-linux-gnu)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Mon,  7 Dec 2026 16:17:15 +0100
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com> wrote:

> On Thu, 26 Nov 2026 16:11:52 +0800, Chen-Yu Tsai wrote:
> > This is v2 of making the POWER_SEQUENCING dependency for RZT2H_ADC optional.
> > 
> > Changes since v1:
> > - Added blank lines before return statements in patch 1 (Bartosz)
> > - Collected Biju's Reviewed-by tag on patch 1
> > - Link to v1:
> >   https://lore.kernel.org/all/20261123113755.3033436-1-wenst@chromium.org/
> > 
> > [...]  
> 
> Applied, thanks!
> 
> [1/2] power: sequencing: Allow desc=NULL in enable/disable stub functions
>       https://git.kernel.org/brgl/c/1c045db66390d675dc595e7ec725e1e7bb116d75
> 
> Best regards,

I've merged the immutable branch and applied patch 2 on that on the testing
branch of iio.git.  Will give that a short soak and push it out for linux-next
in the next day or so.

Thanks

Jonathan
