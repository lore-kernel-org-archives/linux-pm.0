Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797827599;
	b=X25pN5VJyKxatm/Cp5Uii3RmnYQ4pVWi5R5/MwL1aCld9q0Hr6XHIwdRQwSPWEEjq/+o
	 T1TAhZO9i/HOn+eDPi91+Y95XSgshTp18/KngE0iRf9tHsK7Cp+8Thl9X91rvNdwt0XuW
	 OerZ6rZBRnXEISW/oIWJqVcCtYepl7CqReXHsyHsF54ZexNh8A9CCPjvCjOT3zbKKPEMk
	 pnilbmQkiWfJpcVyMXXE1uIUrs3/jVqA3p2ANXOSsyOLV6Fpn7dmCbPIrUtwdBDmOV29G
	 aGN8q58BL4aY6YXBNBnDqCcUsK8pP7NrtPHx6xhR8xPso1/Mq1i6IAh5sfQxrRkp/bQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797827599;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=LNtDw0tjh2hUbrkpLQ1vd4FNXLytUQD2jA7T56rad1Y=;
	b=kWPpWaErHb/yoLrAhM1fmyoFhe6hvIBCtaqhlldI+cI+qwhltV7mM5Mbp86DMmeMuh8Q
	 odesDCsJda+jehyLqx4T12UJu0i4JhmL44fe1pNu1dOikM5LD1SiXwJ698kBq974fsRgi
	 aIeeTS8Pih9DUPNVG+HXFsxsHiHEm54PKmppbSiw42MRX/RbliCQtyXY1K3IOIFLXfnJ6
	 BFYogqStGElNfE44m1Jzs5LbLO/dlw3uQQ3aq1jrpFbc8iQS1Nnm6j5fBz4JjKZr86peR
	 ukQiMBhDB1sRRNrPFvQ79qk0v16+FI3UxvqiS/hg2bXfhc8g9WstzHqz+kidOrPCcOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=aWa8xgzj;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6A6E606A31A
	for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 04:33:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6A6E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=aWa8xgzj
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38aad6102a7so932891eec.1
        for <linux-pm@vger.kernel.org>; Sun, 20 Dec 2026 20:33:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797827598; x=1798432398; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LNtDw0tjh2hUbrkpLQ1vd4FNXLytUQD2jA7T56rad1Y=;
        b=aWa8xgzjSmvvyZG4OCw3+IhW8VckjdQ72H1YdivodCsaba7OJ4IbkyZdNs264Ds88k
         x/d1gNxUiN2v1mNLJmmoO9aP7j9jkSqyOstJTcuw/WlfP2KCwU9EzAxyHYxZWC3y9xv0
         lXjGv8/stxzUsabq8+tqWqP71PSXZqzUokIbyCmXbMYeiRcMFV3isBfk2SL1Ifoj7vk1
         My6UmYmBg9QQ8d3jqW8+dDi9+CxycUr8snW7MH1O0/HHIo9aU7AnfNDf+TwCb7IO4BQU
         H3fjUB5Z5FM5ovyNfnbC6I17iQtV3ErNbAUNgwdLD4ytDY2vU5dznEFP/PWdQ5TKZpvb
         PGNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797827598; x=1798432398;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LNtDw0tjh2hUbrkpLQ1vd4FNXLytUQD2jA7T56rad1Y=;
        b=Hld2QHq7+noSfkwXg5Bb9MhMJxMyi13sDoicQ8gOpO69PL+i2ieSkPFxldDGnn8rJ2
         UK2nMVHr8gaaecqsK+ulzG57PkynbUuoZ65tEfmy6wRjJgeaZYg4qVX7OCTLPPOc2wPD
         bDbfYHyvYNNrxKCVVvZrRrDzhRXgEIRXcfuT/Iimm731WIQwRgZ01oilUboI/9b6psor
         8Sdi+SROtkPPUeDKJtZcCctRsNoEA1cGbTPIihhkbSR5OcGDjG3om9NUTjo4+IjkwKWQ
         BhSnIKWcp29DZbi/KsGSS5QUOq0k38Cec26PI+ZskVGPeYQKNAPTo28tmtDVz/hRoU0T
         c6vA==
X-Forwarded-Encrypted: i=1; AL+hErEbIsiEcSpHDLJKvqLwiCp35DfO2dpUgvrQOlLC3oYSKfhU8pptw+kFUEwC/3MzkvkQucQ3EoMrAg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHh+Ee/uuUDHMrrL3njF6Mzhro0GZYe+BP0gNjpHgdWcPayYLjM
	veUguTG2tYWSIo8YWypkRk/IWyuALz4By1y1L1uN9vsBWAkBN7t1dNtacHkT1ownrsIQINLmE/V
	b2sm2sx0=
X-Gm-Gg: AZFdTZetwMoUjR3qNf069W0dMSbVcx5BBQJmAjT33+/EFJIqfbuGIyVgCeb5GXJjhNK
	Zbin/gLVLpxaWaherdU+jML1iQGqIYsBHgjgc0ToTgNiscjnxwsasGq9MOIULtwXMs64iw5dxqo
	L2K8LCSphKTNtSApLF+84C1vZ+4jS7pxvyLXW3DmiHHXQsCOICDlzNIqNncOucrcsGGo9FtRagZ
	lHOANoekMLob0nERte/4SvDRVjqLmrY4kKsyVyFOOIBWtDOd0Q5KG9TjXrac4o9pkXDY3FBCRsB
	pFuXW0lP7pPgGexbv5H6TwYHpIhoaQIx6cnfOsQJc519y819EH2W4Pc/ugN+wKByJmaw0V7WbY1
	iREk3H0MhPwIaoeCLvYcBoinIgS46CgC0sUQOF+dLn+0v+hzT0mGd4cJ1BjBfYP6dFM39W2enaB
	39Jb/hM9rVvi05aIqejzEOMeeunyq2CaR85Mdgtb3GDuCtWtkEyVao1Zst2S0EMA8lbyzG/CCLI
	t6678boIv3H8OS1pfgEEX3ONRoLil4RJecnd4xNhRZEQnppsrQHD2QBfFRQiBGyfYtBkcJ1Sp93
	0C6G7xtR/KBPOxIeSmm1ue4/Vr8VlDTuFYxRYDfpskC9nVaxX4Q=
X-Received: by 2002:a05:7022:2527:b0:1b2:459d:331f with SMTP id a92af1059eb24-1c074711873mr12262755c88.16.1797827597563;
        Sun, 20 Dec 2026 20:33:17 -0800 (PST)
Received: from localhost ([122.172.87.76])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c153320c87sm21447100c88.0.2026.12.20.20.33.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 20:33:16 -0800 (PST)
Date: Mon, 21 Dec 2026 10:03:13 +0530
From: Viresh Kumar <viresh.kumar@linaro.org>
To: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
Cc: "Rafael J . Wysocki" <rafael@kernel.org>, linux-pm@vger.kernel.org
Subject: Re: [PATCH] cpufreq: Restore cpuinfo when set_boost fails
Message-ID: <ayisCct6Ff6d_-fm@vireshk-B250M-D3H>
References: <20261218144808.2655706-1-jiangtianfeng@linux.alibaba.com>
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
In-Reply-To: <20261218144808.2655706-1-jiangtianfeng@linux.alibaba.com>

On 18-12-26, 22:48, Jiangtian Feng wrote:
> diff --git a/drivers/cpufreq/cpufreq.c b/drivers/cpufreq/cpufreq.c
> index 48b2ccaa8c0b..038d4f372c97 100644
> --- a/drivers/cpufreq/cpufreq.c
> +++ b/drivers/cpufreq/cpufreq.c
> @@ -581,6 +581,7 @@ static ssize_t show_local_boost(struct cpufreq_policy *policy, char *buf)
>  
>  static int policy_set_boost(struct cpufreq_policy *policy, bool enable)
>  {
> +	struct cpufreq_cpuinfo saved_cpuinfo;

I would initialize it with policy->cpuinfo right here.

>  	int ret;
>  
>  	lockdep_assert_held_write(&policy->rwsem);
> @@ -588,18 +589,27 @@ static int policy_set_boost(struct cpufreq_policy *policy, bool enable)
>  	if (policy->boost_enabled == enable)
>  		return 0;
>  
> +	saved_cpuinfo = policy->cpuinfo;
>  	policy->boost_enabled = enable;
>  
>  	ret = cpufreq_driver->set_boost(policy, enable);
>  	if (ret) {
>  		policy->boost_enabled = !policy->boost_enabled;
> +		policy->cpuinfo = saved_cpuinfo;
>  		return ret;
>  	}
>  
>  	ret = freq_qos_update_request(&policy->boost_freq_req, policy->cpuinfo.max_freq);
>  	if (ret < 0) {
> +		int restore_ret;
> +
>  		policy->boost_enabled = !policy->boost_enabled;
> -		cpufreq_driver->set_boost(policy, policy->boost_enabled);
> +		restore_ret = cpufreq_driver->set_boost(policy,
> +						       policy->boost_enabled);
> +		if (restore_ret)
> +			pr_err("%s: Failed to restore BOOST for CPU%d after QoS error: %d\n",
> +			       __func__, policy->cpu, restore_ret);
> +		policy->cpuinfo = saved_cpuinfo;
>  		return ret;
>  	}

Acked-by: Viresh Kumar <viresh.kumar@linaro.org>

-- 
viresh
