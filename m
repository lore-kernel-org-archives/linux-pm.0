Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798479707;
	b=xUc5hMhizcfnxytOarN9YvtAWQ0oERHekjHFviOe+bKh1dlpNRNRIvuuGDVHIUlJkCZ/
	 p++uXElvZ/zuFdv7o0PFcZEDKavdCJnXG+v5qjlD2bOuKNZy0LkaQ1Xn/6YU8sVcEhC6O
	 Kt1N+rnOAOfeQlEoBNRshXIKH16d0nxVrRL1o5JkJqePG5b8sfQeywSTML24quohCV0DB
	 gXDsT3xrtxUwIF1lI1/iDtSoEkZgktY2HHMPLzcetVU1sAtVycaiAuZ3uNlfunIhWANcD
	 yrvXu/FemsHVLm4f8XvSizKAvlKExfPEmS0tI+npJj0l6MOlUg31J1dfBOhowWgi88g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798479707;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Subject:
	 From:To:Cc:Date:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=aZhh3Ix8D2iZcZGPSk+lexdjCJ1J5Q/TbosRDjSL/os=;
	b=BsbJPM9GQpHTSqXk+0fH/NKP4fzWAYi+ImelSwul/uJSI5agLsN9XF8/M3OY2Xq/SukV
	 Twn/FpZCvWtDrOG+F8zm84GSp2gJNfnSqsClmeYWIimgxVE5VqoBpj15tYmylN0DYTGUp
	 Y4tQV97+ZqEI5zOUMpVNwpcwIIV71t3eo5SXX0cNoRoOnYuULmjo70/8XW0db4Jdwt7md
	 AbP/vHAtS3cB3q8HjeIsivUselGG8kA7Ng7l1kFoG3guDLHDjq8TLNutMEZ+4s1KfN+ZQ
	 axFnq3TDu540+RsSHiygoFuGAwQFvj4Vl5Mh8dj1RrrkEm0xL1/hadJJFXxYFejhBNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JGO8vKdm;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1291F606A31F
	for <linux-pm@vger.kernel.org>; Mon, 28 Dec 2026 17:41:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1291F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JGO8vKdm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798479706; x=1830015706;
  h=message-id:subject:from:to:cc:date:in-reply-to:
   references:content-transfer-encoding:mime-version;
  bh=aZhh3Ix8D2iZcZGPSk+lexdjCJ1J5Q/TbosRDjSL/os=;
  b=JGO8vKdm6S31/jcCbZuGTMaLMWYIGSOV3nMwJ0lR0XwzhFcL5ZoDAZ4q
   eCkdakbFXYNTKLn3MuZ4FUMFc23J0iBtJ8+I3lDDd/mmWvvMGxfCpxLnT
   NF2CduXUFsbvSXwpj55l31QZTu4Sm3j6qojntoNNgZeJgyJf1G7YHQ8vq
   Q4yW2ufyr7wrNLtmHcTTdhYrsvCiU1qFGa11DbZ38pi3gst49GuqnkbzJ
   tmydq3gkDzwkoN1NZZ/cuVsIUchCHIapskhlwZWMJ/aUU2UDKZ7E5Xl2v
   dVBdugkQ2TJpAvHscf4wS/0uObagdUSa6xLFArAuG/UWlqtCnAfIArItV
   w==;
X-CSE-ConnectionGUID: clkb3b6RQk2UtBt8fCbB4A==
X-CSE-MsgGUID: pD8WYJojTS2rwjTSHkdt6g==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7355744"
X-IronPort-AV: E=Sophos;i="6.29,132,1794902400"; 
   d="scan'208";a="7355744"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Dec 2026 09:41:45 -0800
X-CSE-ConnectionGUID: YSs3EdJbQW6X4T7gSUk2HA==
X-CSE-MsgGUID: ccwEQzN+Q72KDHV/danFjw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,132,1794902400"; 
   d="scan'208";a="20563341"
Received: from spandruv-mobl5.amr.corp.intel.com (HELO [10.124.220.35]) ([10.124.220.35])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Dec 2026 09:41:45 -0800
Message-ID: <58c185ad1257c7ef5d43c3aedade8a5e172c871c.camel@linux.intel.com>
Subject: Re: [PATCH] thermal: intel: int340x: Fix memory leak when parsing
 PSVT
From: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>
To: Aaron Lloyd <aaron.ilift@gmail.com>
Cc: rafael@kernel.org, Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui
	 <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>, 
	linux-pm@vger.kernel.org
Date: Mon, 28 Dec 2026 09:41:43 -0800
In-Reply-To: <20261228160241.368290-1-aaron.ilift@gmail.com>
References: <f3097f6e337c2ccf3812af4fd978a4229f88e767.camel@linux.intel.com>
	 <20261228160241.368290-1-aaron.ilift@gmail.com>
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

On Mon, 2026-12-28 at 16:02 +0000, Aaron Lloyd wrote:
> On Mon, 2026-12-28 at 07:14 -0800, Srinivas Pandruvada wrote:
> > What happens to after cleanup?
> >=20
> > static int fill_psvt(char __user *ubuf)
> > {
> > ...
> > 		get_single_name(psvts[i].source,
> > psvt_user[i].source_device);
> > 		get_single_name(psvts[i].target,
> > psvt_user[i].target_device);
>=20
> Everything fill_psvt() reads is still valid at that point.
>=20
> psvts is a separate allocation, which fill_psvt() frees at the end.
> source and target are ACPI handles. They point to namespace nodes,
> which
> the buffer does not own. A string limit does live in the buffer, and
> acpi_parse_psvt() copies it into psvts with strscpy().
>=20
> fill_trt() works the same way. It calls get_single_name() after
> acpi_parse_trt() has freed its buffer.
>=20
> I ran the three PSVT ioctls in QEMU with KASAN enabled, on a mock
> table
> with one integer limit and one string limit. ACPI_THERMAL_GET_PSVT
> returned the right device names and limits, and KASAN reported
> nothing.
>=20
> I can add this to the commit message in a v2 if you would like.

No need

Acked-by: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>


>=20
> Thanks,
> Aaron
