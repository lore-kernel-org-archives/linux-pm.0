Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797243119;
	b=P4SC0jLR/Mq3Yg82b4sXsVrl1Xhyvmpbxq1ZqHm9i/r4yRSHovbR4v+qyP51+uKxVcQ0
	 TR6wsN9IP88hE6VnDfrcfNCvyMRc7BKxJGOgmuIeDxTovcnp1RsjnoZmleEjfHwnWO9TD
	 BN4l6un90QbjBQ9qy/A1YXrwmtx9i/cuVbE3y7HomsYrMuS82CnThTMAjkyYnhNbaLdeW
	 Y8cp3I3EGweR8NX4B46E7h7FgzAoxDuobEhyDdl9rEi8mnvKfoG7utXfa/agP9ucTo8wB
	 1oP/07yvgyAW59V1eTCpriM/zAWeMdoqsNOe+TTulH3rZx+x6mWZLCsSUd9mTWw4uDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797243119;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=7MKJ9/MZsKh5LyBx3SPmz+kdbLkWJjD/oFUxWwlnizk=;
	b=4oFNzOEAW41sXIwhCGAO+1vcDgH04pkAnSQFpCTzv5xM515VfT1dAcxr7k85unge09P6
	 3hvSKBSPhDpGGYAZv6jBoPlso6NKAKlVcFudNaT4FwMzkTmd1QPtXI133knP+86hoC0OI
	 t0YWe5CyE7ky0jTa/eM5A1Upz7DaYS2Rc+MKhfF+z20xqH0XXtpZF1XVThJjKzIeaOUVc
	 vTUU2tUtgkTiJtUVVldGIjVn9OjykOwPPKf0yDYaJjmjxjbAqDyU2pD45xiNX5Pij3Bui
	 u+xAdDQ6yO9IStXrXg1yIXve1eclecG1dVtlOpo8z6HBdHWrlx3Q0iDNr5g3dz5yifg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a+Av8CvW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC7D1606A330;
	Mon, 14 Dec 2026 10:11:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a+Av8CvW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CC6B11F01566;
	Mon, 14 Dec 2026 10:11:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797243118;
	bh=7MKJ9/MZsKh5LyBx3SPmz+kdbLkWJjD/oFUxWwlnizk=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=a+Av8CvWPUcq3h7HLJww8YegLh24S39poZgfqeZJdCp1r1w5xRLZz2gg/Ds314pPB
	 HYzZdobtRX5EmLgiTKwlIHc7RrmFsdxhpHiqTzF21uCEGNZx81fMfYDAbJITfgX30q
	 HDsTPIg/8ki1P0AlIHHGcgId9m50AnN/tjhi6ayvv94PveiCWvV3p4lgAvJZNICbLS
	 njZstVFPffYrvu/HaRlEc254JEW4glDyIiVVZsjVDAkqST/AVy5l8F2pzC5dlfi/ng
	 LtTfMlZPNbsB7bn3l71fO4PtP3kPcyTitEE5q/2EZZI7VyvDW2G5wRCNR/d/icN06p
	 +ap9xVIidPpvQ==
Message-ID: <dfcbaaaa-6fce-45e1-a28d-160ba253d090@kernel.org>
Date: Mon, 14 Dec 2026 11:11:54 +0100
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Subject: Re: [PATCH v6 0/2] PM: runtime: add new runtime metrics and summary
To: "Rafael J. Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>,
 Pavel Machek <pavel@kernel.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
 Samuel Wu <wusamuel@google.com>
Cc: linux-pm@vger.kernel.org, driver-core@lists.linux.dev,
 linux-kernel@vger.kernel.org
References: <20261214-pm-runtime-summary-v6-0-838be855a575@kernel.org>
Content-Language: en-US
From: Joshua Crofts <crofts@kernel.org>
In-Reply-To: <20261214-pm-runtime-summary-v6-0-838be855a575@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 14-Dec-26 10:29, Joshua Crofts wrote:
> Add a new set of additional PM runtime metrics to improve power management
> debugging and reporting (these metrics may be useful to userspace utilities
> such as Powertop).
> 
> MOTIVATION:
> The current implementation only measures the duration a device spends in
> suspended or active mode, which is very limiting. We can't find out how many
> times a device changed state or what its shortest suspension cycle was.
> 
> This overview would be useful for detecting power "thrashing" and tuning
> autosuspend delays. Currently, sysfs only shows the total time a device spent
> in active and suspended mode; from an energy standpoint, a continuous 50
> second suspension is different from a device cycling 1000 times for 50ms each
> (these transitions can be pretty power-hungry). This could help userspace
> utilities like PowerTOP to more effectively determine what is causing an
> increased power consumption.
> 
> NEW FEATURES:
> Under CONFIG_DEBUG_FS, this series introduces the following new metrics:
> - resume_count: number of successful runtime resume transitions
> - suspend_count: number of successful runtime suspend transitions
> - last_suspended_time: duration of the most recent completed runtime
>   suspension cycle (ns)
> - min_suspended_time / max_suspended_time: shortest and longest completed
>   runtime suspension cycle durations to help detect power thrashing (ns)
> 
> By reading the debugfs file /sys/kernel/debug/pm_runtime_summary, you get
> a table describing the runtime PM statistics of devices with runtime PM
> enabled, with a fatal runtime error, or with recorded runtime suspend or
> resume transitions:
> 
> Device                           Status        Resumes Suspends   Active(ms)  Suspend(ms)   Last(ms)    Min(ms)    Max(ms)
> --------------------------------------------------------------------------------------------------------------------------
> 0000:00:00.0                     active              0        0        23068            0          0          0          0
> 0000:00:01.0                     active              0        0        23068            0          0          0          0
> 0000:00:01.1                     active              0        0        23068            0          0          0          0
> 0000:00:01.3                     active              0        0        23068            0          0          0          0
> 0000:00:02.0                     active              0        0        23067            0          0          0          0
> 0000:00:03.0                     active              0        0        23067            0          0          0          0
> 00:04:0                          active              9        8        13259         9766         61         40       4134
> 00:04:0.0                        active              8        7        13258         9768         61         40       4134
> serial8250:0                     suspended           3        3            0        23024          0          0          0
> serial8250:0.1                   suspended           0        0            0        23024          0          0          0
> serial8250:0.2                   suspended           0        0            0        23024          0          0          0
> serial8250:0.3                   suspended           0        0            0        23024          0          0          0
> ata1                             active              0        0        23020            0          0          0          0
> ata2                             active              0        0        23020            0          0          0          0
> host0                            active              1        1        22851          168        168        168        168
> host1                            active              1        1        22851          166        166        166        166
> target0:0:0                      active              0        0        22851            0          0          0          0
> 0:0:0:0                          active              0        0        22851            0          0          0          0
> target1:0:0                      active              0        0        22836            0          0          0          0
> 1:0:0:0                          active              0        0        22836            0          0          0          0
> 
> TESTING:
> Tested with an x86_64 defconfig kernel and QEMU.
> 
> AI ASSISTANCE:
> Gemini was used to prepare this series.
> 
> ---

More issues pointed out by Sashiko, it seems this will have to go in the 7.6 cycle instead.
Additionally, LKP pointed out a bug in drivers/rtc/rtc-sunplus.c which would cause a build
failure with this enabled.

-- 
Kind regards,
Joshua Crofts
