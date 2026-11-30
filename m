Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796000245;
	b=APwlCToQgJBTi+wwqcwNwRMcn2u58LaA/6uCtwov5TQvVUYXSKGyD8fIXN11bUn2BsQl
	 hhRy2RayJoQ6T//11co5dYauDCcWN3HHO7TagbQX+nGGXy7fLo12WeGRzXS9ZLtpkE9tJ
	 1WtjduKU3ssf2jNXF45iWN4NkLUqFx8TS54VdJ4aGhYr+e+Ewmu+LIO25jMyc8g4XV4Pp
	 HFvSrgXtsUfHMCYaYuxYHgs3EMTrUgC3cXuKR7W10VPPTZDgLyyuTv/u7ho/1cpAfmXmQ
	 qWrjOX9ZpWD24otTamuzjDpo3pBJQ0S7pqiutnlYbCDAB0DnqHJyksiTVL75ZyCuq7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796000245;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=qBEvfyqyNem9aj5u87PCwnFHR7+gQr+ijWvO9gj74M0=;
	b=NBy0ZmdDBFZUoY2ZB8Qqnn8aa8y00bUcWaKGP7IsedObzLQ3kB2aYV4DYJMQLQHkVcT7
	 1yI6yKMOA1KEH0kwNEkgPKTPQETvoMWCL518lbSBcLkwz4hQ5CxcrTllAb0bZONWCjJMv
	 j0lzed/jaAcyyfxmjzO3FP4ZDLnZ/g3vfV7Lw3cCDc4YvT4/RvZAeNYk21BahQdda+Lin
	 WTABUPrdFyTzp/v+hYxaYuYKeug58y+g8kuqOW8TEQv5nB0agPuKorDVUXiy3P/GyexN7
	 PPAfitKYad+r8BgpbhdU7tpxtq3lWWBDHk765Vk4byHVqp3Zyc8Yg4Dml+SJ/f4bd8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bLJfV02J;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74BBA606A31C;
	Mon, 30 Nov 2026 00:57:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bLJfV02J
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7483D1F000C1;
	Mon, 30 Nov 2026 00:57:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796000245;
	bh=qBEvfyqyNem9aj5u87PCwnFHR7+gQr+ijWvO9gj74M0=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=bLJfV02JfTBjvsv8iY1yXJ0ptJbRluzaNlpgNn3t5x7KljETjiUMkVsfIS1auCW5l
	 pTTPZ4c4ecmgV4Mpp7oSpGfnIHB6OIm7jZJ7K0JuzO3aEhfuWeKh2Y3lklQ2n56pBF
	 8uXflCEqM6gywhtM+HYrWMxoIVWd4nGdqCQhK+gD44QjYYAKtCtlV+wcR4KwiDUoKg
	 YE4vvyuWEHZ66TtdxnsY0PIsGTQonzyKp2NH4CiRMm6iixohZ0QEraEtqqe2WUjD+9
	 rDryU02jjTg8+d/Xrx6KA8JhtZyqWqSYYAWglb4Mmbw75T4dqjFXChD+43g5dX+6MP
	 ntSLl00/rg4Bw==
Date: Mon, 30 Nov 2026 00:57:20 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Brian Norris <briannorris@chromium.org>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>, linux-pm@vger.kernel.org, Ulf
 Hansson <ulfh@kernel.org>, linux-kernel@vger.kernel.org, Nuno
 =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 David Lechner <dlechner@baylibre.com>, Geert Uytterhoeven
 <geert+renesas@glider.be>, Magnus Damm <magnus.damm@gmail.com>, Marek Vasut
 <marek.vasut+renesas@mailbox.org>, Rui Miguel Silva <rmfrfs@gmail.com>,
 linux-iio@vger.kernel.org, linux-renesas-soc@vger.kernel.org
Subject: Re: [PATCH 03/13] iio: Discard pm_runtime_put_autosuspend() return
 values
Message-ID: <20261130005720.4749fbb4@jic23-hlaptop>
In-Reply-To: <atlSbgGb0kEEYhao@google.com>
References: <20261006231900.3230373-1-briannorris@chromium.org>
	<20261006161337.3.If2263e6ae9eaa4493881b72922dcde031ce9d81d@changeid>
	<20261018211807.66bfea0d@jic23-hlaptop>
	<ataTYER7XM_MEYKL@google.com>
	<20261021194951.7b65c2eb@jic23-hlaptop>
	<atlSbgGb0kEEYhao@google.com>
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

On Wed, 21 Oct 2026 17:01:50 -0700
Brian Norris <briannorris@chromium.org> wrote:

> On Wed, Oct 21, 2026 at 07:49:51PM +0100, Jonathan Cameron wrote:
> > On Mon, 19 Oct 2026 15:02:08 -0700
> > Brian Norris <briannorris@chromium.org> wrote:  
> > > Also, unless you'd prefer otherwise, I plan to wait a bit more to send
> > > v2, since the merge window only just opened, and some of this series
> > > will just be a RESEND. I'd prefer maximizing the chance that the
> > > recipients will actually notice the patches, by submitting outside that
> > > window.
> > > 
> > > (OTOH, the bulk of these changes are in IIO, so I can just make IIO its
> > > own series if that helps things along.)  
> > 
> > I'd split out an IIO series but take your time as no particular rush
> > given these won't merge until next time around.  
> 
> OK, I've sent out an IIO-specific v2. I'll resend non-IIO separately
> later on.
> 
> Brian

As the remaining v2 patches needed more review and discussion + potentially
alternative solutions I've done as I said in another thread and applied
the remaining parts of this minimal patch so that IIO isn't blocking
your more general progress.

I'll leave the others as needing review in patch work and hopefully build
the much needed cleanup on top of these!

Not ideal, but for me at least some other stuff is taking higher priority
for the rest of this cycle.

Thanks,

Jonathan
