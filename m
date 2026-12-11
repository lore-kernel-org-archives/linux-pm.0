Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797014606;
	b=YRdYghQgj1iFIaLIXS3fu0xIiXYiLt6uxyz/jgN6dsC1rtzpEHeSax22sCuQtas/+kSi
	 Dgwzx8ufBcrZjlk2QF9oMlJ3oF0HmozrxCnLQf7rKW8a4dyqH10GH+0lhY6nkOMZUIDxi
	 05Q1910wvH9sAdKrM7N4wl1EdXsph7P4kC70ak2JAO+9ZcSCWGSwkNRBJKUrcyEKyodgI
	 CSttZo+HeqiKaXQB8LEPvvxqH+XGMNRd94KXH8aLFHpicS7Lg9ruVD2nr/sqQkBRxVUjs
	 am3ZhYBPs0RyAS/60e8CEszOrWsQkRdlBWspV/q6RHu3ZCGHctfLkW9Ph+yyLA0CWLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797014606;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Subject:
	 From:To:Cc:Date:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=r+CR7GH6/5UZjgUfrxHQiWkJuOz2hfe/ZhYIFrvPXEQ=;
	b=C0SNwM+wAgfoy39ykuDyzqHpHgp5EDv+qgXEB8Zll9v4H48Alu8NQeoYVSZccVQuulub
	 8JWTCj7iGJSagWD9AwoJB4/wx/XS0CLDuq2kAuqQT0iUlvLeFfGRhQG69DdHcITwLsA+9
	 wnefMLI1kHQLDXV08AKZ684Zw1hp2D4SK1TsErWYfrtRqwB7LtDNMrTMTchywVCtxDIxq
	 at8FnICXAPVTFiKnwSJDnwLbVyqEfS2pXFna/bND2w1UoM4aAX+Ol9Aw5nb/m5SJAgV0I
	 UPQ5GryOge5tPV+Pe+/ocR02rbaul9UrB+N/6OWlEndfQA4LrzNKay6zFtyB1JHfAtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="Hn17z/az";
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 411FB606A31A
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 18:43:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 411FB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Hn17z/az
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797014607; x=1828550607;
  h=message-id:subject:from:to:cc:date:in-reply-to:
   references:content-transfer-encoding:mime-version;
  bh=r+CR7GH6/5UZjgUfrxHQiWkJuOz2hfe/ZhYIFrvPXEQ=;
  b=Hn17z/azfiXSXOkwsNUDCYOXkqkzWEVVtTRz0YSN91s6zF7sonpOJII0
   9Af1OVEULNshmKjYrFi8KkVBzD71AwihTYtaF0dcttbccx4bG8sBh+RWo
   q8nqV9+6jAmSRJf2S9Vjd4j9dmidiOJ+NNJwSgaBff1Ha/JITTzAZ6CUk
   GE0zq5SK26uXDgHgsuMEoj3Ra3gUqpFhCUM/cC2KJcgL+geCsZIO72Pve
   tx6bFAAiCcpvGSwf1uPVslggW3ZjJJuw0ubCZupjelqOapqhwWbxQXb8q
   tI59rfQLMBG5gz3nd0xwWbkDI+Tkb/JJHxSXKMYv1qpO6ZuSEFf0twWAi
   A==;
X-CSE-ConnectionGUID: rom+2ZlvRKC5suvN3Q28gg==
X-CSE-MsgGUID: 6n2Mor9TR7q/dQg1mOMMFA==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6021068"
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="6021068"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 10:43:26 -0800
X-CSE-ConnectionGUID: fZhFOm4LRaGPoZv+9Mc/sg==
X-CSE-MsgGUID: OW+p7iBsSNaYhiTH8rCu3w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="17646452"
Received: from spandruv-mobl5.amr.corp.intel.com (HELO [10.124.221.140]) ([10.124.221.140])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 10:43:25 -0800
Message-ID: <9c18aa3723bf653cca25125b518ad01f6c46ab18.camel@linux.intel.com>
Subject: Re: [PATCH] powercap: intel_rapl: Use package scope for MSR RAPL on
 Intel except CLX-AP
From: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>
To: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Cc: linux-pm@vger.kernel.org, sathyanarayanan.kuppuswamy@linux.intel.com
Date: Fri, 11 Dec 2026 10:43:23 -0800
In-Reply-To: <CAJZ5v0jRyjZOViy=OpUZ0xOx1BesLe0zsdfV_r_fAc9fbtu55g@mail.gmail.com>
References: <20261211175009.1149184-1-srinivas.pandruvada@linux.intel.com>
	 <CAJZ5v0jRyjZOViy=OpUZ0xOx1BesLe0zsdfV_r_fAc9fbtu55g@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Fri, 2026-12-11 at 19:19 +0100, Rafael J. Wysocki (Intel) wrote:
> On Fri, Dec 11, 2026 at 6:50=E2=80=AFPM Srinivas Pandruvada
> <srinivas.pandruvada@linux.intel.com> wrote:
> >=20
> > The RAPL package energy counter scope is currently decided by
> > vendor:
> > AMD/Hygon are treated as per-package and all Intel platforms as
> > per-die.
> > The per-die choice exists because of CLX-AP, which is multi-die and
> > has
> > per-die RAPL MSRs. For every other Intel platform the assumption
> > was
> > that the system has a single die, so die and package scope are the
> > same.
> >=20
> > That assumption no longer holds. Some newer Intel platforms
> > enumerate
> > multiple dies per package, but their RAPL MSRs are package scoped.
> > Treating them as per-die creates a separate RAPL package for each
> > die.
> > Each of those reads and programs the same package-wide MSRs, and
> > gets a
> > "package-X-die-Y" name.
> >=20
> > Make MSR RAPL package scoped by default and use die scope only for
> > CLX-AP, identified as INTEL_SKYLAKE_X with more than one die per
> > package. Single-die Skylake-X/Cascade Lake parts are not affected,
> > since
> > die and package scope are the same there.
> >=20
> > This also makes rp->id consistent with the PMU helpers
> > set_pmu_cpumask() and is_rp_pmu_cpu(). They match CPUs against rp-
> > >id
> > using topology_physical_package_id(), which differs from the
> > logical
> > die ID previously stored on Intel.
> >=20
> > TPMI and MMIO RAPL are not affected because they do not use CPU-
> > based
> > package IDs.
> >=20
> > Signed-off-by: Srinivas Pandruvada
> > <srinivas.pandruvada@linux.intel.com>
>=20
> Is a Fixes: tag missing?

Closest I can think of

Fixes: 32fb480e0a2c ("powercap/intel_rapl: Support multi-die/package")

But the patch was correct based on the systems at that time.

Thanks,
Srinivas

>=20
> > ---
> > =C2=A0drivers/powercap/intel_rapl_common.c | 13 +++++++------
> > =C2=A01 file changed, 7 insertions(+), 6 deletions(-)
> >=20
> > diff --git a/drivers/powercap/intel_rapl_common.c
> > b/drivers/powercap/intel_rapl_common.c
> > index f58649ff4f53..383b5bc5a22a 100644
> > --- a/drivers/powercap/intel_rapl_common.c
> > +++ b/drivers/powercap/intel_rapl_common.c
> > @@ -1726,15 +1726,16 @@ EXPORT_SYMBOL_NS_GPL(rapl_remove_package,
> > "INTEL_RAPL");
> > =C2=A0 * 1. AMD/HYGON platforms use per-PKG package energy counter
> > =C2=A0 * 2. For Intel platforms
> > =C2=A0 *=C2=A0=C2=A0=C2=A0=C2=A0 2.1 CLX-AP platform has per-DIE packag=
e energy counter
> > - *=C2=A0=C2=A0=C2=A0=C2=A0 2.2 Other platforms that uses MSR RAPL are =
single die
> > systems so the
> > - *=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 package energ=
y counter can be considered as per-
> > PKG/per-DIE,
> > - *=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 here it is co=
nsidered as per-DIE.
> > + *=C2=A0=C2=A0=C2=A0=C2=A0 2.2 Other platforms that use MSR RAPL have =
per-PKG package
> > energy
> > + *=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 counter, even if th=
ey enumerate multiple dies per
> > package.
> > =C2=A0 *=C2=A0=C2=A0=C2=A0=C2=A0 2.3 New platforms that use TPMI RAPL d=
oesn't care about the
> > =C2=A0 *=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 scope because =
they are not MSR/CPU based.
> > =C2=A0 */
> > -#define rapl_msrs_are_pkg_scope()=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 \
> > -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 (boot_cpu_data.x86_vendor =3D=3D =
X86_VENDOR_AMD ||=C2=A0 \
> > -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 boot_cpu_data.x86_vendor =
=3D=3D X86_VENDOR_HYGON)
> > +#define rapl_msrs_are_die_scope()=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 \
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 (boot_cpu_data.x86_vfm =3D=3D INT=
EL_SKYLAKE_X &&=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0 \
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 topology_max_dies_per_packa=
ge() > 1)
> > +
> > +#define rapl_msrs_are_pkg_scope()=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0
> > (!rapl_msrs_are_die_scope())
> >=20
> > =C2=A0/* caller to ensure CPU hotplug lock is held */
> > =C2=A0struct rapl_package *rapl_find_package_domain_cpuslocked(int id,
> > struct rapl_if_priv *priv,
> > --
> > 2.56.0
> >=20
