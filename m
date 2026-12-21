Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797828127;
	b=gA7j4qh3TUyVpFVmbPlNVtPLgGUVBiSMPNlXTdih/KnXJcMoLJoEiIDFFNxzAC7qHIAC
	 3llSpFmeM3WbeKjW0IqVkAlk7eHrY6R7NZG9zXyAfBCtzrUD65TQkHTAX7esRkapXkoSS
	 qQbW47DZmdtPVG76/63LG0WnlJnUKfIm60z3wHx9A2rtd0XCB1geRuIS9dCwxd09Rz4tj
	 SXXkaYo025mogypYjZL4YGRSkZGyfqyk27ZL57JlaFwI+6T9GQdKIIFC51Oy6XXkphYxT
	 5qy1/Wq4JvrcN2JDqS5djIUYJyz4yMkNTm3V0Eqq/TQ2qugqlObyLImJ/dnxvfPO8Hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797828127;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=uyNymMUOnsqKxQ7wLTMQcYZEp0/pKpW4pY4e3+RXad8=;
	b=eUmE7z1HanSXt1WcO1v9z8I97JIeffAW2Fupq7b/norX/an9inFjQWlb5/qf4GpQaR3r
	 yNYYRCmLZx1Y5515iYfZgpKVtO0AAck2yTq3x+QXKCvmtxNx9/usE4WFmaBq+Ilwtm3o6
	 1nFAMi7/aA1plJdkcBdQL2aqQGmNvSfwRQfoGb8yKxR5kOYpGUfjVcJrK2winaRnTckAv
	 RnIcHnkxK5IffKwgeeY9c39g8R6ON1ZbAqnBuQbAmoa+49UU5+PPmAStScy++LJTFon9k
	 yquurDz+M0tdQkQjThQsloP4kYe+kd0iA+1vfzcCJzk7jaR8PaB42HW0mmYcF/iHkhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=qk5ACXbM;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61EAC606A31A
	for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 04:42:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61EAC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=qk5ACXbM
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38ac0618b8fso865214eec.1
        for <linux-pm@vger.kernel.org>; Sun, 20 Dec 2026 20:42:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797828126; x=1798432926; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uyNymMUOnsqKxQ7wLTMQcYZEp0/pKpW4pY4e3+RXad8=;
        b=qk5ACXbMN3331sNzXo1ii3KH6oI3rJbiswoGPnybbUnUdHscsoRW3Ph/wdDUUwW2PJ
         Wbn5uLOa6v0gUWlboNb/j1+9EheKmBrylCWCfM9adfb0SmT5BWqRbLGwPwNhs+IvPnY2
         G9biT+fe09lNalo6HzOBWTjYahLKnWydeQ1PEypBucN9hwu5v5br27LCajfi3TOd7jxo
         Y0W6l7Po+s+Kij7rw/6i2MjbO8ObA8nVycO2mQmTBGlcssaFbIkTwFH1FHSr0A+lE1ly
         HmmkhCtbPxvidU4xSgnIFmoxjWBJ8dIQunhzgrkBzH++QJQ/YhiBPmOLNxhV8gwguLm4
         ysOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797828126; x=1798432926;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uyNymMUOnsqKxQ7wLTMQcYZEp0/pKpW4pY4e3+RXad8=;
        b=AaZFvsw8IPFtLr3sbhz7fcQc/NMX6ODlcD8tgeYtmZkVxiDRUD3BYiTYo0P5TXfhhp
         8rWUvdwZuYbNGbf7pbbJRmCCG2MakmjslvfwiO9H8N8EFxQjt2KH0LhKzKv9G8zj84Bw
         nv/zYlkJGqq+N8TGKW5VQYhvmmZWFZJFC+bt0gpHcLywK2DYYNJ5hojvxyI2x5EoGtkf
         iF8oA86IN+rVWjK5gMA5xh7VWS4UowbHOIY7cfRF2EsP9KPQomAIP1g9X2o6kCHcTVfT
         sJQ5s9GVo3HQgy7ojTRHj8RgtfWnoUEJ62+gC0+vg6Xz7OIL6ivPXmNO+3HP4Ucuf5mK
         tQcw==
X-Forwarded-Encrypted: i=1; AL+hErEwVU9V6CDbz8XwS+RQqpVvixDG46gFfNjQaVpbF2HLh0TIuWuKlfsv+OPCKzRur4fs769aqLOqCA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFl+mVMcHt99Zos+Xu69trw4q+Fy01FCumGCtKOPKLt8l5I76N9
	pRQFsJeN9EaWuaYWkHbwsKQj3RB2GpMwLGXY3B6DG5R1w0fC7yGBLjyNaOb09u9qz3w=
X-Gm-Gg: AZFdTZeRdFSnqXSFqFIWi5BU9KC3/FhGp3dmRdBQ0Nx187+PUHY9OD1bzlx97HVzGyD
	0KLnc+V56D0N5xQi45jbJuRImIT+a6ivDUITlPgLvJysTTc8vMqKtnusWVi7dtKCMPYzHdl/kGV
	GUs9Ul54szKncyOIMPJtGFxHVhzt0k1n6bqawjx7jkNZiB5DITo1/26/8pjHZ64MW/ZU7fcckVP
	hM3ADYSbzyj7WPAIan02rrWG9QfAHlCfQfkIUNmaMpFFxDOO/we59Me+vMbi3KQt3Amj6YdaePR
	bDTk3J87/ST2vuq8DPqVBf5SMHCk1hvrAVC+hJPWpGXjWhS8BuF+J7vxkdVyjUOS4Mb3RgR8+oz
	st5MnFZ+Ak2107OCOk1N5M6T3uQONUXJk10+FqRQzrmj/Mq/RQ2ulK27QgEwLIbaJfViO1xnjar
	fd/VhSMSo4Wk7NLocsLf7j0HRq5BLiY639GXst+5Rw94tM0JWMzGiI1RtN4gzr+vRpfp/XEX+/B
	jSTlM0pg5X0CmVJhnXpb9yqGw7IWZLTPD33kMCK09dKvDK0ZDfEYzrCblS5c/Z3SNkjUvtBg61/
	Zw874QYd+0RUDwrv+4AC0K7SsZUVW+mO5aTDKfkHsOZlk+zolq/x
X-Received: by 2002:a05:7300:8193:b0:386:a8a1:9855 with SMTP id 5a478bee46e88-38a9ce9fb35mr8483181eec.1.1797828126245;
        Sun, 20 Dec 2026 20:42:06 -0800 (PST)
Received: from localhost ([122.172.87.76])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a363e7csm20728533eec.17.2026.12.20.20.42.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 20:42:05 -0800 (PST)
Date: Mon, 21 Dec 2026 10:12:03 +0530
From: Viresh Kumar <viresh.kumar@linaro.org>
To: Konrad Dybcio <konradybcio@kernel.org>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>,
	Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
	Matthias Kaehlcke <mka@chromium.org>,
	Leonard Crestez <cdleonard@gmail.com>,
	"Rafael J. Wysocki" <rafael.j.wysocki@intel.com>,
	linux-pm@vger.kernel.org,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Subject: Re: [PATCH] cpufreq: Assign separate lockdep classes to policy QoS
 notifiers
Message-ID: <ayiuG3rs0vik1MzP@vireshk-B250M-D3H>
References: <20261218-topic-cpufreq_devfreq_lockdep-v1-1-6cdb7864f2fd@oss.qualcomm.com>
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
In-Reply-To: <20261218-topic-cpufreq_devfreq_lockdep-v1-1-6cdb7864f2fd@oss.qualcomm.com>

On 18-12-26, 12:00, Konrad Dybcio wrote:
> From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> 
> freq_constraints_init() initializes both min_freq_notifiers and
> max_freq_notifiers via BLOCKING_INIT_NOTIFIER_HEAD(), which assigns the
> same static lockdep key to the rwsem of every struct freq_constraints
> instance.
> 
> As a result, lockdep conflates cpufreq's policy->constraints notifier
> rwsems (acquired under subsys_interface_register()'s subsys mutex during
> cpufreq_online()) with dev_pm_qos's qos->freq notifier rwsems used by
> devfreq devices (acquired around devfreq->lock in qos_notifier_call()).
> When a devfreq driver such as UFS also acquires locks under
> devfreq->lock that tie into cpu_hotplug_lock (e.g. &shost->scan_mutex ->
> &set->tag_list_lock -> blk_mq_cpuhp_lock -> cpu_hotplug_lock), lockdep
> reports a false-positive circular locking dependency:
> 
>   &devfreq->lock --> subsys mutex --> &(c->notifiers)->rwsem
> 
> Assign dedicated lock_class_key instances to
> policy->constraints.min_freq_notifiers.rwsem and
> policy->constraints.max_freq_notifiers.rwsem in cpufreq_policy_alloc()
> so that cpufreq policy QoS notifiers are tracked independently from
> dev_pm_qos frequency notifiers.
> 
> Fixes: 36a8015f89e4 ("PM / QoS: Restore DEV_PM_QOS_MIN/MAX_FREQUENCY")
> Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> ---
> This did indeed trigger a warn on a Qualcomm SC8280XP CRD device where
> UFS and GPU use devfreq.
> ---
>  drivers/cpufreq/cpufreq.c | 7 +++++++
>  1 file changed, 7 insertions(+)

Acked-by: Viresh Kumar <viresh.kumar@linaro.org>

-- 
viresh
