Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798815014;
	b=k3SBgacIws8ACIrJvKXg8gDGjMg4SRyCEyXT7YiZD7MfCYavUGxIIsGlUINt5VGrA6ev
	 6uHjWiLI8HCwUMqmpk4v/EFafpymwSQ6ayE9shyS+/NJkVQpi/6mslFVgy+oAULSDIVbV
	 nbbpA5yiF3wxz08OaKy5BCQ2j3ZDp41MR2pFx1vX9AOOCoIoi6fCWcW+wJzJoEPUzZOP6
	 It2Htoh3/wz6F02wN5uSbkD/ijrsi4VZuVdQh1Z7BZlmOErScTypwZRB2oTquAvlruPUK
	 5oxl3XHc6gGeBQg+hpb1nj8GpCYxBiTT7d4HiLRmhlfyuCWUeM4QcY3lB526tS0CrxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798815014;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=btWYNSW71GdFu7QgP4arxRI9MnnagirSbR/fZ7sxe5k=;
	b=Es8yeZwlqfcxouJ1YoagpReZNIun6thxjKEpla71jIJESuJPf96TVFGgFSqF8e6fZZtG
	 Q3p09QphoqBSAFicVTJ4M1Mq+h6DzTKhd7maZ1oYKinAYD9kGRrNMlJIKWq0zWv9d6Omz
	 7VP31ON+AsbJ/TVhgffZcOqnfoxfwz+l8jFBtN4yShn+/rHFto8P/uRqjiY94EfMERhtc
	 fvPsg3pco+H2KfA4YzeIFIAwH3+QF80ogPJA+OhSJUlGgp37GQ/E6cZKknxqz4TOqIk2X
	 SXJhaVOOcr4t/1hQ9wnN/vT0fPgtygMqwZNA+qvFhwkg6d4IWkOklWrLxGcwIaFdlwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Pu6wU9vV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84F81606A31F;
	Fri,  1 Jan 2027 14:50:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Pu6wU9vV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 856C01F000C4;
	Fri,  1 Jan 2027 14:50:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1798815014;
	bh=btWYNSW71GdFu7QgP4arxRI9MnnagirSbR/fZ7sxe5k=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Pu6wU9vVtWmzvWyB7z931zguVAz+5myt5HO22x3hJt+jFWFHjZWBIt00wcqh4tYhM
	 2TkFATymm8Dt+6+7xi8u6OMeJMFSOAoyzJCJo3IBt2G2KsrxbeL8G5npe/jZ0zJjYt
	 tOfSYzIk+smam08+jt98b4f1Df9OukA/a5NNtkYE=
Date: Fri, 1 Jan 2027 15:43:21 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: Constantino <brainlessvibecoding@gmail.com>
Cc: Sebastian Reichel <sre@kernel.org>, Orson Zhai <orsonzhai@gmail.com>,
	Baolin Wang <baolin.wang7@gmail.com>,
	Chunyan Zhang <zhang.lyra@gmail.com>,
	Chen Yongzhi <yongzhi.chen@unisoc.com>, linux-pm@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] power: supply: sc27xx: Fix the sign of CURRENT_NOW
Message-ID: <2027010146-runner-overlabor-9d15@gregkh>
References: <20270101143945.975770-1-brainlessvibecoding@gmail.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20270101143945.975770-1-brainlessvibecoding@gmail.com>

On Fri, Jan 01, 2027 at 03:39:45PM +0100, Constantino wrote:
> sc27xx_fgu_get_cur_now() reads the current into a u32. For a discharging
> battery the value is below SC27XX_FGU_CUR_BASIC_ADC and the subtraction
> wraps around. Since sc27xx_fgu_adc_to_current() takes an s64, that is no
> longer truncated to a negative value, and CURRENT_NOW is garbage: 2076 A
> for a battery discharging with 170 mA, for example.
> 
> Read the current into an int, as sc27xx_fgu_get_current() does.
> 
> Fixes: ac31585fca31 ("power: supply: sc27xx: prevent adc * 1000 from overflow")
> Cc: stable@vger.kernel.org
> Signed-off-by: Constantino <brainlessvibecoding@gmail.com>

Hi,

This is the friendly patch-bot of Greg Kroah-Hartman.  You have sent him
a patch that has triggered this response.  He used to manually respond
to these common problems, but in order to save his sanity (he kept
writing the same thing over and over, yet to different people), I was
created.  Hopefully you will not take offence and will fix the problem
in your patch and resubmit it so that it can be accepted into the Linux
kernel tree.

You are receiving this message because of the following common error(s)
as indicated below:

- It looks like you did not use your "real" name for the patch on either
  the Signed-off-by: line, or the From: line (both of which have to
  match).  Please read the kernel file,
  Documentation/process/submitting-patches.rst for how to do this
  correctly.

If you wish to discuss this problem further, or you have questions about
how to resolve this issue, please feel free to respond to this email and
Greg will reply once he has dug out from the pending patches received
from other developers.

thanks,

greg k-h's patch email bot
