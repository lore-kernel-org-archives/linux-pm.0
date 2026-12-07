Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796683088;
	b=QLeHnWT/epyTeELxQWllGT0Cu1h3mt/5nMpKY4KHoSb/5EoIOr+/MQJ6GK56zepem8j2
	 uO0+Aca81VM5VJMVF7trjI3tdxjTX6s6HXOCQ6xs+ieFFSy6+vjBJz8GMpUH8EJHyQJ3l
	 zArBNii3fBV81pdwIPDxCIwyiXRqBE89TOAGGsttSAbaZrFSrACphEo9Job8tsCLIQLIg
	 aEwvj1dvDCSDw/yJwS+nI1Uw31QRGasVpsShbBdbkUV/IDqLeJ5s0pGZWoEsw5Jwc6U5l
	 5C/FT7x7FOIcS+0QqV9a4MKAbGFx6w9DuY42R9KUO2AN/tnbSi9N02aR81YJ4kIvIEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796683088;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Subject:
	 From:To:Cc:Date:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=UFEnUNjPTA+jJ4YLzM9dhDqK3j3Fl0xIIeUPRmP/5s8=;
	b=T6dY4fGcJYNKA3kWlgTR9MHYml6MIa8sNndoeWbtTrQ213/qpghz134UKv2baDK/Sv9y
	 70hR5drvnJeEI0YBM9ezbprKDmPWiVk+bdANPR25Mef5PGSPhwY7ZWVImiZQNQPQR4L5k
	 hWmbOkkVBk+j9XKUR/26wnfx6lBbM/Lan1I166N57yw/A2WKVjC/WGmOh6rIjTWaTR1Qp
	 8lLTlqnFqgImpbhaOQGS9/z3sGBzcH2bxYiwkhbaX357oZ/0vW+J1U+xAgWnzx/+FZ3Yn
	 pUGpYZJkVR+giSKDB9baU9P+/e23x1tBhKHhI8W6xM29QLKHo3DsVo7hjnuUGQjeHIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hpNPk5ms;
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FB07606A31D
	for <linux-pm@vger.kernel.org>; Mon,  7 Dec 2026 22:38:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FB07606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hpNPk5ms
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796683087; x=1828219087;
  h=message-id:subject:from:to:cc:date:in-reply-to:
   references:content-transfer-encoding:mime-version;
  bh=UFEnUNjPTA+jJ4YLzM9dhDqK3j3Fl0xIIeUPRmP/5s8=;
  b=hpNPk5msj7k673tyYfs+GO6He2FuUqOGY2AJyKycbiMw+cZK3PROo4OU
   nuUPDYhf3JebPwU3Z/jhKJocMwKeYLAZTjMCYOp0EkvIfg9PHev6IcNuq
   BD3AtRKQRUB1RlUpoImu8BPZ9KA8RMROuvz/AD37slMPkZ42LGfxGi2oA
   7qTNwrw2MSdsHx+N53LzosOFhpuQ1g/s7dGI2K2iW8f+C7IeY6cqnx3i0
   WWzDO6dK5FWs+eWrtQx3mHZQVA8PvTSGs70wADhrSJU/3Wh4XAX68TlEF
   OcM8Swwd0qx+MI29dZ7i+5Lb/nKoRFshQI8fEAQK51TpOpKhYxWLO4qqU
   A==;
X-CSE-ConnectionGUID: vLqeG0f4R3unRLIQdEseHg==
X-CSE-MsgGUID: 3K8PHfZ+TlW/IZ3W0l0iPA==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5495684"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5495684"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 14:38:06 -0800
X-CSE-ConnectionGUID: 9Is2M5D9Rj+xZXNyhP1dSg==
X-CSE-MsgGUID: B7cMC9DQRV6RsnjrbWUgrQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="14736155"
Received: from spandruv-mobl5.amr.corp.intel.com (HELO [10.124.220.129]) ([10.124.220.129])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 14:38:06 -0800
Message-ID: <f245867124efc29f329be54519b9990d6e8a9d62.camel@linux.intel.com>
Subject: Re: [PATCH] thermal: int340x: processor_thermal: Fix trip restore
 on resume
From: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>
To: weidongw@illinois.edu, "Rafael J. Wysocki" <rafael@kernel.org>, Daniel
 Lezcano <daniel.lezcano@kernel.org>
Cc: Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>, 
	linux-pm@vger.kernel.org
Date: Mon, 07 Dec 2026 14:38:04 -0800
In-Reply-To: <20261202-kbug-l2325-v1-1-94711d5ff6f6@illinois.edu>
References: <20261202-kbug-l2325-v1-1-94711d5ff6f6@illinois.edu>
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

On Wed, 2026-12-02 at 20:24 -0600, Weidong Wang via B4 Relay wrote:
> From: Weidong Wang <weidongw@illinois.edu>
>=20
> sys_set_trip_temp() programs PROC_THERMAL_MMIO_THRES_0 with the trip
> relative to TJ-max (tjmax - temp / 1000) and saves the absolute
> temperature in millidegrees in stored_thres. get_trip_temp() decodes
> the register the same way.
>=20
> proc_thermal_pci_resume() however writes stored_thres / 1000, the
> absolute temperature in degrees, to THRES_0. With TJ-max of 100 C and
> a 90 C trip, 10 is programmed when the trip is set but 90 after
> resume,
> so the hardware thermal interrupt fires at a very different
> temperature
> than the configured trip until the trip is written again.
>=20
> Read TJ-max in the resume path and write tjmax - stored_thres / 1000,
> as sys_set_trip_temp() does.
>=20
> Found by a static analysis tool.
>=20
> The fix and this changelog were drafted with AI assistance (Claude
> Code,
> with a second review by OpenAI Codex), then reviewed by the
> submitter.
>=20
> Fixes: acd65d5d1cf4 ("thermal/drivers/int340x/processor_thermal: Add
> PCI MMIO based thermal driver")
> Signed-off-by: Weidong Wang <weidongw@illinois.edu>

Acked-by: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>

Need :=20
 Cc: stable@vger.kernel.org

> ---
> Testing:
> - Compile-tested on x86_64 (allmodconfig, W=3D1):
> =C2=A0
> drivers/thermal/intel/int340x_thermal/processor_thermal_device_pci.o;
> =C2=A0 no new warnings.
> - checkpatch.pl --strict: no errors or warnings.
> ---
> =C2=A0drivers/thermal/intel/int340x_thermal/processor_thermal_device_pci.=
c
> | 5 ++++-
> =C2=A01 file changed, 4 insertions(+), 1 deletion(-)
>=20
> diff --git
> a/drivers/thermal/intel/int340x_thermal/processor_thermal_device_pci.
> c
> b/drivers/thermal/intel/int340x_thermal/processor_thermal_device_pci.
> c
> index f218ee247ab4..6d884fb39455 100644
> ---
> a/drivers/thermal/intel/int340x_thermal/processor_thermal_device_pci.
> c
> +++
> b/drivers/thermal/intel/int340x_thermal/processor_thermal_device_pci.
> c
> @@ -459,8 +459,11 @@ static int proc_thermal_pci_resume(struct device
> *dev)
> =C2=A0	pci_info =3D proc_priv->priv_data;
> =C2=A0
> =C2=A0	if (pci_info->stored_thres) {
> +		int tjmax;
> +
> +		proc_thermal_mmio_read(pci_info,
> PROC_THERMAL_MMIO_TJMAX, &tjmax);
> =C2=A0		proc_thermal_mmio_write(pci_info,
> PROC_THERMAL_MMIO_THRES_0,
> -					 pci_info->stored_thres /
> 1000);
> +					tjmax - pci_info-
> >stored_thres / 1000);
> =C2=A0		proc_thermal_mmio_write(pci_info,
> PROC_THERMAL_MMIO_INT_ENABLE_0, 1);
> =C2=A0	}
> =C2=A0
>=20
> ---
> base-commit: 52424a7805a05286743a5e9cb2dfe6548480b4af
> change-id: 20261202-kbug-l2325-ed7789851a51
>=20
> Best regards,
> --=C2=A0=20
> Weidong Wang <weidongw@illinois.edu>
>=20
>=20
