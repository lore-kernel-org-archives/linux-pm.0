Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796114200;
	b=SmlEWE9SJByLnNgck/x8nXmRQNY08EsYaPGQ7yVpb1B8iVIJvudg4nQANDQB4Wdt8Xex
	 5GWzMweoZysba5q26Fc8Mh++nqYWZzzowBJAFKZpAroJmiVXaCYmj5PtOuW45KbL9lmi0
	 v3gNv0ADFhUcjEs04Tefk2Z7E+BjAdk5Xwt5Mf6YjmqS9oXnMzF4V/7elvfCsPKg24Ohf
	 p/VPFsP1R53oqCQndBDgv+UeLEnCYabHmmJGZhGVnBFVuS9ZZbN2GbMkcSUp+z1o8/gP8
	 lsG7JQypeG2SPyPxKcrl30kyxpAbjU3fF+1D9Tu3vuayqVjZfxeP/3BRzgjqSERk09w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796114200;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=433zexBRhc4PUOb0O6/nFvE2OpRaNRzE+9ePzHNq+34=;
	b=GddtSPOMva/wHkQtTjo9HmPTyTLLdAWShCUcrza6ADQOJsFT06O/dFFJuvI8LMtpqe2P
	 PRrYRWcuWunNiJVPntqHF4DdCSU6nLH7Z3RYKKPl+9s+Vs56YHbLO78Ye65G34H8jw1hM
	 13kKBriB6N+KpSD8j1jYywWyTLZP2e/WXjFsZZowOKiYxFc9RqT1sgAe1M0CBEtU0KrhX
	 peNpj1/gDrwYRVBsXPgiiZijiqhLShTn+Y/ZoQdfaJs7ArACe3bWZC8xG0xOkdjqOqdEM
	 eRh73zs/fCeYK2A67SRWwfLKY+6td6I0Hj5I+wgVsuTRV4VHmxkRSYU2SgkWFdxlowg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BwGCQXZQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5D00606A335
	for <linux-pm@vger.kernel.org>; Tue,  1 Dec 2026 08:36:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BwGCQXZQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 384DF1F00A1B
	for <linux-pm@vger.kernel.org>; Tue,  1 Dec 2026 08:36:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796114200;
	bh=433zexBRhc4PUOb0O6/nFvE2OpRaNRzE+9ePzHNq+34=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=BwGCQXZQpZ08Nx8G8zpgZgNGrgY6sJ9JzxWdBqj+npWLFjQZMIOAxiHmijM92Z52F
	 gTgNOeHiD3cGIH0fRFENwHZ+dYAHdq1PCdN3znVu2v5cV54pn92g+weag07FBk6il8
	 7IheO+/YL3v2ta+WuKMCODDkTxOOPEKGAMbZ8B3NymRJx4HQxv9tm7/Y92sNErmdF9
	 GLayBDcqSins0zwtIcNCQ45yRLFxATj2oODvv5wpN4nq8sKruwF2fzphTwNmAiTFQs
	 f1P43NB4vi54pdJFoVSK3kROBeGMFY0xqPnzfu2P0FInG3eMl8r2fW8rzh03PjQEFa
	 jLryxDYT8lgBg==
Received: by mail-lj1-f171.google.com with SMTP id 38308e7fff4ca-3ae417eb235so97113051fa.3
        for <linux-pm@vger.kernel.org>; Tue, 01 Dec 2026 00:36:40 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErH2lgND460lAE4JjE7DNCyzVUAROVcRGIQNEdc6gbg9KwT1qe6NC/EZxqMMqZUjxNevHG+pjPJWPA==@vger.kernel.org
X-Gm-Message-State: APuU4Z+lZBcfQv3hU64hTcAyevWr9OLsbjEzWbQWySRSsfr1tYmn3GMC
	iZG3eua1ldM2Q0GWF+nyNfpDv0FC3aCeg0QkCCdgX11d93RHgky9WQ/PM2rpG+JAyYyt5DbmTo6
	gbDufZnOrtk6xOTZK/oEf7FRcKid43Hc=
X-Received: by 2002:a05:6512:401c:b0:5bf:cf80:dfd8 with SMTP id
 2adb3069b0e04-5c1bc7bd74bmr11526338e87.23.1796114198956; Tue, 01 Dec 2026
 00:36:38 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201-s2p-d94-v1-1-b3b2febd3778@mbzuai.ac.ae>
In-Reply-To: <20261201-s2p-d94-v1-1-b3b2febd3778@mbzuai.ac.ae>
From: Linus Walleij <linusw@kernel.org>
Date: Tue, 1 Dec 2026 09:36:25 +0100
X-Gmail-Original-Message-ID: <CAD++jLkoS_owLu=OR9yV8W2EODRAJ6mWUMZSF_3mVeOFN+g7dA@mail.gmail.com>
X-Gm-Features: Aa3M54pJf-7eIDboYx36lhA2jWE3oi8ykNLbt48CECINuyyZ3BcTFmgas-eyU7w
Message-ID: <CAD++jLkoS_owLu=OR9yV8W2EODRAJ6mWUMZSF_3mVeOFN+g7dA@mail.gmail.com>
Subject: Re: [PATCH] power: supply: ab8500_chargalg: clear the workqueue
 pointer on unbind
To: arina.kharlamova@mbzuai.ac.ae
Cc: Sebastian Reichel <sre@kernel.org>, Sebastian Reichel <sebastian.reichel@collabora.com>, 
	linux-pm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 11:56=E2=80=AFPM Arina Kharlamova via B4 Relay
<devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org> wrote:

> From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
>
> The chargalg power supply is registered in probe and stays registered
> when the component is unbound, but ab8500_chargalg_unbind() destroys
> chargalg_wq and leaves the pointer in place.
> ab8500_chargalg_external_power_changed() checks the pointer before
> queueing, so the next supply change after an unbind queues work on the
> destroyed workqueue. ab8500_chargalg_resume() queues without any check.
>
> Clear chargalg_wq after destroying it, which is the state the check
> expects before the first bind, and return early from resume when there
> is no workqueue. A supply change that races with unbind itself is not
> covered.
>
> Fixes: 1c1f13a006ed ("power: supply: ab8500: Move to componentized bindin=
g")
> Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>

Looks right.
Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij
