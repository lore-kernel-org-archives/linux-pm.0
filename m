Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796413115;
	b=3PbFTFRe9lEWCnki5rVCbf8KWiavJ5lzT6KOub1S4KthJzJgBrLVvhQnNyZADqbf5mMC
	 N9kVuS9xFEjKEkoyQjQfJG9axLq6xDTC1pQ22UvH8UIH0pAFJOS6I7/JUPE9lUeULV5KD
	 Zyft4ZOb4C5BHFmV7rdhV2j72yM1lRzMY/hsxoLlYpKw2RkZJS9jJJk1YAonCDngMI0rp
	 GzvLI9mo8FvEAeZ/R97VDGOJyITNiRldxrekON2H0pFuxoZldrbydvx0uDks3qhVNf4ao
	 nLHEFL4vxROF1mmhYGRsayycV3nKZqWvKES8o3HgqErG7RykW3VfA1hSeAaViYn3Wxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796413115;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=CctA3sTODI10avmjBWgDCu34zabX+jXKRU08h7eBi98=;
	b=Dt0kX1g8Af7rCIoGFRwnZLl42JnrixdL33iMZOGgJ3XTQ8XNkN0zxjWruKbdBNLe8H/y
	 XZrJSq/aYPWdgTmwvaskWyUv4sr/HL/rV/mSLX9i0X4VMM7DF8luYL7X0z84K0iZF+IWb
	 F+CsMx1UXp1p5PsD7UbP8sHcYpQEcpbeNt7hsKYbqkD9FZk+CAqEbaBDrZ4pYt6dqehB9
	 /U/hsk9ey8/W67F+fyiYXWfqC3boti/ms8234Q9/3S73hbksydKFKdpareRGFHm464VPR
	 OzZxwiW0RoU3m7KQQHq3/DAg8CZo0bM2baeWGDcQCS1ryDWyrx+2IFtWsjwjPpgmODA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="L4/Z6FE+";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7ABD5606A32C
	for <linux-pm@vger.kernel.org>; Fri,  4 Dec 2026 19:38:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L4/Z6FE+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 381C11F00A12
	for <linux-pm@vger.kernel.org>; Fri,  4 Dec 2026 19:38:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796413115;
	bh=CctA3sTODI10avmjBWgDCu34zabX+jXKRU08h7eBi98=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=L4/Z6FE+qrAArB1W+UdwYTcJDb5qvXtp+Zg9EjhJVJecbGKDdRtUeZBF2FRZLAL+l
	 D+uuexQ7YX8X/IqhcZ/AEiZfyW3/kG6WlJkUpV5brLinZBQiTy+ElEYjmK0kaPxTu3
	 LRiCNxPJIPjbe6XnQauQ0KvWQj9NfH1T16GyZxNmhnCGSXI/JCCkdywkoi/WuCeWSP
	 p54rUL7HGoYPi7WQECf6Xt88qmlBWoOf85ug4XeuXSL7IqcfqE0b/rYpjTR8e8P20n
	 jkycUgs/oyJrluzlGsCMX8BvWlqdI2ecTpyIa5lQpvpjBct0L0oL2XDhGMTaRugUqv
	 dZKcxQVt7g88w==
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5c102ad8420so1026728e87.1
        for <linux-pm@vger.kernel.org>; Fri, 04 Dec 2026 11:38:35 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGhHtksVGvvBveitT/NlMuH4MAIKcN7nXW7JGschSiKtQGNa8eXwa9VJJpyzDj/LBpxlHane6DgBQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z+wL6MYULPicmiXPPzNbyXrcLH4VBHlwsGaRpETAbrpJSaoePGI
	23nhpV+FjLpITz1ZtjBXOTy1WZt3gRi3+AuQoM4PVPx97Bh6fGaXZoZimEIaZ/YZEpYRDi0rDLQ
	5lNUaSKUm9NkQeFR7XTO6HQfQcWWz6As=
X-Received: by 2002:a05:6512:2527:b0:5c0:cb8:cd61 with SMTP id
 2adb3069b0e04-5c385ee890emr803502e87.0.1796413113553; Fri, 04 Dec 2026
 11:38:33 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130-pm-runtime-summary-v4-0-154a4c079ea7@kernel.org>
In-Reply-To: <20261130-pm-runtime-summary-v4-0-154a4c079ea7@kernel.org>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Fri, 4 Dec 2026 20:38:19 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0gErd+kW72Y4bobwQcjqbEr5pakzzjE5z4cYGwppNDZVw@mail.gmail.com>
X-Gm-Features: Aa3M54pnfZ5eamCM8qGfHRd3gqrfafNJOpBziia_chqkygmU8QwAkEBCutyS66M
Message-ID: <CAJZ5v0gErd+kW72Y4bobwQcjqbEr5pakzzjE5z4cYGwppNDZVw@mail.gmail.com>
Subject: Re: [PATCH v4 0/2] PM: runtime: add new runtime metrics and summary
To: Joshua Crofts <crofts@kernel.org>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>, Pavel Machek <pavel@kernel.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Danilo Krummrich <dakr@kernel.org>, 
	Johan Hovold <johan@kernel.org>, Samuel Wu <wusamuel@google.com>, linux-pm@vger.kernel.org, 
	driver-core@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 11:57=E2=80=AFAM Joshua Crofts <crofts@kernel.org> =
wrote:
>
> Add a new set additional PM runtime metrics to improve power management
> debugging and reporting (these metrics may be useful to userspace utiliti=
es
> such as Powertop).
>
> MOTIVATION:
> The current implementation only measures the duration a device spends in
> suspended or active mode, which is very limiting. We can't find out how m=
any
> times a device changed state or what its shortest suspend cycle was.
>
> This overview would be useful for detecting power "thrashing" and tuning
> autosuspend delays. Currently, sysfs only shows the total time a device s=
pent
> in active and suspended mode; from an energy standpoint, a continuous 50
> second suspension is different from a device cycling 1000 times for 50ms =
each
> (these transitions can be pretty power-hungry). This could help userspace
> utilities like PowerTOP to more effectively determine what is causing an
> increased power consumption.
>
> NEW FEATURES:
> This series introduces the following new metrics:
> - resume_count : number of successful transitions to active
> - suspend_count: number of successful transitions to suspended
> - last_suspended_time: duration of the most recent sleep cycle (ns)
> - min_suspended_time / max_suspended_time: shortest and longest sleep
>   cycle durations to help detect power thrashing (ns)
>
> By reading the debugfs file /sys/kernel/debug/pm_runtime_summary, you get
> the following table describing the power stats of each device with
> runtime PM enabled:
>
> Device                           Status        Resumes Suspends   Active(=
ms)  Suspend(ms)   Last(ms)    Min(ms)    Max(ms)
> -------------------------------------------------------------------------=
-------------------------------------------------
> 0000:00:02.0                     active              1        0        45=
688            0          0          0          0
> 0000:00:1f.0                     active              1        0        45=
687            0          0          0          0
> 0000:00:1f.2                     active              1        0        45=
686            0          0          0          0
> 0000:00:1f.3                     suspended           1        1         1=
658        44028          0          0          0
> 00:03:0                          active             15       14        19=
627        25899         42          5      14811
> 00:03:0.0                        active             14       13        19=
626        25900         42          5      14811
>
> TESTING:
> Tested with an x86_64 defconfig kernel and QEMU.
>
> AI ASSISTANCE:
> Gemini was used to prepare this series.
>
> Signed-off-by: Joshua Crofts <crofts@kernel.org>
> ---
> Changes in v4:
> - Extract #ifdef CONFIG_DEBUG_FS guarded logic into new functions and
>   add their stubs if debugfs isn't enabled (Rafael)
> - Fix timestamp calculations as pointed out by Sashiko
> - Link to v3: https://patch.msgid.link/20261123-pm-runtime-summary-v3-0-8=
1a966953a81@kernel.org
>
> Changes in v3:
> - Guard new metrics with #ifdef CONFIG_DEBUG_FS to reduce overhead on
>   non-debugfs enabled systems (Rafael)
> - Fix runtime status transition fixes flagged by Sashiko
> - Link to v2: https://lore.kernel.org/r/20261116-pm-runtime-summary-v2-0-=
a3d8654baf8f@kernel.org
>
> Changes in v2:
> - Drop sysfs patch as it would have a non-negligible impact on boot times=
 and
>   the debugfs summary is enough (Samuel Wu)
> - Expand cover letter
> - Fix Sashiko findings - typo in commit message, race condition, duplicat=
e
>   function call
> - Link to v1: https://lore.kernel.org/r/20261110-pm-runtime-summary-v1-0-=
12ebf283db78@kernel.org
>
> To: "Rafael J. Wysocki" <rafael@kernel.org>
> To: Pavel Machek <pavel@kernel.org>
> To: Len Brown <lenb@kernel.org>
> To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
> To: Danilo Krummrich <dakr@kernel.org>
> To: Johan Hovold <johan@kernel.org>
> Cc: linux-pm@vger.kernel.org
> Cc: driver-core@lists.linux.dev
> Cc: linux-kernel@vger.kernel.org
>
> ---
> Joshua Crofts (2):
>       PM: runtime: add additional suspend/resume metrics
>       PM: runtime: add debugfs entry for pm_runtime_summary
>
>  drivers/base/power/runtime.c | 151 +++++++++++++++++++++++++++++++++++++=
++++++
>  include/linux/pm.h           |  18 +++++-
>  2 files changed, 168 insertions(+), 1 deletion(-)
> ---

Please look at Sashiko's feedback on this series

https://sashiko.dev/#/patchset/20261130-pm-runtime-summary-v4-0-154a4c079ea=
7%40kernel.org

and see what can be done to make it not complain.
