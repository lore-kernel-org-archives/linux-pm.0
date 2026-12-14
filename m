Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797256848;
	b=0s3gp2F63FobI31oESKSJSDt8o7P7yRerDTftHPuQ0GTHq9MA7yCTuQOMLxta/EKWCva
	 t+gvI94jr0ly4kRHCdZkg10imuDaHjab/B0IrV7gbMHvU6LNYn8iQRwQU4ktkbXQ2rqoD
	 Wh9Bt4n0GhvXoG8Dr/Uw/yt/eD3gYeedPcp+JWkpGPTy1SH0ag0wp7P8IrsXBcrbjK1TJ
	 QZhhznmMre9yjCQA3CkHKMjQvpXYEvVsbC7WeNh8DAvjuvlPWW5/w2pSEevR5LwXIaXH5
	 PDGVrbdowuCMFgthp6wvM873F5G0+1MmmIxgfWY8YnluP42EOfLovq8eyxgGFpvP/7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797256848;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Ydjsn844YB0t2ijgknk5Y9jgwAEjSlmZCBOVLO945TA=;
	b=mkqyJf+xAcuhN8xkFetD5KOnN2UuKQ3n8ben73CTSEFZFSZUER6+Flkm24/JgOporR/k
	 Hc3QDgqYzcWJhncPCqNjp0NEFUIrlkBFGwDTkJ7JAZCaQD5eoQdbV8gf66pTd6WQ5ITY7
	 UArAjR9n95HpufEClNmAtIMvA6bi+nTrriYlq3O3RaJ1DF8m9CE/F2kwIAa7HPmQkNpW1
	 aIAdCAJPCh3nz+A5Z/ptcomosnZTm1l1AHo2mtrUZh0uA4gtfmiVkYTDQRDcK+u9W51bz
	 NTHB9HaICMJXr1Xm7tid6afcO6Vl4gAYMrOaO5xWceHraHlGjzUGo8RvxlBiB6BgyoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VGz+PxVY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73A41606A31D
	for <linux-pm@vger.kernel.org>; Mon, 14 Dec 2026 14:00:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VGz+PxVY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F049A1F00936
	for <linux-pm@vger.kernel.org>; Mon, 14 Dec 2026 14:00:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797256848;
	bh=Ydjsn844YB0t2ijgknk5Y9jgwAEjSlmZCBOVLO945TA=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=VGz+PxVYc90khpMCw8dBJhL8gmMwvfWwKkT0cy13Nz8XRAQeLUXvwRAymUwH2fehN
	 WYNlEZo41AJtkF98Im0dGy+B6hZL4LMpz6I8CnkAj3pNVhwZ8CkbvOVpzFPTake1Z0
	 pXwUkMUgIne76g2Gqmxu2olHtN8roKv2l4w+npldOQ+aGw2FoxZpBa0CFAgVvBb+Xr
	 UWsNxeHogQBKv38Gid8FkLU0U/RHfs2QV0nYqxodJ3j3qd8xypkrqJ1XyKmiQQCxNa
	 GdiPotVGpFXCLE3iTF9RlvUoQiga27fuKH59ycn9MkddYUMLRCoRhmTZR7YFZy7/VB
	 yN7POK+UVS4QQ==
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5c3974c774fso2588618e87.3
        for <linux-pm@vger.kernel.org>; Mon, 14 Dec 2026 06:00:47 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErElamVmiS3yDULBoCvPmXhFWFJ1lvfSPVstp1ts0U3fymjQiYC4T160X36tpZnhiMkp9g28f6zC0g==@vger.kernel.org
X-Gm-Message-State: AB4q+uHVyh3u7eUJMsxOyoLg19e9pBzGMMGI4SV1tJte3qtgEg3JZr+Q
	V9eOyZolk0WTQ2sMW0t9X7ic2+aZyVyU6EqtmPEOaoHOBijHF8HqzOMRtMMo2T2gGHpbNZm9NXo
	uHT6zr4aihe69gcwjZVdgUzWiU+jhNlE=
X-Received: by 2002:a05:6512:1049:b0:5c3:a0ef:e293 with SMTP id
 2adb3069b0e04-5c51894cd53mr1768567e87.18.1797256846421; Mon, 14 Dec 2026
 06:00:46 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <ax-YHnxVZhb-WLoi@vireshk-B250M-D3H>
In-Reply-To: <ax-YHnxVZhb-WLoi@vireshk-B250M-D3H>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Mon, 14 Dec 2026 15:00:32 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0gBrQpbMLJ7Mirvn4giZ7ToFJ65QOvdrDDQS1NCk+tRGg@mail.gmail.com>
X-Gm-Features: Aa3M54rHAurbfPqwjc6DxmXyNhvNYXhNi_pJb8Lu5xrOCCkHDWQNAH7_J6rfCbU
Message-ID: <CAJZ5v0gBrQpbMLJ7Mirvn4giZ7ToFJ65QOvdrDDQS1NCk+tRGg@mail.gmail.com>
Subject: Re: [GIT PULL] cpufreq/arm updates for 7.5
To: Viresh Kumar <viresh.kumar@linaro.org>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>, Linux PM <linux-pm@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 8:17=E2=80=AFAM Viresh Kumar <viresh.kumar@linaro.o=
rg> wrote:
>
> The following changes since commit 7475ea8b58616b33c04afb976cf0fbaad9dd63=
fb:
>
>   Linux 7.4-rc2 (2026-11-08 16:22:20 -0800)
>
> are available in the Git repository at:
>
>   git://git.kernel.org/pub/scm/linux/kernel/git/vireshk/pm.git tags/cpufr=
eq-arm-updates-7.5
>
> for you to fetch changes up to 579ff0cb0937741c6cc2202f0bd5372ec4389865:
>
>   rust: cpufreq: Add `Send` and `Sync` bounds for `Driver::PData` (2026-1=
2-14 11:35:10 +0530)
>
> ----------------------------------------------------------------
> CPUFreq arm updates for 7.5
>
> - Generic cpufreq rust cleanups and improvements (Bilal Hashim, Priya
>   Bala Govindasamy, and Poil Zero).
>
> - Miscellaneous driver cleaups / fixes (Haoxiang Li, Junlin Li,
>   Krzysztof Kozlowski, Majid Hajiheidari, Manuel Ebner, Rajan Yadav,
>   Stanislav Aleksandrov, Suyuan Wang, and Tian Xuechen).
>
> - Add support for Tegra264 and other cleanups (Sumit Gupta).
>
> ----------------------------------------------------------------
> Bilal Hashim (1):
>       rust: cpufreq: mark Policy::data() as unsafe
>
> Haoxiang Li (3):
>       cpufreq: mediatek-hw: Release resources when hardware enable fails
>       cpufreq: mediatek-hw: Clean up on frequency table creation failure
>       cpufreq: spear: Fix clock reference leak in spear_cpufreq_target()
>
> Junlin Li (1):
>       cpufreq: apple-soc: release args.np after of_iomap()
>
> Krzysztof Kozlowski (1):
>       dt-bindings: cpufreq: qcom-cpufreq-nvmem: Simplify bindings
>
> Majid Hajiheidari (1):
>       dt-bindings: cpufreq: cpufreq-qcom-hw: Add SM6125 compatible
>
> Manuel Ebner (2):
>       cpufreq: longrun: fix typo in kernel-doc
>       cpufreq: longrun: fix kernel-doc warning
>
> Poil Zero (1):
>       cpufreq: rcpufreq_dt: implement software boost support
>
> Priya Bala Govindasamy (2):
>       rust: rcpufreq_dt: Remove unused `CpumaskVar` from `CPUFreqDTDevice=
`
>       rust: cpufreq: Add `Send` and `Sync` bounds for `Driver::PData`
>
> Rajan Yadav (1):
>       cpufreq: sun50i: Handle boards with the allwinner,sun50i-a133 compa=
tible
>
> Stanislav Aleksandrov (2):
>       dt-bindings: cpufreq: qcom-hw: Document Halliday CPUFREQ hardware
>       cpufreq: dt-platdev: Add Halliday to blocklist
>
> Sumit Gupta (9):
>       cpufreq: tegra194: move MPIDR read to CPU hotplug callback
>       cpufreq: tegra194: remove duplicate counter sampling loops
>       cpufreq: tegra194: add tegra_counter_delta helper
>       cpufreq: tegra194: add per-SoC counter mask
>       cpufreq: tegra194: split MMIO mapping from ACTMON offset
>       dt-bindings: arm: nvidia: Document the Tegra264 CCPLEX cluster
>       cpufreq: tegra194: derive frequency domain from device tree
>       cpufreq: tegra194: Add support for Tegra264
>       arm64: tegra: Add CCPLEX cluster node for Tegra264
>
> Suyuan Wang (3):
>       cpufreq: highbank: Put cpu clock if clk notifier registration fails
>       cpufreq: kirkwood: Put clocks on error and in remove
>       cpufreq: s5pv210: Fix resource leaks on probe error paths
>
> Tian Xuechen (1):
>       cpufreq: s5pv210: Release clock references on policy exit
>
>  Documentation/devicetree/bindings/arm/tegra/nvidia,tegra-ccplex-cluster.=
yaml |  27 ++++++++-
>  Documentation/devicetree/bindings/cpufreq/cpufreq-qcom-hw.yaml          =
     |   4 ++
>  Documentation/devicetree/bindings/cpufreq/qcom-cpufreq-nvmem.yaml       =
     |  78 ++++++++----------------
>  arch/arm64/boot/dts/nvidia/tegra264.dtsi                                =
     |  21 +++++++
>  drivers/cpufreq/Kconfig.arm                                             =
     |   4 +-
>  drivers/cpufreq/apple-soc-cpufreq.c                                     =
     |   6 +-
>  drivers/cpufreq/cpufreq-dt-platdev.c                                    =
     |   2 +
>  drivers/cpufreq/highbank-cpufreq.c                                      =
     |   1 +
>  drivers/cpufreq/kirkwood-cpufreq.c                                      =
     |  15 ++++-
>  drivers/cpufreq/longrun.c                                               =
     |   4 +-
>  drivers/cpufreq/mediatek-cpufreq-hw.c                                   =
     |  31 ++++++----
>  drivers/cpufreq/rcpufreq_dt.rs                                          =
     |  13 ++--
>  drivers/cpufreq/s5pv210-cpufreq.c                                       =
     |  20 ++++++-
>  drivers/cpufreq/spear-cpufreq.c                                         =
     |   6 +-
>  drivers/cpufreq/sun50i-cpufreq-nvmem.c                                  =
     |   1 +
>  drivers/cpufreq/tegra194-cpufreq.c                                      =
     | 456 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++=
++++++++++++++++++++++++++++++++++++++++-----------------------------------=
--
>  rust/kernel/cpufreq.rs                                                  =
     |  35 +++++++++--
>  rust/kernel/opp.rs                                                      =
     |   9 +++
>  18 files changed, 522 insertions(+), 211 deletions(-)
>
> --

Pulled and added to linux-pm.git/linux-next.

Thanks!
