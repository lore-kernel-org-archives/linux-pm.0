Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796163880;
	b=GbFrpiZshaKbrbXh+zsVXWzfqJV2ThhMOg3+k5jV2iF9JZdw/0jiV2h2CNZu7Zo/H4kw
	 GqsRVuysoxz5uvgUeQ8lPUqnR2kv3PItfDh4pUBz3vppVlnR2B+MMo5+CfchfBdm2qm48
	 iwTBmGuQ9FNYRJE3mi7r1/zGEivo2abqX8z0zVwPKdLpYSgIVyW1vQ929avxytZt+EXbt
	 PQ1d+PyMnvsHWJ/J9eBdd7aMja4A6g8Gq05+3eJUY6RdgbQfNPGGFC4JTtF+TTfqTRg6q
	 98CU9xmnMX0BYhITh6e3cpbcs7Rpn6vVEwNQeExNtBVTI+ByJHeq1eIMzaICBp7U+mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796163880;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=n7bSo3gX6IXKvF8gMghHLn/DlY0Ld/anC9YVjjwYGUE=;
	b=xCY3nUsxCkwtWnhikEa4BBgeQsN4wR0oEtA1r3fyjZU/ftaXj3KBUQ5TOiusA6+ZvmuD
	 rjN2WW5I/g7vULnHRZ3oaahdz7QasGAAneDX8EXdY8NHaVtwjCmPG36PfX3wRiZnil31S
	 rQJeKQA1fa7/Nzpjt9k+Xd3jy7HCGPWTv9k0ItzFNNP1moHHYvqibpIEQV7k/T4N4wp8b
	 KCd8hTxzteIrhctcgWCULur2NkjqrqtoeYdUwEtTUvy+XuqJi1ZqKsf55CMs+ER8utGQR
	 RsD27MuSkRM+n++UTP7SJJ/YnUVuI2uB9cthGgMHcmFLJlvYRf2Zcli3j2faigkxD+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AY116eSm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AD32606A325
	for <linux-pm@vger.kernel.org>; Tue,  1 Dec 2026 22:24:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AY116eSm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E87401F0092C
	for <linux-pm@vger.kernel.org>; Tue,  1 Dec 2026 22:24:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796163879;
	bh=n7bSo3gX6IXKvF8gMghHLn/DlY0Ld/anC9YVjjwYGUE=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=AY116eSm58sK3r31PfqNXObphJagSfk6z73gwD0W+rDWmTEognDRK2Stz8YZEMYfT
	 FqgiDnEJ6b8Eo/mli12EUkNsPEPvSCqpt/PeSLi0hS0iqXOE7QDWeAGyzajwckzolB
	 Cg4LaGzQWHWTWDkT2FuUjr33Uj/ln+MKyyBqBkckbXMhXx5l4JipZbTjelZmOBcbTE
	 zL6lceRgkOmOR/FwIpIPDCKCzFEasfGdAExfKTZMniqqL7c5x/xm8KkblVopphxy6+
	 QUCVGA6CZoqOKHwwjYAHmyrqoYXnv3cOCe0is5uS9Zdy4fJwH8f6GqFg5oYolah0pl
	 v7gdE8dvMGlTg==
Received: by mail-lj1-f181.google.com with SMTP id 38308e7fff4ca-3ae85e3685cso87882561fa.2
        for <linux-pm@vger.kernel.org>; Tue, 01 Dec 2026 14:24:39 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErG/avYPPvf5IMej5LJz5Lg8k7ZtagQyS9IscXp/92l1TxicvvJ8JllGo1350qVVEWet8UP6FrVJMg==@vger.kernel.org
X-Gm-Message-State: APuU4Z80YHMElFdbbPpey7SyvT8Ses3eBCAJnTejbRL5pPAmSqrRItQJ
	zsUS6f/5Xty8Q6PNz40XA++ywVRk2Hgkhmk3jRQVN1zLJGsBu6hAleE3926bx5dTF2Zp/RLA3hV
	kDF8j9YOq91rLlCz5ssKQY840/MCYfkk=
X-Received: by 2002:a05:6512:1322:b0:5bf:d063:619 with SMTP id
 2adb3069b0e04-5c1bc800ae5mr12099697e87.28.1796163878531; Tue, 01 Dec 2026
 14:24:38 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261122-xg6846b-bcmbca-xrdp-reset-v6-0-bf2104a25095@kernel.org>
In-Reply-To: <20261122-xg6846b-bcmbca-xrdp-reset-v6-0-bf2104a25095@kernel.org>
From: Linus Walleij <linusw@kernel.org>
Date: Tue, 1 Dec 2026 23:24:25 +0100
X-Gmail-Original-Message-ID: <CAD++jL=x6expey+mOKbrx-SwX4sR7i5KmFHajgtLSjQGnaExUQ@mail.gmail.com>
X-Gm-Features: Aa3M54qBpoL6n1tgnpNQoH87XU3HOQUmV_8zUJoSWiyu7QuCz1qADuypEyraWpw
Message-ID: <CAD++jL=x6expey+mOKbrx-SwX4sR7i5KmFHajgtLSjQGnaExUQ@mail.gmail.com>
Subject: Re: [PATCH v6 0/6] BCMBCA PMB power, clock, reset and hardware
 monitoring support
To: Linus Walleij <linusw@kernel.org>, Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	William Zhang <william.zhang@broadcom.com>, Anand Gore <anand.gore@broadcom.com>, 
	Kursad Oney <kursad.oney@broadcom.com>, Florian Fainelli <florian.fainelli@broadcom.com>, 
	=?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Guenter Roeck <linux@roeck-us.net>, Philipp Zabel <p.zabel@pengutronix.de>, 
	Jonathan Corbet <corbet@lwn.net>, Randy Dunlap <rdunlap@infradead.org>, Ulf Hansson <ulfh@kernel.org>, 
	Benjamin Larsson <benjamin.larsson@genexis.eu>
Cc: mfd@lists.linux.dev, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-clk@vger.kernel.org, 
	linux-hwmon@vger.kernel.org, linux-pm@vger.kernel.org, 
	Brian Masney <masneyb@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Lee,

On Sun, Nov 22, 2026 at 9:32=E2=80=AFPM Linus Walleij <linusw@kernel.org> w=
rote:


> MERGE STRATEGY:
>
> Through an MFD immutable branch once everyone ACKs the subdrivers,
> it will take time I guess. Queue the bindings and drivers in MFD.

I think we have ACKs on all patches with Ulfs coming in, and
just a non-issue Sashiko rambling on patch 1, so I think this
is good to go, if you agree.

Yours,
Linus Walleij
