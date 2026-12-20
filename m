Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797779144;
	b=rAaj/KcMoj1wEHxFWjvmRzhVfEu3NJo7frMDxEaJ5nxxGaZbXaBX1mZLPuS5uj+724xV
	 yeZlJswfdHSPbF6jUXzqAFBHsPXMoe278v6B3PbGHq+CyAyOWg+T4ATavgNgSXxlLb/dH
	 NmrVTlgBmXkjp0rw9dfr+kjVq2OiI5VjKomQ3MDGlBNfNuo3Qz3rqMFBc55meNNkwfv4l
	 vHUQwudnazRfKdCEMb6mNFU6jLUT5r5zyLIynCqLrs4MUSZ4VBz0wDe6wjtw649aWE+ai
	 +DDB3b1gQz0n+62tuLhloNJaZe+Oc0B6dz++U9OPUj5ZIttqyjRmTO+zmcI+yeuLrSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797779144;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:Cc:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=yhTcsTDAi5r99Aq5Iw0ADARxq1V5kvTcHMvoVC3mWLo=;
	b=32Rx7kCs8OttvMP8yecUniDRSNtdnrZfm+NRja7Mf8Q1D+H36AvChpGSeL7vfr8B3p4a
	 Jr4d47PsG9ZLYsoSMPW4IYTxlimP1wCZBMZcqK+kezGbN/uZiSMrszRcWjc8jvjwPlQhv
	 wA+A0z/HIJ96B/7Df/x6hhKz265SPAFiMiCJ8CI4e9nRXasKvuAkQfMHC2LJte9U/e4wH
	 Oh42h8Gppe1Xz7E/cVxw45HjB3T8WT9mzFaxeSVZQGxEGYMOoRfjQoMtCeSK+RyJhEof3
	 SdUsrZQSv56svtodTo79V2EDPLxtDatKOJX7I1yHB2XfkqacqOZbGMDo4DF8J1eUS7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="gkJ/tz8N";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BB1F606A31A
	for <linux-pm@vger.kernel.org>; Sun, 20 Dec 2026 15:05:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gkJ/tz8N
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C2A151F000D9;
	Sun, 20 Dec 2026 15:05:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797779144;
	bh=yhTcsTDAi5r99Aq5Iw0ADARxq1V5kvTcHMvoVC3mWLo=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=gkJ/tz8NTG4OHU0JQ0pFYECz8xW+gLJWXsTJIw8Tr4KD51qhHi+hv2xIcDyQSJMFH
	 6Kib6bkKXyIBrRhK5aXfdGjo/pAww0Fy5LZfpHBe2kY/d1842Mae89h/9VJB2+6BKZ
	 l3hDqZED0F5EO2uU63NRCTff2e9VM8a0UygXHzaqpGi6CE6de1R9+INaDxgnIDDIX2
	 W0/nasIJdSxVOET8TEk+3sCQz0qZEFpTjU6HMebF6KGfOgg3k0uLKkHb9/JPF+rjsf
	 1aymVRriqw77d6l3gdhZswkT51IkxRGlxWP8WVf+Sb3MaMn9QVpSoTTesfrY+NBUPx
	 ig9jmVi2GSm0g==
Message-ID: <1c59ce50-9e04-4769-a73b-c5b733b6ca6f@kernel.org>
Date: Sun, 20 Dec 2026 09:05:41 -0600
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
Subject: Re: [BUG] Dell Inspiron 15 3535 (Ryzen 5 7520U): s2idle hangs at
 suspend entry; 98% HW sleep only with C3 enabled
Content-Language: en-US
To: Vishal Sodmise <vishalsodmise@gmail.com>, linux-pm@vger.kernel.org
Cc: latform-driver-x86@vger.kernel.org
References: <CAB8USEcujXrVec+vEdBZOW-2fjQ6=cbuORH+GEAK8KBqYzCneg@mail.gmail.com>
From: Mario Limonciello <superm1@kernel.org>
In-Reply-To: <CAB8USEcujXrVec+vEdBZOW-2fjQ6=cbuORH+GEAK8KBqYzCneg@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/20/26 08:17, Vishal Sodmise wrote:
> Hello,
> 
> I am reporting an intermittent s2idle hang on a Dell Inspiron 15 3535
> (AMD Ryzen 5 7520U, Mendocino). Full details and logs are in this issue:
> 
>   https://gitlab.freedesktop.org/drm/amd/-/work_items/6331
> 
> Summary:
> 
> - Only s2idle is available (/sys/power/mem_sleep shows [s2idle]).
> - With CPU idle state C3 enabled, amd-s2idle reports 85-99% hardware
>    sleep, but suspend hangs intermittently at suspend entry. The screen
>    stays black, the power button does not wake the machine, and the
>    journal ends at "PM: suspend entry (s2idle)" with no further messages.
> - With C3 disabled (cpuidle/state3/disable = 1), suspend never hangs,
>    but hardware sleep is 0.00%.
> - Sleep works on Windows on the same machine (reported by the owner).
> 
> Systems and versions: BIOS 1.28.0 and 1.32.0; Fedora 44, kernels 7.2.11,
> 7.2.15, 7.3.6 and 7.3.9.
> 
> Tested without a fix:
> - external USB devices unplugged
> - Wi-Fi driver (rtw88_8821ce) unloaded
> - pm_debug_messages on, RTC wake alarm armed
> - amdgpu.dcdebugmask=0x600, iommu=pt, without amd_pstate=passive
> - pm_test at devices, platform, processors and core: 15 cycles each,
>    no freeze
> 
> I do not know whether the hang is in firmware, amd_pmc, or the CPU idle
> path. I am happy to run further tests or collect more logs if that
> helps.
> 
> Thank you,
> Vishal.

There is likely nothing wrong with the CPU idle itself.  Rather the CPU 
being in C3 is a requirement for hardware sleep.  So if you block it you 
can never get hardware sleep.

This is most likely a firmware bug, but we can discuss it in the issue.
