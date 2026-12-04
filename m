Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796409787;
	b=o6D2FLQAicFRFfannjb/iU4/t97Se4Hf4QKP4O/zeVUsINKHpbyVKf4HPtH6/CtIdKz1
	 MaUnsjjEI7pHEHRyf1mqFGlELaA4G8VsAS4qL90S4YbvMxTCuWITT/HFl36q7Qzr5Zntx
	 t/JFnAsWQrc2wTGLtLy3nZhBeHH9JEG4m+t9cB1g/LFBkoijRPWjMDaUbkgDNfRM+z0HW
	 Sd9HPqf4Mz17IWXODG6wtcXOHawxwdjHghkiC9od6a8vj0zJEQtOUdSEJc4Nm8cxeFdTF
	 T+YmSQxikIZFCrbh0ZCeZXDDcpH/seKxJPEQ5PVNaktcvF9vzMboQ6lXUnDwxhEZ1cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796409787;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=KJOKJtVScNwmgD9pcZZkwfXP4BfIN1iJ0ize3bQ0yNQ=;
	b=um7YWyze32k4uZiw1xyS6IGwxl+Y0Jj45z05wfKI46hvQNZgJWhUr6J38bkCf+D6BXUz
	 nhcE/rEDPQdd2K7FpBDcj0dcHyiAI6mS/iyfom4Wpg63Zb8YqDN00mO01KmB44K4YcjFJ
	 Pmqlj3sYizWdbYvtv7KGGgVAcCRGQt7Joo0/rPV8gHIetSHxb1GX1x1jGd43kZyJ9g6T0
	 VMiUDVnY7FxyOy52ctISH8dG73QyN1GF8444jBOFcjVg+0eX1gwFRNr4Vj3pKVrHndhke
	 D3nLelQX5tPxgQmKd/CIyUurebR9K6NgJ9jwjZBUrSlhMgM4h8Lxpjn21KgUDWwl3Hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AeEsRg3V;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBC60606A6BB;
	Fri,  4 Dec 2026 18:43:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBC60606A6BB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AeEsRg3V
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796409788; x=1827945788;
  h=from:to:cc:in-reply-to:references:subject:message-id:
   date:mime-version:content-transfer-encoding;
  bh=KJOKJtVScNwmgD9pcZZkwfXP4BfIN1iJ0ize3bQ0yNQ=;
  b=AeEsRg3VWE8t40qekPhpebdxrjsB+STXTYuiPwQ/sWyXAkSMGQAr45Xy
   fDAU+GALHHyN/jhTV2lXcDFt5Vyku2zoYJcMGnCcTF3BBvDE7wtlWSdBx
   LRhb2jG8MvT9EwdK6FX3vizuzDXbup0R43a5gURHXpj1BsCp/wCQAIHDO
   89w3m0s7acsTLCDEtj6GHwJ7yjRciyF9jwOjiZukO5e+UGpPYvgU6v48K
   l/jVsrKRi+a9ESMPk5nMuPm1+pmXKnqM3AJYgj+tigQwbVYlR2W52teJe
   pKBwIFcuZvDd4C99wKsxdZZVA9qStvcuU0gLmt7tLdiUzyetXPHRVZMG7
   Q==;
X-CSE-ConnectionGUID: SPK1qIKrRiCvI2NVeOXx6w==
X-CSE-MsgGUID: PwJGsWi/Q9WhZWe/LR3bSQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5407385"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5407385"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 10:43:07 -0800
X-CSE-ConnectionGUID: +zZO8oGGSH2LgfuoxNVeXQ==
X-CSE-MsgGUID: RpRz2sJdTpCnFcntfRGsrw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="14437769"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.47])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 10:43:03 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
To: platform-driver-x86@vger.kernel.org, 
 Saranya Gopal <saranya.gopal@intel.com>
Cc: xi.pardee@linux.intel.com, david.e.box@linux.intel.com, 
 irenic.rajneesh@gmail.com, linux-kernel@vger.kernel.org, 
 linux-pm@vger.kernel.org
In-Reply-To: <20261204041856.848729-1-saranya.gopal@intel.com>
References: <20261204041856.848729-1-saranya.gopal@intel.com>
Subject: Re: [PATCH] platform/x86/intel/pmc: Update NVL PCD-H LPM telemetry
 GUID
Message-Id: <179640977899.24655.17438851700196916526.b4-ty@b4>
Date: Fri, 04 Dec 2026 20:42:59 +0200
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2

On Fri, 04 Dec 2026 09:48:56 +0530, Saranya Gopal wrote:

> The PCD-H telemetry GUID changed for the updated platform firmware.
> The older internal firmware lacked support for s0ix-blocker/
> substate-requirement output. When this issue got fixed in the
> updated firmware, the GUID was also updated as per the client
> GUID revision rule.
> 
> Update the NVL PCD-H LPM telemetry GUID in PMC driver to match with the
> updated platform firmware.
> 
> [...]

Thank you for your contribution, it has been applied to my local
review-ilpo-next branch. Note it will show up in the public
platform-drivers-x86/review-ilpo-next branch only once I've pushed my
local branch there, which might take a while.

FYI [if applicable to your patch], as per Linus' policy change, also
fixes are mostly routed through for-next unless the fix is for a
commit introduced in the most recent cycle or is clearly a regression
fix.

The list of commits applied:
[1/1] platform/x86/intel/pmc: Update NVL PCD-H LPM telemetry GUID
      commit: e2a5c3b154a6a745133fdba593e61fb9f739879b

--
 i.

