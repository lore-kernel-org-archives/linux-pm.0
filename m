Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796092894;
	b=iPGjyl9hsO9IYXsoo372YpqiKJQ+3hr6Bwo40zZGcFyzUBgHGa1lNU6WQPILbi9dUSM8
	 OSigdnAl/ka0sb6GL8GHoV7MKEN+/h2GeWNFVIkryPaE/rJhxUYIXklIjpWC8atJM6aHB
	 Ov9Yym7Y63eaFjygfESzg2StIhO+Ccx8oVOHUp/L2SCd/uKliqKkct4xvTOWVuXQqnR34
	 8tGfN/Uk24jVdFZni0m9uc/KreFd70BWnCfjlGk9P0qzgQ7sSkHHeEHjA3ka3gnf32xTb
	 kef0s/yHvre3FAgohC5kFyN+dsE/OLjl8Moypvf0fmb6/58PfoCLNRYXy5MbvJyZZkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796092894;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Subject:
	 From:To:Cc:Date:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=fgsCF88Pr1WOJy7QRtxG0hjFaEWF0iWzZCMqxfVX1Fs=;
	b=KyOe//nAY8c3dDMOrg5nWg9Z1g8XUj4PLdfNgFoOuk5HvtL9IyBTQVhw9+DeVL84WYnH
	 pggYgIncv5yQ1x+nBbmachmgo5Csp3vUbwRnwujp/Jp0UsYnZNd7zzVrIj5/OuE7mUJgd
	 ZxpxpIY1pcvOu4INLYPNx0s14N0qJ/43NQPZ+iKa2hLghCwUgKnLQp5oxKWCyCJnCysZg
	 FmJYh0TqoKsVnv+Ya/QzdbW72Y7/75cXzxXOidQggC+Q2xxwQJoU5H7Bwat7oA52DE/A4
	 GHKL6rz1wcN9xv/vC0eiC6RW2Bu5k5XTiS3xhVUMGLzp3qwjYlrP2AqjI528PVfExyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fELRaF4N;
	arc=none smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95589606A31A
	for <linux-pm@vger.kernel.org>; Tue,  1 Dec 2026 02:41:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95589606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fELRaF4N
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796092894; x=1827628894;
  h=message-id:subject:from:to:cc:date:in-reply-to:
   references:content-transfer-encoding:mime-version;
  bh=fgsCF88Pr1WOJy7QRtxG0hjFaEWF0iWzZCMqxfVX1Fs=;
  b=fELRaF4NLPKoA2gmST5MkyBarGqc0vhF7usLQYQesA7SbtmjnsHI/tjq
   A9CaZ3+MT98AyKPGhRGTqW8sHeDvYgyxsZhrYEjmqsHaOVf1ELN3a6dNW
   iKpk4Yw403+Z1h/RmFBEZDKtQIDxiTiTYUdN6+uNj4/nHJkH3i8O2eKEw
   KDFnm03JelUQDvmd3Q19PvDXEWnMUNkEGGEDVlnGBt5Kq5xWEw8tgNzJ1
   YqaqiDl9rZuZy2+GIbOlmovA3h7jE3N48gHqTukDEQ8H8/TgL2z0Zg+OO
   uvt9a6iq+KjexXx1zCcsbznYVoUhK81/ayxF3yIa3PytTMJB7S0wM5eOQ
   A==;
X-CSE-ConnectionGUID: LRYwd5EpTmeg5OQxhfkTWw==
X-CSE-MsgGUID: ENVBMxTZQuimdJV7/ewvSQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4857053"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="4857053"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 18:41:33 -0800
X-CSE-ConnectionGUID: 5HK0rH5jTRuH8VTFSBTP0A==
X-CSE-MsgGUID: EuwVggJjRaSdyeyXpHxPRg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="13481218"
Received: from gabaabhi-mobl2.amr.corp.intel.com (HELO [10.124.221.158]) ([10.124.221.158])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 18:41:32 -0800
Message-ID: <04b9cac1844cf6028c89ec53fb5d140f3f173b7c.camel@linux.intel.com>
Subject: Re: [PATCH] thermal: intel: intel_tcc_cooling: Add Meteor Lake and
 Lunar Lake CPU models
From: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>
To: Dennis Chen <dechen@redhat.com>, "Rafael J . Wysocki"
 <rafael@kernel.org>,  Daniel Lezcano <daniel.lezcano@kernel.org>
Cc: Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>, 
 Sumeet Pawnikar <sumeet4linux@gmail.com>, Mateusz Gwara
 <mateusz.gwara@secunet.com>, linux-pm@vger.kernel.org
Date: Mon, 30 Nov 2026 18:41:31 -0800
In-Reply-To: <20261130221208.104391-1-dechen@redhat.com>
References: <20261130221208.104391-1-dechen@redhat.com>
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

On Mon, 2026-11-30 at 17:12 -0500, Dennis Chen wrote:
> Meteor Lake and Lunar Lake support programmable TCC offset via
> MSR_IA32_TEMPERATURE_TARGET, like other recent client platforms, but
> they were never added to tcc_ids[]. As a result, intel_tcc_cooling
> fails to probe on these platforms with -ENODEV, even though the MSR
> supports it when not locked by firmware.
>=20
> This was reported upstream in "TCC cooling on Meteorlake" and
> confirmed by Zhang Rui, who posted a patch adding these IDs, but it
> was never merged. Arrow Lake, Panther Lake, Wildcat Lake and Nova
> Lake
> were subsequently added in separate patches, leaving Meteor Lake and
> Lunar Lake as the only recent client platforms missing from the list.
>=20
> Add the missing INTEL_METEORLAKE, INTEL_METEORLAKE_L and
> INTEL_LUNARLAKE_M entries.
>=20
> Reported-by: Mateusz Gwara <mateusz.gwara@secunet.com>
> Link:
> https://lore.kernel.org/linux-pm/163ff391dc6d4f828ecff95e87f5003d@secunet=
.com/
> Signed-off-by: Dennis Chen <dechen@redhat.com>

    Acked-by: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>

> ---
> =C2=A0drivers/thermal/intel/intel_tcc_cooling.c | 3 +++
> =C2=A01 file changed, 3 insertions(+)
>=20
> diff --git a/drivers/thermal/intel/intel_tcc_cooling.c
> b/drivers/thermal/intel/intel_tcc_cooling.c
> index 75f6fbec2530..158bc047a6f5 100644
> --- a/drivers/thermal/intel/intel_tcc_cooling.c
> +++ b/drivers/thermal/intel/intel_tcc_cooling.c
> @@ -65,9 +65,12 @@ static const struct x86_cpu_id tcc_ids[]
> __initconst =3D {
> =C2=A0	X86_MATCH_VFM(INTEL_RAPTORLAKE, NULL),
> =C2=A0	X86_MATCH_VFM(INTEL_RAPTORLAKE_P, NULL),
> =C2=A0	X86_MATCH_VFM(INTEL_RAPTORLAKE_S, NULL),
> +	X86_MATCH_VFM(INTEL_METEORLAKE, NULL),
> +	X86_MATCH_VFM(INTEL_METEORLAKE_L, NULL),
> =C2=A0	X86_MATCH_VFM(INTEL_ARROWLAKE, NULL),
> =C2=A0	X86_MATCH_VFM(INTEL_ARROWLAKE_U, NULL),
> =C2=A0	X86_MATCH_VFM(INTEL_ARROWLAKE_H, NULL),
> +	X86_MATCH_VFM(INTEL_LUNARLAKE_M, NULL),
> =C2=A0	X86_MATCH_VFM(INTEL_PANTHERLAKE_L, NULL),
> =C2=A0	X86_MATCH_VFM(INTEL_PANTHERLAKE_R, NULL),
> =C2=A0	X86_MATCH_VFM(INTEL_WILDCATLAKE_L, NULL),
