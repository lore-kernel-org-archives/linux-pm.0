Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796813575;
	b=rAWRog1EfePqzQc0VyBXSPdytT1hdh/GT+vY6AHI7Q14j0bwSLlgBZVFexTEFR/zi007
	 1mytNVRBY/L/pzpiN1lFqLwD+2ifHiplycTJpzafCHS7qtM6y9w7war2lf/AfHylr+wMG
	 Z4tRyLyo7yElc7nruGC02sViYtpvuhGTD/LxMe4VnwXg6A2M3QLkoZm4WwxdSv7VyA2DP
	 wSsjmuw4COvsN6XiUMTTGjApaoBlDIG9Q8hjYN5L3i0o3z3hBic4gyjD3x1BmU2TAk1bG
	 hr5DMyQqW92IqlBw5EmQJzwmTY/X8voaoqnM0TfRPxaPJuFqmcbWYQUcDiAeV5UCWUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796813575;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=yqDIu59PwpKm+3Zq3rgxXAvrrg8xUtUew3eyi6Iw5yw=;
	b=hQ+fvuvU2akRhQTHBwTXw05UC+WXJ2H0eW/aSjNm6z7OrG4i94IU4CQK2yhmtcyjQtZo
	 u5MksfdFIj656tr6aLh5pmfzWBGNhNGr4J++8HMRYk3lXYzDEduo5BBchWBF8WW8M3gN4
	 am1SMrjuuApyIvpm1Y463Gn0voVD+ffIrn4txWue6csfdoF+77sg2gdXEcLm6xmesSTNL
	 c/pnXAnfnPAJoC5zBlroFHYIXiWsCPWMq0eM+V9w995nO52Wp9pUxS7NJaQVmFSPybpUZ
	 OnVJaunbRGzpaiw3Ou2H5qs+OdNHwf8wUTUoHGbWX2nJ1lyYooUgNQvmE9168Q9rUlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nOqv4lFl;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D181606A31D;
	Wed,  9 Dec 2026 10:52:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D181606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nOqv4lFl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796813574; x=1828349574;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=yqDIu59PwpKm+3Zq3rgxXAvrrg8xUtUew3eyi6Iw5yw=;
  b=nOqv4lFleyNJs9KwK65zyvVG2SaooKNWarG6JQ4eR6TVyAU+bhTc+T7x
   Eum4gBY+e3LskvjfjkQKZuticrVLp1v/5PwopOHGZtciOkfGE6vYrPunD
   RJCovH4RcXJNwIpFQAfPPyMCepAlrYMKL4KTaYOkLQKx0L7oxLmj9WWD8
   ZWja0mBs0i2VZsuCGj6IbIicRAbyLzmoJr37i3V7Lzqw3M3Xhj3P26Ez0
   DtAfbErtsPyzvACYFZ1VxA3usWh1XzZVyvBtdUT1/F1h+l3f3WVSUzSfl
   zXFewrcDy7eWtjLgRgYuHDbS2hQT2I1dXW8b6JLKGPzLbVyrSw3h37A+5
   A==;
X-CSE-ConnectionGUID: 9/2D3w3nRwCG+E1YV6ir3Q==
X-CSE-MsgGUID: Pg82PE0EQ2i9PU/URqXiQw==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5698580"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5698580"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 02:52:54 -0800
X-CSE-ConnectionGUID: VrBwdqXiQseOpeLGXb4s5Q==
X-CSE-MsgGUID: 9kcYi590SvuFPjkfSYK02g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15264429"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO [10.245.245.99]) ([10.245.245.99])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 02:52:53 -0800
Message-ID: <30e30ee1-421f-42aa-9709-3a61e2378e8a@linux.intel.com>
Date: Wed, 9 Dec 2026 12:52:50 +0200
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] usb: xhci: Fix runtime PM usage counter leak in port
 bandwidth debugfs
To: Yiwei Lin <s921975628@gmail.com>, Mathias Nyman
 <mathias.nyman@intel.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-pm@vger.kernel.org, linux-usb@vger.kernel.org
References: <20261207172010.59643-1-s921975628@gmail.com>
Content-Language: en-US
From: Mathias Nyman <mathias.nyman@linux.intel.com>
In-Reply-To: <20261207172010.59643-1-s921975628@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/7/26 19:20, Yiwei Lin wrote:
> pm_runtime_get_sync() increments the usage counter even when it fails,
> and the error path here does not drop it. Use pm_runtime_resume_and_get()
> instead, which leaves the counter unchanged on failure.
> 
> Signed-off-by: Yiwei Lin <s921975628@gmail.com>

Added

Thanks
Mathias


