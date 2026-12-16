Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.244.194.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797421094;
	b=iZ0fDBXnGJRKEi1Pyhb23hpp/r73f1WK/XL0FgWtFunHhz8+ut21kiLRTooSq9Cvsb6X
	 8eukJJgTRoWYR4dX56JN7f1oJ6bABjxBqMzh7mDEBYve6XN/vMrzomHW5s2inR5wrVvJX
	 HLgSasxMCbe3HhiyXRU4CyQVMnCsA8ARd44m4NEmKm6qHfh5QpwFK4wy22kYn0LxRSqYz
	 gw8XuPeN7ujR7rWzc3OOKZfoUVxeMLajYuHTe748d3crU+2NEbyUBjY2/zZa9fy0+1r7n
	 wkSJghFMeFzsc+kE/S5CaGlOhw7xDJWUfxFbfeWpr91QU4Ofnv8bcfNSbyXYcDfK9dA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797421094;
	h=DMARC-Filter:Received:DKIM-Signature:Received:X-Virus-Scanned:
	 X-Spam-Flag:X-Spam-Score:X-Spam-Level:X-Spam-Status:Received:Received:
	 Received-SPF:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:From:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-PPP-Message-ID:X-Rspamd-Server:
	 X-Rspamd-Queue-Id:X-NC-CID;
	bh=8a5f4ZMdm3WySX1b0Kjumfn+GBviruxMWX3fv9Rzl6g=;
	b=U2NskCcFqZpt9VprYiK79OImnVexFPwBX2pA41kUAJBiEwyNyWlqFJXnTbtMpMGc1zTu
	 7a86k02J/mHf+FcdH23J/zpduyPfJyM2BDHSJ4KBqtpNC+Ch3F8/thZlGG2SVwkcvTpyD
	 YGqzQk2MlBgnU+44fBry8U5CR7n8KMorjWrkyaCTUr6JIbdWIuxRyUecF+ldXGb7ZdTiv
	 vLV2C21wguEZaCEYHKfnsoxwUHPU8C8wuJMK4nOeGhXz4qhZliRj6FUIG9TNg9FQ4nNTE
	 /goWFrFJqwnljTLBucBppNXdWx/hxPYNsFiIRKuVByHOd/xxkLaMpB1026Wkt4NuKRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=leemhuis.info;
	spf=pass smtp.mailfrom=leemhuis.info;
	dkim=pass header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=ZadIBb4V;
	arc=none smtp.remote-ip=185.244.194.184
Received: from relay.yourmailgateway.de (relay.yourmailgateway.de [185.244.194.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D3A2606A31D;
	Wed, 16 Dec 2026 11:38:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D3A2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=ZadIBb4V
Received: from relay01-mors.netcup.net (localhost [127.0.0.1])
	by relay01-mors.netcup.net (Postfix) with ESMTPS id 4jqBk35Rkhz9Lhf;
	Wed, 16 Dec 2026 12:38:03 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=leemhuis.info;
	s=key2; t=1797421083;
	bh=31uyoy24foLqDJge3owy5JVhsk6U9uk1r3HZCvEOalY=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=ZadIBb4VwE0eixPUrASzjIxts33g0ygxxSV+XDmGTwo5DtCXKmJHMbQZ4Rs5smvRl
	 psgwLM+/MsU2Awn1dLHm8+MZYbCZqRxZpfi+qlK/1eFJYObhHLB3Toa4WLBIhgZ3DI
	 Wf3KorZxy4d03Z0Dxhsg5FCjkSVN8hwwxAwtyMnq6ss2WVxjIZznY6NXHcZoWg7v8G
	 ynS2w+y9Egtr8231s73an7j3bqj0fkZvkBgDBqKfJBPL/Ichls10t7d/MZZYmV/pgj
	 QTtB6IFs+++QTjU+tNHPnN9LPsnaCCrn2T02uHJe/eZuOmOfA2bAowlEGWnSL4E8rF
	 GklO1eKYzEEPw==
Received: from policy01-mors.netcup.net (unknown [46.38.225.35])
	by relay01-mors.netcup.net (Postfix) with ESMTPS id 4jqBk34j92z7yks;
	Wed, 16 Dec 2026 12:38:03 +0100 (CET)
X-Virus-Scanned: Debian amavisd-new at policy01-mors.netcup.net
X-Spam-Flag: NO
X-Spam-Score: -2.899
X-Spam-Level: 
Received: from mxe9fb.netcup.net (unknown [10.243.12.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by policy01-mors.netcup.net (Postfix) with ESMTPS id 4jqBk11tZcz8vLx;
	Wed, 16 Dec 2026 12:38:01 +0100 (CET)
Received: from [IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f] (unknown [IPv6:2a02:8108:8984:1d00:a0cf:1912:4be:477f])
	by mxe9fb.netcup.net (Postfix) with ESMTPSA id 2339F5FBE9;
	Wed, 16 Dec 2026 12:37:51 +0100 (CET)
Authentication-Results: mxe9fb;
        spf=pass (sender IP is 2a02:8108:8984:1d00:a0cf:1912:4be:477f) smtp.mailfrom=regressions@leemhuis.info smtp.helo=[IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f]
Received-SPF: pass (mxe9fb: connection is authenticated)
Message-ID: <19158dbd-ad05-4d25-8b64-790f16654b16@leemhuis.info>
Date: Wed, 16 Dec 2026 12:37:45 +0100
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
Subject: Re: [PATCH] platform/x86/amd/pmc: Don't delay again after an aborted
 s2idle entry
To: =?UTF-8?B?VG9tYXN6IErDs8W6d2lr?= <tj@tjozwik.eu>,
 Hans de Goede <hansg@kernel.org>,
 =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
 Shyam Sundar S K <Shyam-sundar.S-k@amd.com>
Cc: Mario Limonciello <mario.limonciello@amd.com>,
 Daniel Gibson <daniel@gibson.sh>, "Rafael J. Wysocki" <rafael@kernel.org>,
 platform-driver-x86@vger.kernel.org, linux-pm@vger.kernel.org,
 regressions@lists.linux.dev, stable@vger.kernel.org
References: <20261206230214.67295-1-tj@tjozwik.eu>
From: Thorsten Leemhuis <regressions@leemhuis.info>
Content-Language: de-DE, en-US
In-Reply-To: <20261206230214.67295-1-tj@tjozwik.eu>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-PPP-Message-ID: <179742107168.3462008.7228603925034438850@mxe9fb.netcup.net>
X-Rspamd-Server: rspamd-worker-8404
X-Rspamd-Queue-Id: 2339F5FBE9
X-NC-CID: GGbMvNhJKwxMym2JI984U65yBib3Pe6KRvW751zJnYc0S0rDa7M=

On 07.12.26 00:00, Tomasz Jóźwik wrote:
> Since commit 0c2c928ea7d3 ("platform/x86/amd: Stop counting intermediate
> cycles with metrics table"), amd_pmc_s2idle_check() sleeps for 2.5s on
> every intermediate wakeup.
> 
> A wakeup event that arrives during that delay, such as an EC SCI, makes
> s2idle_enter() bail out without entering a HW sleep cycle. After the EC
> event has been handled, s2idle_loop() calls amd_pmc_s2idle_check() again,
> which delays again. If the EC raises SCIs more often than every 2.5s
> while the system is awake, this repeats until the next real wakeup, and
> the system never gets back into HW sleep.
> 
> This happens on an Acer Aspire A14-61M (Krackan), whose EC keeps sending
> UCSI notifications about every 0.6s. Since the above commit, suspend
> there no longer reaches HW sleep after the first intermediate wakeup,
> the fans keep spinning, and amd_pmc reports "Last suspend didn't reach
> deepest state" on resume.
> 
> No HW sleep cycle happens between a check that returns with a wakeup
> already pending and the next check, so the time since the last HW sleep
> cycle has already been covered by the previous check. Record whether a
> wakeup is pending at the end of amd_pmc_s2idle_check() and skip the
> delay in the next check in that case. Every intermediate wakeup that can
> follow a HW sleep cycle is still delayed.
> 
> Fixes: 0c2c928ea7d3 ("platform/x86/amd: Stop counting intermediate cycles with metrics table")

Wondering if this fix for a 7.4-rc1 regression feel through the cracks.
Merging it now might be too dangerous for the problem it solves, but I
guess it would likely be good to ensure it gets in for 7.5-rc1.

Or were there reasons why nobody looked into this? Is this maybe fixed
already in mainline and/or next? @Tomasz: was slightly unwise to submit
this like you did with the focus on a stable series: it's best (or kinda
required) to focus on mainline and next in a case like this, as some
other change might fix something like this accidentally or deliberately.

Ciao, Thorsten


> Cc: stable@vger.kernel.org
> Signed-off-by: Tomasz Jóźwik <tj@tjozwik.eu>
> ---
> Notes:
> - Tested on v7.3.7 (Fedora 7.3.7-300.fc45) on the Acer above, while the
>   EC was sending SCIs every ~0.6s. Three suspends of 399s, 1108s and 69s
>   spent 398.6s, 1106.9s and 68.5s in HW sleep, with no "didn't reach
>   deepest state" warning. The first two ran an earlier version of this
>   patch without the reset in amd_pmc_s2idle_prepare().
> - With pm_debug_messages, they had 1, 5 and 1 intermediate wakeups from
>   EC SCIs right after entry. In 5 of them, the SCI was already pending
>   when the previous check returned, so there was no delay. Twice the SCI
>   came in only after the previous check had returned, and the next check
>   delayed by 2.5s. Another SCI arrived during each of these delays, so
>   the check after it didn't delay, and the system got back into HW
>   sleep. Without this patch, that check delays again, and with SCIs
>   every ~0.6s so does every following one.
> - Ubuntu lists 0c2c928ea7d3 as the fix for resume hangs with a
>   Thunderbolt dock plugged in during s2idle (LP: #2168944). I couldn't
>   test that case. This patch keeps the delay for every intermediate
>   wakeup that can follow a HW sleep cycle.
> - pm_wakeup_pending() has a side effect while userspace uses
>   /sys/power/wakeup_count: the first call that sees a new wakeup event
>   clears events_check_enabled. If such an event arrives during the
>   delay, the call added here consumes it instead of s2idle_enter().
>   Such an event doesn't resume the system without this patch either:
>   s2idle_enter() bails out once, and acpi_s2idle_wake() doesn't see it
>   anymore. With this patch, the HW sleep cycle is entered right away
>   instead, and the next intermediate wakeup isn't delayed. Checking only
>   pm_abort_suspend would avoid that, but needs a new helper in the PM
>   core. I can add one if preferred.
> 
>  drivers/platform/x86/amd/pmc/pmc.c | 32 ++++++++++++++++++++++++++++--
>  drivers/platform/x86/amd/pmc/pmc.h |  1 +
>  2 files changed, 31 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/platform/x86/amd/pmc/pmc.c b/drivers/platform/x86/amd/pmc/pmc.c
> index 67731cd7c02b..7a6a9539030c 100644
> --- a/drivers/platform/x86/amd/pmc/pmc.c
> +++ b/drivers/platform/x86/amd/pmc/pmc.c
> @@ -703,6 +703,26 @@ static int amd_pmc_verify_czn_rtc(struct amd_pmc_dev *pdev, u32 *arg)
>  	return rc;
>  }
>  
> +static bool amd_pmc_intermediate_wakeup_need_delay(struct amd_pmc_dev *pdev)
> +{
> +	/*
> +	 * Starting a new HW sleep cycle right after waking from one
> +	 * can cause electrical problems triggering the over voltage protection.
> +	 * That is avoided by delaying the next suspend a bit, see also
> +	 * https://lore.kernel.org/all/20250414162446.3853194-1-superm1@kernel.org/
> +	 *
> +	 * The first check of a suspend doesn't follow a HW sleep cycle. Neither
> +	 * does a check after a wakeup that was already pending when the
> +	 * previous check returned: s2idle_enter() bailed out without entering a
> +	 * HW sleep cycle then, and the previous check already covered the time
> +	 * since the last one. Delaying again in that case would keep the system
> +	 * out of HW sleep entirely if wakeup events (e.g. EC SCIs) arrive more
> +	 * often than the delay.
> +	 */
> +	return !pdev->is_first_check_after_suspend &&
> +	       !pdev->wakeup_pending_after_check;
> +}
> +
>  static bool amd_pmc_want_suspend_delay(struct amd_pmc_dev *pdev)
>  {
>  	/*
> @@ -762,8 +782,9 @@ static void amd_pmc_s2idle_prepare(void)
>  	int rc;
>  	u32 arg = 1;
>  
> -	/* Reset this variable because this is a fresh suspend */
> +	/* Reset these variables because this is a fresh suspend */
>  	pdev->is_first_check_after_suspend = true;
> +	pdev->wakeup_pending_after_check = false;
>  
>  	/* Reset and Start SMU logging - to monitor the s0i3 stats */
>  	amd_pmc_setup_smu_logging(pdev);
> @@ -793,7 +814,7 @@ static void amd_pmc_s2idle_check(void)
>  	struct amd_pmc_dev *pdev = &pmc;
>  	int rc;
>  
> -	if (!pdev->is_first_check_after_suspend ||
> +	if (amd_pmc_intermediate_wakeup_need_delay(pdev) ||
>  	    amd_pmc_want_suspend_delay(pdev))
>  		msleep(2500);
>  
> @@ -806,6 +827,13 @@ static void amd_pmc_s2idle_check(void)
>  
>  	/* remember that first check after suspend is done (until next prepare) */
>  	pdev->is_first_check_after_suspend = false;
> +
> +	/*
> +	 * A wakeup event that is already pending here (e.g. one that arrived
> +	 * during the delay above) makes s2idle_enter() bail out without
> +	 * entering a HW sleep cycle.
> +	 */
> +	pdev->wakeup_pending_after_check = pm_wakeup_pending();
>  }
>  
>  static int amd_pmc_dump_data(struct amd_pmc_dev *pdev)
> diff --git a/drivers/platform/x86/amd/pmc/pmc.h b/drivers/platform/x86/amd/pmc/pmc.h
> index 4633abf2cca1..f18d78b19c12 100644
> --- a/drivers/platform/x86/amd/pmc/pmc.h
> +++ b/drivers/platform/x86/amd/pmc/pmc.h
> @@ -137,6 +137,7 @@ struct amd_pmc_dev {
>  	struct quirk_entry *quirks;
>  	bool disable_8042_wakeup;
>  	bool is_first_check_after_suspend;
> +	bool wakeup_pending_after_check;
>  	struct amd_mp2_dev *mp2;
>  	struct stb_arg stb_arg;
>  	const struct amd_pmc_cpu_info *cpu_info;
> 
> base-commit: 55b53566aca7ffffa2b0447ffc02e6b1dabca634

