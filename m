Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796866305;
	b=wh6PWG2SdHn8mBiZ6H1YJ+p3tlJaDRxUtg1p5XALMz9fhubBLAhIRVeG+lXHCS4Y5Zba
	 4oMIA5GDroo1s6U2w4d6Q7D94cHQaFN3728IbseY3ASTNmTmSGBh42vh7OE3BmCHBahTH
	 mPUNqmIXe2dwLKqQHdujhVvSzcdvrklBtg39SQRX7BVgyCS1sIvZaESUgBdY9XX7JT8pr
	 yVgd6LSD24b20sNAZArQJOFJcgrUJUBpbcAUBTqatzV+p9UlGXJYdbEcU+cYWzn/lz09Z
	 2qVklmmJlCxN7fNs2qnpb+Nx3IeNMrL+3jDMTu/WH3d31TeOk98V5kKJ6ckr77XLCmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796866305;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=t5ZINI7+1SZ5DcyQstXTHVcfV8jsBwFbot+p3FGV7pA=;
	b=vdCbAK5zl0IehyJuV2/WEGNlkJ+qPgsuPrUfCwDyk4G8N62g4ga6picoVZcNr0kpQbYB
	 xdljPUiawWbwlKTzRA+SpDPcRbKnx66O+bUxuOHJI8QuPRhlifbCzTZM5tWyfwNqDOHVw
	 dxdxVd/6T9Leqsdd13PyqFUt7tnI7kGuwAsm0r+10GQYuelYNqObupdWivKojIqEV/S5E
	 065H5mMTMX25P3aaVikogs2HebdpMZTqPGMJwN8HbAski+wdt/Xi76x2LobfqtDIvfzbc
	 iNiEeh8ebu9oAjGndJ8acwcfN08TMxqx5ps556+SzzeFgjf3tH4LUd9PYd5kkjvpqGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=guxXBCIx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C258606A31D;
	Thu, 10 Dec 2026 01:31:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=guxXBCIx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B553E1F0092B;
	Thu, 10 Dec 2026 01:31:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796866304;
	bh=t5ZINI7+1SZ5DcyQstXTHVcfV8jsBwFbot+p3FGV7pA=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=guxXBCIx31rhj2Y4afaL6tCHWpm7BvTHFFSwPiSC8f1B9X1+g1cVb/bRlO8yxqDE0
	 LkEDowXjQqHaVizX7PRmPqVWKQml7dgzkZXzZaKW3vOOisfFTWvycZ7IRBXvzbLOjI
	 TlQLwt3NZhwWN2a1103C0AfRL8Foo4XtTqxn4/rRzGAEdYM3DvovOvXlqqICbLrBUD
	 KRzn8+AASVLw1AJoUnRA8vWoJ00hGhafWLLP/d5jFWZj5U2jmpOeEHbaK16OX2hkQN
	 Q0hIr313WkDaJCqKXFMRDwfwJ4azFWpiBA8eYHEo+9rnxKsNZD3rBZev3gPTX+r6xy
	 jnuWskrWyf/aA==
Date: Thu, 10 Dec 2026 01:31:34 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>
Cc: andy@kernel.org, antoniu.miclaus@analog.com, asahi@lists.linux.dev,
 bp@alien8.de, brgl@kernel.org, dave.hansen@linux.intel.com,
 dlechner@baylibre.com, j@jannau.net, lenb@kernel.org, linusw@kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-gpio@vger.kernel.org,
 linux-hwmon@vger.kernel.org, linux-iio@vger.kernel.org,
 linux-pm@vger.kernel.org, linux-rtc@vger.kernel.org, linux@roeck-us.net,
 mfd@lists.linux.dev, neal@gompa.dev, nuno.sa@analog.com, pv4k@odayny.com,
 rafael@kernel.org, sven@kernel.org, x86@kernel.org
Subject: Re: [PATCH 05/14] iio/accel: add driver for apple SMS
Message-ID: <20261210013134.03d738f4@jic23-hlaptop>
In-Reply-To: <20261208091538.5389-1-atharvatiwarilinuxdev@gmail.com>
References: <20261206230741.12ba0f93@jic23-hlaptop>
	<20261208091538.5389-1-atharvatiwarilinuxdev@gmail.com>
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

On Tue,  8 Dec 2026 04:15:38 -0500
Atharva Tiwari <atharvatiwarilinuxdev@gmail.com> wrote:

> > Orientation is a less obvious fit.  
>        case SMC_INT_SMS_ORIENTATION:
>                code = IIO_MOD_EVENT_CODE(IIO_ACCEL, 0, IIO_MOD_X_OR_Y_OR_Z,
>                                          IIO_EV_TYPE_CHANGE, IIO_EV_DIR_NONE);
>                break;
> 
> > Normally that's just a course threshold on a specific accelerometer axis and
> > so has a clean mapping.  Might as simple as whatever axis is normally down when
> > laptop is on the desk has a reduction in magnitude to the point that some other
> > axis must be 'more down'.
> > 
> > Do we have any info on what triggers it in this case?  A bit of experimentation
> > on moving the laptop through various orientation changes might allow it
> > to be figured out and perhaps we can map it to something simpler!
> > 
> > A directionless change event on 'something' is rather non obvious.
> > 
> > There are a few events that are really non obvious mappings due to complex
> > maths (double tap for example) for those we have no way to describe them
> > generically.
> > 
> > Here if we were to have an ORIENTATION event, it could mean radically different
> > things on different devices, hence we need a more precise definition if possible.
> > 
> > Jonathan  
> 
> I did not get any orientation interrupt at all, i am just as clueless as you are.
> It might be that the interrupt is only available on even older macs, But I can't really
> confirm, As I have no way to know.
> On macOS Any SMS interrupt just notifies the AHCI driver and prints the interrupt's name as debug info
> 
> I have tried:
> 	- Setting the mac upside down
> 	- Setting the mac sideways
> 	- Dropping it (Created a lot of DROP interrupts and a SHOCK interrupt)
> 
> If you have any other idea's i can test that aswell.

If you can't test it, don't support it!

That works for me and kicks any question of what to represent it as into
the long grass :)

J
