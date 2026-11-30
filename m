Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796000098;
	b=zo+cVKBBHEEdS3lnWbfahONBuSXvrCNVETyBBbGHP3b4AA7lY6/2LdCpFsF9TdbQzd9n
	 v0bjGlbd/1s4Y6CfLLkYsTa7ZVwDTaT0VyYmyFp/NXnri6IKT4mig5usVu7G00bhjj1Rc
	 SV2dgzMOCw1ytsT3BeCzI4ntobV1a7nyUNulodpOQhonKz71RdTMCTGwgIQvAnmraKg+3
	 e2+CWV8VLqoEYG9olxkU5Ks65zD+y2xzWQqjzilka8quxlrhbq+vkaPqDrLLxFgG/UMQd
	 EnxfGSkQM2NDLHBVEbydvjqVfZh9KsUCA8Ir4n/0fs5Cq7l6DtiJx1hAd31aN2t+ZEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796000098;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=T8PTXYE/08rH+w6+5+eUmWRWuvSI98Qx4Ne5aans+Q0=;
	b=YRBYTPUnAuJoP5lweA85l6jjCkkXMmazm0JQVy5gSuH118U0DbAvq6g6kenhvDs+8Gan
	 WtF63LdEsh+5jxSiB2lOONMmat7SI8c5jW4V5ZR8RvG13Izsvv11I95XoFyj/GVhTG8p6
	 jfTZqhmmLM4EkQQcAV6ippDaAmMbzvWvZmwembbXB1z3ylu+8/NjiCvSAvxP8yiIKHuPg
	 Mm/iiO6GIr2sPM1z7BxUSOhz9IsE6f7j/lRGDOEErGegItshsdql5VPvBXM4E5fo32DFG
	 sTg5XnofmXanvLfrOJpicbkjbuk0TdFUVEZXeDJCLRys2dmL3nQbmAYsuoM2jp7pGjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gIE76RWx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D32F1606A31C;
	Mon, 30 Nov 2026 00:54:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gIE76RWx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7FDEB1F00896;
	Mon, 30 Nov 2026 00:54:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796000097;
	bh=T8PTXYE/08rH+w6+5+eUmWRWuvSI98Qx4Ne5aans+Q0=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=gIE76RWx1/2btmyj1gFKp0YS+zGM0UxiZcXT7rc9KWyIiIugSUoR83TkjkL3SWALI
	 IALXh7GkUnDfIX0Rc+4u0w8Ld6NNTbXhASY/i0JJ+fWszbqzJ499jnehhGYU0JGV2x
	 uMXXPcYCrgrR42x1E54+P9sZSVEiyQYDtj/D23q0n/jfTNctc4cKFJGy8hhPnsNUBq
	 K1ZDb0mjYFJZBIi2qz/dG6/75MynMKGtOyyJWlerZkgb2DyYjxtbvW0/D7n6i/eqNA
	 uFKfM5jDadCN44PHb0kg6Sz0khx0thDdQ0cthP3rC6oFSFyb3+j32kVsuC66YrICxb
	 VnvssJOX0e4Jg==
Date: Mon, 30 Nov 2026 00:54:52 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Brian Norris <briannorris@chromium.org>
Cc: linux-iio@vger.kernel.org, Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>,
 linux-pm@vger.kernel.org, Andy Shevchenko <andy@kernel.org>, David Lechner
 <dlechner@baylibre.com>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3] iio: gyro: bmg160: Discard
 pm_runtime_put_autosuspend() return values
Message-ID: <20261130005452.0b43da4c@jic23-hlaptop>
In-Reply-To: <20261117032814.2db03e9d@jic23-hlaptop>
References: <20261102014830.679216-1-jic23@kernel.org>
	<auj9j3sbYa4sVoil@google.com>
	<avSx8m0KegrXO8D4@google.com>
	<20261117032814.2db03e9d@jic23-hlaptop>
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

On Tue, 17 Nov 2026 03:28:14 +0000
Jonathan Cameron <jic23@kernel.org> wrote:

> On Wed, 11 Nov 2026 10:20:34 -0800
> Brian Norris <briannorris@chromium.org> wrote:
> 
> > Hi Jonathan,
> > 
> > On Mon, Nov 02, 2026 at 01:16:02PM -0800, Brian Norris wrote:  
> > > On Mon, Nov 02, 2026 at 01:48:30AM +0000, Jonathan Cameron wrote:    
> > > > --- a/drivers/iio/gyro/bmg160_core.c
> > > > +++ b/drivers/iio/gyro/bmg160_core.c    
> >   
> > > > -	data->ev_enable_state = state;    
> > > 
> > > This is an unexpected (to me) delta vs v2: you've stopped setting
> > > data->ev_enable_state here. I think that's a regression.
> > > 
> > > This is also one reason I think it's unwise to make so many changes
> > > together here. One person's "churn" (to apply several patches to similar
> > > code) is another person's "hard to review / easy to make mistakes".    
> > 
> > Gentle ping on this one. I'd like to advance my
> > pm_runtime_put_autosuspend() series one way or another. I'm willing to
> > respin this one for you if you'd like, even if I'm still personally
> > hesitant to make so many of these changes together.
> > 
> > I'm also open to going back to a minimal series -- that only drops the
> > return codes, and inlines functions that are trivial candidates.  
> 
> I want to find a bit more time to look at these. No rush yet given
> we are only at rc3.
> 
> One advantage of being the maintainer is I can always pick up
> the simple version you first posted at the last minute so that
> we don't become a blocker on forwards progress in general.
> I'd like to do better though if time allows.

Things are getting away from me, so I've picked up what still applies
of your original patch (mma8452 requires some tweaking).
Can work on top of that for further cleanups.

https://lore.kernel.org/all/20261006161337.3.If2263e6ae9eaa4493881b72922dcde031ce9d81d@changeid/

On the testing branch of iio.git so queued up for next merge window.

Thanks,

Jonathan

> 
> Jonathan
> 
> 
> > 
> > Your call.
> > 
> > Brian
> >   
> > >     
> > > > -	mutex_unlock(&data->mutex);
> > > > +		pm_runtime_put_autosuspend(dev);
> > > > +	}
> > > >  
> > > >  	return 0;
> > > >  }    
> 
> 

