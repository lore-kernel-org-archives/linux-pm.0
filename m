Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798217586;
	b=F58Cp5zCQ5eSP2AfQ21Rw0dUksZ5Pd41l5xcZqkMwZl7qSCDab6m9/Jag6rVbyoFKmio
	 nSN4PWKh1mkufDkuGzmAnI2fW9FDKuChRa3HQEhkICHqFrujlUoGRhZr0BJSc3r079six
	 nDCwD+0Kr7fQ+NK+dbMQ0QiBzdwLdTp2UR2B0y15aiZunG3ZsN+pX5sTItW/wnXyoftgX
	 o0xFpiqYhkjEArdD6tFmuaRh+ixlXz8azceCwxNKXGdY7eesdNf8WED+eKihhdrtbTXge
	 pOH0RsJqWnyCmaRW/WtwfFWVv82aK/UfkKzdaQp0tkAvycduu1MRU31ZqKGChoe16ag==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798217586;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=2dEhZ1pNjV6YiATQA4h9IWpOs4RLRkKikuHIlUQddv4=;
	b=4KaxmmzH+vadgXkwLqCYjMO7D52lLoRmhEmi5t6ML4Zi6M4vUbJoJgwppUj8VYPFaxr8
	 MdARndSIqQMAEXJl7hIBu8RGQHi2pvpWXmafnPbI2h+M/RDbTzL5dvM6+2bgc2/4JAdb4
	 KvU6zS6T0iI3dD8uLQtjYLYvKYkV33FyOEKIkpSWNFyWkSIOt3XpM/xgnHedkZGpyRjRu
	 IgxR+4N6YBrJ/moLeaviI1a/nPWr5sW3ZfFg9YiOqtLYfYd3xBPKgTJiFrw25rTiFdZ0x
	 qIWjMEulR6SVBFynkxW1atpaQ+o61ndGakZoI3r5gi7vhj57xQsiLjs9hIsh/B67PTQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RM24vPzx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CE73606A31A
	for <linux-pm@vger.kernel.org>; Fri, 25 Dec 2026 16:53:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CE73606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RM24vPzx
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f47a86637fso19336465ad.1
        for <linux-pm@vger.kernel.org>; Fri, 25 Dec 2026 08:53:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798217585; cv=none;
        d=google.com; s=arc-20260327;
        b=jf7bTtIN5UwFc3U8/tTf/rxyng3bYmcrR+RaFmA+OFYduaRVmXC1wTraQN+nNjzbtp
         EhDI017/YjLGzQz3SM8r+Q+ZYPXIVDI6CmCcf8RkI3rLMmEdK5quq7RApd3iPm7opSUU
         wRW5/VW0VqKsWB+uh/eqiggDYNxjQNATgu4Oxn/9WKGAapHzjnsqGAenXa1dmjqczqM2
         lGox0MFcb2lnhe+kmDxyERsRvgK7ft6O6/XIjibodh7kAInAwnuorqbC+3rIbALMS8RT
         VJIrN+HIc+ZJovizA875UPR4kwYjeiONF64pchH9uJBkBuABYffHHBMtckY3304uy1gu
         Yd4w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=2dEhZ1pNjV6YiATQA4h9IWpOs4RLRkKikuHIlUQddv4=;
        fh=V468+ICnzDD1OoBYuixc0j1dNktJrz+RdQ7DNHtjmvU=;
        b=sXNJ8ieEnIgD8a+IuIuWxETQrfkfm7YJnEqODotYBYNGvaxrlQrT0r91iLlc8Hvz2j
         Q6DtC9SpQb9fOf79u5BKCFS2HQka4xiWGwUYHSrYMkM/UUKuqg0LuwcZNowe0Oz1Tu76
         83v2QVxG8KxwKG1Jl/Hbj6AD0FpTDs+KQn9GFetzdR18ot8d5LWD+q/nXubtLMB2V/ma
         hUTajeWVkJaY8+l5iX9ulNcRzOPxiR35+4ToKHguxlcjd95iwH9UR9Skeo79iEDZp+A0
         sU0x6lbdb5/cjMMw61GX97hqkQVvL+x0sAb2aj7IpquZ2V7KRnF7aYTxydQUJK8HDlqm
         ICBw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798217585; x=1798822385; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2dEhZ1pNjV6YiATQA4h9IWpOs4RLRkKikuHIlUQddv4=;
        b=RM24vPzxyxt3xI/z+3zKfsc7eZaaE/5iazoLTelZS+daWRBa5HXaLVhUMqpE0UZhEm
         GK1Em9cGOgwX/kTyCBYNsPJVQaDPhrX9xGZjfqVVy3cN6DPE2gJ4d5uBgRdOfAsXBJHv
         gZsde5u6DAhg36K4eGKeusjgt3A73IKmlML8CSXvG0Y1HmD0Nvi0lVE36YorExwf0v/d
         RdCPJVVrAm5Aoz7gmwTK+553Sr2OGfjCmh2cl7aqtFsyEso+jhbNKlu8WtEWNcLg14WN
         mFubqJ8cVXAFYGoaGVKeAAfvbpBdKdExoHK51ILQ1XC7FSeaaw8juaFuxNUMtofIyKHx
         cGTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798217585; x=1798822385;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2dEhZ1pNjV6YiATQA4h9IWpOs4RLRkKikuHIlUQddv4=;
        b=vf6IwSkv2pF1jssUVYJs+f8rtjri2NnmcBQqk6TCOhN3846QeoevG1Cn3ioStuZ+s8
         kXobBXH7eQcex0WhEQlomlz6KxJhU8DT4tVDn24E6IjiZ4lhAklJc4QB47PvpH8p4XF9
         WZvnBC/0ZxeUSUg83fdgF5fB9ymVnra87kaVkIBptCPdp1lgd/1eYC57FgRu7hjPqltp
         IhCNVnU5BmEJpRaPm10dwC/j5/o2g8thNeEMi9lX4x8IAZxMF5AOlf1SrGPE7nZg7WHe
         WymOFBva0a5fy7G7YqN3fOSDgyP9WOFoI8prAJlaA11jLPe2FexkYZJdn8t7b4MfDOjL
         EDag==
X-Forwarded-Encrypted: i=1; AL+hErHHXqlzRViuUey8FdX7gHl/CSRtDrnydD3phj7w1ejwosOuevx6kdndwFh/PrmsVzS2vNb7y0k1XA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEQFrjAZsaCNOaRuInJNs9UquuUqT9Jp+ucX3VAlmU7IBK0clQ/
	yTwyIeqscJjTOKkE8WeA9Du/6wZwRjW/57iqDFppGEVuJOkIjhsxc89qjEwjjB0Oqzi/PEchC2P
	eUKYAOKUhPIMXpAyQeSC1I/3o6K40Ew==
X-Gm-Gg: AZFdTZfeDSNpL4hNtsBFdN5YOsZftGEYrxaI6Pr7uN4N2LkS5//4n5aVXIBnXmHnd/Y
	YcdIMQye8spZqXL1Oo6yuGDE7hz+4IDZKzY0+8Di5v1rdfF9arMiI+pBPf6nWZ2WNc58V3riCj8
	wkp0m4/bOG8IfIfKckKWVFcA7fpk8XKUDHCklOL6XbIOS0hXnxd2CuNkd0C5qjGKunafp6t5ho/
	SLTKDZEByFBjSOHjQ/XfIJbu98uY7Wleo+exPfhp7uybrvg6JaQD8WpyJGVsptUtp9xfdGS/ytO
	dSFPjuNTOARnfUsKQ27TKpdltKgqR3BfVLquO3iwuPXff8/+zeVb/kb50VJFPZvsoFox3A/VXU5
	kEGa4wJkxS+U2f9kr4c2r1Jqsj/4jCxBNwtYlEinfzfzv9aO8+/q0Jx53Kg==
X-Received: by 2002:a17:90b:44:b0:3b8:af5a:a9e5 with SMTP id
 98e67ed59e1d1-3bbbb22701amr9728541a91.10.1798217585405; Fri, 25 Dec 2026
 08:53:05 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261108-b4-sm5714-fuel-gauge-v1-0-c659b6c0884a@dxdmail.cc>
 <20261114194800.503418-1-korryasdlerto@gmail.com> <0704b88a-c805-4277-94e6-f3428c548f89@dxdmail.cc>
In-Reply-To: <0704b88a-c805-4277-94e6-f3428c548f89@dxdmail.cc>
From: Asdlerto Korry <korryasdlerto@gmail.com>
Date: Fri, 25 Dec 2026 18:52:54 +0200
X-Gm-Features: Aa3M54rx5pzDT1w5yV6NIDz8TRfApz2jP2kLot9sI80tXlqBjsZ6B42dOM8Jqk4
Message-ID: <CAARotkcJLk+N689u9Bd9webFYCU8wWsrFLAGDD9Tb++e2QNS+Q@mail.gmail.com>
Subject: Re: [PATCH 0/2] power: supply: Add Silicon Mitus SM5714 fuel gauge
To: Nizat Mikayilli <nacht@dxdmail.cc>
Cc: Sebastian Reichel <sre@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, linux-pm@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Nizat,

Great to hear it is merged, thanks for the work.

I am busy with other things right now, so I cannot say when I will get
to the TEMP and VOLTAGE_OCV patches. If you want to add them yourself,
please go ahead.

I have charger and Type-C drivers running on the M52 in my own tree,
but they are not ready to post yet. I will Cc you if I send them.

Best regards,
Asdlerto

On Thu, Dec 24, 2026 at 8:28=E2=80=AFPM Nizat Mikayilli <nacht@dxdmail.cc> =
wrote:
>
> Hi Asdlerto,
>
> > If you're interested, I could send a follow-up on top of your series
> > that adds TEMP through io-channels, and VOLTAGE_OCV from the gauge,
> > once this is merged.
>
> Thanks for testing, and sorry for the late reply. Yes, please send it. Th=
e
> driver is in Linus's tree now. The Tab S9 has its battery thermistor on a=
n
> ADC channel too, so I can test it.
>
> Have you started on the charger and Type-C parts? I can test those as wel=
l.
>
> Best regards,
> Nizat
