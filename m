Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796074107;
	b=CydEhPWPlbeFnvwrK0Pn9kKhs7GE+dQeUMxxYEUZQEoDAIEbutn3DBbgGKJdSN0u+lvI
	 0n8+yIVQqvffLvfs1nP6eCDuWuY5+yw2MOpgSAZcWY9kz+V3JBRYonqtserRglnJ4lpOb
	 HE6psdJUu24sYlTNArkjfhlGkBTB7sUK7InDUOwAubFtT7cQdBHZAefYauXr31euVvva6
	 sl/vD75uiF7XQixbAeP0B9fVk7sHeOxyiQzCrIhXx5DYHMB8HvDY1C1tkKbWN3m13Nx/u
	 vMsIQYZdXsvWjyjZa1s5l8lpwGu64mGdpxKkIfc9outrwr7dOp+QBQiSRBWDsUwxzig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796074107;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Subject:
	 From:To:Cc:Date:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=R8yRbRTZ8rjmc9uvJYaM++18IkxyKLhgozqMUzh3rVc=;
	b=37MtRXv7ymBDJG6ZJZO7+g9Pl8CY3enrMGYCaNnzHjJyVC3SsgXEZDm6lVU7xOaIf7FE
	 NxzivikVGEMsdCOmMo2qwHGZ/rAuzqrM+ADi0kVXptoQKb8tYKm7Wj+/l61nMxMdExxEK
	 lh6V3ZjmA9aupij9A99O69AwnLyUiKVbpYhzY7UA7NKH3npwp6CNqK9hYwmxndl7KrUuH
	 d5Qj+BN2tugRhQKjilvWe3c0JTz8afikYylhroYFLfnwQUF0nlfdrUgOQ6/gtynZ4nis8
	 Sdb/9/FdwZKBa0IufPvSMb0RaGJLhD5w+rtyvqTRCY68/xIRm2TK4t/V+DGwrdG/UPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=L4qbC5Yk;
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6F7E606A31A
	for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 21:28:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6F7E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=L4qbC5Yk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796074107; x=1827610107;
  h=message-id:subject:from:to:cc:date:in-reply-to:
   references:content-transfer-encoding:mime-version;
  bh=R8yRbRTZ8rjmc9uvJYaM++18IkxyKLhgozqMUzh3rVc=;
  b=L4qbC5YkrFyk3QkU5HAsWrHqSoMGfP6ERufr9FG500rHMDqYZ8bVLLre
   gW+dxqN7phOLKY0i5HoEZPHD7KlvhwX/82S9eqcXKNYb1fOC37WxnDswl
   eU7NXyi6rhFIkgJGWC/8D6MmsnEDI2IcuZvnjshQZbhheEgmDBAv37MfZ
   7wNqRPfkxdv7bhRdtD8ulrbEVqJRR2dN+g3vHUwjfMKOS2CWRf9CAKuQa
   QLXyo2UrOBPL8EBnVfSEZPYr086u0eWHFsI4g9UMDKWVJU9Ad75moGEuO
   4CS0z9lgO9+mnf/eHY4tTI156e8+liX7kCAGzqif+tLXj4w9j/FSIc8AH
   Q==;
X-CSE-ConnectionGUID: pfoG06W0QHK1EySBZ/He6A==
X-CSE-MsgGUID: DyUBUmJ3Q0OoKPgD3hsufQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4809457"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4809457"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 13:28:27 -0800
X-CSE-ConnectionGUID: wQj7uRgjQn+zUjVRHJ+NiQ==
X-CSE-MsgGUID: vU1Bi6l6Q/KLpA0yabtQ+Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="13221994"
Received: from cooperst-gp49.amr.corp.intel.com (HELO [10.124.221.148]) ([10.124.221.148])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 13:28:25 -0800
Message-ID: <f849fe27ad90d3d3adac9b97544a305f2f102027.camel@linux.intel.com>
Subject: Re: TCC cooling on Meteorlake
From: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>
To: Dennis Chen <dechen@redhat.com>, Zhang Rui <rui.zhang@intel.com>
Cc: linux-pm@vger.kernel.org, "Rafael J . Wysocki" <rafael@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>
Date: Mon, 30 Nov 2026 13:28:25 -0800
In-Reply-To: <20261130203550.81057-1-dechen@redhat.com>
References: <17a637f633a7560ca87d7461fc56632e5f9e41cc.camel@intel.com>
	 <20261130203550.81057-1-dechen@redhat.com>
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

Hi Dennis,

On Mon, 2026-11-30 at 15:35 -0500, Dennis Chen wrote:
> Hi,
>=20
> Since this thread was posted, ARL/WCL/PTL/NVL IDs were added but MTL
> and
> LNL still have no entries.
>=20
> Is there a technical reason to keep MTL and LNL out, or did those two
> entries just fall through the cracks?
This is the case. Feel free to submit.

Thanks,
Srinivas

>=20
> I have LNL systems that I can test patches on if that helps.
>=20
> Thanks,
>=20
> Dennis Chen
>=20
