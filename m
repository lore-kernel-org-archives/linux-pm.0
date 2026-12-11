Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797015614;
	b=vHejDEZfK27GiQJr4wWaYHKuOgFbhUoNg9yDLrv0e8p2UXCJ51ChHtBYV74sOX9qLgAo
	 +XqPMin+N0+x3cubEWe1JVRWnVmBPfx5JdpmzmizarIGwJ8zwcsu2NHWgI4YIsuWEe54W
	 vLEft2V+EV+B1aHQRT/lT65IDRDVidLuAnmTF5wqgXc0HgbHggLs3G0FfwbXv+lvRsjdP
	 owlGo9RS/IGjf4EV1SZvpwiACiuZg1QTXgKJ0LdSagamuXbEny3bnuwmuBmgTbZnoKi9e
	 ajL0+L/JpCEY1FEqv/oUFX6c5nzyDppKb8prt0vGr8E+A8MsqwleFXn7YEM4Mr7zEWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797015614;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=auohho/QiTK7VtawzLbmRPAeBQ1/vnLy+Q1kj1LIZxw=;
	b=Twu1DHEGwlMerEQ3gqWVuj00kNmuGfabAwt+Eay+UkTC3q5nGPVGZ7jZaJbZvQ7wVRLf
	 KOCetxZIaQPlD/pLxYOoL27pWKEyNawt6bnqxVT6ldnSEKBhIB18CN0hDjAfpVZwc3Wqt
	 JvqlUhZRZ/xwV8oYeCV54lTW9ZQ4b7x2LwOIVVUZfvCishNgc5iU7ZaaWP4vuCFUgRH2n
	 oWPH+EoxM/pqJ1tSlwPDJNYHoXC3JBogPSwMYn7tZFzr151eNmtE69YIqxaZuB2KZW1jL
	 4ZZ9bUZdGfDe1ZpJNbFYbbL/9eekxwfLbj+Hs+nyplO/l0VD0ySSsVnB+WuKKWhZ6Pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SYsxFIYf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21ADB606A32F
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 19:00:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SYsxFIYf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED9431F01564
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 19:00:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797015614;
	bh=auohho/QiTK7VtawzLbmRPAeBQ1/vnLy+Q1kj1LIZxw=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=SYsxFIYfKJVzsDRCXSKkKvxnwhcIKZbCGOrO3Oxzggfv7UGorpW4XWpeX7h1Uq7CE
	 xsriPAnTnAfLYEQKjYt6nzLr1No2WqhEXmhRQ4wPMGteaAQP1Eef6x3rQMhNThcwQL
	 bk7hXsw+Fat7znSKDXw8rdIiNfrkmhADpDDoCCSTSZxB9pB3amVXTvj5GZySZGBp6i
	 +DAg6F6j09gTxqxZ/wywEoIR+3ojpagPzegqfKtW20Qn5dpvI1DBIMc5vKiyo3doF3
	 UoxYp/ic/1+iteJcTCXvjqP+x5J4f5nHcx7EtnzUxl1XjkDyzF5fCyylOwuZX/EfhW
	 ZxME8kKgmg5TA==
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5be4b61fd3dso1259120e87.3
        for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 11:00:13 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHA/B7n7u2WyUcwVCqUwPiCoaZb4rhKG10O9bYRnD5OllOFsw3J1tJ3whx3DoCS/vS4KjUMXRuqXw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGtJrC7pok1p3w8BR7o+8odwEzfbLW5LqQCcaTjsXV9TXHx8GJd
	OFIuppOG6Q6Y9l0cUhi+G8M3ii/BxBNo7hejRxKrVWS3NFP7SB1j3CBadP+k+4jA2qFe8Fygs5G
	hEnaRUMefqUR3N42TcYcHN1WNCn6z7Eg=
X-Received: by 2002:a05:6512:2255:b0:5c3:7d59:aab0 with SMTP id
 2adb3069b0e04-5c50552c62amr921967e87.31.1797015612338; Fri, 11 Dec 2026
 11:00:12 -0800 (PST)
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
 <CAJZ5v0jRyjZOViy=OpUZ0xOx1BesLe0zsdfV_r_fAc9fbtu55g@mail.gmail.com> <9c18aa3723bf653cca25125b518ad01f6c46ab18.camel@linux.intel.com>
In-Reply-To: <9c18aa3723bf653cca25125b518ad01f6c46ab18.camel@linux.intel.com>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Fri, 11 Dec 2026 19:59:59 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0h1EOFcMCwG1g3qh=xqSUnoywv1rL6pf_b3-0iAS7P0eQ@mail.gmail.com>
X-Gm-Features: Aa3M54q5QV_MUmg8-JfU5J0lTPUWgsXLIrPrVaQ5HL16EhzXoSIT_h50Ge4stGc
Message-ID: <CAJZ5v0h1EOFcMCwG1g3qh=xqSUnoywv1rL6pf_b3-0iAS7P0eQ@mail.gmail.com>
Subject: Re: [PATCH] powercap: intel_rapl: Use package scope for MSR RAPL on
 Intel except CLX-AP
To: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>
Cc: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>, linux-pm@vger.kernel.org, 
	sathyanarayanan.kuppuswamy@linux.intel.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 7:43=E2=80=AFPM Srinivas Pandruvada
<srinivas.pandruvada@linux.intel.com> wrote:
>
> On Fri, 2026-12-11 at 19:19 +0100, Rafael J. Wysocki (Intel) wrote:
> > On Fri, Dec 11, 2026 at 6:50=E2=80=AFPM Srinivas Pandruvada
> > <srinivas.pandruvada@linux.intel.com> wrote:
> > >
> > > The RAPL package energy counter scope is currently decided by
> > > vendor:
> > > AMD/Hygon are treated as per-package and all Intel platforms as
> > > per-die.
> > > The per-die choice exists because of CLX-AP, which is multi-die and
> > > has
> > > per-die RAPL MSRs. For every other Intel platform the assumption
> > > was
> > > that the system has a single die, so die and package scope are the
> > > same.
> > >
> > > That assumption no longer holds. Some newer Intel platforms
> > > enumerate
> > > multiple dies per package, but their RAPL MSRs are package scoped.
> > > Treating them as per-die creates a separate RAPL package for each
> > > die.
> > > Each of those reads and programs the same package-wide MSRs, and
> > > gets a
> > > "package-X-die-Y" name.
> > >
> > > Make MSR RAPL package scoped by default and use die scope only for
> > > CLX-AP, identified as INTEL_SKYLAKE_X with more than one die per
> > > package. Single-die Skylake-X/Cascade Lake parts are not affected,
> > > since
> > > die and package scope are the same there.
> > >
> > > This also makes rp->id consistent with the PMU helpers
> > > set_pmu_cpumask() and is_rp_pmu_cpu(). They match CPUs against rp-
> > > >id
> > > using topology_physical_package_id(), which differs from the
> > > logical
> > > die ID previously stored on Intel.
> > >
> > > TPMI and MMIO RAPL are not affected because they do not use CPU-
> > > based
> > > package IDs.
> > >
> > > Signed-off-by: Srinivas Pandruvada
> > > <srinivas.pandruvada@linux.intel.com>
> >
> > Is a Fixes: tag missing?
>
> Closest I can think of
>
> Fixes: 32fb480e0a2c ("powercap/intel_rapl: Support multi-die/package")
>
> But the patch was correct based on the systems at that time.

Still, if the code is not correct any more, someone may want to
backport the fix and it's better to indicate the range to them.

> >
> > > ---
> > >  drivers/powercap/intel_rapl_common.c | 13 +++++++------
> > >  1 file changed, 7 insertions(+), 6 deletions(-)
> > >
> > > diff --git a/drivers/powercap/intel_rapl_common.c
> > > b/drivers/powercap/intel_rapl_common.c
> > > index f58649ff4f53..383b5bc5a22a 100644
> > > --- a/drivers/powercap/intel_rapl_common.c
> > > +++ b/drivers/powercap/intel_rapl_common.c
> > > @@ -1726,15 +1726,16 @@ EXPORT_SYMBOL_NS_GPL(rapl_remove_package,
> > > "INTEL_RAPL");
> > >   * 1. AMD/HYGON platforms use per-PKG package energy counter
> > >   * 2. For Intel platforms
> > >   *     2.1 CLX-AP platform has per-DIE package energy counter
> > > - *     2.2 Other platforms that uses MSR RAPL are single die
> > > systems so the
> > > - *          package energy counter can be considered as per-
> > > PKG/per-DIE,
> > > - *          here it is considered as per-DIE.
> > > + *     2.2 Other platforms that use MSR RAPL have per-PKG package
> > > energy
> > > + *         counter, even if they enumerate multiple dies per
> > > package.
> > >   *     2.3 New platforms that use TPMI RAPL doesn't care about the
> > >   *         scope because they are not MSR/CPU based.
> > >   */
> > > -#define rapl_msrs_are_pkg_scope()                              \
> > > -       (boot_cpu_data.x86_vendor =3D=3D X86_VENDOR_AMD ||  \
> > > -        boot_cpu_data.x86_vendor =3D=3D X86_VENDOR_HYGON)
> > > +#define rapl_msrs_are_die_scope()                              \
> > > +       (boot_cpu_data.x86_vfm =3D=3D INTEL_SKYLAKE_X &&            \
> > > +        topology_max_dies_per_package() > 1)
> > > +
> > > +#define rapl_msrs_are_pkg_scope()
> > > (!rapl_msrs_are_die_scope())
> > >
> > >  /* caller to ensure CPU hotplug lock is held */
> > >  struct rapl_package *rapl_find_package_domain_cpuslocked(int id,
> > > struct rapl_if_priv *priv,
> > > --
> > > 2.56.0
> > >
