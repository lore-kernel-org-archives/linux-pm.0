Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588197;
	b=aUP+VKyIvwvujhfuKodLfRD1jAn0ix/f1vUzwW4YLRp9AMUPpsWwaZ4PhI8ipNy+h94r
	 Upthj5+29e9oBthsRm4fTphBzjflWnYK1iJpXsT8QD2vLAluvM01FDY/cKDZ9jy7TGe0l
	 6WPCQCa5ViZHQgzGX+KJxzGEmo3F3yyNM07xm0M1Onxf+4VPezghKb/YciRPEMzynuJAx
	 jPopA1eFNmrezZuCfKzcwARi36f1fijVAVFWhCWPHV4EFEzTMulStmUpUjeVSLDjwuL7r
	 sgrDCCkdmm0JF31W2FmxgRM09FB20lW8SFzGDUR49tfbs/dDa9/aAtVa0lt3BpUUxDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588197;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=qwnbec4KoK3eOax7NrQgeMhWzVSl47KlkKBN2I6NGF4=;
	b=qGm1c9VAk8wO6PGnKmmI3C+KURmXkInV5VAY42EstzrsrZQyg3OAZebeaG2R90RMoGE4
	 9nSdUrGJ1talNnaUIRnguN+oQRcowgj2N4J+x95gV58eyoaTepg8vsrcJZ9GCHd5QFC8+
	 GRhq27Bi2fRtdY7JPe4NnP8P9WgSr2Yax3a3SEBBO43jGNNyk6UiEVynI/NJKBC7Jc3PJ
	 bbLbdAwuOiqev8BcSDbQPmAQm4f1M+/3/yuOGUQbDJmeC8pV0Esbz7jggRL1QixEEUQhv
	 K2D/gBvJOUakXVAIYQAvmbeKcQLy9pFLQqZEJChoM0YzkilLab2RIEK20HkjPPb6HXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="frnQ2g/v";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CmQ6sZRa;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 454B2606A32E
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 10:03:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 454B2606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=frnQ2g/v;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CmQ6sZRa
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QeqX3767992
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 10:03:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=qwnbec4KoK3eOax7NrQgeMhW
	zVSl47KlkKBN2I6NGF4=; b=frnQ2g/vxIVu65jTAT5Qc5fT/hgt7jS0DYZFZyeC
	dYiF5wxNbhlLC2xJZAG0amgZ3DJhWsUwqQNkrasymPxMykiomPQWhFCtPq3n+MNw
	PJjglBGYrdD2G7PX5nUyusemUaQZJCvtsWV8X2QJxYbkNf5ZLiawAY1r/DZfMVt8
	nLizoAn2NOCNWR7WhMuWCnZ00yFIT+ihmiAe3nJ76mo152yx2wlxVsLhnb7jM/ve
	njVpuwAZK0+MRaheCNYfh/XH1LYOc+9BNeV8IYMFY/OWQKfkutBJyI8vCdskzBSG
	+Kmx6fFBPpKvXiJnkCmliiV5Kii+xzd9OHh+zeFCY4av9A==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmj90v6g0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 10:03:15 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e3b16ae735so1334533b3a.3
        for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 02:03:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797588194; x=1798192994; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qwnbec4KoK3eOax7NrQgeMhWzVSl47KlkKBN2I6NGF4=;
        b=CmQ6sZRazUMuhn8EFSEtew4Uyp+Wc66FlSgWMPH5TWR3PQp8O7X8d1KbdJy84x2m/M
         hA35xYErmyeVn3VEmQ95iV2Snh1YOa3hF8ZB3MDsehlqlCfATLMofIQ8PS7DKmIHFMKg
         k2uiAdGFWINeUBZjMYnJlriotkucqRL9skR++iuJ0NlmzoBFMpf3Bst1JQa62UqKdjo0
         B9EvF0u23vkj+oHNorUgkifr9EjaaicNMR1lozqw7/xE62E5w8MzC07QNVKO9xtdOreF
         zVha7zOPA50JnGMU8B4ePVys2dWDeRdfh6SQmZPOt+jeYRbxnjXdedLIceMv9ToRUVOp
         LrHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588194; x=1798192994;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qwnbec4KoK3eOax7NrQgeMhWzVSl47KlkKBN2I6NGF4=;
        b=q1RLUQ/o1e1a2WqGB3fMY8Ila6q+fWIxO65hstLYNIcgrPcL7rcTJOf4YWYuMB0YVJ
         revxbxbYXHJw2c15qIB8OUfMWe6IeYZrgiECMEFEXgecsKDU20b8p5l9twXa+4qS9/df
         WCsDm7jHo1KGirvtKOAnqZqwIyw4Mglgyt0yaN6tlmRthe6Twshn4leH44U7DezaOVVa
         1cg9wrqdWy33ilze36Jv2Hp8Ce69m2hl897xOa2qgTPHoSF7mtbSe/uTYkxQcxduHhi/
         Cp847Y67pTpJWOvpglss9qMAK6kfDVW4soEnvdp7TcRF4lnbExv6oB/LUjzAfV6NjPBn
         BIjQ==
X-Forwarded-Encrypted: i=1; AL+hErE9DvAhR5GtQVt9eTUlKf4nR/njxoJTu5QiGtPXi+Ns0e/yzZPMXAmlwUCyJOqAYvUSapCUjGm0hQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uH1vA+fuS1qc7a6BuZ76bSdmVcqmxN7nbpz30tHR2LBI77PhBYn
	t3UkRYArOBGKBkCZwKo1ZxcYJ7/ko21L4Ax61WebZ0FqMIuq5fkgjWMfpO4xUwmdw5vK7jei3We
	gBin6a8AYRp+35gB1mnZMpuKuShyY4qBoldKowfSLkJkU34z55WF+QhoHLoxpdw==
X-Gm-Gg: AZFdTZeQBwgyTuLq65YDL38BNcb+CI/4k1KbZpQBe5lZkxLkOZ6lvDMN/7e4A8xbol/
	14szvZ3vRDG/UChbYRiMzpoCo+HVLLi5tH+lGhEEOAYItQZlpDKCZO0OrJF+YHhZUV2J/zztvOI
	JzI0p281I0/2+eA9rI2C1XGeeWje7brKMCCwCOBkuZRcSWOFcheCblPnov+h4GOxd5BTUxiZh8X
	yl3ouKGc4qs+PTQhiOhzjoMtKON+8SaV2eSRJbaOxKovspRVdIC2OHvgpjzsK1EsJEt0CelPKpJ
	8UEsB9yT+uPkxUMKTCviijZmGFgpla/Ii2g6U7ee7DlVZIP7QVQVwElkQj+0vn6wzpcvy/XreUR
	4fC2cFiMEf7/m6+TRzZguePcuFanV5vRUiO+h5D8hV1xww1unLftTLX4WYGbtuwzaTRpwPniCHA
	kYhZHJqxOWdaMyQrGNEuZUDCA2qB3uNsRh3HB+6coYJ8fHYvQmCwuPzmwTGSR2YdH+WzApelecL
	g==
X-Received: by 2002:a05:6a00:98a:b0:8e1:cbec:c9d0 with SMTP id d2e1a72fcca58-8f210f11d0fmr3197219b3a.42.1797588194433;
        Fri, 18 Dec 2026 02:03:14 -0800 (PST)
X-Received: by 2002:a05:6a00:98a:b0:8e1:cbec:c9d0 with SMTP id d2e1a72fcca58-8f210f11d0fmr3197160b3a.42.1797588193834;
        Fri, 18 Dec 2026 02:03:13 -0800 (PST)
Received: from hu-anancv-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7608c0b2sm10280502b3a.4.2026.12.18.02.03.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:03:13 -0800 (PST)
Date: Fri, 18 Dec 2026 15:33:07 +0530
From: Ananthu C V <ananthu.cv@oss.qualcomm.com>
To: Viresh Kumar <viresh.kumar@linaro.org>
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
Message-ID: <ayUE2z1t8bXOmmRQ@hu-anancv-blr.qualcomm.com>
References: <20261215-schedutil-boost-frequency-handling-v4-0-815d46bee40f@oss.qualcomm.com>
 <20261215-schedutil-boost-frequency-handling-v4-1-815d46bee40f@oss.qualcomm.com>
 <ayOC6RNMwOiQAXEE@vireshk-B250M-D3H>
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
In-Reply-To: <ayOC6RNMwOiQAXEE@vireshk-B250M-D3H>
X-Proofpoint-ORIG-GUID: 5UJT7BVVGMNxsIV0wLAXQCRLFqDGzSCl
X-Proofpoint-GUID: 5UJT7BVVGMNxsIV0wLAXQCRLFqDGzSCl
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfXzZsoH8xf+dii
 sgi/CTUABp/kzvzIgeDkEsQB3yJ9cOMByHIka5oImjxyn6xccRo/uNhdDqetdRSYlPyLr6wAJMc
 mTHuIZTrW+CqqLXL8PPKgUd+0l3hUJsNA4+i4mAEEdNIGdQSx1DLsAH426RCPmK44VAR7dven8R
 0utEtbHTQZ1RskF49QmpI0XnzjUO2JBleGIXoAHMx1SzEo23ObALRQgb66Nxe5lNstDDXbBlUse
 UnMIPD1rni+7CSyq3FQJKqzgyhsmNE/R/DwbUTwMupCjK+Q4//bujIRRDU2wOCpAxCdtWGCbm0W
 3dslM3nIzXjX5gVVXZ/FfGlRV9BiVGLNvkClYAF3Dq8LR+sylm8dhvEYpdsV2VJFO2td4EPvnIr
 eO2k+fOU8MYdiACLIZiB75RJFoklJpV7PiP7wVV/F5/d4MBSyaAfzA1VH++ATgWd4mQZZCtA0+j
 2nbweWZs9F97xb6bLRQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX4plrU/7jp0Ek
 ot9WkFKJFbzbfqpNzvn6Lc4Uxh4xEpynybPxe9xIKHsmY4qzGE+Z3nIAG4gHUgD+Hg3wBSAZE+1
 3gv1wM4p4Bk3axFWLJLtwIwTQP/sqto=
X-Authority-Analysis: v=2.4 cv=HpzjiETS c=1 sm=1 tr=0 ts=6b2504e3 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=8MUfo8Or5xbBY2s0UGoA:9 a=CjuIK1q_8ugA:10 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 phishscore=0
 lowpriorityscore=0 suspectscore=0 spamscore=0 malwarescore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180039

Hi Viresh,

On Thu, Dec 17, 2026 at 12:06:25PM +0530, Viresh Kumar wrote:
> Hi Ananthu,
> 
> On 15-12-26, 14:11, Ananthu C V wrote:
> > diff --git a/drivers/cpufreq/cpufreq.c b/drivers/cpufreq/cpufreq.c
> > index 48b2ccaa8c0b..80c3f6b8c3c9 100644
> > --- a/drivers/cpufreq/cpufreq.c
> > +++ b/drivers/cpufreq/cpufreq.c
> > @@ -581,6 +581,7 @@ static ssize_t show_local_boost(struct cpufreq_policy *policy, char *buf)
> >  
> >  static int policy_set_boost(struct cpufreq_policy *policy, bool enable)
> >  {
> > +	unsigned int max_freq;
> >  	int ret;
> >  
> >  	lockdep_assert_held_write(&policy->rwsem);
> > @@ -596,7 +597,16 @@ static int policy_set_boost(struct cpufreq_policy *policy, bool enable)
> >  		return ret;
> >  	}
> >  
> > -	ret = freq_qos_update_request(&policy->boost_freq_req, policy->cpuinfo.max_freq);
> > +	max_freq = policy->cpuinfo.max_freq;
> > +
> > +	if (policy->cpuinfo.max_boost_freq) {
> > +		max_freq = max(policy->cpuinfo.max_base_freq,
> > +			       policy->cpuinfo.max_boost_freq);
> > +		if (!enable && policy->cpuinfo.max_base_freq)
> > +			max_freq = policy->cpuinfo.max_base_freq;
> > +	}
> > +
> > +	ret = freq_qos_update_request(&policy->boost_freq_req, max_freq);
> 
> I think I get the problem now. I think the problem is only related to
> software boost, where cpufreq_boost_set_sw() is called.

You are correct about that. This particular set of changes at least would only be
affecting those cases.

> What about this ?
> 
> diff --git a/drivers/cpufreq/cpufreq.c b/drivers/cpufreq/cpufreq.c
> index 4332cb114070..40f0456d025b 100644
> --- a/drivers/cpufreq/cpufreq.c
> +++ b/drivers/cpufreq/cpufreq.c
> @@ -2872,7 +2872,7 @@ int cpufreq_boost_set_sw(struct cpufreq_policy *policy, int state)
>         if (!policy->freq_table)
>                 return -ENXIO;
> 
> -       ret = cpufreq_frequency_table_cpuinfo(policy);
> +       ret = cpufreq_frequency_table_cpuinfo(policy, true);
>         if (ret)
>                 pr_err("%s: Policy frequency update failed\n", __func__);
> 
> diff --git a/drivers/cpufreq/freq_table.c b/drivers/cpufreq/freq_table.c
> index ea994647abc8..1ee30d3d7ddd 100644
> --- a/drivers/cpufreq/freq_table.c
> +++ b/drivers/cpufreq/freq_table.c
> @@ -28,7 +28,7 @@ static bool policy_has_boost_freq(struct cpufreq_policy *policy)
>         return false;
>  }
> 
> -int cpufreq_frequency_table_cpuinfo(struct cpufreq_policy *policy)
> +int cpufreq_frequency_table_cpuinfo(struct cpufreq_policy *policy, bool forced)
>  {
>         struct cpufreq_frequency_table *pos, *table = policy->freq_table;
>         unsigned int min_freq = ~0;
> @@ -54,7 +54,7 @@ int cpufreq_frequency_table_cpuinfo(struct cpufreq_policy *policy)
>          * If the driver has set its own cpuinfo.max_freq above max_freq, leave
>          * it as is.
>          */
> -       if (policy->cpuinfo.max_freq < max_freq)
> +       if (!forced && policy->cpuinfo.max_freq < max_freq)
>                 policy->cpuinfo.max_freq = max_freq;
> 
>         if (min_freq == ~0)
> @@ -351,7 +351,7 @@ int cpufreq_table_validate_and_sort(struct cpufreq_policy *policy)
>                 return 0;
>         }
> 
> -       ret = cpufreq_frequency_table_cpuinfo(policy);
> +       ret = cpufreq_frequency_table_cpuinfo(policy, false);
>         if (ret)
>                 return ret;
> 
> diff --git a/include/linux/cpufreq.h b/include/linux/cpufreq.h
> index be1eaa43aeb0..17beab6eac69 100644
> --- a/include/linux/cpufreq.h
> +++ b/include/linux/cpufreq.h
> @@ -795,7 +795,7 @@ struct cpufreq_frequency_table {
>                 else
> 
> 
> -int cpufreq_frequency_table_cpuinfo(struct cpufreq_policy *policy);
> +int cpufreq_frequency_table_cpuinfo(struct cpufreq_policy *policy, bool forced);
> 
>  int cpufreq_frequency_table_verify(struct cpufreq_policy_data *policy);

This is really nice! It's a lot simpler, and does fix the problem. A small change
is needed;

'if (!forced && policy->cpuinfo.max_freq < max_freq)' would not work because this
will cause cpuinfo.max_freq to be never updated on boost enable or disable,
because the value of forced is always true. But we can simply change this to
'if (forced || policy->cpuinfo.max_freq < max_freq)' to solve that. This will
allow the cpufreq_boost_set_sw() calls to update the max, and others will be still
be able to keep their driver max. And additionally, this will now also allow the
value of cpuinfo.max_freq itself to come down and reflect the present state, which
was not possible before even with the extra stuff.

The other two patches will still be needed, but with this we can eliminate the need
of additional fields to track freq limits. So for patch two I'll fall back to the
implementation that uses a function to retrieve the boost max, and spin up a revision
with all these changes.

I tried running sashiko and it talks about potential boost only freq tables, but
given how currently their init itself would fail, I'd guess they are not in the
scope of this.

With this changes and my fix added:

# cat boost scaling_max_freq cpuinfo_max_freq 
0
4454400
4454400
# echo 1 > ../boost 
# cat boost scaling_max_freq cpuinfo_max_freq 
1
4723200
4723200
# echo 0 > ../boost 
# cat boost scaling_max_freq cpuinfo_max_freq 
0
4454400
4454400

> 
> -- 
> viresh
