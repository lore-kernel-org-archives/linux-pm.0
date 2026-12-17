Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797489390;
	b=yn3XtDleP4qa0nub+wB4cSMX/tUE9ghXutMUPgwvtlO1TeL3jGh2dtOvrHHwzWuXOlG3
	 GgijyD5vWz9KGEsZCAdip+BHKeQ6XoSTkCWNj9cq/rC5R5qblFMW0LL912xtBk/VjdYeN
	 QDzOVJgoocRyF4NyNrDeTpJgDOh969/eA1AOiiiobFIKLIFaTPBWvHvCbQhevKIKM3ef0
	 LAyB0hMmHQdaPXKTkbbYrrwhTubpScjTBPXxYAnp64VchP+HNYM3Ogj8e4W3sO0EVkTx5
	 lCqPGn4AeAYa/cNbFIoAWjuWtlfE6++TaXORmK7kwhKsyX50205v4+1aCW7IRJf0cFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797489390;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=dqFaZ5ueql5AsSE/8EWhQLp25K7Sslnvwcq5pC+hXLA=;
	b=QKltpbvcf1sNytZGxGN/iKWC2/7IeBeqQdIUoH0Bpxp4nMH4t9DdfnqGvuogoHc5wuij
	 MHLR2EFrMYtu3pse5iFuytm0gh6BOpFbb5vO//pVueH2cFwbOV0UwGqgtK1qCxttM2LxI
	 CHrTbE3E718mS4GOlqALOweftvCUOmPUjcuH1511ENgpvgmlZI9spg5+2SifIP24gS/fF
	 vBCNKvumLcqxPaoscQnxqqQe28gHe7H+A16qv9KNNsrlsU3Sf9Hwm5TMChMReEMzOOlZu
	 14kV63su3dhkrW/0sksjgz06ojJMyc0uJFrjnnkL5Pdlf9WOYIaRmXpF8/M8a+UXSeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=mPshgPWG;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B958606A31D
	for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 06:36:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B958606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=mPshgPWG
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f533bc59c2so2642195ad.0
        for <linux-pm@vger.kernel.org>; Wed, 16 Dec 2026 22:36:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797489389; x=1798094189; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dqFaZ5ueql5AsSE/8EWhQLp25K7Sslnvwcq5pC+hXLA=;
        b=mPshgPWGwZbyjfsqp68Nwmeg3uWxtEe+kWSEc+DRsvG49xVoGOEep8U+rZ/AdojWHU
         CPMINIaa9lzUh2EtZpZmEOm5RBC+hgMz6LqHeqbtr5ahsAeY9BpH5+yK43YuYadaiFTQ
         EgeTYJRGUEkEZrcMiX2RQJvHUmBlpRo8GlPUYbWmYUCfihNN8+ReBmOsULKbfWKK6Lne
         kDhnuEA2ORh+qevbt34x7L4HX7BxmlMiDLCvxBSOo9A0zX83KFG9Evh0Q2ZDe2kqxD2+
         t1GU1IQ5p3uC1AzkHi1w+QMIYkeOccYV2eDIwc12dTjOVxTUI+CL5JtiSLVMAbdeyX1u
         rpnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797489389; x=1798094189;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dqFaZ5ueql5AsSE/8EWhQLp25K7Sslnvwcq5pC+hXLA=;
        b=ILACjAUnBt+ritHTzZtqX9iFM9Drua637VegjCE9WmgTaHOvMqTf5TSJ+XCbTOmGZs
         aidzrPWIDapmxLLP1nMX1bXkkaJ4nuajAETEy5lowZJX7fJkkTE2g/NUKR99PmyvvNck
         Xzmq5uv47nnuo10iXHFGcdZfb/b7OVIpAhCi2pdWXRofSHcr5KpG0w88XjdhWcsbzFgc
         WOIm49hCjxSyeiV50vH4+dfVBIfoCx/DnSQ2g2nEzTgRnQAsBwx0wnmMCAqyI9Cyorhc
         mb8fxeuk+Y15toJ8KeHY6bcQerUJal3mar2IQQLFg64rLDcjY6hhQ2Fv55cGXo1mHqz4
         3f4Q==
X-Forwarded-Encrypted: i=1; AL+hErEFyQmFbZ5uW55k92cVnfGtl7ykrB/m3KdAQQPstHt6zQBCD77k1dkAVVg/cMR28L+gySzXnWyCgQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGyPtKRAALq5TUxQqMkbR9ouXHuqrOZAGQwoFnzK4ih/y+aq/MB
	oxeEp//g9mYuEQv12pOVUo1naOA3rNlZXLQVBqy6prF4kSAdUQQ4pKMwbYzZEA8W0Ss=
X-Gm-Gg: AZFdTZdQjq/GLCHpuNsVEVYUvJ7RadOTvMzA7w6JRORZxN79MshcHaf+g8Mx/D3ABUq
	CmX8+lyCygKD2iZnrNBMpKaBVX8srvM4x0KIb8is7FSK5sBmNU7t6o3Ys7k2WeKMb6I6zJzCWxS
	UYHn9Irpu9uXeueqtzW3cuq41KZpGz+mXzr21RQmQAKFitNJH6+BJoQSnhlTomKbeg4iePOock1
	jmM/41JFwyy5ujmv9SRyHujlkLMzaXOfeBBnyebpsCVMdT08C8TZA1IN8QfQURF3JTMLrqo0+9v
	6QpuZZHN+zT/X2jH0CMKZvsCWr7KE+9clIIlXVsKQTdMalBRospgMOCxpM1cXaOIsmKxTPAVuvO
	JIVUiSpuj4Y7xBNFICOtZGCMtCaQjyf/uj8O8ZjvKwVtXYtlNukKABtwTlCqyD1fMKy/WWejqyl
	MP9lMGk9jafKewu1CPH9wD06uNPgWbiXwtZGtZ3Iuz+/p/FZodR4HAe33nbRYOvvM7SAI/uqOZv
	/vexlozQtpoMynQbTxPmOHT4Lfm1gMGZTrOKwf9SJWLuBSVBJzcEGMggDZ9VqCsSuq47awXbuv7
	ojiraJuX1Xzsiy8qxUVyeG5gWD2ykDxqsdzxhAT/+yDwttXBjl8=
X-Received: by 2002:a17:90a:e7cb:b0:3a4:ba6e:65c9 with SMTP id 98e67ed59e1d1-3b97001eb94mr588424a91.59.1797489388510;
        Wed, 16 Dec 2026 22:36:28 -0800 (PST)
Received: from localhost ([122.172.83.31])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79be2b51sm7325270b3a.28.2026.12.16.22.36.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 22:36:27 -0800 (PST)
Date: Thu, 17 Dec 2026 12:06:25 +0530
From: Viresh Kumar <viresh.kumar@linaro.org>
To: Ananthu C V <ananthu.cv@oss.qualcomm.com>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
	Pierre Gondois <pierre.gondois@arm.com>,
	Jie Zhan <zhanjie9@hisilicon.com>,
	Sudeep Holla <sudeep.holla@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
	"Rafael J. Wysocki" <rafael.j.wysocki@intel.com>,
	linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org,
	driver-core@lists.linux.dev, Oleg Keri <okerixx@gmail.com>,
	Felipe Infante de Castro <felipe.infante.de.castro@gmail.com>
Subject: Re: [PATCH v4 1/3] cpufreq: fix policy max not returning to
 non-boost freq on boost disable
Message-ID: <ayOC6RNMwOiQAXEE@vireshk-B250M-D3H>
References: <20261215-schedutil-boost-frequency-handling-v4-0-815d46bee40f@oss.qualcomm.com>
 <20261215-schedutil-boost-frequency-handling-v4-1-815d46bee40f@oss.qualcomm.com>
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
In-Reply-To: <20261215-schedutil-boost-frequency-handling-v4-1-815d46bee40f@oss.qualcomm.com>

Hi Ananthu,

On 15-12-26, 14:11, Ananthu C V wrote:
> diff --git a/drivers/cpufreq/cpufreq.c b/drivers/cpufreq/cpufreq.c
> index 48b2ccaa8c0b..80c3f6b8c3c9 100644
> --- a/drivers/cpufreq/cpufreq.c
> +++ b/drivers/cpufreq/cpufreq.c
> @@ -581,6 +581,7 @@ static ssize_t show_local_boost(struct cpufreq_policy *policy, char *buf)
>  
>  static int policy_set_boost(struct cpufreq_policy *policy, bool enable)
>  {
> +	unsigned int max_freq;
>  	int ret;
>  
>  	lockdep_assert_held_write(&policy->rwsem);
> @@ -596,7 +597,16 @@ static int policy_set_boost(struct cpufreq_policy *policy, bool enable)
>  		return ret;
>  	}
>  
> -	ret = freq_qos_update_request(&policy->boost_freq_req, policy->cpuinfo.max_freq);
> +	max_freq = policy->cpuinfo.max_freq;
> +
> +	if (policy->cpuinfo.max_boost_freq) {
> +		max_freq = max(policy->cpuinfo.max_base_freq,
> +			       policy->cpuinfo.max_boost_freq);
> +		if (!enable && policy->cpuinfo.max_base_freq)
> +			max_freq = policy->cpuinfo.max_base_freq;
> +	}
> +
> +	ret = freq_qos_update_request(&policy->boost_freq_req, max_freq);

I think I get the problem now. I think the problem is only related to
software boost, where cpufreq_boost_set_sw() is called.

What about this ?

diff --git a/drivers/cpufreq/cpufreq.c b/drivers/cpufreq/cpufreq.c
index 4332cb114070..40f0456d025b 100644
--- a/drivers/cpufreq/cpufreq.c
+++ b/drivers/cpufreq/cpufreq.c
@@ -2872,7 +2872,7 @@ int cpufreq_boost_set_sw(struct cpufreq_policy *policy, int state)
        if (!policy->freq_table)
                return -ENXIO;

-       ret = cpufreq_frequency_table_cpuinfo(policy);
+       ret = cpufreq_frequency_table_cpuinfo(policy, true);
        if (ret)
                pr_err("%s: Policy frequency update failed\n", __func__);

diff --git a/drivers/cpufreq/freq_table.c b/drivers/cpufreq/freq_table.c
index ea994647abc8..1ee30d3d7ddd 100644
--- a/drivers/cpufreq/freq_table.c
+++ b/drivers/cpufreq/freq_table.c
@@ -28,7 +28,7 @@ static bool policy_has_boost_freq(struct cpufreq_policy *policy)
        return false;
 }

-int cpufreq_frequency_table_cpuinfo(struct cpufreq_policy *policy)
+int cpufreq_frequency_table_cpuinfo(struct cpufreq_policy *policy, bool forced)
 {
        struct cpufreq_frequency_table *pos, *table = policy->freq_table;
        unsigned int min_freq = ~0;
@@ -54,7 +54,7 @@ int cpufreq_frequency_table_cpuinfo(struct cpufreq_policy *policy)
         * If the driver has set its own cpuinfo.max_freq above max_freq, leave
         * it as is.
         */
-       if (policy->cpuinfo.max_freq < max_freq)
+       if (!forced && policy->cpuinfo.max_freq < max_freq)
                policy->cpuinfo.max_freq = max_freq;

        if (min_freq == ~0)
@@ -351,7 +351,7 @@ int cpufreq_table_validate_and_sort(struct cpufreq_policy *policy)
                return 0;
        }

-       ret = cpufreq_frequency_table_cpuinfo(policy);
+       ret = cpufreq_frequency_table_cpuinfo(policy, false);
        if (ret)
                return ret;

diff --git a/include/linux/cpufreq.h b/include/linux/cpufreq.h
index be1eaa43aeb0..17beab6eac69 100644
--- a/include/linux/cpufreq.h
+++ b/include/linux/cpufreq.h
@@ -795,7 +795,7 @@ struct cpufreq_frequency_table {
                else


-int cpufreq_frequency_table_cpuinfo(struct cpufreq_policy *policy);
+int cpufreq_frequency_table_cpuinfo(struct cpufreq_policy *policy, bool forced);

 int cpufreq_frequency_table_verify(struct cpufreq_policy_data *policy);

-- 
viresh
