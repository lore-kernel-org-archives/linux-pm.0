Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533327;
	b=Ii3kNqNNHBBNd4TNgz1yWpfsQgw0pvh9Hlu+MAwnyPMI2ddg67s7SH51V7hCz5lNjLxs
	 otRUIx5YGiD3uHTpCNf/+jO5a6ALX6rSmCBWZvOBqTr1ZlA5N4XtLYuITqPPRUJUNZnEm
	 3pLxbNpjIPIQ7UHNSUC7bhGsIwioLC0BC1IThNjfaj2+M8UuxFid82eBefALdiUf2Nmj3
	 6/Os//hJMO53H+xjaiacuqmeR5SJzb3y12fN1ja7yeR4fbJHi4Hd5qRzsWb30lB8mjnJX
	 IFZxADhzIZYfXXHHdxXiBjGegsEmFYLWiso/wkBWSE10r8K0qVT+kkU6rwKE1YKw2/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533327;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=AtPZGekv1q6vC4oMz2vYBmniD66V/B8poIceENkZh+M=;
	b=n0dObZhU93g2FQVWVwuTjddDYW87rPukFHOpRa5DSUQEgjMCMRaDctYMPbbmBUBXDT8W
	 Z3Kwmucnsn+EGssuOmnwCeyKA1vDrxGbEMY3HhIVcxtyaE/niDQpwdUZbA8z5B5y9o7ux
	 bc/q27Dsxos+9qj0+ct/y6J0E9vOkLA42rm+un5TJybjnZslGrqdduCFHAYyuyt1dTtDW
	 sIqTIKszy4SnbVOwe+U6N1I7q3H64axZdER0KUYYvxI8zAVTWxGj/JMqFIuGZwI3ha0Cc
	 ydbNElEDHw60yJL0A9MLqZir3j6FiFpStDYqNc5JZVFKmLRybw2/cN8DZ5Nw8hcDL4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=Jy16qDTi;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4033660A6F4A
	for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 18:48:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4033660A6F4A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=Jy16qDTi
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1b546061d58so2681247c88.1
        for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 10:48:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797533326; x=1798138126; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AtPZGekv1q6vC4oMz2vYBmniD66V/B8poIceENkZh+M=;
        b=Jy16qDTi4XI62UeBfcq17G+CCwRLLFIDHnJnMlEaZJkOAnQ+lDEQy5KQxpqGOB3hxT
         2B0bA+ZPgmuleYkjOkhZly7HfMBoV8/vmirqB0m8LoU0JgNKyrcWvqVlfvtTIQWOhW8R
         uQCIXzY4rw37usMlpWYBdreuXjjdRjOTEiugg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533326; x=1798138126;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AtPZGekv1q6vC4oMz2vYBmniD66V/B8poIceENkZh+M=;
        b=g9lNhB+/gGBLqWQH3EWlI8YEOmR0msM3SyjgmrmO3zXQgx20gYg+YGbRHj30E9MBzR
         1RZGzkKuFvOLsYyskYDpPg+WRy9vnSLuaCvEWiMO65hy6BR7Uc6QrIm5OJAWEEYPoUuz
         ByQv41TUDBUzZlr0SgsLsWjeazj9jn45N2KvLm+4lInE1P0o08KaFmWYxr/F9zGlt57D
         DmQWnCv+OGi+VhgSyP6x6sG4FYmskrx0fVUW6NiSRUzDb7HvN1FFC8lsOs7w71NDxOHb
         4EpefL00tHKJAh2dIMOvLnE6mxfyr6Aw8kCYE6IgGJYV+l1rI3pEEosrGC5mT5aINsL1
         mq1g==
X-Gm-Message-State: AB4q+uEYR6MeORtROFylJOi0rxehUj2S0R22xtHmOYsKHUYaCxQOLP4+
	8Ts1KoZcAPMOEq4Sj7gv8P/CLXVvkcFUYrmpHGO6mWYCM4co267eiAFc9wDJwJzxig==
X-Gm-Gg: AZFdTZfU9/a9w2TyUa7L8rD6OagKYVV+vvtrqpYwQs9Zq4ep0VFitWisLAu9hjVzfWj
	mpXtmJnT2om3mCYqHGnDNQzHfwswc2pPb2Gktk4vR2zKJtuLhtQukKKcsXoMTj8xCBbePv8w87r
	Qb4OkJjBGapENusHFjIjUZYfLPl5CPuGG2rA6raFL7RNJupUXV+g0Slh2PPUYsqBaFNNpkI+9CE
	1Ak1DxFyrqBAM78ORtgqr74QqnSW9Xvz+M8ZIajbUzzfXA/99uwFSvRCpvlClsOBeM3TAWaJpae
	LCNXDm/EPTCTpmAIfu83pushXQLvfbakX8ZXS3Sud6qYaedEjC3Svv3slLvJZa+aoWHcNnfYdqh
	PdQW3KI/ztytO8UGO2PGQDqg01iX3FcL93QxeNTuGIDprkjcAh6xAyiXchxTVuFDoINdodT8lui
	kZmgEGOdtq+vo2wAA2Z4R3NeUSGVZuUACPOjnUSFweZAoxgN6AksTXvpnLYIbnuzGig4CV5lD7N
	9NLddQ0eWnZDJxl075UGRJXzH0H8Ew7NdD2MFuEwwCBIds+xIQbh9172R8VQFHq3T5RG20H0Qbp
	soNC+zNBkX2uArdXLJZO5/FL+zc1ZnnjLFmhd15qRVU6kzwuBe3Rrwpe/7gdb1xPhjgJ5ZFA4yc
	JJcLuWj0jtvSJNw==
X-Received: by 2002:a05:7300:a943:b0:387:533f:71d7 with SMTP id 5a478bee46e88-38a72650fa7mr3292575eec.29.1797533326014;
        Thu, 17 Dec 2026 10:48:46 -0800 (PST)
Received: from localhost ([2a00:79e0:2e7c:8:7cf1:48c7:e438:8765])
        by smtp.gmail.com with UTF8SMTPSA id 5a478bee46e88-38a419cb72dsm24083878eec.8.2026.12.17.10.48.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 10:48:45 -0800 (PST)
Date: Thu, 17 Dec 2026 10:48:43 -0800
From: Brian Norris <briannorris@chromium.org>
To: Quan Sun <m202672221@hust.edu.cn>
Cc: linux-pm@vger.kernel.org, rafael@kernel.org, pavel@kernel.org,
	lenb@kernel.org, gregkh@linuxfoundation.org, dakr@kernel.org,
	johan@kernel.org, dianders@chromium.org, ulfh@kernel.org,
	Lei Guo <M202572300@hust.edu.cn>
Subject: Re: [PATCH] PM: runtime: Skip ->runtime_suspend() from the devm
 release action
Message-ID: <ayQuizILj9b0Az7j@google.com>
References: <20261217144228.3203975-1-m202672221@hust.edu.cn>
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
In-Reply-To: <20261217144228.3203975-1-m202672221@hust.edu.cn>

Hi Quan,

On Thu, Dec 17, 2026 at 10:42:28PM +0800, Quan Sun wrote:
> pm_runtime_disable_action() calls pm_runtime_dont_use_autosuspend() before
> pm_runtime_disable().

FWIW, this ordering is a bit odd; we don't really know whether a driver
enabled autosuspend before or after enabling RPM, so there's not one
answer that actually is Best. (This is another example of where runtime
PM is hard to use. A rough check says it's about 70%/30% whether drivers
do it before/after.)

I also believe this particular ordering was somewhat intentional, to
increase the chance that autosuspend-enabled devices would remove() in
the same state as they came in -- suspended.

i.e., its intentions were opposite of what you seem to want.

OTOH:

(a) that behavior is also not guaranteed (see 'echo on >
    /sys/.../power/control'), so the original intention is not
    guaranteed to be achieved; and

(b) commit d1706f9da9f4 ("PM: runtime: call
    pm_runtime_dont_use_autosuspend() on reinit()") kinda made this a
    bit redundant anyway.

So if we're doing anything like this, I'd say simply remove the
pm_runtime_dont_use_autosuspend() call now.

Side track: I still want to improve devm + pm_runtime to better achieve
the above principle -- that devices remove() in the same runtime PM
state that they probe()d in. But that needs to happen in different ways,
so it can actually be relied on.

https://lore.kernel.org/all/atLCo6LyUmepwg4r@google.com/

> Clearing use_autosuspend makes update_autosuspend()
> call rpm_idle(dev, RPM_AUTO), which synchronously runs rpm_suspend() and
> the driver's ->runtime_suspend() callback, because disable_depth is still
> zero at that point.
> 
> The action is a devres callback, so this happens inside
> devres_release_all(): remove_nodes() has already detached every devres
> node from dev->devres_head, and device_set_driver(dev, NULL) has not run
> yet.  Devres lookups fail from there, so a driver following the documented
> ->remove() pattern that touches a managed resource from ->runtime_suspend()
> gets NULL back.  sound/soc/codecs/wsa884x.c does exactly that:
> 
>   static int wsa884x_runtime_suspend(struct device *dev)
>   {
>           struct regmap *regmap = dev_get_regmap(dev, NULL);
> 
>           regcache_cache_only(regmap, true);
> 
> regcache_cache_only() then dereferences map->lock, and the driver oopses
> on every unbind of an idle device:
> 
>   KASAN: null-ptr-deref in range [0x90-0x97]
>   RIP: regcache_cache_only+0x2d/0x330
>     rpm_suspend+0x21d
>     rpm_idle+0x122
>     pm_runtime_disable_action+0x8a
>     release_nodes+0x9b
>     devres_release_all+0x100
>     device_unbind_cleanup+0x76

Yeah, so this all just points at driver bugs. You're relying on racing
against an autosuspend timer. Note that autosuspend delay is user-space
configurable. Even with your patch, there's a window between devres
remove_nodes() and pm_runtime_disable_action() in which runtime PM is
enabled and therefore may runtime_suspend(). (Or a variety of other ways
in which your device may runtime suspend/resume in this window.)

pm_runtime_dont_use_autosuspend() forcing a synchronous idle->suspend
simply exposes that race more deterministically.

IMO, it would be better to fix dev_get_regmap() to avoid relying on the
devres list, or else fix drivers to not call it post-remove(). For
sound/soc/codecs/wsa884x.c (and all other similar drivers, I think), you
already have the regmap in drvdata, so just use that.

Feel free to have my:

Signed-off-by: Brian Norris <briannorris@chromium.org>

if you want it.

--- a/sound/soc/codecs/wsa884x.c
+++ b/sound/soc/codecs/wsa884x.c
@@ -2137,7 +2137,8 @@ static int wsa884x_probe(struct sdw_slave *pdev,
 
 static int wsa884x_runtime_suspend(struct device *dev)
 {
-	struct regmap *regmap = dev_get_regmap(dev, NULL);
+	struct wsa884x_priv *wsa884x = dev_get_drvdata(dev);
+	struct regmap *regmap = wsa884x->regmap;
 
 	regcache_cache_only(regmap, true);
 	regcache_mark_dirty(regmap);
@@ -2147,7 +2148,8 @@ static int wsa884x_runtime_suspend(struct device *dev)
 
 static int wsa884x_runtime_resume(struct device *dev)
 {
-	struct regmap *regmap = dev_get_regmap(dev, NULL);
+	struct wsa884x_priv *wsa884x = dev_get_drvdata(dev);
+	struct regmap *regmap = wsa884x->regmap;
 	int ret;
 
 	regcache_cache_only(regmap, false);

> Call pm_runtime_disable() first.  With disable_depth already raised,
> rpm_check_suspend_allowed() makes rpm_idle() return -EACCES and the
> callback is skipped.  Clearing use_autosuspend afterwards still has the
> intended effect, because pm_runtime_reinit() later on will not re-arm the
> autosuspend timer.
> 
> Fixes: b4060db9251f ("PM: runtime: Have devm_pm_runtime_enable() handle pm_runtime_dont_use_autosuspend()")
> Reported-by: Lei Guo <M202572300@hust.edu.cn>
> Signed-off-by: Quan Sun <m202672221@hust.edu.cn>
> ---
>  drivers/base/power/runtime.c | 15 ++++++++++++++-
>  1 file changed, 14 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/base/power/runtime.c b/drivers/base/power/runtime.c
> index 344e0c437..6302cd11b 100644
> --- a/drivers/base/power/runtime.c
> +++ b/drivers/base/power/runtime.c
> @@ -1691,8 +1691,21 @@ EXPORT_SYMBOL_GPL(devm_pm_runtime_set_active_enabled);
>  
>  static void pm_runtime_disable_action(void *data)
>  {
> -	pm_runtime_dont_use_autosuspend(data);
> +	/*
> +	 * Raise disable_depth before clearing use_autosuspend.  The latter runs
> +	 * rpm_idle() -> rpm_suspend() synchronously when it drops the flag, and
> +	 * this action is called from devres_release_all(), where remove_nodes()
> +	 * has already detached every devres node.  A ->runtime_suspend()
> +	 * callback that looks up a managed resource from there, such as
> +	 * dev_get_regmap(), gets NULL back and dereferences it.
> +	 *
> +	 * With disable_depth already raised, rpm_check_suspend_allowed() makes
> +	 * rpm_idle() return -EACCES and the callback is skipped.  Clearing
> +	 * use_autosuspend still has the intended effect: pm_runtime_reinit()
> +	 * later on will not re-arm the autosuspend timer.
> +	 */
>  	pm_runtime_disable(data);
> +	pm_runtime_dont_use_autosuspend(data);
>  }
>  
>  /**
> 
> base-commit: 7161004595a766697526af856704f9cebad77ff6
> -- 
> 2.43.0
> 
> 
