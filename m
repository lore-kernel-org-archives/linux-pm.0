Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796907846;
	b=2Qnq6MvVjsFPfTMG8p1W4Jo9bAB4xA0WoBmj1vkpTnRVs2uRXg70dkFw3mKodDz/c5Ld
	 uXHTVpm0nvLc9dYjicPzh+Xs4L02x4a10jQp3YoJZy9r6r5pUHy+TF2bYauNrLMSJyA0R
	 gkikY2dJ4c4SDny7fE9/A7H0uvC/EAJjPANt4k5WtJFDhfyrCZilS0GBB7Iq33NIOykYs
	 Cls8bXm/rOxYJpf8ooO539Gn/jnLoYgekVMChQvOaT3W/x3yg7jS7FYsCAsYKQLVEg2ov
	 idcZPmDWHs/+FjTg1y+1r5nzm3jT3mfQKp4z2ez8sGRShSMxxgKcnZ6pXe7qRM18LMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796907846;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=i5+TA7O1sJKOVAreMnqHsoGgfO9FlMIyb2AK5Z6hndw=;
	b=sP1oYqfQuQuhnQZKkmWGwXtFdTkRFbh/G/hri+vgil2EJRxhtJOm0/1SlOTQSICV7wf5
	 WKZtd0V9BPC9/qw0qF2bHvObwIs66WOvsJjBl5ufYQoEzpHYS4Yr9Z+NqJXEvvE0T/Xmm
	 24ssR63fxFxwVX4Vol2r6JOWb+BjIhpSs/tnEn6NFyXknc2ImGVPkZDCUyp5BUWVOv3/y
	 nbN5syHN3GpYsNgSbQdjd3zoIh2Zf+idqa4RdCLK1IrJCTwiw0q47Vtb3Pf1oBKkRobrL
	 tPi8PVaIb7tr0ZQ+qtv45I1s1tp6+GSeKuIgit1J3P055fEPp25+22/wZzbqMGU57Bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jAYnZXxJ;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71FC2606A31A;
	Thu, 10 Dec 2026 13:04:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71FC2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jAYnZXxJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796907846; x=1828443846;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=i5+TA7O1sJKOVAreMnqHsoGgfO9FlMIyb2AK5Z6hndw=;
  b=jAYnZXxJFbRWnbJQ0b97wZX5Vl43qtWTilQyYrFRewfyh3VoV0I6rqEa
   pdGa60gM9qDgovoNAAnf2ttaJMz4taGqOGVSjC42aF+M4m+CQCw2QFxMZ
   u/sUSTp6yBksrxl8OEKUIEV+8O5IR9BVsf3fD/i7nkWfLIddi+4lgOqa2
   +kKPWRt5f7h5ARVoliRXUiRTnafO00E4pOowJPEl+J7qtA3VXj22BGG8x
   On7rBEwJxoQmAKfinpBw1mGDszrHxhPaqRrpe6EAiFWLCrps9WlP0F0Fh
   B0Lz3czrsq5OGLR5UXPcWai3QqryMgvWp3irvWlLGwhNuyv0YvvtwweyH
   w==;
X-CSE-ConnectionGUID: DcuvXO/xSFq67zaqmdkffg==
X-CSE-MsgGUID: EtHTjulISpquPwaB8BHLmQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5754030"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5754030"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 05:04:05 -0800
X-CSE-ConnectionGUID: 4750z7d9TJSIf8+j4gjFCA==
X-CSE-MsgGUID: ABIHUZStTIaokFhnpmcFBg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15610179"
Received: from klitkey1-mobl1.ger.corp.intel.com (HELO [10.245.245.243]) ([10.245.245.243])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 05:04:03 -0800
Message-ID: <2c776bd6-f637-4095-af4d-18c4c62d36ad@linux.intel.com>
Date: Thu, 10 Dec 2026 15:04:00 +0200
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
 <30e30ee1-421f-42aa-9709-3a61e2378e8a@linux.intel.com>
Content-Language: en-US
From: Mathias Nyman <mathias.nyman@linux.intel.com>
In-Reply-To: <30e30ee1-421f-42aa-9709-3a61e2378e8a@linux.intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/9/26 12:52, Mathias Nyman wrote:
> On 12/7/26 19:20, Yiwei Lin wrote:
>> pm_runtime_get_sync() increments the usage counter even when it fails,
>> and the error path here does not drop it. Use pm_runtime_resume_and_get()
>> instead, which leaves the counter unchanged on failure.
>>
>> Signed-off-by: Yiwei Lin <s921975628@gmail.com>
> 
> Added
> 
> Thanks
> Mathias

Turns out I already had an earlier patch for this queued up:

https://lore.kernel.org/linux-usb/20261129-s2p-c11-v1-1-104ac0679b2d@mbzuai.ac.ae/

Thanks
Mathias


