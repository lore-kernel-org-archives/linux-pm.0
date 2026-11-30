Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796039775;
	b=Jbmouk/WWDy7RNjcj5R3yBkWdH5KSeKrw4KSfPY9V4u0D9EOuvSWt0IbRuCBqXcw1L0a
	 H6kC2M2/G0biMOcFldw3wEYmbom6FNaoFM3BW2HJrlh1g/HxDCTeehvu7vmVsR1hULYcK
	 +xGezBN8gK+ErL6QtedmbihfTwWmxB2jp7xw0n+1YfsGa9HxG1jHFu1sfA4gTAOQNNz5d
	 g+T4jMAWKeUgiIz7ezh49jJ97991avsLMvRue4/I+soIqaHoRkYyXqEidV0j1UBRiY5S7
	 1gFoCcMZI/DmS5A8w5j4Z2moEFHSlQVGT66u+4vVVcTQLW0bX1u/7espGsdrum9Zp6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796039775;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=Hh+e6n4OgOi7MV8xZ54h3oPc3CR+pewWHSmWLSsBgn8=;
	b=eRwH8DBbmgLSlpLhrRZY4eplArUls6OMPYatSQNUhz0+44XURKhPOAjUeaMx/SmfSRTm
	 5f8TRG+IV66GQA/dOyijnKhRqkdtNfXfeE90Pvq61L26G+KoWhVXribTsOcV4ZmRKSLbc
	 eUBD21y74zIle2Me7zCrpVFZhSi5FsMYUt8yM09BB13lOWySWJ+wJ5eBghMBeKzI4i3VE
	 wuy2rwkdMg/kww603ZkHpACat90G3nK48oUS1VuZcw984t4cpsWo5AvSMmtyv7uRe3W6+
	 4fICzTFzgOEKiwmmwC02NHpXhsQYAl9rnh4ARWVQiApXvfXtsrtXCrTaj8bVicU/LVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CW9Lj1vY;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7883E606A325;
	Mon, 30 Nov 2026 11:56:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7883E606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CW9Lj1vY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796039775; x=1827575775;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=Hh+e6n4OgOi7MV8xZ54h3oPc3CR+pewWHSmWLSsBgn8=;
  b=CW9Lj1vYVMBI0zTHLCysWMTFhKy3RJwE1aZ2iWsje6tHQp/SM0W6be8b
   HQ7rOgvu+NPKuGiECg6PD5ojuHfCjzNMl43Vj9F6B1zqNv52qSpKdK90X
   w/FxBCEvCewHEMenEL/ZWD+56bD7Dda/Bd8H/9ondqNtHPqyDGp6ZG5wr
   zwLLstvYFJZVw2Ki4DSym7Hh/nDzc3t2tD0eDPZXZxsTJKUCk9PS6e7Qp
   lD5T4BQlRu98KXaUCSxCw2qp3E9153dmQ1S0a2Jj+mWEdJfz7zBFSgoIX
   G5vJJ+BmrhuM5DbQAnf/8EYCKmanlUhFfbbG7qwAVclCQznVS2Kn6ABay
   A==;
X-CSE-ConnectionGUID: 3zyqi4fOQVuils4QI4BmuQ==
X-CSE-MsgGUID: 7INyK821T0S+xEW2PXUYnA==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4757208"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4757208"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 03:56:14 -0800
X-CSE-ConnectionGUID: nwi4rQ9kSSa10a/nEolHog==
X-CSE-MsgGUID: Yru9UOpURAKK1SA0oNmpXA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="13148564"
Received: from abityuts-desk1.ger.corp.intel.com (HELO localhost) ([10.245.244.117])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 03:56:09 -0800
Date: Mon, 30 Nov 2026 13:56:06 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Cc: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Amit Kucheria <amitk@kernel.org>,
	Thara Gopinath <thara.gopinath@gmail.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
	linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org,
	Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
	Anjelique Melendez <anjelique.melendez@oss.qualcomm.com>,
	Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>,
	Priyansh Jain <priyansh.jain@oss.qualcomm.com>
Subject: Re: [PATCH v2 3/7] iio: adc: qcom-spmi-adc5-gen3: Add support for
 QCOM PMIC5 Gen4 ADC
Message-ID: <aw1kVumTPqPCbpT5@ashevche-desk.local>
References: <20261120-pmic5_gen4_adc-v2-0-94d0e1fd6847@oss.qualcomm.com>
 <20261120-pmic5_gen4_adc-v2-3-94d0e1fd6847@oss.qualcomm.com>
 <awAdgHggEZtBnyYK@ashevche-desk.local>
 <df8d0062-4ced-4fbb-a945-c130ca3fee7a@oss.qualcomm.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <df8d0062-4ced-4fbb-a945-c130ca3fee7a@oss.qualcomm.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Sun, Nov 29, 2026 at 07:42:14PM +0530, Jishnu Prakash wrote:
> On 11/20/2026 3:44 PM, Andy Shevchenko wrote:
> > On Fri, Nov 20, 2026 at 02:49:43PM +0530, Jishnu Prakash wrote:

...

> > Seems like this is existing piece and you moved it up. Please, split that part
> > to a separate prerequisite patch.
> 
> I think I moved it upwards because it was referenced in adc5_gen3_get_fw_channel_data(),
> which came before this point, but that was not really needed, as I could use a
> forward declaration instead. I'll move it back here and keep a forward declaration
> for it in the next patch version.

No, please move, do not add forward declarations where they can be avoided.

-- 
With Best Regards,
Andy Shevchenko


