Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795961275;
	b=Hw647kNB1ACjrNaYvHl68X/FTWrKQeJM3ZpYpwxoTd7Ko6w5yGQLogvTUW1qm5WOdAR+
	 SKGI8MJiGLkQz7uRIyNDcpO2XiIL5L+Vp7995ltEtrHQzxSsOoQYF4rIC4B2RFcBY9+9W
	 mhrAsJHJSxyQ+fZsd6oIjFT2FPZiurVGdcBlopmVoQlBdgfSgcTk15tlbmXtvF1oe14Ym
	 IypC8K2RIlVICRcGHOna7W3UAvIbXtavHhzWnYbPFyl5I4wBHAlSyYyiU2BPkFX0raKCC
	 rz9jrydY9qK/chtsgXhuNAIX3lMy1apqbmjJDv9OjwbtVefCg/5M0bBcuUbqvUXyfMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795961275;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=FO2i6hYLQ3OvWzT6dO7P4Xw2wZBfNgGLU6NYgYe67Tk=;
	b=X7ys+MB+c6CCCKQqpN1uY2A01d/oTgTXBEfJtBDyjdxiGT1GW+Ee/Tk9sQgdufUg2f3v
	 kaeouTd/RBIXsmjFkuVIdQVbH3ImV7Qe9moVKL+w910KFChJNLDbhLjLpV1uzMAzzUkh0
	 eepTUrB/EuGuqlCRnAYJhmONPsfhchK6d5kxLT1EqZDAnkQceXDnAICvcw+dmCi6WcBb7
	 N3L5IG4Y89PVbkKHzD4Pu1mu83WmXm288n2+POXEl1D4FE2jhks5GKuIETj3uztoSvjjm
	 c8pG6JdCLVr4CaJObV+u50aNt4DQVioQnLczlN6ognIoDz0AodP7wohDj6bwh1CckLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y4Fk65oT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="IwCnl47/";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CA4B606A325
	for <linux-pm@vger.kernel.org>; Sun, 29 Nov 2026 14:07:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CA4B606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y4Fk65oT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IwCnl47/
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6ATALRuP3176744
	for <linux-pm@vger.kernel.org>; Sun, 29 Nov 2026 14:07:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	FO2i6hYLQ3OvWzT6dO7P4Xw2wZBfNgGLU6NYgYe67Tk=; b=Y4Fk65oTel8vZYTu
	wLMNkB6B269QXmoIytJglx9NFQWsG055z8eLdWieItXQBycmyPB4ST/80WMPOSGO
	3w/1QY+e7teVumWfGl3PTInRJ8QXtDeId3XdNu/NFGC6XNYDOe8hpDmYxAOmqpqy
	hviYco3PAJlKpvEfyV3v7ye9uqzErtL+ILIH6fTY5jDN9V3sJIHQp/3l37/JJMBF
	EH/dHWScaBH5S6gVh6vVFWHtvNwIIgDsQj/e8PW2nvFcj51JDViZU8rVZuC3gcx2
	vacs0sy6rdZkYhxqNAlTu2SGccM3KndW45cQ4PXqXjXSyuJ3ao1cnn4t1dBjhO/s
	W6rxhg==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7qb7b1hu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Sun, 29 Nov 2026 14:07:53 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b456fee3b2so7156210a91.1
        for <linux-pm@vger.kernel.org>; Sun, 29 Nov 2026 06:07:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1795961273; x=1796566073; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FO2i6hYLQ3OvWzT6dO7P4Xw2wZBfNgGLU6NYgYe67Tk=;
        b=IwCnl47/nklUxkjrEW7XnwzGS+sYIXEztGQ2twVorNx1tamPb3YBXp+V2O2Esy02tv
         CcgboIAHNH7/xh18mYn2+hVE8u/BMrb974RSCQTiGzICvEmr/awE6D90+40Cae9WecQO
         6f9+256z8PbL4ncz8KI+nmktKFTxd7/SpBIP6eNDRYR7LC7cCg88r4QtkxF1IuWAETAK
         VKmcrQ4y7D13wPin0XUIS+fLykDJeWZtW1w2jcOgVvcmSuHWdgU8K+aj7DtX3WIxllhW
         SMCujcAh3ZJTjtyq+Ajh9EAung5LMIkdCkwWrnzfar6+iGLOJUPXPkCqMb6kP28+FmRg
         sLnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795961273; x=1796566073;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FO2i6hYLQ3OvWzT6dO7P4Xw2wZBfNgGLU6NYgYe67Tk=;
        b=uTllC2aEv7vcPXIQRStFeBPq7iqacbGK9jNum9vnpyha2Lmy/Cxm0RX+spxQVY6p8S
         IZgGJnswck2UJfUpEtoCfQXBN1puM1FWb+cgTmXrFQHn4VyCFVlYaOMuWU95nLS9+BVZ
         gHvOo/7V2YVUlI/7IIQjVK7EryYS5UGICPvkvrdhsXq97G9C0dnTtf3oRYK0LWLd1HIT
         cdKerLxLKzINkftEhPM8zyweNact2+LVyYRDJlRCHeLzTSo2dm200zmFsOmjUNDzW5ve
         Vzc7Ibv+C1ZUglY+apQ0+YpQTQJ7wKz/LNLt2L9Lr97z7Mfc3SgW9sHTjKBgM28wyu7B
         dgZA==
X-Forwarded-Encrypted: i=1; AL+hErExa0HAGmJy28NwTZdeLh8tSOaV/yX6U+kBGXqtp3PBitF1GDkhCzvKSeH/tOD66B1Eox8qX7hVZA==@vger.kernel.org
X-Gm-Message-State: APuU4Z+l19ouzJ3ZgFWTJ2Ov2ze1Ns6Z18zPbZHh9HBR2O4gqWVZ69kT
	ozTK234WFe5n9kQDWMsyH5iNkyBM4GcoEF+Ls5M7KF+3fN80A1Vqfo54F84REDWRLyQ2OLYRIWI
	teeQbWbuQZXoOwzBoC5yc+PoQDHVh8f1bD3azPOhQX0xuW+WQ+fwz/NiAdqp5+Q==
X-Gm-Gg: AZFdTZdCJe2HuJyWQhtkZKKXOfjlj/8XSgpdb82W13KZea/mTIkGC7GCnFNwyKBR5Gp
	X2yJbxnLS5+hX57DKjxqhzvMX+w/hip/r6SIfcPnusF4lu+rvdJ7CKkYnLiJeKjCp2/PVgH+xco
	DE42I4xkHPWTnKMaC1fbK5CocT/XtUEWypf6IwtIH9d3JmXYWccRrcto5FuNvHYqt2V+B1Yo7gr
	+EwNMuHThGQtLB/tuBoWW6ow5cnlcEWd+pChGVjLwRw8juOstG6wOOlML6CHNyOBm+rGWmy173w
	uij/sFBlgDbkeQBo8NbNXuIVS5tIiYQo+bHD1di4k4PzzYT0Zx57XYzrwz4uccE9Nc3qsuEnflu
	frSZApxfkoXIHYbUNvww5w6lDGOvOkcJBnA+Ac319GFehjseXn2+9k5SpDdVUXX7ChVJNW/6Mrs
	YRmT7PHQJQpUbMvewzEeVBxKFKCH3erNiB49de6zZHUBZrMA==
X-Received: by 2002:a17:90b:224e:b0:3b4:22d:e066 with SMTP id 98e67ed59e1d1-3b41c7d6061mr29332208a91.5.1795961272832;
        Sun, 29 Nov 2026 06:07:52 -0800 (PST)
X-Received: by 2002:a17:90b:224e:b0:3b4:22d:e066 with SMTP id 98e67ed59e1d1-3b41c7d6061mr29332182a91.5.1795961272376;
        Sun, 29 Nov 2026 06:07:52 -0800 (PST)
Received: from [10.133.33.211] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41abb1b66sm49369964a91.1.2026.11.29.06.07.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 06:07:51 -0800 (PST)
Message-ID: <d0333474-4804-437d-a2ed-931c084f5a9a@oss.qualcomm.com>
Date: Sun, 29 Nov 2026 22:07:46 +0800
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
Subject: Re: [PATCH 1/2] cpufreq: s5pv210: Add teardown and unwind probe
 failures
To: Tian Xuechen <202300460064@mail.sdu.edu.cn>, rafael@kernel.org,
        viresh.kumar@linaro.org, krzk@kernel.org, peter.griffin@linaro.org,
        t.figa@samsung.com, kgene.kim@samsung.com
Cc: alim.akhtar@samsung.com, linux-pm@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org,
        linux-samsung-soc@vger.kernel.org,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
References: <20261127113322.390337-1-202300460064@mail.sdu.edu.cn>
 <20261127113322.390337-2-202300460064@mail.sdu.edu.cn>
Content-Language: en-US
From: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
In-Reply-To: <20261127113322.390337-2-202300460064@mail.sdu.edu.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: NU6zHChuTrdBrQSitKw7NxmH0tVX72fD
X-Proofpoint-GUID: NU6zHChuTrdBrQSitKw7NxmH0tVX72fD
X-Authority-Analysis: v=2.4 cv=VaBir1p9 c=1 sm=1 tr=0 ts=6b0c31b9 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=SfQPy7HAtBPqrh3d2YIA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI5MDA1NiBTYWx0ZWRfXzvicD1d293Sj
 l7v9nV8Nou8fSCxk5ztNCk1hIqrD4yAQP6aXuX/azE1w9CM8saW/x9vHywY6bwdgf6vN5dQZuTj
 CSqP9gw4c5Ysv1aQc08SeM/wXd/Zq5I=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI5MDA1NiBTYWx0ZWRfX6hJ6VSwLbBEt
 qfpjIzdb/d21YKYk5z4I/aKMB/bhHKLw4XalFO4bkPi+vInYQPu1ZYcldIcqvNTcB/f1uIZz4lJ
 63WK0RnJGQpVxI4pH51uM+hfazbit6Hen5L/BRKYXaq7UPbxIBLopdr848oYEFZNsLxBPxaT4+V
 CbL/gZNMwxCKXZjaDFxtG/Qv263Cd3yb5CzLGeoO+cq/2pPSOSqjJSJDMc4QNXtP7HzZfq0GMBO
 YHykhlin7xglQXPhE0FxGNnahwSJtWgGLTYBwhytqOX/V2g3iDYJMvcktbpEUgTWH0BqsRFwJo+
 LBP35oRbe7qo1zvBXvO8g/UxiTfzvkVlnBhfoJGFFGQ1obIQXcVS8LnUFM7nxyKGTBNLCJn4KEI
 nU+quRyekHp7wVdDu+l73qa2WEzGb+sWx+MbhWgLDKdNolYMs4WdV0Z8e6GpSKxoXR++yW8pPUW
 2GvFUsRfu3PIyB2tgow==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-29_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 clxscore=1015 priorityscore=1501 suspectscore=0
 bulkscore=0 phishscore=0 malwarescore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611290056

On 11/27/2026 7:33 PM, Tian Xuechen wrote:
> From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
> 
> Platform unbind leaves the cpufreq driver and reboot notifier registered
> and retains the clocks, regulators and register mappings. A failed
> registration also bypasses probe cleanup.
> 
> Register the reboot notifier after the cpufreq driver and unwind both in
> reverse order. Drop the policy clocks on policy exit and release the
> register mappings and regulators on failure and removal.
> 
> This issue was found by our static analysis tool under development.

The probe error path part of this patch is already fixed by commit
5850b6ad8f16 ("cpufreq: s5pv210: Fix resource leaks on probe error
paths") in tree (git://git.kernel.org/pub/scm/linux/kernel/git/vireshk
pm.git cpufreq/arm/linux-next). Could you please rebase onto that branch
and keep only the remaining changes in v2?

> 
> Fixes: 6d4ed0f46af6 ("cpufreq: s5pv210: Make the driver multiplatform aware")
> Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
> ---
>   drivers/cpufreq/s5pv210-cpufreq.c | 52 ++++++++++++++++++++++++-------
>   1 file changed, 40 insertions(+), 12 deletions(-)
> 
> diff --git a/drivers/cpufreq/s5pv210-cpufreq.c b/drivers/cpufreq/s5pv210-cpufreq.c
> index e64e84e1ee79..b01b77564ff8 100644
> --- a/drivers/cpufreq/s5pv210-cpufreq.c
> +++ b/drivers/cpufreq/s5pv210-cpufreq.c
> @@ -553,6 +553,13 @@ static int s5pv210_cpu_init(struct cpufreq_policy *policy)
>   	return ret;
>   }
>   
> +static void s5pv210_cpu_exit(struct cpufreq_policy *policy)
> +{
> +	clk_put(dmc1_clk);
> +	clk_put(dmc0_clk);
> +	clk_put(policy->clk);
> +}
> +
>   static int s5pv210_cpufreq_reboot_notifier_event(struct notifier_block *this,
>   						 unsigned long event, void *ptr)
>   {
> @@ -579,6 +586,7 @@ static struct cpufreq_driver s5pv210_driver = {
>   	.target_index	= s5pv210_target,
>   	.get		= cpufreq_generic_get,
>   	.init		= s5pv210_cpu_init,
> +	.exit		= s5pv210_cpu_exit,
>   	.name		= "s5pv210",
>   	.suspend	= cpufreq_generic_suspend,
>   	.resume		= cpufreq_generic_suspend, /* We need to set SLEEP FREQ again */
> @@ -588,6 +596,17 @@ static struct notifier_block s5pv210_cpufreq_reboot_notifier = {
>   	.notifier_call = s5pv210_cpufreq_reboot_notifier_event,
>   };
>   
> +static void s5pv210_unmap_registers(void)
> +{
> +	unsigned int id;
> +
> +	for (id = 0; id < ARRAY_SIZE(dmc_base); ++id) {
> +		iounmap(dmc_base[id]);
> +		dmc_base[id] = NULL;
> +	}
> +	iounmap(clk_base);
> +}
> +
>   static int s5pv210_cpufreq_probe(struct platform_device *pdev)
>   {
>   	struct device *dev = &pdev->dev;
> @@ -633,8 +652,8 @@ static int s5pv210_cpufreq_probe(struct platform_device *pdev)
>   		id = of_alias_get_id(dmc, "dmc");
>   		if (id < 0 || id >= ARRAY_SIZE(dmc_base)) {
>   			dev_err(dev, "failed to get alias of dmc node '%pOFn'\n", dmc);
> -			result = id;
> -			goto err_clk_base;
> +			result = id < 0 ? id : -EINVAL;
> +			goto err_dmc;
>   		}
>   
>   		dmc_base[id] = of_iomap(dmc, 0);
> @@ -653,19 +672,18 @@ static int s5pv210_cpufreq_probe(struct platform_device *pdev)
>   		}
>   	}
>   
> -	register_reboot_notifier(&s5pv210_cpufreq_reboot_notifier);
> +	result = cpufreq_register_driver(&s5pv210_driver);
> +	if (result)
> +		goto err_dmc;
>   
> -	return cpufreq_register_driver(&s5pv210_driver);
> +	result = register_reboot_notifier(&s5pv210_cpufreq_reboot_notifier);
> +	if (!result)
> +		return 0;
>   
> -err_dmc:
> -	for (id = 0; id < ARRAY_SIZE(dmc_base); ++id)
> -		if (dmc_base[id]) {
> -			iounmap(dmc_base[id]);
> -			dmc_base[id] = NULL;
> -		}
> +	cpufreq_unregister_driver(&s5pv210_driver);
>   
> -err_clk_base:
> -	iounmap(clk_base);
> +err_dmc:
> +	s5pv210_unmap_registers();
>   
>   err_clock:
>   	regulator_put(int_regulator);
> @@ -676,10 +694,20 @@ static int s5pv210_cpufreq_probe(struct platform_device *pdev)
>   	return result;
>   }
>   
> +static void s5pv210_cpufreq_remove(struct platform_device *pdev)
> +{
> +	unregister_reboot_notifier(&s5pv210_cpufreq_reboot_notifier);
> +	cpufreq_unregister_driver(&s5pv210_driver);
> +	s5pv210_unmap_registers();
> +	regulator_put(int_regulator);
> +	regulator_put(arm_regulator);
> +}
> +
>   static struct platform_driver s5pv210_cpufreq_platdrv = {
>   	.driver = {
>   		.name	= "s5pv210-cpufreq",
>   	},
>   	.probe = s5pv210_cpufreq_probe,
> +	.remove = s5pv210_cpufreq_remove,
>   };
>   builtin_platform_driver(s5pv210_cpufreq_platdrv);
> 


-- 
Thx and BRs,
Zhongqiu Han
