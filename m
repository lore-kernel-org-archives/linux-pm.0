Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797597765;
	b=4xJnBUKM9Ki1kU+2YPWF6Y669dVkcovwIDzaS1Oy0tcxKZXNz6C8YikUGg/3p/kDiPdt
	 tQIWyL5Lkm+wwQaMCvt/rgatkARgc78u9yR9D8vvjO17SuizzeM4+HcYMu9T1EYYcBZHG
	 s1UyS7G4cuu3KvsfADtTX5vuh9H4iZtTwmz8wIMMdNTsEvupX/NZotCrfQb3c7vGIOPTn
	 4011DqCjTBZ6l4sclEI3ObFlikGU9q1+e/uH/B9ZFYrFy6wUWKcohYhhxEUKz6MtxFADt
	 ZzRd83jQ/WYjmb/UC+kVGpm6qwzUHnWz9/vDq55Vu99lD3jcKexmKC0G2xMfcD9Fq2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797597765;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=/2dHQqg/AnCq8OLQ38HRjkcMQJYr1VtiD7fkuwJhNi8=;
	b=dtk9x3sQKl7bTEDVAA5H1vPqVGOYvSSXaely28l9Cd95djZYdgT9LnwVbHVXVPxSXL+D
	 DZOHSta95Ua62O0O/lAh615vgqYPeqqtmM1ofNz3HAQHDKZl06qn/lqf2EQERoKZlAtsA
	 d/LBpin/0QASIyU9+s9OSYM2FQ7N8fN1toKdJnIpif2qGmXE7Tn15FEvsi9UgEC2314aA
	 9cC9+vBYlo0cVn/LPqnAB0YzHQBF5wjoypXKSL9PP/XiaxMIXJph7T4/VbXerwwf4sAmj
	 AD23GMrsZFq7kgMFzsIDcMCY3qK3FmkKA5cOhugnFdYknneh6wu1QpYeTqBqnIefZHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nx87WlqC;
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C7D2606A68A;
	Fri, 18 Dec 2026 12:42:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C7D2606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nx87WlqC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797597764; x=1829133764;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=/2dHQqg/AnCq8OLQ38HRjkcMQJYr1VtiD7fkuwJhNi8=;
  b=nx87WlqCSbhG3RauRKwAhrtLGG8DWBLMBcdNr7Mca/dN+hVH6gMS/QDs
   tCeKtFuQ0/aQJzaLHXYlx43+rLABsDIrgt+Ei6rI25xV2kaDhk+YYCkDr
   mPbVFH93I72zXcwVepKeKL6rYkg+2/AizHx0WW7laWocEpqUH48zyLA6M
   GwtuCFvYQEiygJcNQe4N7X73AEh6ChXFtYwMybXutatEFQzMfUkhhf9Rp
   /oRJnbUTH9imzB3FudheZWYFd0qJrA2Hy8DtdJ1VZs+RLQ1xYLpC2eiZq
   e+BqW0Ae6DvmpB+HzumcBKGmTeG8/Q4sJGHPHqH4yJyIHyLHklbWoef2W
   g==;
X-CSE-ConnectionGUID: nJ5Wd9DzRP2vdT7Kzh+11A==
X-CSE-MsgGUID: 1/p9RkoqQVOc0C6mLhG9aA==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6713243"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6713243"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 04:42:43 -0800
X-CSE-ConnectionGUID: UKwT3Qz1Sim/SH8/YLYE5g==
X-CSE-MsgGUID: uWCZLS4ZQF2d9hvGyUnFag==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="18055781"
Received: from black.igk.intel.com ([10.91.253.5])
  by fmviesa005.fm.intel.com with ESMTP; 18 Dec 2026 04:42:40 -0800
Received: by black.igk.intel.com (Postfix, from userid 1008)
	id 1D0BF99; Fri, 18 Dec 2026 13:42:39 +0100 (CET)
Date: Fri, 18 Dec 2026 13:42:39 +0100
From: Heikki Krogerus <heikki.krogerus@linux.intel.com>
To: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Cc: Augusto Caringi <acaringi@redhat.com>, linux-acpi@vger.kernel.org,
	christian.poetzsch@kernkonzept.com, mika.westerberg@linux.intel.com,
	sashal@kernel.org, linux-pm@vger.kernel.org,
	linux-i2c@vger.kernel.org, stable@vger.kernel.org,
	regressions@lists.linux.dev,
	Brian Norris <briannorris@chromium.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Andi Shyti <andi.shyti@kernel.org>
Subject: Re: [REGRESSION] 6.12.119+: USB-A ports on ThinkPad T480 lose power,
 EC.PUBS power resource left off
Message-ID: <ayUqP3pmUdgm1eWk@black.igk.intel.com>
References: <CAJZ5v0htQdbmWBXgVsNeH3urtDsirtYVXxcn8CWxysz_0B+96Q@mail.gmail.com>
 <20261214035628.2306816-1-acaringi@redhat.com>
 <CAJZ5v0g5sZ9kL=k-QU2rJw6o=QM_WXE82mkopN=A0dYmOc88Gg@mail.gmail.com>
 <CAJZ5v0iTve0_1H4geQ=OkYdqKrAHX2Z1pDmYq-Rk0e79B9mf7Q@mail.gmail.com>
 <CAJZ5v0iF6e+3--mLy7xhfYQW0280cr+G-1EVB3BHYBBdMQeUwg@mail.gmail.com>
 <CAJZ5v0iHf2dpEuqLMVehiXv2p6woZJ3bLsztX8RxpyZjZrL6Tg@mail.gmail.com>
 <ayQyh-CFDAVJEjTz@black.igk.intel.com>
 <CAJZ5v0hqW59GNk5Dk5OtJvoA_mFzm2m3rZx87akp6y-nDrgyUg@mail.gmail.com>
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
In-Reply-To: <CAJZ5v0hqW59GNk5Dk5OtJvoA_mFzm2m3rZx87akp6y-nDrgyUg@mail.gmail.com>

> > I only started looking at this issue, so no answers yet, but git-blame
> > gives me a problematic commit beec6b0a30da ("i2c: designware: Use
> > PM_RUNTIME_ACQUIRE()/PM_RUNTIME_ACQUIRE_ERR()").
> >
> > I don't yet know if it has any effect to this issue, maybe not, but it
> > changes the behaviour, and IMO should be just reverted.
> 
> Indeed, reverting commit beec6b0a30da would address the observed
> symptom if I'm not mistaken, although replacing it with
> 
> guard(pm_runtime_noresume)(dev->dev);
> 
> would be even better.

I agree.

> However, it would not address the general interrupt handler vs runtime
> suspend callback synchronization issue, which might still occur if
> events did not line up properly.

I'm not sure I understand? The interrupts are enabled only when there
is a transfer after the PM counter has been incremented. When the
transfer completes, the interrupts are disabled, and the PM counter
should get decremented.

i2c_dw_xfer()
        # Increment the PM counter
        PM_RUNTIME_ACQUIRE_AUTOSUSPEND()

        # Enable interrupts
        __i2c_dw_write_irq_mask(DW_IC_INTR_MASTER_MASK)

                # Process interrupts
                i2c_dw_isr_master()
                ...
                i2c_dw_isr_master
                ...

        # Disable interrupts
        __i2c_dw_write_irq_mask(0)

        # Done, the PM counter is decremented

The pm_runtime_suspended() call in i2c_dw_isr_master() seems to be
there to cover shared interrupts, but I'm not sure it works like that,
so that probable needs to be fixed. However, the normal flow looks
correct to me. Maybe I'm missing something?

Thanks,

-- 
heikki
