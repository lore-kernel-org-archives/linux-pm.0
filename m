Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796591459;
	b=DvqYcl+Rycfkf1MN0bUz/J448D2DdFCAOsPMIZnaHmyFEfIeQCfgGM9zJH/CybHKAqi6
	 Zq0yV69+29eiKH6KPaGzdYhSPDd9XGg9VtdHuCwVShPTtXDjctTrMZcEAmp5g3AEIioUT
	 8d+vXTh+9D4fHsssfdMLYfeVMAaiqS9v5kW69cod/sAmncmYEmafF1f9NwfglI+SsG9II
	 GKmEZmXwNzNaxj0CXXv9t//F12eaonw6snf2wS1coUt0oi7BfAJ61289beMn+Oy9OSzBB
	 Yk2cEZuNzyRAO3ZEGQFNAC/1OQ1lBmqBXKf9vAej33LILNg4PsGI80KXYFi57Ygu5Dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796591459;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=CSTf2gVb2nW8PWV3e7e/TlDXKdpB9P3HTD6xqKTzSvo=;
	b=Gvys+kws9O3/HpgSS4clCuv0zFbqWtPZjkTqxs0xi6XaM/hv5kLqtzldkf1Xy6y+vqA2
	 kdeie/3dGNwO9daPsOCYgn9X5C+jJd18+l07d33FP/HYUpDgoiDQ7Dq4o/KZaYK6cLmsS
	 Ep/qID0ES+P0RwrpdLqHGF3KE4lXrSD8Df8CR3aukBQeC4kt55SlXlo6xPclt/cGa5hEW
	 QxalUZHXGdObrvK7N1VpgqqKc3k2M+I9Q/D/v5027mi3ADcE69r/FHfD/Wvnt5mldg0f7
	 H8TYLylHcLVMT5DJWFBspi21d4OKzPgiuUgDCCqwiSYJguTzUehM6lIYJ01qyixY5qQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="BP/lEKyY";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D98FB606A31F
	for <linux-pm@vger.kernel.org>; Sun,  6 Dec 2026 21:10:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BP/lEKyY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B6A081F00A13
	for <linux-pm@vger.kernel.org>; Sun,  6 Dec 2026 21:10:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796591459;
	bh=CSTf2gVb2nW8PWV3e7e/TlDXKdpB9P3HTD6xqKTzSvo=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=BP/lEKyYc5RhaVHjeRd7sq7+p7ovef8dpeCyQAbl3srGQx9gszXLm7JZQRv6/k3ZV
	 W+0TgMaudSEQCaip51q9ILrgg8pHsU9OtCRjvIHqeKiHj2ti2m/rhBzeGHM+jpXzFC
	 mUQDIRbIZoq8hfUQs7d+CNXusBYIQnmm/YOnjlcl5NHchsMMy1zHCAkL5mGAparmwO
	 uOaTqf9fgaf2m7nZgpAHVreeKOJREnNGm18u0pB+qnGyKq+PEaE1/knq3JGYNrnoE5
	 YB4oyrAtiv8WcH30FZrvxot9DTBHt33KQ0M4wqILfEvOkL0ZSGERSWmUBaQcc/1N5U
	 zvqDDMhpRMV/w==
Received: by mail-lj1-f176.google.com with SMTP id 38308e7fff4ca-3b02426c82cso3775901fa.3
        for <linux-pm@vger.kernel.org>; Sun, 06 Dec 2026 13:10:59 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGNMV4vK6U2RkW84bCeHSA7dx4JnR8AfSvewt/jpPrh7IznFwCgLGzrFgONPitH3xeOaHXKLMckUw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGOx6R1hHOknoI2060aOlBSDcPoLYVUZqkEr6lbF1rJerWh+E5H
	kbZB+FFaLS/F+3Uir4bovTVKHpfg051Ox6cYrFa9Fg8M6phQbIzf0GrdPkmC8s9d5qd64x87KWw
	ZG7bLJVXmzinxsH7eSUqtlxY1val1uOM=
X-Received: by 2002:a05:6512:1116:b0:5c3:3a8b:9e8 with SMTP id
 2adb3069b0e04-5c3861d050cmr2057051e87.63.1796591458506; Sun, 06 Dec 2026
 13:10:58 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206172221.3910807-1-irogers@google.com>
In-Reply-To: <20261206172221.3910807-1-irogers@google.com>
From: Linus Walleij <linusw@kernel.org>
Date: Sun, 6 Dec 2026 22:10:44 +0100
X-Gmail-Original-Message-ID: <CAD++jL=SqWovFNEjtqeEFjOx3g_1P6fK947swLtJC2O2zV-=Mw@mail.gmail.com>
X-Gm-Features: Aa3M54oPNRUSqkBvcDsKhYfAdUAgiK8PikqK8_na1Ksy_GOLtIf1SxeUWtbIRiQ
Message-ID: <CAD++jL=SqWovFNEjtqeEFjOx3g_1P6fK947swLtJC2O2zV-=Mw@mail.gmail.com>
Subject: Re: [PATCH] power: supply: ab8500_fg: Put kobject and wait for
 release on sysfs exit
To: Ian Rogers <irogers@google.com>
Cc: Sebastian Reichel <sre@kernel.org>, Danilo Krummrich <dakr@kernel.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, linux-pm@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 6, 2026 at 6:22=E2=80=AFPM Ian Rogers <irogers@google.com> wrot=
e:

> ab8500_fg_sysfs_exit() only called kobject_del(&di->fg_kobject) without
> kobject_put(), leaking the kobject name allocation on unbind, and
> ab8500_fg_ktype lacked a .release callback while struct ab8500_fg is
> devm-allocated. On probe failure or unbind, devm frees struct ab8500_fg
> without waiting for final kobject cleanup (for example under
> CONFIG_DEBUG_KOBJECT_RELEASE=3Dy).
>
> Add a completion-based release callback to ab8500_fg_ktype and call
> kobject_put() followed by wait_for_completion() in ab8500_fg_sysfs_exit()
> and the error path of ab8500_fg_sysfs_init().
>
> Fixes: 13151631b5bd ("ab8500-fg: A8500 fuel gauge driver")
> Signed-off-by: Ian Rogers <irogers@google.com>

Wow, thanks for fixing this so thoroughly Ian!
Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij
