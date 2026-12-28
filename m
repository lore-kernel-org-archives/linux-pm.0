Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798470849;
	b=ZGK5A5fMIeX8kb2e6cnivu+GvhOTj3/LskpESRLRZa4xc1qwxykQyXktzuXftOP6dmTB
	 8NFGjnl/KI2HJfFIbhMSP5L3RNe5qKNERAX4wBkiCtW2IXBpKhBXAbgNUSzss0IrPCPr1
	 6xhM1K1Ytl4/8YEk9tdkpCF1aBF+xnq2t34Amp5jotRfjO8kSaQQq/b1slsCYnZasm2l6
	 bpIT5dCIEpMMNxP94KYrYrq86RiVv79dRpvd0BHkSQGgZNoBNDNOUmd6jmSwXS+o8N+pt
	 J8QxuzaIOAyGRwrYQa4al/vl4ym/Rt2w7rP8WOreDJp/Y1sj8ZF6J2SywuZLOdla3+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798470849;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Subject:
	 From:To:Cc:Date:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=3YZdE0RsBfG9/3LIWBIhgkU5zs+VG6bRAUiPOKc4P4w=;
	b=BoqvBRzn9Ysz7+VfKZMmx12dekMxqM+V08S2M/keBzlfJaF1MU/quBTYh58xxUuWJN1x
	 87A+fwCCRQW6mdGmaTFDb1Tkc6iTN1qYL3H96LH8+IwaHswY5IZDaJB+Y24sieqAAemt8
	 boI+n9qiz7McSntjyD+LiWDI58ik4yNklxzebua2diASdJTsMbbl+kpPivWpQUFVs0LWx
	 Wa6VtkDQ/eu6pbCh5oKtZ/sCim7058ka7T+fzWirY+MCWqexxL2Z3wfXYy+xtcslyRljH
	 /sHc+64A98SlG4u16Iz1BKbq/vwfcNWXQhh+jbsIgUVqwu107yXndsxAvqJPX5cW8/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=flSFph4I;
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E2E2606A31F
	for <linux-pm@vger.kernel.org>; Mon, 28 Dec 2026 15:14:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E2E2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=flSFph4I
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798470848; x=1830006848;
  h=message-id:subject:from:to:cc:date:in-reply-to:
   references:content-transfer-encoding:mime-version;
  bh=3YZdE0RsBfG9/3LIWBIhgkU5zs+VG6bRAUiPOKc4P4w=;
  b=flSFph4IFOHl8Y+3wc//gBthctBTO3dOMKvwoc7pAFT5m5AVqWdZarsz
   BvodzPvYvieWuiA4SXnQ42flBL8xtg1T5VODD0P8miGLiWgDqxOGAvGnP
   JeywvxquVquVYILUfPsGBAo/wqAdmDaVRthl156LEAwnqOG4KxwnzAiIY
   yhFvvM2qMg35D09q85cuB/2Xh5KFNwYs7PoWEsMb4Pgt3+ljvAAlq2EZb
   kzzqlTSffgxcU+yqQXrCH2DG4yWWMbdqbraBp87qKVttoEMA3I3fGE3y8
   atW0QPgzQQ9R+MqxP89MAkgjNUqtXr70STk/L/EJOdWLa5WfRjNX4Jab7
   Q==;
X-CSE-ConnectionGUID: 3/w2PYgLTdKusuF4MAyRbA==
X-CSE-MsgGUID: 9loFRBTrQbenGmGrvplkHg==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7349820"
X-IronPort-AV: E=Sophos;i="6.29,132,1794902400"; 
   d="scan'208";a="7349820"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Dec 2026 07:14:07 -0800
X-CSE-ConnectionGUID: a/PStyTuSM+SXoz58jeXPA==
X-CSE-MsgGUID: OZR/EClWSC2pY0Hr4qaBrg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,132,1794902400"; 
   d="scan'208";a="16896375"
Received: from spandruv-mobl5.amr.corp.intel.com (HELO [10.124.220.25]) ([10.124.220.25])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Dec 2026 07:14:06 -0800
Message-ID: <f3097f6e337c2ccf3812af4fd978a4229f88e767.camel@linux.intel.com>
Subject: Re: [PATCH] thermal: intel: int340x: Fix memory leak when parsing
 PSVT
From: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>
To: Aaron Lloyd <aaron.ilift@gmail.com>, rafael@kernel.org
Cc: Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui
 <rui.zhang@intel.com>,  Lukasz Luba <lukasz.luba@arm.com>,
 linux-pm@vger.kernel.org, Aaron Lloyd <aaron@iterationlab.io>
Date: Mon, 28 Dec 2026 07:14:05 -0800
In-Reply-To: <20261223113055.144765-1-aaron.ilift@gmail.com>
References: <20261223113055.144765-1-aaron.ilift@gmail.com>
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

On Wed, 2026-12-23 at 11:30 +0000, Aaron Lloyd wrote:
> From: Aaron Lloyd <aaron@iterationlab.io>
>=20
> acpi_parse_psvt() returns directly on success, so it never frees the
> buffer that ACPICA allocated for the PSVT package. As a result, every
> successful ACPI_THERMAL_GET_PSVT_COUNT, ACPI_THERMAL_GET_PSVT_LEN and
> ACPI_THERMAL_GET_PSVT ioctl leaks a copy of the table. Only root can
> open the device node by default.
>=20
> Fall through to the cleanup path instead, as acpi_parse_trt() and
> acpi_parse_art() do. The parsed entries do not point into the buffer,
> so
> freeing the buffer there is safe.


What happens to after cleanup?

static int fill_psvt(char __user *ubuf)
{
...


		get_single_name(psvts[i].source,
psvt_user[i].source_device);
		get_single_name(psvts[i].target,
psvt_user[i].target_device);
...
...
}

Thanks,
Srinivas

>=20
> Fixes: ea197ea2ba57 ("thermal: intel: int340x_thermal: New IOCTLs for
> Passive v2 table")
> Signed-off-by: Aaron Lloyd <aaron@iterationlab.io>
> ---
>=20
> Notes:
> =C2=A0=C2=A0=C2=A0 Tested in QEMU with a mock PSVT on a debug kernel. Bef=
ore this
> change,
> =C2=A0=C2=A0=C2=A0 60000 ACPI_THERMAL_GET_PSVT_COUNT calls grow unreclaim=
able slab
> by about
> =C2=A0=C2=A0=C2=A0 120 MB. With this change the growth is about 1 MB, the=
 three
> ioctls
> =C2=A0=C2=A0=C2=A0 return the same data as before and KASAN reports nothi=
ng.
> =C2=A0=C2=A0=C2=A0=20
> =C2=A0=C2=A0=C2=A0 Not tested on hardware with a PSVT.
>=20
> =C2=A0drivers/thermal/intel/int340x_thermal/acpi_thermal_rel.c | 2 --
> =C2=A01 file changed, 2 deletions(-)
>=20
> diff --git a/drivers/thermal/intel/int340x_thermal/acpi_thermal_rel.c
> b/drivers/thermal/intel/int340x_thermal/acpi_thermal_rel.c
> index 0a548fdc4a7e..d9dbbb45c971 100644
> --- a/drivers/thermal/intel/int340x_thermal/acpi_thermal_rel.c
> +++ b/drivers/thermal/intel/int340x_thermal/acpi_thermal_rel.c
> @@ -339,8 +339,6 @@ static int acpi_parse_psvt(acpi_handle handle,
> int *psvt_count, struct psvt **ps
> =C2=A0
> =C2=A0	*psvtp =3D psvts;
> =C2=A0
> -	return 0;
> -
> =C2=A0end:
> =C2=A0	kfree(buffer.pointer);
> =C2=A0	return result;
>=20
> base-commit: d07087a96e3c6b823f7257ab162401fba4537682
