Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797013198;
	b=dO7sAsSXB86D5Ebznfec8CTXKcKtjXKzwzEn8B55IS7kMK6N4XeqoJY6VmsDidJUiocI
	 xujC4Ut5NoEVhxSmxCceNF/NmGtsDJZHZ9BMYLfJDbr/9O/gv3C7IqxxG08lx5FwDZE2F
	 M2KiNzlLbQKqLQ0Pu8HxE6zydafNfr7CJrhFCEUvMvzMVb1zMez0zKYmQU1nUMO6c6YGd
	 rr/KvyOCYpY6Ku5eUM5IJCLiDgDIyiD6gaK0yK8zkA9WNyjstwjTD0ZCWw9Bl/GrS16MH
	 2CHE3uuNGQD9JCTjwX50AwOYNIPD/sZ2n2svy44Sdl+9fvYt+uwAvM4pyZcB80gM7WQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797013198;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=4GqO4K2CZYjLQK6YfiuXP/DedJU1Qbv/5UFhipZ8qr4=;
	b=OvoubgcPENuHCJmzEiLUSuCa7bnEFlXgnGpyDt9ao+UxjvBIuOyqJQ1HAw8etGnahgLl
	 NfTf1EoHrDkdfHUG9d8/ZkYeYvGhr5adxqsChhCFpEkNrQ3mG7YMVompGF1oWmDCa6IqU
	 zStIhvXRQ6pqjPR4Aez/9ndIEnE+8MXejOLuPtaWxj7hAfjVF7RP/ZxdYLZa6jN4/GkI5
	 t/ExkO3fXjuq4BdIEJqAiqEF90cgmROEqWQzOEm2sFHZIpAgAz1KGbuY2yGDHIGKulN9x
	 BuD6O8Id/1nVb2XQUuKwUO9PWk0xJhc6XOFSSllGh5oQDTpF/Te2Jj38yI3yDjvQLOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="cSagXe/o";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A75AA606A31A
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 18:19:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cSagXe/o
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 83FA21F01564
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 18:19:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797013198;
	bh=4GqO4K2CZYjLQK6YfiuXP/DedJU1Qbv/5UFhipZ8qr4=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=cSagXe/oi9i62IUX5Pek0EXoSoklOi2LPNG9VggQaVaNBCLX30Y95mByGov+CNi61
	 j+KphZRAtvqFj2tCD3ZWJtr0yiF5Zt77oETjzcIgO+yKFPM4JqbviFBykw1B9/IbnM
	 k9sx6kd19iiJCt/+T196UEiP+dyjwx+upyt1PhKXpGGPbM1w8RGphdYLYVUYA9FM7k
	 yR4ev8+OjANIHzEDXKjU6iIZPBpcIiXUsnJXpbVdN5uJJu34SwPkeroset5xZ3Devw
	 FdF2up9JtB39+SNWuLfRIGbYwXRuZwITER0khFoJzj5CvcoVkqhZ0lsF7YEfFQdPJI
	 FGVHp3ul1kCnQ==
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5c37939f91fso844633e87.0
        for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 10:19:58 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFWjGqmeMi0BIBP5DEV60xYj+37dN8Pg73h/ItObXcZAOLk4h2cCYyEXvVsmX0o+OyAXjNdrw37OA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHFF8Wt++1YzZDErL+Db5WSOZrEfY17a9jFtdr/8Ie57ca8xZ4Q
	53mDSUym3SNa+XphrekSKa9BDa400bhm04IaIB5XBy9w2bnl8kcGNcw79MQ+BIKG5pHfWiL0yuP
	BbApoigmN9IItUIBR1v72/ZgsvZeU9So=
X-Received: by 2002:a05:6512:3b84:b0:5c1:5b06:27c0 with SMTP id
 2adb3069b0e04-5c51281e08emr45760e87.3.1797013196982; Fri, 11 Dec 2026
 10:19:56 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211175009.1149184-1-srinivas.pandruvada@linux.intel.com>
In-Reply-To: <20261211175009.1149184-1-srinivas.pandruvada@linux.intel.com>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Fri, 11 Dec 2026 19:19:44 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0jRyjZOViy=OpUZ0xOx1BesLe0zsdfV_r_fAc9fbtu55g@mail.gmail.com>
X-Gm-Features: Aa3M54oEU_mykl8gqfuPJzHbMolByihBrUgQ_8us5CLCaOyU6aiSLaYzeb-xTmA
Message-ID: <CAJZ5v0jRyjZOViy=OpUZ0xOx1BesLe0zsdfV_r_fAc9fbtu55g@mail.gmail.com>
Subject: Re: [PATCH] powercap: intel_rapl: Use package scope for MSR RAPL on
 Intel except CLX-AP
To: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>
Cc: rafael@kernel.org, linux-pm@vger.kernel.org, 
	sathyanarayanan.kuppuswamy@linux.intel.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 6:50=E2=80=AFPM Srinivas Pandruvada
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
> This also makes rp->id consistent with the PMU helpers
> set_pmu_cpumask() and is_rp_pmu_cpu(). They match CPUs against rp->id
> using topology_physical_package_id(), which differs from the logical
> die ID previously stored on Intel.
>
> TPMI and MMIO RAPL are not affected because they do not use CPU-based
> package IDs.
>
> Signed-off-by: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>

Is a Fixes: tag missing?

> ---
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
> 2.56.0
>
