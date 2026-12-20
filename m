Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797770559;
	b=iB2xpdQt0wsGYCpWCKRFezai0i3lS1zrK5S2w/isYlefGQ74fI3f+6lWJmR1kml8uhy0
	 /jtycdThsMxrzMUKskWIa9nr0OMBrSe+sV6yCgHG6dHxkpJexah8B+lZWOlKvyTgWqOkb
	 0kNJKLtqh27aAhfBEY0sofcX+tyc2XqZjzNcyaAYY2YXtrKcr3hXP1iqyRf/a/z36soev
	 v+oD/GAsAKl7ldETYAESy5FlnNhHruHTikbwrEch30Z0beyqhk6t5lgGhhJchxOq1R98j
	 3jveWdhpGUvMXHO2+pWAfwbHD/1090yCc1RlA+uis7xhYYOZ9KHzaYYyZHGE5XBxLCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797770559;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:User-Agent;
	bh=OCNSeXSJpTzsYmLHQZ1PdKZ+U8qelSuIOv7kTHG2eCQ=;
	b=gQn8O6YOELbOIB7t0xNtS/FI1thNJnI2OwqpoK+SruBqAaeaRdhoRJa85f1wqlYtKNMU
	 B2fIXF3NjFr54164KssvoXP7/coSATLKypGahLALLPG03TDYCTNyc8BrSCEM3cyW/FcU7
	 vdneXbgpuPhkz6SfjnGHIm2syl8y+r0UZzRqJBJL8qykXTfCEwJIsKtfNqmiJ+83j8LBj
	 eVjZAuemjPP+fUbTDIeY+2ElfD3HQ1ZyUl2YZZdpsh470Romq7NoRJuNjp0TpPd+lrCH7
	 3wHzJEGxqD+nh//Q6wDpV5NmAQ7RtwYs6H/ZNyDZUk+U/7V8E4WmESsMMLDyEc95Vyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OQNLih8S;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 424DC606A31A;
	Sun, 20 Dec 2026 12:42:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OQNLih8S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AE8BC1F000D9;
	Sun, 20 Dec 2026 12:42:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797770558;
	bh=OCNSeXSJpTzsYmLHQZ1PdKZ+U8qelSuIOv7kTHG2eCQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=OQNLih8Sc2Xaw7VDRMYK4FMTgngNlEm5oeZ5Vt0pHBxl+BduYMePUDy3buhwbU5YV
	 U1f+DOSWISH5kHOkxqab4DqvQQIPTsfLoYsrtPe9T49YeNuYVOVCMvF4N2tYaV4hrS
	 szya7thmvPJeC/A25A18cUieaQOQAg7boI68h/IaelNte+ukjR4IKWKO9v8PrJyjPz
	 JSKtdJYytmFIAj4EKmtROoB+7RXRAS4WML9wN7/d1XZhXRX2qsurFjGem2oY1VN76/
	 p9Fi0XEqFAHv9S0DudDAUx0sL9oPj9z926gE5n5YWMMaX5q79ijazadvwPDE8Zgq2X
	 eDKbVMRMeJSWA==
Received: by pali.im (Postfix)
	id 733754C3; Sun, 20 Dec 2026 13:42:35 +0100 (CET)
Date: Sun, 20 Dec 2026 13:42:35 +0100
From: Pali =?utf-8?B?Um9ow6Fy?= <pali@kernel.org>
To: Michael Auer <mick@yoxcu.de>
Cc: Sebastian Reichel <sre@kernel.org>, linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/3] power: supply: bq27xxx: retry a failed register read
 once
Message-ID: <20261220124235.ltozjuspsesmc2ep@pali>
References: <20261121204137.848173-1-mick@yoxcu.de>
 <20261121204137.848173-3-mick@yoxcu.de>
 <20261122120341.runjq4rjjgvob5y6@pali>
 <20261122201650.1155371-1-mick@yoxcu.de>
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
In-Reply-To: <20261122201650.1155371-1-mick@yoxcu.de>
User-Agent: NeoMutt/20180716

On Sunday 22 November 2026 21:16:46 Michael Auer wrote:
> Hi Pali,
> 
> On Sun, Nov 22, 2026 at 01:03:41PM +0100, Pali Rohár wrote:
> > So... should not be there rather a resume hook in the driver which waits
> > until the battery is ready (instead of adding retires on many places in
> > the driver)?
> 
> Thanks for looking at it.
> 
> The read that fails is the first one after resume: the flags read of
> the update that bq27xxx_battery_resume() queues without a delay. The
> OnePlus vendor driver waits 1 s after resume before it reads the
> gauge, so a delay there would probably avoid it too.
> 
> What I do not know is how long the gauge needs. It failed in about 1
> of 350 resumes, and the NAK is the only sign, so I could not measure
> it. A fixed delay would be a guess, the retry does not depend on one.
> The retry is in one place, bq27xxx_read(), which all register reads go
> through.
> 
> For v2 I can either delay the update queued at resume (for example by
> 1 s) instead of the retry, or do both. Which do you prefer? I will
> also log on the phone when the retry fires, which should show how long
> the gauge is not ready after resume.
> 
> Michael

I think that it would be needed to first understand what is happening
there. Do you have any access to vendor datasheets or erratas? Because
such thing if is implemented in vendor driver is often a well-known
issue which vendor already analyzed and wrote some errata description
for it. I know that it is hard and I have lot of experience wit it,
but it would be a good thing to try contacting vendor for details.

You could also try measure how long it take normal read in average and
how it takes the successful one immediately after resume. If the
successful one after resume took longer then we would know that device
is waking up and from more measurement we could try to calculate how
long it takes.

I think that it is better to set delay in resume hook, maybe with some
repeated reads instead of normal sleep, so we could finish the resume
hook when we know that device is up; and no need to wait whole 1s if it
is not required... But all this is just a guess, the info from vendor
would be really useful here.
