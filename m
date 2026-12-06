Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796598471;
	b=qVrQuZNbduTf4F5zJ6ZnchKHuQNt0OTpAn3gY5wxJs4TxzJiad2EbpHgj/Ue/5iWgdm7
	 OPWPhY4XL7leD++vpZdSe5+u6vLyYK1oHP0KK9sq/M9mCSHVyfyZHsu6LMOnaLBZ2i/ob
	 P58oZ+Jc5DTgk1Dw23eDgsAqba2gsiyvTwXbt238aSFbDgN0vLtBixnFYmSkEx5O7clc6
	 IxUQyslqqLkPd5UQ5BCWxzxpzOZartKp8ldnldZOiaxNWTeH7i85SFfVeXzW2sKcYaELE
	 2oBTbbJu4NoYUrpWZAqe28ZqMp6AKBXlpbKMcyckPkbWERuG9IdSgfq0/HkfRX+Lqtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796598471;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=BSa0SMaDIoZNRlTlzVs6pcZatQiuZ0oo1+A2rMolTjE=;
	b=Loe9bm/KprcPiwmNziMGY7TLhXXDEqNAWm8H3EYMaVX/DfQmX/D5D6lZCNMjiBwFCaeg
	 F7YmlwTtl8jLAcfLLuHZBLIzmhk0uUPk2FZ82A5n/TPvq91Ucnp6aXU8C9PKqnTydCaOG
	 Ku33+WecfFfywmEL0KVfoPlkNlxvLEXaxIx+dFhqxzCB1+r1BCC4jb0VLZO7UxxLcsOE+
	 yvwCQiJiiX+QYhsxxuJW6KG0kfKZqrnMyptvqwXEpWEzEoEvUKbResM1LyXrVNbrcLIR6
	 aFebLLV4fFu7gBsReQc2YvuGbkeOYyLUVcUpmLlHcKdZe4bfFkID77As6pgnqfubLpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gOUzkc2g;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66254606A330;
	Sun,  6 Dec 2026 23:07:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gOUzkc2g
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F3B5D1F0093B;
	Sun,  6 Dec 2026 23:07:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796598470;
	bh=BSa0SMaDIoZNRlTlzVs6pcZatQiuZ0oo1+A2rMolTjE=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=gOUzkc2gWD6r52ZRf1v13bYdiyEBi/uBYAMPITEiBxQH6ftGv66y3ZhaZa5gDR5SX
	 pbnhONB8iBAnd2LwaR7Kxh6OUoneV9k8FeVLA26xC1kid0zwAEOl78klPKpeYo6rMx
	 7qEKUaPLT3eyDb3TB3rtpEsu1eJtQJel4fa298mCenDhYueEoOVnTFtN8AFs4QV70S
	 nb96sNKHw2Nc6J1lWvoAvC0e7rwh9d+MAV2JQpk7O0FVGKFKn6EP0dpHISsy+M3Ehv
	 us1fq40YriITY4Wf+Wb9CGKnmng6BA9PZEs6URkoyAE3a5n/8xg9n70VlvfbivjcBS
	 G3LG2PKZWq6kA==
Date: Sun, 6 Dec 2026 23:07:41 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>
Cc: linusw@kernel.org, andy@kernel.org, antoniu.miclaus@analog.com,
 asahi@lists.linux.dev, bp@alien8.de, brgl@kernel.org,
 dave.hansen@linux.intel.com, dlechner@baylibre.com, j@jannau.net,
 lenb@kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-gpio@vger.kernel.org, linux-hwmon@vger.kernel.org,
 linux-iio@vger.kernel.org, linux-pm@vger.kernel.org,
 linux-rtc@vger.kernel.org, linux@roeck-us.net, mfd@lists.linux.dev,
 neal@gompa.dev, nuno.sa@analog.com, pv4k@odayny.com, rafael@kernel.org,
 sven@kernel.org, x86@kernel.org
Subject: Re: [PATCH 05/14] iio/accel: add driver for apple SMS
Message-ID: <20261206230741.12ba0f93@jic23-hlaptop>
In-Reply-To: <20261206021522.5225-1-atharvatiwarilinuxdev@gmail.com>
References: <CAD++jLnvvFTbeoLuX4-Pjjn8=weLJK0y1O6bC9MXZP7uSUSCKw@mail.gmail.com>
	<20261206021522.5225-1-atharvatiwarilinuxdev@gmail.com>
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

On Sat,  5 Dec 2026 21:15:22 -0500
Atharva Tiwari <atharvatiwarilinuxdev@gmail.com> wrote:

> > I see there is a precedent for free-fall and shock detection being reported
> > like this in the ADXL372 driver.
> > 
> > Still I'm a bit confused: is it *crystal clear* to a userspace consumer what is
> > going on here?
> > 
> > Have you (or anyone else...) considered just adding IIO_MOD_FREE_FALL
> > and IIO_MOD_SHOCK_IMPACT? Wouldn't that be easier to understand
> > that this dubious use of IIO_MOD_X_AND_Y_AND_Z and
> > IIO_MOD_X_OR_Y_OR_Z?
> > 
> > (Really a Jonathan question but I wanna raise it, perhaps existing
> > drivers like ADXL372 would need to be changed because two wrongs
> > don't make one right.)
> > 
> > The orientation thingy I don't fully understand, we usually deduce orientation
> > from gravity and a mount matrix translating it such that you can see what
> > way is "down".
> > 
> > Yours,
> > Linus Walleij  
> 
> I did some variations of what you're suggesting in the previous version of the driver:
> 
> https://lore.kernel.org/all/20261029085504.3547-6-atharvatiwarilinuxdev@gmail.com/
> 
> But Jonathan said that I should use IIO_MOD_X_AND_Y_AND_Z instead of custom interrupts, so I removed it.

This is how it tends to be implemented in practice though there are other
variants of impact detection. Freefall is always all axis acceleration magnitudes
are simultaneously below some threshold.   Where possible I prefer to
describe what is actually being detected rather than the vague naming
of these events we get otherwise.  Given the conventions are old (go
all the way back to the first IIO accelerometer drivers) I'd hope
userspace figured it out by now. In practice, the kernel is generally
too slow to do anything much with these anyway (as it was about parking
disk heads before the laptop hit the ground) so they are kind of there
because the data is there rather that because it is that useful.


> 
> And as for your orientation question, I can't really tell you because I don't know either.
> The names were taken directly from the macOS driver,
> and when testing I wasn't able to get an orientation interrupt at all,
> so I can't really tell what it means.

Orientation is a less obvious fit.
       case SMC_INT_SMS_ORIENTATION:
               code = IIO_MOD_EVENT_CODE(IIO_ACCEL, 0, IIO_MOD_X_OR_Y_OR_Z,
                                         IIO_EV_TYPE_CHANGE, IIO_EV_DIR_NONE);
               break;

Normally that's just a course threshold on a specific accelerometer axis and
so has a clean mapping.  Might as simple as whatever axis is normally down when
laptop is on the desk has a reduction in magnitude to the point that some other
axis must be 'more down'.

Do we have any info on what triggers it in this case?  A bit of experimentation
on moving the laptop through various orientation changes might allow it
to be figured out and perhaps we can map it to something simpler!

A directionless change event on 'something' is rather non obvious.

There are a few events that are really non obvious mappings due to complex
maths (double tap for example) for those we have no way to describe them
generically.

Here if we were to have an ORIENTATION event, it could mean radically different
things on different devices, hence we need a more precise definition if possible.

Jonathan




> 

