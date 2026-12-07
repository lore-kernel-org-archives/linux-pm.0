Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796634118;
	b=lcwN4b6VPwoulA2yU8fx9ZoRqiRZ9AiQiarpisUGbjlDmTqKKTVFoLqmpx6KYBwDp4QC
	 XhcIIAmd98y5njTPTg5SpAHnMAQEywhSIfc1ud1rhcVAV5mYbYdN0WznqxGGizY+7Xp2L
	 jx3T16Ch2C9uheP1Ax1CDKsepJ0gj239SR893aL2UPtm5IQ0y7MKS6Lf0VYlYARpZBxZs
	 vh51Nju0SUaVxd1cCkL5apLGyOw0ZA53KEytn5jgpWTA0m+qALoMihS90h6xYay6EjGGT
	 +lB5cul+Znc+P74bvj7dX24ZXgQNVp80p7ObnUpaB07sXMrqJIfDTwyMm2XRbe1m9PQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796634118;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=wlYSQHhNeQ5VqPYPgtYEHA09Bm5dEKcLRkVzCNJXcD8=;
	b=LQk7nXCry9n1D4V9We9QFRkKDzwt0r293THNjtYgzFuBz4cCCV8drLFrOQE2cUV8MFmO
	 piVblqszrKonyv/jbWhYc3t0YdWeEKIz+x1aPf2iVpFW8NSC2vTeIyTSKii+9iY2OkZ4u
	 p2B0SdHMlbxl7Qa8MyevlH99hw4uKvsJr5q/Enq/ypdwVxT6OHog4R/vwVWjvEgp8wMYK
	 R3yjB5vLboL2cvnWny/MJKSZbI1lxsuIlm9k7B6//mDPrIq+5mEALF9ZtAE6Hv6EeQWYi
	 AiZ8zHAPuGnhqLu11c3Yx4PEsIAxr11mkzYGxFYHreTKDSxWtwVri1hz8QpclbBQdmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iPabrM6T;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62F3A606A31D;
	Mon,  7 Dec 2026 09:01:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iPabrM6T
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 359821F00936;
	Mon,  7 Dec 2026 09:01:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796634118;
	bh=wlYSQHhNeQ5VqPYPgtYEHA09Bm5dEKcLRkVzCNJXcD8=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=iPabrM6ToHq9IWF8wlZkbsAg805kYL7RuHkfUrBIEmTbJVTrh20utq5U+Cg6Mk/5/
	 x9scs8wfulB+AVQlABTyrrjJpWva1VTSV91N4Z+Hjr+VAgHOCUh5WKB3wqP2fD8hwc
	 sQXAlxV/+7Z97iXe6RObiUN0glsOnrADlnkB5540K68L6UAABSYhcW+CoooyBOGJRi
	 0tIzeMXgVSjyOdQDAysW+ovQ/03vxpYrzbr6kYDPy4opZSRN0xiGX/xNhkq89ZnonV
	 byQTr2w6tFiTGlAznXX7j+d1JEnIMd+nXniVwOxVLdcd059JGUrDMvEz7j2Wqb5Wvv
	 +hvVkIt9oZjNA==
Message-ID: <a32798c0-85b4-4d02-8d66-4a8cca16f10e@kernel.org>
Date: Mon, 7 Dec 2026 10:01:56 +0100
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Subject: Re: [PATCH v5 0/2] PM: runtime: add new runtime metrics and summary
To: "Rafael J. Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>,
 Pavel Machek <pavel@kernel.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
 Samuel Wu <wusamuel@google.com>
Cc: linux-pm@vger.kernel.org, driver-core@lists.linux.dev,
 linux-kernel@vger.kernel.org
References: <20261207-pm-runtime-summary-v5-0-c95472bcb19f@kernel.org>
Content-Language: en-US
From: Joshua Crofts <crofts@kernel.org>
In-Reply-To: <20261207-pm-runtime-summary-v5-0-c95472bcb19f@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 07-Dec-26 9:34, Joshua Crofts wrote:
> Add a new set additional PM runtime metrics to improve power management
> debugging and reporting (these metrics may be useful to userspace utilities
> such as Powertop).
> 
> MOTIVATION:
> The current implementation only measures the duration a device spends in
> suspended or active mode, which is very limiting. We can't find out how many
> times a device changed state or what its shortest suspend cycle was.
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
> This series introduces the following new metrics:
> - resume_count : number of successful transitions to active
> - suspend_count: number of successful transitions to suspended
> - last_suspended_time: duration of the most recent sleep cycle (ns)
> - min_suspended_time / max_suspended_time: shortest and longest sleep
>   cycle durations to help detect power thrashing (ns)
> 
> By reading the debugfs file /sys/kernel/debug/pm_runtime_summary, you get
> the following table describing the power stats of each device with
> runtime PM enabled:
> 
> Device                           Status        Resumes Suspends   Active(ms)  Suspend(ms)   Last(ms)    Min(ms)    Max(ms)
> --------------------------------------------------------------------------------------------------------------------------
> 0000:00:02.0                     active              1        0        45688            0          0          0          0
> 0000:00:1f.0                     active              1        0        45687            0          0          0          0
> 0000:00:1f.2                     active              1        0        45686            0          0          0          0
> 0000:00:1f.3                     suspended           1        1         1658        44028          0          0          0
> 00:03:0                          active             15       14        19627        25899         42          5      14811
> 00:03:0.0                        active             14       13        19626        25900         42          5      14811
> 
> TESTING:
> Tested with an x86_64 defconfig kernel and QEMU.
> 
> AI ASSISTANCE:
> Gemini was used to prepare this series.
> 
> Signed-off-by: Joshua Crofts <crofts@kernel.org>
> ---
> Changes in v5:
> - Skip metric updates on disable_depth > 0
> - Initialize active_sleep to true so devices enabled while already in
>   RPM_SUSPENDED track their initial sleep period
> - Guard min_suspended_time initialization with !resume_count so
>   legitimate 0-ns sleep durations are preserved
> - Only account suspends on transitions from RPM_SUSPENDING or RPM_ACTIVE
>   so failed resumes are ignored
> - Link to v4: https://patch.msgid.link/20261130-pm-runtime-summary-v4-0-154a4c079ea7@kernel.org

Sashiko reported a fantastic 7 medium and 2 low errors. I'll send a v6
at the end of the week.

https://sashiko.dev/#/patchset/20261207-pm-runtime-summary-v5-0-c95472bcb19f%40kernel.org

-- 
Kind regards,
Joshua Crofts
