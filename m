Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795943124;
	b=fie1qYZDMEdojp+2AUg9rlbEEMKmp/IyjOra2eCk6Tugd5HpTt3O5w7mIUsXmRTsTDC+
	 dwmXmEmw+BDF1lkJzAy08ZGkAa80vhhVRGJeMhIQilzVA9O4Iswlt+O8PlvGZ+n5VMVtD
	 tfNSohg7pVXuoyOcGicUtGf5+mPBl46wTKcICHIyo+MnMipQzlztN7r9QbBKIr6AkHBaP
	 +ASbZyF6Si9nldFoD2VVtYE2/4guC2n095wQdAGXDwDOAmwZc4aRlFuzgGoWUdHpny39E
	 cPoMdBRvEAseHiufNSDPYthu7VZiPepG2N6xCOmXO4rziyO/jv6p2mamBuh8JEn7Qqg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795943124;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=mtg/VDrCi9bmgVd0thRnd4T2zCaJ+uus29siotYoc3Y=;
	b=Nuf/4jxBzMKW8LWG2iq0XlAWyooSUvWSg58RGI/SaiyE/h1+L/80b9xBKL5GlS2okePF
	 RJuwzAJHx2sAsKeWN8TKweSrHcfVIn0as3rZuZyFP1m+crFjw2ecVcC/X89wcTPse0XFV
	 8hckwv9bbiIjFZ5NoGuNn8z4AVBBcn07avwH8aHDjW6aucwJUNnJ151onFywdjYp89Py9
	 lyNkWjJVb/89x124TAZRheHPz2XaGCJkzFZ1Y35CvZMUYYjwzXVtt2geqqa46RTlowrFa
	 D6pPH0y+lFRHSrVkArxWy1SWdEybvt9B650glQywotNunoqWrOTtor09u7omyopPJeQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P8h7HHSf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9CE2606A6B8
	for <linux-pm@vger.kernel.org>; Sun, 29 Nov 2026 09:05:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9CE2606A6B8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P8h7HHSf
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-386c336eab8so6230634eec.0
        for <linux-pm@vger.kernel.org>; Sun, 29 Nov 2026 01:05:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795943123; cv=none;
        d=google.com; s=arc-20260327;
        b=PvXetdOwVu2+d7QJmJdXq++Wv329lkkKJYgwoJ11PRhrb56k5ZNTRGwb3wGtnFj84D
         RPtUWUsV0JVAhxG1Ns+tKcQgF6pN5WBqJ4H1vk/8K26J8s3bXqzrZqhiW8mYGES0k9rp
         eh6klXgD4T+Qnh//saKA88LDQTmSI8i9E1KZbtfp7J7nm2op9t1Ji2yzGJ/aP7898KXR
         31QDrYoszqhMIrlwloksT6wOxmEQEG58R5mqFKR0bAgOejPteQYyQtiTFwtFgYCqY3Z0
         G8rt97Pu53KrUAfKq5t/Bw+RbuBRRACR8r8xl0Q82j2RKkI1tQU9aRoOhOou9IaEi7r6
         V+vw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=mtg/VDrCi9bmgVd0thRnd4T2zCaJ+uus29siotYoc3Y=;
        fh=FxhgElAGhHjrPLl6CGsoHJcQhoY8+4VKjd6GUe3A8p0=;
        b=O7dNYhCwQBSnYodJ6sQbGgCCTqEqlwDQJUOyv0gZ6uvqtoBKEbTnXTtyFCmZnuR8nq
         9/7k81KQmoLz/uTNNilwjcVD3yeWOSzHdI3S+dJImjwfAID8A0x4CRbHy8sxSG+4Fq9C
         3iCHeRvKBsWdnblGG5GGC2VXXwy61PhjvuU4FrcWdo4/I3lXbbwrA3iAYFWAMkrHz+vo
         93Pj5Ht1t3x3dzhcGZxIbcFvjjXKot3Eip7LEPYO5FcWMwHz9oggZeYCfXhpgjn6qHKX
         KiErF6PxdCCAZHiZYkjrRbBA4lsrxcMqKxgsMJGzOOKKZmcHZVblhVgJLPECiJ17zn2A
         H5LA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795943123; x=1796547923; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mtg/VDrCi9bmgVd0thRnd4T2zCaJ+uus29siotYoc3Y=;
        b=P8h7HHSfCBjHohZGdBt4LNxJbJx5PMw++1nFtEpp4amopHthRm7V+x48i9OXCYaVsU
         zpp8KPEvOQsRjESFmrgFFG+tpOlou36k/YqFpIMZ6XqgF4Vwz3Eapgo/o0jpHvPisRnn
         BGx0l9jP2Ie0ADn4/oUXb8OFaSRxygf/8vvO35sLpid3FrplADc3Yh2cWL2tuHItMSEE
         6giY3gJPUCBFGZRLdrE8sA8wSIMh+QssIuNlg0vVjsg1GsM96nqUTmZWxgWKCk0MoNrU
         7C4v6oNZ+/5k00FjXlk32zDvmE5MkayvQhvdv7AKjcKi6JDVjadH4dXTGgKNjnZ5wJ+d
         Dtuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795943123; x=1796547923;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mtg/VDrCi9bmgVd0thRnd4T2zCaJ+uus29siotYoc3Y=;
        b=TvxPav2L4njWnbcdnW5z6LBpTzIoout6xskO+OzlaPSDlXsvQ7hKZXcP6nfZ+AW4AB
         eUckj1ug44yxPO9pv6jWS6VEKNqLdXuNRiNbIxtlLRLnSSZCmEq8L20plr524E7LRewi
         AlxVQ3mabIAnDp2E/pXe54zs4UUOf+OTdYrqup8BfRH45Jz2YurkP9Eb9vzNxgJ5XtgI
         581LmADAnpbzajdmiKtt4uOcElkq58Srus1/eMkLA914LDT+XvTSG0Hc1kWYim/WXkOw
         wCUNka5XoAsTJ5NM8YIaZMAC1KbvCQokKIKrYHgyT6Lt7AjD3J5W+3ed1844RzmyEEsP
         nsEw==
X-Forwarded-Encrypted: i=1; AL+hErHWIUPOhAZGa3HMjOgU6a6ZX1vpFH+Md72VCVz11Vuq0gVYw/emoUfsZeXdQaeJJEviy0GA9FXZDQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z9jbcAamnMulzySr0PZfYcIBPjcfzxguG+nypNTFe+z2cP1KHdS
	J5e0zGoGP1F2U1kxleHtG3d75qtzxHD1QX5Yqk/ernDBnPLqAIcgSnTOylhsN+HkCOsCrmUs9rF
	BMqP62HAkhlzGTnufuzBw2fOiAJ+7Ws0=
X-Gm-Gg: AZFdTZd9omrrXF8BjyeCxPhhC32413HUim6pdwhzWv0Eu2L8j9uCOmc6L1mya9/ndTY
	AY3UuZBHDvUYFRWSqhjRCFGcLm5feW8tZxKI/K4ie8gsjX/4d9GtBtSx8cIz+cQcRVhFBy509NM
	6wUJxZKmprSr5Hi2Sm5nauBcqtMmkCnxfsTBX0/hpM6lA1YySvPgAebE/LoSSMjtB7Bx+7XRbiK
	hO/T84CSOrkeYqftanRNHz0H+Z9zZlC5PgQ6rQoKgYvnb+mqIE2BHfWuRZdxK+PmaTMIOXhZnZ8
	nsXC7wATg0Pu5m2yXGCDlflvDMOAcHex1u42VcopbwTAmB1Y3Jmpl9EAbzoDNk31Vbcviw8C9eA
	lGNQcdHWw5Oo2Cb4hQzl5YyeS/uQSr04ZT4B5v16zdHe9WuUMbKGywfwakvEoLauuQM7IeAj8rG
	9V1vB9x0yFsESw3ehIyHvjFgg7r42ZRw==
X-Received: by 2002:a05:7300:cd86:b0:36c:a3ae:936e with SMTP id
 5a478bee46e88-384b398741bmr42607182eec.5.1795943122885; Sun, 29 Nov 2026
 01:05:22 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260930072450.61836-1-clamor95@gmail.com> <20260930072450.61836-2-clamor95@gmail.com>
 <179305276926.4032096.5720095014424223708.robh@kernel.org>
 <CAPVz0n3-63X8fQbohNERGJMdytfpqRGSOPOMoNRpWxgmMaMrUw@mail.gmail.com> <awtODF0eJU2Ri7ge@venus>
In-Reply-To: <awtODF0eJU2Ri7ge@venus>
From: Svyatoslav Ryhel <clamor95@gmail.com>
Date: Sun, 29 Nov 2026 11:05:10 +0200
X-Gm-Features: Aa3M54r2ZwWacnBbVuTdA-_6LEZ6gyomTXG0hoxxA5_JkFCjHuIBWhiciIEOkLY
Message-ID: <CAPVz0n2Cdqw+HjO+e4NMh+j52_FCuPYn8-X8jNzKAh149A-qkQ@mail.gmail.com>
Subject: Re: [PATCH v1 1/1] dt-bindings: power: supply: maxim,max8903:
 Document MAX8922L and RT9524
To: Sebastian Reichel <sre@kernel.org>
Cc: devicetree@vger.kernel.org, linux-pm@vger.kernel.org, 
	"Rob Herring (Arm)" <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>, linux-kernel@vger.kernel.org, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

=D1=81=D0=B1, 28 =D0=BB=D0=B8=D1=81=D1=82. 2026=E2=80=AF=D1=80. =D0=BE 23:5=
6 Sebastian Reichel <sre@kernel.org> =D0=BF=D0=B8=D1=88=D0=B5:
>
> Hi,
>
> On Sun, Nov 22, 2026 at 09:33:36AM +0200, Svyatoslav Ryhel wrote:
> > =D0=B2=D1=82, 27 =D0=B6=D0=BE=D0=B2=D1=82. 2026=E2=80=AF=D1=80. =D0=BE =
00:12 Rob Herring (Arm) <robh@kernel.org> =D0=BF=D0=B8=D1=88=D0=B5:
> > >
> > >
> > > On Wed, 30 Sep 2026 10:24:50 +0300, Svyatoslav Ryhel wrote:
> > > > Document MAX8922L and RT9524, which use a similar charging control =
pattern
> > > > to the MAX8903. The MAX8903 is set as a fallback for both chips. No=
 driver
> > > > changes are required.
> > > >
> > > > Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
> > > > ---
> > > >  .../bindings/power/supply/maxim,max8903.yaml           | 10 ++++++=
+++-
> > > >  1 file changed, 9 insertions(+), 1 deletion(-)
> > > >
> > >
> > > Acked-by: Rob Herring (Arm) <robh@kernel.org>
> > >
> >
> > Hello Sebastian! May you please pick this change, it is schema
> > adjustment only and Rob Acked it. Thank you.
>
> https://lore.kernel.org/linux-pm/179418737983.1255445.1422508562467772507=
9.b4-ty@b4/
>

Apologies, I did not received this letter. Thank you!

> Greetings,
>
> -- Sebastian
