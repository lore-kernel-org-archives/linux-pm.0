Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798174753;
	b=4B8QO4MAv/LvK3TSqPt9G1AHzbq97krY11iG1AtmzAkfFjdo9xZxOJ0RcIwt1KORYK/9
	 vEnki1+ja5AQqtlCBxoAuNvOs3jphWPbOQvyXC0H6sr4kQjZIruOGGP6ot3aO0PyjHqmL
	 n0xtkPqzbyO9+OvwRp1aRRZcCF7kMWUU2jtM6X5W66DhVIDuxaugQnL3l8JMcdtib2HiH
	 CwN4DP5df4aSfBF9FArd6fMLW26gQYRSchHC9NCq0JQ9UpFkRveNsHGS6WzNIZRQlAIYI
	 DRL8xF8AIvHUsk2NbqKP6YwmnbJ/HJ00aLnVJqkkVFf5hKWHD9Xr7vc30FV4mb7JQog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798174753;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=5glhOqg6K2iB/O5o8VbYCLDVPRKUaVMJUwWHnfM/89A=;
	b=UdWUK7LiMLbbNM2yf6KcY6HoIVBMuUik3O6VLQ7ZADXxF7lEfDaTpdMILQnXhgOsCwOV
	 LFQyzfRPmUcJxTURiA7fpnYet7OA0CZ3PbLwZ9dOeiO915R+flhCIQ7dyXgxet+yr+qeX
	 4ilEF6h8I9JSoqInrraHYmAywFFzbEi0lHWaHZ36ogbI9g6FdJqDQCaaunJYrmBy0TXWu
	 JozqBZisqynGQR5SXXa3+L96o6YhoW4soQS3MdL+QMagxuXvI/LieFc3cTqb58TQsEoMO
	 Ze0oJwRqJHWONkkqINDLRXeWtouCJKrX2yGS7Mb2h9Eqf4qye6uqwLDPGlnmQ4F0d2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=icLYb1Ce;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEA58606A321
	for <linux-pm@vger.kernel.org>; Fri, 25 Dec 2026 04:59:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEA58606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=icLYb1Ce
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1bd2ee5cfbdso3077576c88.0
        for <linux-pm@vger.kernel.org>; Thu, 24 Dec 2026 20:59:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798174752; x=1798779552; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5glhOqg6K2iB/O5o8VbYCLDVPRKUaVMJUwWHnfM/89A=;
        b=icLYb1Ce0lDJ123a2xXq0r8pK5hLnDuJBnnuEeRjIjtTI97UK5cTf2gsfBcrzfD6NQ
         9VkGhAq8jdQadfgwunnKMj1PjL/pZWHpjtWn/t18BnyPPM2p/x0C1a1MILt4u0lZfIQ6
         oz0uv+FgQVJkHSeW3AzXWyA8AaK05abCJiFciF7yqEJqw+ISGRDKsLDMm/Bx4aS36F93
         LnAB7VHaOvQE8Xfl6RjmcPTwxFrol6dSbe7Kjo8OjCElnkxVyNWnlQIuxsiHL7AOjXb5
         cQ+k2YL/w0P5FgxRIruJCTWRWsGk/jwVsrgtJDFCWsnYoPPx2FBhKDLVZUDQzuZ1bn/j
         QvZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798174752; x=1798779552;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5glhOqg6K2iB/O5o8VbYCLDVPRKUaVMJUwWHnfM/89A=;
        b=T2wVnvKDd1VIZ31/GFQkjE7eKo1AF8nqDf72zZ0DjsBZZdZ/G1K36bCFzIf8cfiP0m
         nUCaBM9ojps3lvYhyNVfUPfPCrIrjF8cXt588/SjdevFQiC6IIybpSCNt4SrKOBJ42LM
         H91uxP7qzXDbM9zMS7eH1zVqyCMnlyBASNr84SBQuH+5ovmAxE3JDjqVZhbKsGFlipwG
         e6TXUgB8xjFo1n5prZCsuODV+Vw+B6JK2LX6u5OoXKY5mVU1ODnXKS7/Y2sM8AaMqGBn
         dKcIlW03lAUr2x6Eg/cLK/hmqkHOZHeA+4yzFYUJcDfjJ1rgkffXHhhbzDJcn/GiA1YD
         QgOQ==
X-Forwarded-Encrypted: i=1; AL+hErEyyQjD39u7S2eYvIP5CLWU55Cws3zE7ariMiIA6DQD3Z15gi2UA7TWuIDOOAHAA2PmNu3+G90pSA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFIJL0zIo9SXN72fyuzSVtQG2b/s37+2wkDbOGGuFWJ0hMTTMqp
	wkyxgETszmwCw+fOnp9L1z3RTgKsvphywNQ8sVxnTmHwyx2vdncB1P3b
X-Gm-Gg: AZFdTZfjpgR0LbMjICWYXGxl83BfQJEk6t4Slopw/kULYbB7lK+MnVGzpjC06xYDobT
	4JCwwN1IA7VTvRLaYoKnvvCcCZZxwRZk48cQM4GH5CuVbxlwy8/CFRRx41QXZ9JIHVFKTDrpj90
	thpyKv1WKEXgY9P9/AnxrREYmMiLXSLZJz7qqbc34w+W1Zv6BdJzfwXn6hzlugz8BBwb2W9os6Z
	anFLqEqghTrUd+ZpHcQm/Ps0A6RXlgwlnVEcAkCCpEJkFRBeePrpbM7SeDJwNl+ijmS2SsaDjv5
	NkYlasqTH7K4wMqrBSMs4vAHyPrft7lG/pMjhjRXZCBtM5/cSdLDtwye4MeGToB5i4czM3tDpnp
	uNk1MlC0uj8H/MEHs8q0bhePOLz6iVGG0Er0ZPuGPf2HPAELley3EEf/5H6WqfOQM6lciEFQs9N
	vqLUE/JU7+Q3t6YzsKq45GwKcC6ffl+ntMsyuDQmadGL2MvIl3aYr/brIpZwVh5fdM9r7EUcPNe
	arJlL1xjewZ786/SRtZGco3TsLtTw320cPSMwqxDiDEn9qt3LhgB2MTZlwRsuZi4a5BosuH3fMr
	soihAt9+S678JuGE2bkohg/9EE3AYumcp2o9eAXpkKamGhw=
X-Received: by 2002:a05:701a:6949:20b0:1b7:5dfe:be32 with SMTP id a92af1059eb24-1c9b76faceamr9956281c88.9.1798174751771;
        Thu, 24 Dec 2026 20:59:11 -0800 (PST)
Received: from duge-G3-3500 ([138.199.21.229])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f6d75a8sm53458229c88.9.2026.12.24.20.59.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 20:59:11 -0800 (PST)
Date: Fri, 25 Dec 2026 12:58:48 +0800
From: Jiayu Du <duge1256@gmail.com>
To: Iker Pedrosa <ipedrosa@redhat.com>
Cc: daniel.lezcano@kernel.org, rafael@kernel.org, rui.zhang@intel.com, 
	lukasz.luba@arm.com, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	dlan@kernel.org, troy.mitchell@linux.spacemit.com, pjw@kernel.org, 
	palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, p.zabel@pengutronix.de, 
	me@ziyao.cc, linux.amoon@gmail.com, shuwei.wu@mailbox.org, 
	linux-pm@vger.kernel.org, devicetree@vger.kernel.org, linux-riscv@lists.infradead.org, 
	spacemit@lists.linux.dev, linux-kernel@vger.kernel.org, aurelien@aurel32.net, 
	srini@kernel.org
Subject: Re: [RFC PATCH 0/3] Add polling temperature monitoring for SpacemiT
 K3
Message-ID: <c2vjogifvaetctng2zdoshorvqha3gkcb6lydme32gm3xtnxxf@asnbtmien6kb>
References: <20261204142313.137015-1-duge1256@gmail.com>
 <b34e7630-412b-4242-8f85-ca32b3074157@redhat.com>
 <bsbtm5afdsu7wkt2dfdqk5fzpftxb5e4wqiuy5q7k734vxrp24@dyqjwlpwjur3>
 <54541b31-6364-4b6c-9489-3f191196e1b6@redhat.com>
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
In-Reply-To: <54541b31-6364-4b6c-9489-3f191196e1b6@redhat.com>

Hi Iker,

On Fri, Dec 18, 2026 at 10:03:03AM +0100, Iker Pedrosa wrote:
> Hi Jiayu,
> 
> On 16/12/26 17:59, Jiayu Du wrote:
> > SpacemiT confirmed that setting CFG bit 25 enables auto-zero
> > calibration. With bit 26 clear, TSEN reports temperature. Setting
> > bit 26 selects an internal voltage for debugging.
> > 
> > On my COM260, bit 25 was already set and bit 26 was clear at probe.
> > For v1, I've set bit 25 and cleared bit 26 explicitly before enabling
> > TSEN. There's no need to toggle them afterwards.
> > 
> > Would you mind repeating the load test when I post v1?
> 
> Happy to repeat the load test on the Pico-ITX once v1 is posted.
> 
> One question for v1 or for the SpacemiT thread: does auto-zero need a
> settling time after being enabled before the first DATA read is valid?
> Is the 1-2 ms channel-settle window enough to cover a full
> calibration cycle?

I heard back from SpacemiT. The temperature reading is updated
approximately every 100 us in the worst case. After switching
channels, a delay of at least 100 us is required, regardless of
whether auto-zero is enabled. They recommend keeping the 1 ms delay
to account for parasitic effects on the chip.

They also confirmed that disabling auto-zero can introduce a
temperature error of 3-5 degrees Celsius.

I'll keep auto-zero enabled and retain the existing 1-2 ms delay
in get_temp() for v1.

Best regards,
Jiayu Du

