Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797283327;
	b=ngGCK0+4oJpdpy6iXKReIp91ESUiBKD3k+CIyllrIx1c22PUiN2oOrBnD208wMYx6ElA
	 vUTjpedccrqg+fbrAU7hLtFeOriLg2bvAwsus7QSDYgtMgVpy4XGCpUyRSp2zoWMOeo6u
	 oEj4NR3tvucwMeUzxiJvvGmfojU0beVEgn8NLnY996vrrDkHXUv8mloiOSTixV8X4kl2z
	 TdT9nzSzm59eySTiu9TufvU0WisRRcGBFup2VhcR01m+WKE7vYpQcLXoMYTfLAkBTYi8o
	 cIRlzmV3yKrRSuEpXjGJQ6CQgCkHLWturyeYohMfE2onZ/+AYP/sorkVVocdhC0vmKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797283327;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=JFFwhOLcC3dHwq5mV7MdNAM0MK2A1DuO/Z1lYODkKIg=;
	b=SdNZMbUe3730JLayiJymLzOdFHZWsL/kGGQ/imd/N5N+UJ2fVPU5bdo0URlJjRW8Ii/W
	 Y9UfHVyq0hMR6eDMHztikB+Xpoxzf61aItTtHADaHsrWtGOYNJLrpWDq9Otm2LVaYfce1
	 YwHc1+d7CIuPwaXUDsm/IXRVGAxksWJJcXRg4SgpGzsgRRX3ZWdPejS0XelZN7EDdO+sZ
	 0OgqsSygAIVVwIaj0Y9WgSntLWWUO1unqG0JdM70ThaZCKj5syLz7wTFU5bXg9/8vz/5O
	 Dnf9O+qiZgm+1eYA7VM6yTHDUz04lQm8T4niyt+Bcrr1qScXQz3chyVt2rb7eodeysA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m7n3QQtR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0CB1606A686
	for <linux-pm@vger.kernel.org>; Mon, 14 Dec 2026 21:22:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m7n3QQtR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 881BD1F01572
	for <linux-pm@vger.kernel.org>; Mon, 14 Dec 2026 21:22:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797283326;
	bh=JFFwhOLcC3dHwq5mV7MdNAM0MK2A1DuO/Z1lYODkKIg=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=m7n3QQtRvwoS+A5iYDPovUO1mkuMcJqRqlWrucCF5L56rsxP2vJunId5xdD0CiGXS
	 khCD8OOXZQeghaALq958GSsfcBylnIPhGSMjzgUn1r2tQaO8Pjod7ht7gQQSCJ6JUl
	 5uteeIjszq1xat8HQDNsnpl9Xf+A7H1YZtWgv87ISxmc8EnHrWYygj02escghqyXES
	 op43bgdEd2W2WxEpq6MOD5RawnGdu0P2zJqE1tDI3Qjm/hIceMHJgRH8LtfkaVf7qh
	 YTB05Nj6IEhDBCSgOAkDr2OKyAoYKiaWd5dlSkUAx8xtVmdawbSqCbL1xOuJzzshqr
	 rdPjLtlXwqMEA==
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5be53e5fce1so5469868e87.1
        for <linux-pm@vger.kernel.org>; Mon, 14 Dec 2026 13:22:06 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEjQMp7VjWxzfD6PD2vtw+1oO+uCs+Sg56HdwzgG60X5A9FWbqZ7jTvGGpG/EOKRvNZzrXbmXOlVw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGLh9MkBOu6+0o9bz+cy1Wz44ywJdvIjtMRGdOZ6cTrAH/WXZA/
	NXWDe7DT0BEq/Bh1zG7xHJfFmsV7nPUUBOObDJH6p3B4cqbqH3EWb89mU3tKAr+K/tGrKccgmHx
	+5XAtR7o2qDSzdHMVE+iNO5IRXcxw+aQ=
X-Received: by 2002:ac2:4e04:0:b0:5c3:7f9a:86be with SMTP id
 2adb3069b0e04-5c5183602a2mr1745879e87.2.1797283325036; Mon, 14 Dec 2026
 13:22:05 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261212214728.1741725-1-srinivas.pandruvada@linux.intel.com>
In-Reply-To: <20261212214728.1741725-1-srinivas.pandruvada@linux.intel.com>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Mon, 14 Dec 2026 22:21:52 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0gOTu70mpXu_Z9OJ0BEOQq_3jns_woDeOZZ1PXuiKumGw@mail.gmail.com>
X-Gm-Features: Aa3M54rnBCDddpMBw6hakaYmVEGMkvFeJCRSycIdsOsS7JP5Tf2mqtGOy_Rdy9k
Message-ID: <CAJZ5v0gOTu70mpXu_Z9OJ0BEOQq_3jns_woDeOZZ1PXuiKumGw@mail.gmail.com>
Subject: Re: [PATCH v2] powercap: intel_rapl: Use package scope for MSR RAPL
 on Intel except CLX-AP
To: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>
Cc: rafael@kernel.org, linux-pm@vger.kernel.org, 
	sathyanarayanan.kuppuswamy@linux.intel.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 12, 2026 at 10:48=E2=80=AFPM Srinivas Pandruvada
<srinivas.pandruvada@linux.intel.com> wrote:
>
> The RAPL package energy counter scope is currently decided by vendor:
> AMD/Hygon are treated as per-package and all Intel platforms as per-die.
> The per-die choice exists because of CLX-AP, which is multi-die and has
> per-die RAPL MSRs. For every other Intel platform the assumption was
> that the system has a single die, so die and package scope are the same.
>
> That assumption no longer holds. Some newer Intel platforms enumerate
> multiple dies per package, but their RAPL MSRs are package scoped.
> Treating them as per-die creates a separate RAPL package for each die.
> Each of those reads and programs the same package-wide MSRs, and gets a
> "package-X-die-Y" name.
>
> Make MSR RAPL package scoped by default and use die scope only for
> CLX-AP, identified as INTEL_SKYLAKE_X with more than one die per
> package. Single-die Skylake-X/Cascade Lake parts are not affected, since
> die and package scope are the same there.
>
> This also makes rp->id consistent with the PMU helpers get_pmu_cpu()
> and is_rp_pmu_cpu(). They match CPUs against rp->id using
> topology_physical_package_id(), which differs from the logical die ID
> previously stored on Intel.
>
> TPMI and MMIO RAPL are not affected because they do not use CPU-based
> package IDs.
>
> Fixes: 32fb480e0a2c ("powercap/intel_rapl: Support multi-die/package")
> Reviewed-by: Kuppuswamy Sathyanarayanan <sathyanarayanan.kuppuswamy@linux=
.intel.com>
> Signed-off-by: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>
> ---
> v2:
> - Add Fixes tag.
> - Replace set_pmu_cpumask() with get_pmu_cpu() in commit log.
>
>  drivers/powercap/intel_rapl_common.c | 13 +++++++------
>  1 file changed, 7 insertions(+), 6 deletions(-)
>
> diff --git a/drivers/powercap/intel_rapl_common.c b/drivers/powercap/inte=
l_rapl_common.c
> index f58649ff4f53..383b5bc5a22a 100644
> --- a/drivers/powercap/intel_rapl_common.c
> +++ b/drivers/powercap/intel_rapl_common.c
> @@ -1726,15 +1726,16 @@ EXPORT_SYMBOL_NS_GPL(rapl_remove_package, "INTEL_=
RAPL");
>   * 1. AMD/HYGON platforms use per-PKG package energy counter
>   * 2. For Intel platforms
>   *     2.1 CLX-AP platform has per-DIE package energy counter
> - *     2.2 Other platforms that uses MSR RAPL are single die systems so =
the
> - *          package energy counter can be considered as per-PKG/per-DIE,
> - *          here it is considered as per-DIE.
> + *     2.2 Other platforms that use MSR RAPL have per-PKG package energy
> + *         counter, even if they enumerate multiple dies per package.
>   *     2.3 New platforms that use TPMI RAPL doesn't care about the
>   *         scope because they are not MSR/CPU based.
>   */
> -#define rapl_msrs_are_pkg_scope()                              \
> -       (boot_cpu_data.x86_vendor =3D=3D X86_VENDOR_AMD ||  \
> -        boot_cpu_data.x86_vendor =3D=3D X86_VENDOR_HYGON)
> +#define rapl_msrs_are_die_scope()                              \
> +       (boot_cpu_data.x86_vfm =3D=3D INTEL_SKYLAKE_X &&            \
> +        topology_max_dies_per_package() > 1)
> +
> +#define rapl_msrs_are_pkg_scope()      (!rapl_msrs_are_die_scope())
>
>  /* caller to ensure CPU hotplug lock is held */
>  struct rapl_package *rapl_find_package_domain_cpuslocked(int id, struct =
rapl_if_priv *priv,
> --

Applied as 7.5 material, thanks!
