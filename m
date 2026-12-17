Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.208.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797518323;
	b=OOVgTntvnNmsgEhMShTMhzt1w+xGnmT3BCPOhB+tstdvhEgVSZu9N/J9zngdQWcNFaxQ
	 I/XJQZZKk3AQUtDbQIQIFVR4hO9Hz6+B3qhJVAbaH5hQGddLpcMTjMlNKRcd08ZgVdINU
	 6E6BWok1vF+xJpkSoalvsI2BusdCYjNd/JFnyVqvFg6X6hXAWtut3crxofZBkcdtDgpWv
	 YVnDF1Gq9/kj413pkt58G0Zg1Dt5CHkL+1PD7sfSkvSC9wW527NZX2Nj0dkZfT7jtRujw
	 qn6sbPSAWFMPz/Xzr9gy8M+EOA676l5pNKlibug5XNcfc0D1Cx+u/2yhfA1DHbVjacA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797518323;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=o27fa28PCH20nxUPFh1PRR7suvXC8zd14Th3T1deN2Q=;
	b=sc9RWiY1HYV6iadlPWZgJPJVfWQ/KrQF1Gcy67v17P6JCK0RO7sZedBMwtD349oosEOF
	 CJ+s90uz2ahNr/der+UD9pRIbao4w39KG+H5l5YI4glFbrxasD8mIOzqwrwXtG1fKfsZO
	 au8OWJw1U6J181gLVjj36fb7evUc0Mdr6+AX7ZQr7faX/twfDbKTHBQIh1d7ACXdeWW64
	 IqjAbeBJAgcUd6QHi5gY5KRhDJDnJkCsbVLdwQRT3q8+G10635mvJ+WXy1Oi4josd5U7g
	 8bvpXE7v5+IaqZc7c17AOFdUETzeTAYSx5ZfKThECyDLc2GM3b7WABLn9UwugksCZLg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XgMWo66p;
	arc=fail smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42C8B606A32C
	for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 14:38:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42C8B606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XgMWo66p
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6b8815693e2so883806a12.0
        for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 06:38:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797518322; cv=none;
        d=google.com; s=arc-20260327;
        b=WxrOFTUobwEvpziuZB0oB0rVpaGxAvtjqHfGRFiWcqIA/HMvBRiMK087EHSxtWPXm1
         VOxhiiypGx4GFoh1dFJiqfYcpycWpg5w+ReXla3Q4h/RPWyKOoxKtwJh9wGbVj3y0+p8
         +dybxmJzLv78WAQrAA9SBLQ4SepEfPFFEgzyuADs4X3hJKgtclB4BRv0Vv9uFebXfm6t
         xBhEUPqqpave+RCGxIbqvGovEPif4ie9XFZtHF2fEIyNO2BrzoeZiPQAjlQY7Slcfr2+
         SKSO2jW37Xi1YT7x2/h5bLzM+MbYBptVjXD89Ktha4Gn1Si19/WukWYncffL/79McrdR
         3i2Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=o27fa28PCH20nxUPFh1PRR7suvXC8zd14Th3T1deN2Q=;
        fh=XXzZQ75M8evzUG50/gbJkkukzN3MvQZlKZbUNxX2a1w=;
        b=RzflvpYxQ1RlHKbcwDSYll+NrIEQZogAsObo1KHwzP1f8g+c0G6Kml0ZmpLbYftkHS
         b5L0wLnEt6zw+by4Ntq47e8h77hz3bSVkN6IBjLnaoxl2/5li0v0xc7rLhhEoYERukLs
         4QVWJErYQPViBLBkQstqBMN564AC4+rWnSQwhBl6muwMNbzq2xZQX1EuQqTED09tFaVk
         XHRYBfxoGo1Ry36QeDgSsSUrJZTKmlcRLQLCmJf+PjecxunYWdGeZcPPob2PsK2pbIJr
         r8Akyb+Qv0kATG7tyNy6bnOPi3XoYdI3TEMGNF8y8DSUW2Qa7qcaziO+I+8zVGMogkdf
         dz5g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797518322; x=1798123122; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=o27fa28PCH20nxUPFh1PRR7suvXC8zd14Th3T1deN2Q=;
        b=XgMWo66pwPvYyNpoHM6aW1Ty4MdGPl+4tw1L5bQYgLpFR2CVWKoXZG3n29n6rTqShW
         gMxhzlj+ky+t+36nv+bW6+cEYdopj8OoXiJO60h/eC05cJRFKNsZFC0MQ7ELIVvLqwT5
         X8mquWeGTlBnAM02RCwyDFpedlJag11gU7zILnfrQoWPGd1LcAbatcedqA1M/TOhBxhR
         //aWPFNf8McqIJu+L6D2uDDTo9vG0s1yKcLHgM1vzlkXSRUCAZY8AZVQgjaQNqHtbnQF
         A1RPDwNjcmGv0+CHdOKbjjoktqeK8LKEWFVP9Lmi9+Pw9btPvYlwyzZYlG5XN/V1NttL
         /UXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797518322; x=1798123122;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=o27fa28PCH20nxUPFh1PRR7suvXC8zd14Th3T1deN2Q=;
        b=MIIekcvffD2Jr/WtzgLskKfH1Fa1rAszE/EYUCZY+6n9C7+GGY0RstUSl0qtvcB3On
         mCLg4QIrXnxGWM//e4Tnzx0pnfOs+u1S+13M79yLGhxvoIPBP+ZRy6/UnSihzJnU2MPE
         NcNemPHqWEhu+tjFbQjZxwNJuNjfj61QK2fu4bHiXzdrBi2G46G+taHHXgT8mcBEWwQG
         z68M3+GGYe1q1hTco7vKxGKLqbGKD0KQ406mMGcBNxX+MDN/p51WjFRDqhOPp8lOKJw+
         89xO8dzuMcBIfYodTECakbM86SaSwfd9302ZjpwIFfL3Mktr1mD1Jjc6YHPlzUwtP+0s
         Ja2g==
X-Forwarded-Encrypted: i=1; AL+hErH5qh9z6IZ8bH8A7/e0lIVINmSduZAymSUjXvVO4Ny0UrooFaU5Nt5RL5LD8siwr3SVNywwRR7vog==@vger.kernel.org
X-Gm-Message-State: AB4q+uE+azxkZ5J5VEW/XKwFiGKgV/eRN4bYs1Keop3bQqNc+0/mr1c/
	kRCCo2JQH2O8u2dQc+NXhJ39wBqxZ9nzJlytQpxzZ2dpRukaKgnhfyXhKYj0O16sn5W4dOdvhYB
	+uV1YypLGj+NN9dZV5uVguZVtXij1m7M=
X-Gm-Gg: AZFdTZcJsWpj3jUtcAQFc2Io6OEKvOC+1UsYmePtDPuSVZieuTCdx3xCa2IoOdjRbkJ
	1cfo/EHbUyvAkTwR0i2xabEGmjax9qdIMB9c6jctgr2IEYsFU5BbjadSgvKKT94DgT9IYeV83/7
	LBrFX4Wos1lhjWueVjhtcbwzFOMx/gbC+fOuqd9ynPVSeK+d3yfE3sermENu2Pjv9onoyg9hWOc
	qNkHsPcCUwlJ9rspRPRhMYSOaZBwxztYbiJDBe92qY7GPPSd1OaxCgQ6FNZVho/6zsC3aFDyWlb
	0hLmsaHecyWQIKe/VPZVzpaZ1Rx3wH4hbCCggZpRBwKAammQD3fY++s5NJLdwStZ2TK+QY07R0G
	7jUsZ+978z77VwzSRAHpijoJDaZ8AIkYIFfvEkx0b0UtpjaQbXReu59g2s2/vQ6zKQAHbbZzyV5
	oDebcLHWiZx8C3co4MG94=
X-Received: by 2002:a05:6402:270a:b0:6bb:d5d7:8c50 with SMTP id
 4fb4d7f45d1cf-6cb35866284mr1342919a12.7.1797518321290; Thu, 17 Dec 2026
 06:38:41 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215141210.617139-1-jerrysteve1101@gmail.com>
 <20261215141210.617139-6-jerrysteve1101@gmail.com> <20261215161023.2055073-3-weihong.guan@gmail.com>
 <4ee1cd44-2ecf-4ebf-ba65-61ecfc3f5d0c@sirena.org.uk> <20261215170405.2073856-1-weihong.guan@gmail.com>
In-Reply-To: <20261215170405.2073856-1-weihong.guan@gmail.com>
From: Jun Yan <jerrysteve1101@gmail.com>
Date: Thu, 17 Dec 2026 22:38:28 +0800
X-Gm-Features: Aa3M54qBcpegJBxsfRih90nB2SqLDdmxsyc0YRQIqUO53MmQ32yGFRgn58yG-D8
Message-ID: <CADOC9A-rHXKKRtWV+it_4CRqdZRXH2eEPypOo6B439EmGZDzgg@mail.gmail.com>
Subject: Re: [PATCH v3 5/8] regulator: bq257xx: Add SC8886/SC8886S OTG voltage
 range support
To: Weihong Guan <weihong.guan@gmail.com>
Cc: Mark Brown <broonie@kernel.org>, Lee Jones <lee@kernel.org>, 
	Sebastian Reichel <sre@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, mfd@lists.linux.dev, 
	linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Weihong,

Weihong Guan <weihong.guan@gmail.com> =E4=BA=8E2026=E5=B9=B412=E6=9C=8816=
=E6=97=A5=E5=91=A8=E4=B8=89 01:04=E5=86=99=E9=81=93=EF=BC=9A
>
> On Tue, Dec 15, 2026 at 10:12:06PM +0800, Jun Yan wrote:
> > +     if (option3 & SC8886_OTG_RANGE_LOW)
> > +             return field * SC8886_OTG_VOLT_STEP_UV;
> > +
> > +     return SC8886_OTG_VOLT_OFFSET_UV +
> > +            field * SC8886_OTG_VOLT_STEP_UV;
>
> Hi Jun,
>
> On the SC8886 here (RK3588 laptop, 7.4-rc6, no regulators node, OTG
> never used), with nothing in Linux writing the OTG registers, OTG_VOLT
> (0x06) is 0x0000 and ChargeOption3 (0x34) is 0x0030. The range bit is
> clear, so this returns SC8886_OTG_VOLT_OFFSET_UV + 0 steps, and
> microvolts reads 1.28 V (1280000).
>
> That is below both SC8886 ranges (minimums 3.00 V low, 4.28 V high).
> With "ti,bq25703a" the same register reads as 4.48 V, the bq25703a
> minimum. What does the datasheet say the output is for OTG_VOLT values
> below the selected range's minimum? If it clamps, the getter could
> report that; if not, probe may want to program a valid value. I haven't
> enabled OTG to measure it. Here it only shows in sysfs: no consumer, no
> constraints.
>

You're correct. The SC8886 datasheet states:

    OTG voltage ranges from 3000mV to 20800mV, with 8mV resolution.
    Any OTG voltage command which is not among 3000mV to 20800mV
    is ignored.

When the range bit is clear and OTG_VOLT (0x06) is 0x0000,
we should return 0V in this case.

> Thanks,
> Weihong

Regards,
Jun
