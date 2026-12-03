Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796295222;
	b=A39HbA4sOS7z7A0om5yVwkdhiPyvFIy5+poJANdFTAaHmUF7X36eIG4WdQX8EDL5WlIo
	 fqIH5czgSD7DHiO1mPDYOd4YdZb95bRG3gEg02TYfGi/gkdFnLIdBTDMgmtXIyA55XaAd
	 0N8ZhYWXHVx14YLW8Qhpwok4kgJ6BEgq6DPOw+RHaUQbziA7hGXDueLZQzuJnZ0ThbLvK
	 XGEIk1+0b4j1PiMa4+bdeA0e+bE7empZejbIhnEBQW6/kCgFm956njCHIJfZbfcK2D8TR
	 uDTeh08N1f6IayXC5RgNdkRdJhQt7tQxbv/nsswrupmxUN8dtjakBhsf5LqSxzlQd7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796295222;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=e5Puiokyf9kESS5YbFlCFsEkM7YjBjNT0Cm/4Ki7Wic=;
	b=jg1VJAqEEtEJ/28FwL1eqye6OQKhzUYEp5g1WNHgwJE7AYjisz+QaVxo/Nb08TPI67OL
	 W1hIqfDs+CJDRlC+keOWAYzzCWNYWbrHyrt/zb2o4kX3Nt8cW/+6nU2kdeiwKt5xDB1J6
	 3akoow1cWo6Azvqooy4GULI/0/C1f6Fw9MUfQDP5G/0nn8woxljnO0qMGamVUgiWvmPvX
	 4CArV32iFGfBZwPsUe48o1cxoKL9tEZBotFCv97CKRlsk5Y3OEk8cBjCj/Kq/WvW1sp8C
	 o5tkytp5nlpS7f4lSqUKEAK6Wb4/BFZ7DCt7QMC/vDCPRXBd7vDlDqAybzbUcFcbxLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=E7sxWDdO;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03FE1606A686
	for <linux-pm@vger.kernel.org>; Thu,  3 Dec 2026 10:53:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03FE1606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=E7sxWDdO
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-3282db206d3so2552812eec.0
        for <linux-pm@vger.kernel.org>; Thu, 03 Dec 2026 02:53:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796295221; x=1796900021; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=e5Puiokyf9kESS5YbFlCFsEkM7YjBjNT0Cm/4Ki7Wic=;
        b=E7sxWDdOih5YZ+pDTR+25T0UxxBshiX4YNpPCk+Ns7/7NEpczNq9qYbdqlixyW7hDJ
         2xZor2bLaKh/jrQyOi8f55/NR4kkpqEXK7rNpW0tlMF36Nf993EfIcgwrWNl++zZIq4Z
         HhSpxDKLODf2lflzXeVTMfNHdvm7Qwg/9q+WDf0oAPEIkg58vJ9Ms2cXQEARE8YHIzZT
         xf+ftCkcDXl+5S56IyRTPPiAG8YeVZ9Y/wxkZz0N51ws0fNYgFXOjmQtdJnu1rZo6acj
         5wmwt5m64Qu15a9CYM4nj+PiGLWC6IGCP1hJpf1HZAZTyeE7hCIpRqjs+Jce6FFFhcRN
         tdQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796295221; x=1796900021;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e5Puiokyf9kESS5YbFlCFsEkM7YjBjNT0Cm/4Ki7Wic=;
        b=YDOqPfsJIRSXBFZ9xmgPa9clhoaNCT0wPpQpk2dj/G1iXUMF8KkOyGZAbgVhibg/2S
         jtKvFDkhH3IRGxkaBG2Cz7tTFBKcapwOFxthyX8klEFJ32elAS6JBIy4hnGZ2O3qj5sK
         8Z8XdayE+ZgzBOwZXXYFIiPh4i5Y4P4lVSCTP4Z+0WeoYtqXRAwVtRphMIGbtrj1GE/a
         8ykQEYGYi60hMRswZSym7ciceYZ0I/F4Z1P2F4Z5HQC/A2oI04goVjoyw66VHQRClh0k
         N8TKIczDtltjex7xEsukVqyncxJqgCYlocqOIOviTx+4HSN7AyYwC50TYHMaF7z6lK+c
         YbkA==
X-Forwarded-Encrypted: i=1; AL+hErHN409zVTBMCM/uLsriL+5j+t8yVFmzZ5nmy6u1MOwbtjQiEC+62ZM4Cu8opCVcj/BDl6tCytsL0Q==@vger.kernel.org
X-Gm-Message-State: APuU4Z+OytNPa3WRhabYCKI1WYnwCvbnSi+HuGFATblR8y+pc7tIsxeB
	MwJ0C+I6GJmuxQ5Jw7xYLIkrEPQ/TX7P0c8AWFsLpibPLs+FiAABRnHlKtXoRqQazbc=
X-Gm-Gg: AZFdTZfsvXRlUFrHsC1C5eRlwzwlA/DkkYZPgmQ8QD70Bhxd7thDZ/VL4YB7fWDByZF
	AmUup7YRf+QWIsRxUtHpIjeLVpG2bVfR7jNhGhABcN3atJA2jckXUwDYTn2ZB/7ecQh9b6+KHaa
	+irDB4+Jt4yQCPp1AF2GZeZo7k5arrx9tU8IzMFwb98IHeTULQ8YN1o92dmWU1MBqr9abzp36oq
	0mazlw44oPzkyKUZzV9sY0puMOl5+DJxKX6XJmlY0vAe1F5Z2xYq1nCyDTy4bGE3kMICgC0T0Is
	25aLLPzx9s6kXsLUAjp1pigkDC0sc5toJNFZUSKOT4tNn+ktIF2uyN0HR+QLK5uNwZQxTr5QQLp
	sWtkZofyxypRvDb5ilTfnBEWKiadDj6osAnMqMk5dzcusCp8emhYa2QBMBiE3sWizfH8TwRTjC7
	kOJrsPZWJ3vR4wJBR8Ot6va8jXBs2DMLBaekj+GwwuetEoBzfzSwrANGtoKoTu6X7Yina7jjtFM
	+BT68EOU4mGpfnvZpuu48NQqK7Xmr8VVa+g579AVGaM+YgLl3t6Rqt9J0mRIdKbA8D+sB8eygpn
	ws59oHzyJMkMmCynGcyDD6k9nqJa
X-Received: by 2002:a05:7301:18aa:b0:386:a0cc:b97d with SMTP id 5a478bee46e88-386a0ccbd2fmr37793874eec.4.1796295220839;
        Thu, 03 Dec 2026 02:53:40 -0800 (PST)
Received: from localhost ([122.172.83.31])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386992b404bsm110345382eec.1.2026.12.03.02.53.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 02:53:40 -0800 (PST)
Date: Thu, 3 Dec 2026 16:23:37 +0530
From: Viresh Kumar <viresh.kumar@linaro.org>
To: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
Cc: rafael@kernel.org, linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org, zhongqiu.han@oss.qualcomm.com,
	christian.loehle@arm.com, ananthu.cv@oss.qualcomm.com,
	pierre.gondois@arm.com, zhangpengjie2@huawei.com,
	zhenglifeng1@huawei.com, zhanjie9@hisilicon.com
Subject: Re: [PATCH 2/2] cpufreq: Keep global boost enabled after partial
 enable
Message-ID: <axFKMdliDVkbXG6b@vireshk-B250M-D3H>
References: <20261201023001.1131130-1-jiangtianfeng@linux.alibaba.com>
 <20261201023001.1131130-3-jiangtianfeng@linux.alibaba.com>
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
In-Reply-To: <20261201023001.1131130-3-jiangtianfeng@linux.alibaba.com>

On 01-12-26, 10:30, Jiangtian Feng wrote:
> +++ b/drivers/cpufreq/cpufreq.c
> @@ -2887,6 +2887,7 @@ static int cpufreq_boost_trigger_state(int state)
>  	struct cpufreq_policy *policy;
>  	unsigned long flags;
>  	bool boost_enabled;
> +	bool policy_success = false;

I would rather name this differently.

bool restore = !state;

>  	int ret = 0;
>  
>  	guard(mutex)(&cpufreq_boost_mutex);
> @@ -2911,6 +2912,8 @@ static int cpufreq_boost_trigger_state(int state)
>  		ret = policy_set_boost(policy, state);
>  		if (unlikely(ret))
>  			break;
> +
> +		policy_success = true;

restore = false;

>  	}
>  
>  	cpus_read_unlock();
> @@ -2918,9 +2921,12 @@ static int cpufreq_boost_trigger_state(int state)
>  	if (likely(!ret))
>  		return 0;
>  
> -	write_lock_irqsave(&cpufreq_driver_lock, flags);
> -	cpufreq_driver->boost_enabled = boost_enabled;
> -	write_unlock_irqrestore(&cpufreq_driver_lock, flags);
> +	/* On failure, restore old state unless partial enable needs local repair. */
> +	if (!state || !policy_success) {

if (restore) {

> +		write_lock_irqsave(&cpufreq_driver_lock, flags);
> +		cpufreq_driver->boost_enabled = boost_enabled;
> +		write_unlock_irqrestore(&cpufreq_driver_lock, flags);
> +	}
>  
>  	pr_err("%s: Cannot %s BOOST\n",
>  	       __func__, str_enable_disable(state));

-- 
viresh
