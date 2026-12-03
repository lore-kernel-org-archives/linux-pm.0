Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796342160;
	b=zcyldRO2qtE8yJ3y21IFwxQxTfMsAAAOaZVcxvL3/FQ7piKzlpons4FCOvCQYxtmFAes
	 0sIgliQWm3Fw4KjTdVnpODRjVFZv7yfo/l6RRnzLGRURPdde9qkIBo8Bd1iFkUu4Ewd5n
	 1sJQLMVpw1oWfxs44kFSMUgTw4nSIHBPPanwJNnD2TlbzTQb63/okJzY1J7lggnTa4Ypu
	 fbmgl9iix/EmHjv4GD/Rbvf/jxpnCsG2Mot8h6vovipGqMIm80bzDncG1NBEsiHp8yoik
	 VKFKwLrJQtsvY7yvUgLul+56AGhqNhNauy8bRdMsq45jENBvJijQ3EH6e67fr1+wgNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796342160;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=SVu9I8HzNvZvBNn7jkWmYgjIiBhUnANu+jsMbGovFwg=;
	b=r2sZUWBubEupHFmm0wrirb2n6YoYfdBi6xleBEN1+IolQ1VNi//4Y38ceH1LcSSwro96
	 AaHY/zyF8jZK1AyecBusC20yxGq3Kt9mU0vZ8ytj+0msqhCh+uzHgp3Nd8AbCcmyvnrqx
	 lIeUFCIOPD+iPcexAsGCVPr7+1hNR/gW3EIwY21vz74hFK+wI43TgVkfISH/egDb9G2Ph
	 h4yrDML4D7iPYfIYKLNW+g92I1NacdQmIcG31dgZ4FmXgsvDT/soVapfwGOnh2bZQmlbS
	 S9zoJs941XUaPUMYIfM3FV4m+x8Hn3dp/6+VMmr/CygYXUSvBH4+bM6/etxSUAZXU/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HA+s2PUs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75BC1606A6BA
	for <linux-pm@vger.kernel.org>; Thu,  3 Dec 2026 23:56:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HA+s2PUs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EEB121F00A20
	for <linux-pm@vger.kernel.org>; Thu,  3 Dec 2026 23:55:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796342160;
	bh=SVu9I8HzNvZvBNn7jkWmYgjIiBhUnANu+jsMbGovFwg=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=HA+s2PUsKTUPUycx7ybArG77OHx3HmodgVnAu0DdL2OOqXaxUI5jhkbabUM7yzNLJ
	 331Br1Wjr/c1AyuaB8uBO9/WeS0HKYc/GQC6thd+n4npjqFab5fxJkqJHfbyOeI1am
	 a/BSEMhOabdZItVk1tggK5biX1WJyvWQshRXz9Jm2PwDAdKWCMUbcH+pNRkMbjYqnv
	 AU0xnRFy5bhEATbUkIw/F0EoMXg8TMfFy0dnCs9WGD6EGZBiQYnBKILRWwZHVXG93y
	 lhaMtdfVFQs5yLnstK8sXPnJBc7qgR8IIODfDzzbaxWwUs3p7MNdUsBj1/q5YxVAZ7
	 zaWghz81rqykw==
Received: by mail-lf1-f44.google.com with SMTP id 2adb3069b0e04-5c1a947b4adso252931e87.2
        for <linux-pm@vger.kernel.org>; Thu, 03 Dec 2026 15:55:59 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGZpxYhtgQEniyCs1odek0vDEzCg6c3e8GZWrzI/SyQX0nRiNtxi8PxVTIopMeqa6KNyZCHPzU0Aw==@vger.kernel.org
X-Gm-Message-State: APuU4Z/2165Gq9n9JNOdN8CaqmCkFVBPU7/0zLwhaBdIe6jNY04wIALT
	ysh8h2uixzCEHr+o9IEIUir6DtPjAMzj7aAevA0Nj60pXibFm9Gh6+9W2Cz25wlCyMm6vS9htET
	cdwBbqnhmq3GDuiE96SH0fycggVCIhZI=
X-Received: by 2002:a05:6512:693:b0:5c3:3e23:35ef with SMTP id
 2adb3069b0e04-5c386165455mr30012e87.19.1796342158702; Thu, 03 Dec 2026
 15:55:58 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203161316.319090-1-lee@kernel.org> <20261203161316.319090-6-lee@kernel.org>
In-Reply-To: <20261203161316.319090-6-lee@kernel.org>
From: Linus Walleij <linusw@kernel.org>
Date: Fri, 4 Dec 2026 00:55:45 +0100
X-Gmail-Original-Message-ID: <CAD++jLm12wA5pe8b3fsqC_fDFYZMWAzWuQo38O4KfSEOLtg2cg@mail.gmail.com>
X-Gm-Features: Aa3M54roOeECKP2R2wdJu8RA6lTZ9Bkl3eB4-UVh2GXNuupSO7r_nJj3qYF7dMU
Message-ID: <CAD++jLm12wA5pe8b3fsqC_fDFYZMWAzWuQo38O4KfSEOLtg2cg@mail.gmail.com>
Subject: Re: [PATCH 05/10] power: supply: ab8500_btemp: Remove unused global
 device list
To: Lee Jones <lee@kernel.org>
Cc: Sebastian Reichel <sre@kernel.org>, Johan Palsson <johan.palsson@stericsson.com>, 
	Karl Komierowski <karl.komierowski@stericsson.com>, 
	Arun R Murthy <arun.murthy@stericsson.com>, Anton Vorontsov <anton.vorontsov@linaro.org>, 
	linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 5:13=E2=80=AFPM Lee Jones <lee@kernel.org> wrote:

> ab8500_btemp_probe() links the devm-allocated device structure into the
> static ab8500_btemp_list without ever removing it on probe failure or
> unbind.  A subsequent rebind traverses the freed list node and corrupts
> memory.
>
> Since ab8500_btemp_list has had no readers since BATCTRL thermal mode
> was removed, delete the unused list and its node field altogether.
>
> Fixes: 1f855824757e ("ab8500-btemp: AB8500 battery temperature driver")
> Closes: https://sashiko.dev/#/bug/linux-1b556e1a-3976-4c4b-a368-b92b6f64c=
c8b
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>

Good find!
Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij
