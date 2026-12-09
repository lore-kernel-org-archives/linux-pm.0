Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796841279;
	b=VL7c2lIxKG6BedI6k1Eho8jnfS2GndpqZPhYcIXp76EEul6Tj+DYXRBSrA+OTLuLslWv
	 fsBIZlDBno7RMeagurhdz6TwCWWsae3hlcQZYiW1e7tw1aiEbiTNYwsuc+XeuqCUOeW77
	 PGNOuoFuqxZl4UYU6Vb0A3gJ4zCIQE2jy1d5QUd0BatV6IYWEaCCGYUa1Ieo7d+GQfIvm
	 fzUY7I6HAQRsa5Ca1klT7M/LOve+UK4jPuwYTN4+bHteN6miiEraTa9WnCXEcrdM0kT12
	 c7bft7wNnkq+uy8i5wpkxqD2yT6wUh8dO4+Lg1+ApnOVkPJ3ug5bABx51XvvTRfp5Aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796841279;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=y7qMqNilQXhaEmy9QmnPbGMvc4+UNE4TDJhqhdaZ6fQ=;
	b=2OOUlgLLUSxrQC16Pw7QwRi/2iG453SRdXKKth7QxFC6zh8tLn932xKRXuuuBA/CO8ql
	 1hmpDy7D7+CMXeq8/x9ZNYhkpgYLxC5dJXRd0DLqhal+R4F2Nf+zwwewlNrJppQcJ9Qp3
	 xzOeoIuifZhyx7TOp5ehNMknwJNm9SO0hVPf1E8zCj0Vn1z4ajrP845bTGhR6iMitJb/2
	 WhvFhPoMVBQGFCeA1byJ3klSnzc/vuzEMJbNWw1iwf1mhHw9aVVmTIpCJjJDdgaxxItaF
	 XQtw6CrrppOTCJuvwDGg7cPU6PU68jO0JUfiNgQztspISdBw9YbsTZqZm7alTOaIxGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nmrOWKSf;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49C12606A323
	for <linux-pm@vger.kernel.org>; Wed,  9 Dec 2026 18:34:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49C12606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nmrOWKSf
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-491846221ffso1274506f8f.3
        for <linux-pm@vger.kernel.org>; Wed, 09 Dec 2026 10:34:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796841278; x=1797446078; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=y7qMqNilQXhaEmy9QmnPbGMvc4+UNE4TDJhqhdaZ6fQ=;
        b=nmrOWKSfvth0O3R6Xh3yygCc4S5BMc7n0yqQz3ImOPIHohEJh0H9MOFdaq6mDslx01
         CS1gTdvhJ9zspKVLDPxmeaEQoLdHmbPJkd3tnWJRNEg29llJQpEK53LngAD2sn2HmBx/
         9rehF4ayrXwP73VGMC0HD+t2fQRHjy5V0LjMwfkhS6U6+L3Ih2l7f6Fl5GoFpK0W5hmR
         I7R+/g/31m0Rftd3GQa+0fCh5uTIlALGzkNmYsFWuYb7odf16Zsk7gibX9q62iMmgPpi
         MPTv3J4ezK1/dJF7XYnzdmEHjGjYZfGl6Eq+CsuPsp3IFRudDJbzUgQKijZJLTNo/hY5
         EnrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796841278; x=1797446078;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y7qMqNilQXhaEmy9QmnPbGMvc4+UNE4TDJhqhdaZ6fQ=;
        b=wSFMGEFDgIM+puLBd/Xp/OI9691FG0Hv/hykOfim2P2aSe34QNFVQ2IrmCBn4wbbfG
         23ANlJd1uG3TVKQrLhjysOnfSOkX1HZUM6DO52++fsEagtNOEWfy0Hc1NhDB9VLD0d52
         L0ZsyJQurmdaqcQi8Md872WMyPj3iD5mKZ5h9kUh++gKI504jvF7gwsYso/3afplhFnP
         mG+ydOwqUE2wkXw9kVZ+wba65svmvP5zQzcd3W4F3G8j4wbQOoCRx8PPhlX+2hX1Tra4
         S+IT8+oDOR43BJeOrFsCJT3MlIU7n9Kjp3I+GfRozBfWQQpoWP6csiM23dl625sapqUN
         K+Hw==
X-Gm-Message-State: AB4q+uHOsf7KH5ru4dDimNg1GzIwgPIlaG11RbUvkLIfomzqRPm5EfgG
	28x6SHza58RFYi1nZFpkcJWJjOQhtJz2/OFyG7gmTPnRHpRlQB4YYals
X-Gm-Gg: AZFdTZfwMkusrfyYPUALWFb23pl7qbzuRJ/AZYDn+idyDIfE5QxvovQiSvjqZfBaVZY
	82sGmdSpB4BkOwblHWCqBtfG4qpxLBiN3aCwGgr+UcvrMFCcJ919eC4xu1uG9/BFVAtDdW9Ofso
	3NFTqUQlkEiJuVAdJfFp16h6B1o8ZI7ObTSzi1Ni/c2ptya4QnZR6PrjmCFaztGC8fckY7XQAov
	MDnGj9ak8MMNxoOkjwPsDWBnfw4p8e+aCqQGnhPo2LZ8wNjVzJEQrjZ/LDIA9xg6PmjmW3KIx0V
	jutAsEvFbMVAD3IbFdmdBXYiDD9T4SwFV070YxG8Qsl24vHkKdFG8bS/nU4nyGeNGrsZ52GjszO
	yZF4mstKy05EZN1XLy1Vy97IkzWeJ/fGldcBCJN3N2v48uN6TBpaUurVNyhJ7GDFaCVCJ3NslIz
	hdf/5AhVnbIS5CDxN+UabMGdriVF+BZua7DJmoNp8251XJ3ViXWwgyRyfw0xX9cBd3GB4rR/48I
	nDSOgKddFjmk1gPpv2+St0AeLzuEbUkkfaiM/mytOWDYtnLJ5V+j7U1RPPKIAGyzQigWygvyw2B
	1NSzD1WC9DZlRW5smlOUpdtVKZm2BleG/k1Xt6b+Sg92+79Qfzt5i1oZMutNpM79sj8O8xJxBqM
	1D3ZY0oVKQAc3ClFPK3Icn033bDZzUKlCUbUFs0FHzfxzSWQ5owky3xsXpZwkOmDdig==
X-Received: by 2002:a05:6000:40cb:b0:493:28c4:331e with SMTP id ffacd0b85a97d-4e04b781fb3mr6071625f8f.28.1796841277466;
        Wed, 09 Dec 2026 10:34:37 -0800 (PST)
Received: from rumirand-microsoft-surfacepro.lan (233.red-83-61-65.dynamicip.rima-tde.net. [83.61.65.233])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02e188fb7sm7757989f8f.42.2026.12.09.10.34.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 10:34:37 -0800 (PST)
From: =?UTF-8?q?Ram=C3=B3n=20Jes=C3=BAs=20Miranda?= <ramonjesusmiranda@gmail.com>
To: Maximilian Luz <luzmaximilian@gmail.com>,
	Sebastian Reichel <sre@kernel.org>
Cc: linux-pm@vger.kernel.org,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] power: supply: surface_battery: handle battery event 0x1a
Date: Wed,  9 Dec 2026 19:34:30 +0100
Message-ID: <20261209183431.319317-1-ramonjesusmiranda@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cdf44987-3a3e-41f2-a067-8181aea08880@gmail.com>
References: <cdf44987-3a3e-41f2-a067-8181aea08880@gmail.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Max,

Sorry for the slow reply.

On 03/11/2026, Maximilian Luz wrote:
> I don't particularly like it being named 0x1A. Do we know what exactly
> triggers this event?

Fair point, I didn't know when I sent it. I have now logged every battery
event (TC 0x02, TID 0x01) for about half an hour on the Surface Pro 11,
together with the battery state, on AC the whole time:

- 0x1a carries a single byte of payload.
- It does not show up at idle or under moderate load, where only 0x16 (BST)
  and 0x53 (DPTF) arrive. I have not yet checked plugging or unplugging
  the charger.
- It shows up when the system suddenly draws much more than the charger
  can supply. Loading all 12 cores while on a weak charger, so that the
  battery discharges although AC is present, gives 0x1a with payload 0x0f
  about 4 seconds in, then 0x1a with 0x14 about 18 seconds later. I got
  the same two events, in the same order and with the same timing, in two
  separate runs.

So it looks related to battery discharge power or current limiting, but
that is a guess: I have no documentation for it and no way to see what
the payload means beyond those two values. Do you know of any reference
for it, from the Windows side for example?

Unless we can name it properly, I'd rather not add a made-up name. For a
v2 I could either drop the patch, or keep the event handled silently next
to the protection-status TODO with a comment describing only what was
observed. Which would you prefer?

Thanks,
Ramón
