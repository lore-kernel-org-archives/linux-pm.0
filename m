Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797421505;
	b=GLJtU3u89tiiPZnWHEU658GoxJs5QahYryJui7QbzwhAeInmgACZbWBWHRU7TA8U3Ux7
	 gvs2eXQmamA+x9oAkPU3N4upEqBda2rt018Zh9zlei+IeMnxCMxrgaFa+KcmgDfwzZZ42
	 Jcl1BbUfEZKyGgzIBCn4IML/m1fg+u6EDqbdLKnYYx9wsrqTBmf4qldsbcLdWeffOsgu4
	 NH4u89G3ZmmToU9ph9SlsbAJ0E2DzVlfUM2O645DlGOAsa9vU+d0aNUOGroZ0vC6oylt6
	 PvMAlfDJ5vkOZqGm935NUFfkmPpZCSfTMV8yU9bead6sb7fXYyCSwey5yhtD6MnA+5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797421505;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Date:To:cc:
	 Subject:In-Reply-To:Message-ID:References:MIME-Version:Content-Type;
	bh=QMwQTNLdzUShHr4UYCApW+R8RR71pN/heXIQphaN36k=;
	b=1Mqs/0X4ZFMyn4f3qmYwgBp8oQxayCXUv5Wjd0DN6QxarLgtE02QrKpAIB+i4mDDqx7h
	 KKu0DVIzGLUhcxcjs6gK3+kGh5ps8tQJ2HpiW14L3ucR/hRJs5PXfNwQQfFeMur5aPndk
	 WBkPKD9QFLHpcbsvp/eHhLutFi3RZwkhsyhX/G68scpZsoHuLo+82gcg/d27PWnfTIyYr
	 lA+oPrZl4SlfvQsg8vCxPZB9S6MXXl6FbfDCjNPYqBl54hkt6wk5U0BwI9IHTj+XONBvF
	 /dUAoumwvDqrqJ3dcdzVmcVNkPtu/+iUnBm24jdvl0Wc5UTzu4+WAVwDN5tr0iDSqWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XjRx7+7p;
	arc=none smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B147606A31D;
	Wed, 16 Dec 2026 11:45:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B147606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XjRx7+7p
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797421505; x=1828957505;
  h=from:date:to:cc:subject:in-reply-to:message-id:
   references:mime-version;
  bh=V/sw17+GCtxYb58mDu6Fm4jjd9Ee2OCzrhOWRwgPRAw=;
  b=XjRx7+7prqlq/ob5Q9UngvSKgB0FXjtbHn2/WQRaQ8m+1RWUWhbMo0oS
   GNiXTLVqlblw5RwWWcYBFumgwFvqRIzkSauj+DOM12xV8NL+XpO2eoHaL
   ZoDUIJYjuRerRzrcEJZZsxNxGH4qO/ROngWbXXcGtwtthcqoLaMPL11Cd
   wnpa9+2qfW4ZuApTebmAOj3xi3ziSYj8slHj68wbIIYPKTlq6PY03u6QP
   h2EchLBogLxNrSfvf7vGhBNadYHm1QCALMI4K58mwVjbBRGBzAB7+L2/v
   d80BldJtqkkED4HN5QaB7cyDmFLpr44F1qDP6l/EfeXdGUQSkPwYp0m/5
   g==;
X-CSE-ConnectionGUID: XY0FTkbkRHWUzVe8SQ9fBA==
X-CSE-MsgGUID: OAtSLptxRhu0qixSPriAnA==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="1268182"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="1268182"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 03:45:04 -0800
X-CSE-ConnectionGUID: KfW1JFVLTaOCfkspxVnq2g==
X-CSE-MsgGUID: b9JYnOJ8RhOEBpKKLR0iLg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17118509"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.9])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 03:45:00 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Date: Wed, 16 Dec 2026 13:44:56 +0200 (EET)
To: Thorsten Leemhuis <regressions@leemhuis.info>, 
    Mario Limonciello <mario.limonciello@amd.com>
cc: =?ISO-8859-2?Q?Tomasz_J=F3=BCwik?= <tj@tjozwik.eu>, 
    Hans de Goede <hansg@kernel.org>, 
    Shyam Sundar S K <Shyam-sundar.S-k@amd.com>, 
    Daniel Gibson <daniel@gibson.sh>, "Rafael J. Wysocki" <rafael@kernel.org>, 
    platform-driver-x86@vger.kernel.org, linux-pm@vger.kernel.org, 
    regressions@lists.linux.dev, stable@vger.kernel.org
Subject: Re: [PATCH] platform/x86/amd/pmc: Don't delay again after an aborted
 s2idle entry
In-Reply-To: <19158dbd-ad05-4d25-8b64-790f16654b16@leemhuis.info>
Message-ID: <02befa6b-0137-8027-615f-b40ebe33e13d@linux.intel.com>
References: <20261206230214.67295-1-tj@tjozwik.eu> <19158dbd-ad05-4d25-8b64-790f16654b16@leemhuis.info>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="8323328-1757540787-1797421496=:1179"

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

--8323328-1757540787-1797421496=:1179
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: QUOTED-PRINTABLE

On Wed, 16 Dec 2026, Thorsten Leemhuis wrote:

> On 07.12.26 00:00, Tomasz J=C3=B3=C5=BAwik wrote:
> > Since commit 0c2c928ea7d3 ("platform/x86/amd: Stop counting intermediat=
e
> > cycles with metrics table"), amd_pmc_s2idle_check() sleeps for 2.5s on
> > every intermediate wakeup.
> >=20
> > A wakeup event that arrives during that delay, such as an EC SCI, makes
> > s2idle_enter() bail out without entering a HW sleep cycle. After the EC
> > event has been handled, s2idle_loop() calls amd_pmc_s2idle_check() agai=
n,
> > which delays again. If the EC raises SCIs more often than every 2.5s
> > while the system is awake, this repeats until the next real wakeup, and
> > the system never gets back into HW sleep.
> >=20
> > This happens on an Acer Aspire A14-61M (Krackan), whose EC keeps sendin=
g
> > UCSI notifications about every 0.6s. Since the above commit, suspend
> > there no longer reaches HW sleep after the first intermediate wakeup,
> > the fans keep spinning, and amd_pmc reports "Last suspend didn't reach
> > deepest state" on resume.
> >=20
> > No HW sleep cycle happens between a check that returns with a wakeup
> > already pending and the next check, so the time since the last HW sleep
> > cycle has already been covered by the previous check. Record whether a
> > wakeup is pending at the end of amd_pmc_s2idle_check() and skip the
> > delay in the next check in that case. Every intermediate wakeup that ca=
n
> > follow a HW sleep cycle is still delayed.
> >=20
> > Fixes: 0c2c928ea7d3 ("platform/x86/amd: Stop counting intermediate cycl=
es with metrics table")
>=20
> Wondering if this fix for a 7.4-rc1 regression feel through the cracks.
> Merging it now might be too dangerous for the problem it solves, but I
> guess it would likely be good to ensure it gets in for 7.5-rc1.
>=20
> Or were there reasons why nobody looked into this? Is this maybe fixed
> already in mainline and/or next?

Not fixed.

I've waited for some comment on this (mainly from Mario who did take part=
=20
in the earlier change discussions) because this area has been tweaked=20
again and again so I don't want to act hastily to add to that pile with=20
something we have to change in the next turn again.

--=20
 i.

> @Tomasz: was slightly unwise to submit
> this like you did with the focus on a stable series: it's best (or kinda
> required) to focus on mainline and next in a case like this, as some
> other change might fix something like this accidentally or deliberately.
>
> Ciao, Thorsten
>=20
>=20
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Tomasz J=C3=B3=C5=BAwik <tj@tjozwik.eu>
> > ---
> > Notes:
> > - Tested on v7.3.7 (Fedora 7.3.7-300.fc45) on the Acer above, while the
> >   EC was sending SCIs every ~0.6s. Three suspends of 399s, 1108s and 69=
s
> >   spent 398.6s, 1106.9s and 68.5s in HW sleep, with no "didn't reach
> >   deepest state" warning. The first two ran an earlier version of this
> >   patch without the reset in amd_pmc_s2idle_prepare().
> > - With pm_debug_messages, they had 1, 5 and 1 intermediate wakeups from
> >   EC SCIs right after entry. In 5 of them, the SCI was already pending
> >   when the previous check returned, so there was no delay. Twice the SC=
I
> >   came in only after the previous check had returned, and the next chec=
k
> >   delayed by 2.5s. Another SCI arrived during each of these delays, so
> >   the check after it didn't delay, and the system got back into HW
> >   sleep. Without this patch, that check delays again, and with SCIs
> >   every ~0.6s so does every following one.
> > - Ubuntu lists 0c2c928ea7d3 as the fix for resume hangs with a
> >   Thunderbolt dock plugged in during s2idle (LP: #2168944). I couldn't
> >   test that case. This patch keeps the delay for every intermediate
> >   wakeup that can follow a HW sleep cycle.
> > - pm_wakeup_pending() has a side effect while userspace uses
> >   /sys/power/wakeup_count: the first call that sees a new wakeup event
> >   clears events_check_enabled. If such an event arrives during the
> >   delay, the call added here consumes it instead of s2idle_enter().
> >   Such an event doesn't resume the system without this patch either:
> >   s2idle_enter() bails out once, and acpi_s2idle_wake() doesn't see it
> >   anymore. With this patch, the HW sleep cycle is entered right away
> >   instead, and the next intermediate wakeup isn't delayed. Checking onl=
y
> >   pm_abort_suspend would avoid that, but needs a new helper in the PM
> >   core. I can add one if preferred.
> >=20
> >  drivers/platform/x86/amd/pmc/pmc.c | 32 ++++++++++++++++++++++++++++--
> >  drivers/platform/x86/amd/pmc/pmc.h |  1 +
> >  2 files changed, 31 insertions(+), 2 deletions(-)
> >=20
> > diff --git a/drivers/platform/x86/amd/pmc/pmc.c b/drivers/platform/x86/=
amd/pmc/pmc.c
> > index 67731cd7c02b..7a6a9539030c 100644
> > --- a/drivers/platform/x86/amd/pmc/pmc.c
> > +++ b/drivers/platform/x86/amd/pmc/pmc.c
> > @@ -703,6 +703,26 @@ static int amd_pmc_verify_czn_rtc(struct amd_pmc_d=
ev *pdev, u32 *arg)
> >  =09return rc;
> >  }
> > =20
> > +static bool amd_pmc_intermediate_wakeup_need_delay(struct amd_pmc_dev =
*pdev)
> > +{
> > +=09/*
> > +=09 * Starting a new HW sleep cycle right after waking from one
> > +=09 * can cause electrical problems triggering the over voltage protec=
tion.
> > +=09 * That is avoided by delaying the next suspend a bit, see also
> > +=09 * https://lore.kernel.org/all/20250414162446.3853194-1-superm1@ker=
nel.org/
> > +=09 *
> > +=09 * The first check of a suspend doesn't follow a HW sleep cycle. Ne=
ither
> > +=09 * does a check after a wakeup that was already pending when the
> > +=09 * previous check returned: s2idle_enter() bailed out without enter=
ing a
> > +=09 * HW sleep cycle then, and the previous check already covered the =
time
> > +=09 * since the last one. Delaying again in that case would keep the s=
ystem
> > +=09 * out of HW sleep entirely if wakeup events (e.g. EC SCIs) arrive =
more
> > +=09 * often than the delay.
> > +=09 */
> > +=09return !pdev->is_first_check_after_suspend &&
> > +=09       !pdev->wakeup_pending_after_check;
> > +}
> > +
> >  static bool amd_pmc_want_suspend_delay(struct amd_pmc_dev *pdev)
> >  {
> >  =09/*
> > @@ -762,8 +782,9 @@ static void amd_pmc_s2idle_prepare(void)
> >  =09int rc;
> >  =09u32 arg =3D 1;
> > =20
> > -=09/* Reset this variable because this is a fresh suspend */
> > +=09/* Reset these variables because this is a fresh suspend */
> >  =09pdev->is_first_check_after_suspend =3D true;
> > +=09pdev->wakeup_pending_after_check =3D false;
> > =20
> >  =09/* Reset and Start SMU logging - to monitor the s0i3 stats */
> >  =09amd_pmc_setup_smu_logging(pdev);
> > @@ -793,7 +814,7 @@ static void amd_pmc_s2idle_check(void)
> >  =09struct amd_pmc_dev *pdev =3D &pmc;
> >  =09int rc;
> > =20
> > -=09if (!pdev->is_first_check_after_suspend ||
> > +=09if (amd_pmc_intermediate_wakeup_need_delay(pdev) ||
> >  =09    amd_pmc_want_suspend_delay(pdev))
> >  =09=09msleep(2500);
> > =20
> > @@ -806,6 +827,13 @@ static void amd_pmc_s2idle_check(void)
> > =20
> >  =09/* remember that first check after suspend is done (until next prep=
are) */
> >  =09pdev->is_first_check_after_suspend =3D false;
> > +
> > +=09/*
> > +=09 * A wakeup event that is already pending here (e.g. one that arriv=
ed
> > +=09 * during the delay above) makes s2idle_enter() bail out without
> > +=09 * entering a HW sleep cycle.
> > +=09 */
> > +=09pdev->wakeup_pending_after_check =3D pm_wakeup_pending();
> >  }
> > =20
> >  static int amd_pmc_dump_data(struct amd_pmc_dev *pdev)
> > diff --git a/drivers/platform/x86/amd/pmc/pmc.h b/drivers/platform/x86/=
amd/pmc/pmc.h
> > index 4633abf2cca1..f18d78b19c12 100644
> > --- a/drivers/platform/x86/amd/pmc/pmc.h
> > +++ b/drivers/platform/x86/amd/pmc/pmc.h
> > @@ -137,6 +137,7 @@ struct amd_pmc_dev {
> >  =09struct quirk_entry *quirks;
> >  =09bool disable_8042_wakeup;
> >  =09bool is_first_check_after_suspend;
> > +=09bool wakeup_pending_after_check;
> >  =09struct amd_mp2_dev *mp2;
> >  =09struct stb_arg stb_arg;
> >  =09const struct amd_pmc_cpu_info *cpu_info;
> >=20
> > base-commit: 55b53566aca7ffffa2b0447ffc02e6b1dabca634
>=20

--=20
 i.

--8323328-1757540787-1797421496=:1179--
