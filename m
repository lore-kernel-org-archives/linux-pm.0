Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797944932;
	b=4u2MrHvBPQP44FbCPgPJFEb1/Ier01V3uZlbSqYVBOj2rUKSi5oeFOlypS7ag1G4W1qr
	 +k2bKebnQtqoo1jVzhKAR5EF19Qu30lMq3OPWAKHUNEdgpwrFpriHMPUXiCG1YSZ2BgWz
	 vApuYBgBtfowMQ6vaUfEWORM0hPBw5tseEH22aAwhuVsihuUSz97l3N3WNuSVz6+O1Vik
	 CyVCIh22Q+HlC3sF1HwwIwm/bTZBwfxUogu/Q+HniO7/VV988ErLej489SWxstKB5O8j2
	 xMPXdQSmWvMFfgu2JLBhXVYxZh+Bbcf3iBeX3zhgSpO/BbmCSO03m4ASNkut+MNgzDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797944932;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=+ft8Ash5+bWDWoBBvvUvMQ9sJ8u/RnCGHtltLeQ481k=;
	b=mgbRp0GsorX32cuUCHrvFA92ApZLID+GKgx+tmMg2me4xVDO+AGCjJRZGsP9/CKZ/dRJ
	 Z1DxdX3ZuR44UMdheVLqum08EQDIqd8CSj+wkigqb0fXhZMvHYm7Pg9YkmLVZp6tCpKPn
	 2zzhVikMy0LLe/PZmxZ4gl2sncBxDs4ZLI/NV6OylFEXw3JKpQEGNXd1v/7OaUoID+cVw
	 RIL3t2aHwiwrnANs++rwGl1dNAvrtJC03L3XIXc88tV62buxYhSukgeL3m5ASAWgHG7nQ
	 xguz+8x1hiHlCuYDdkyhCU+BVE7l2NoCjGA4sMJC1BsyzbZuGcL+8n2Nj9U7XDgu8bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=N+vJbaDG;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R5EPYc9k;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7579606A333
	for <linux-pm@vger.kernel.org>; Tue, 22 Dec 2026 13:08:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7579606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=N+vJbaDG;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R5EPYc9k
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMCaP2m3485120
	for <linux-pm@vger.kernel.org>; Tue, 22 Dec 2026 13:08:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	+ft8Ash5+bWDWoBBvvUvMQ9sJ8u/RnCGHtltLeQ481k=; b=N+vJbaDGbv+3PF0Q
	YFgtXFXpMwRqYzEJPn1/Z/Kc64HCc/pMSE3mSAKDgNkMqbjpadgWqzbrdbtjZIZV
	sBrH2Rv58K6sjacIr0kvwuYh+s/sDOJkYeqoA8MOCtZ+KsMYhYMg1R1n83pizKBx
	NlgTd4RKru2adgGRVeDwvvPVTNGnC+8nNN44Zlo64K7ij59gYHIVq7hVAskOQgI/
	LSoHODj7KXbm5f+sm6YO6hmE6/UlVSAnuojwDpUKE8XvHzWDljCOotHN98opWL/P
	GPTj9boWpn53gt7/cNNGTFVuwEP7e+WMMb2OWvB9FM/yDbE/aDfuCaPgQZvZXwpv
	x/hdMg==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqj299s09-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Tue, 22 Dec 2026 13:08:50 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e2c860dbd2so653801b3a.1
        for <linux-pm@vger.kernel.org>; Tue, 22 Dec 2026 05:08:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797944929; x=1798549729; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+ft8Ash5+bWDWoBBvvUvMQ9sJ8u/RnCGHtltLeQ481k=;
        b=R5EPYc9kB1TzUkR4EoyhXvGxhk0PJOCIo2IBqtTQzcVqwTS7d97P/cRCK+o5cZAGcG
         pOfyRfUaeu2h/8WCh4OYpj6DkVpLR9rAwqv8q95f1jMIQg0rW5gnhDHHOspslEqtOY8A
         0NLnxqCaZH2q8BUrr+W0FFI91c+jiav1HtCkieSUO5hUbpqy97zVu6yl8gX/aSR5NeMA
         0/LNW8zVT0Va33a0497EphwQ4HAaBh8s9sRbSk/VoRlpXdjrCJ1/6qPxy0ciMLrEZJ1U
         j2OxHpsezj5+SzI7CDfgUojituoOUDjpF3DowJd2OsQ0uHxKaphmULH6finYVfNSdAnK
         I7kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797944929; x=1798549729;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+ft8Ash5+bWDWoBBvvUvMQ9sJ8u/RnCGHtltLeQ481k=;
        b=O7FJFQApZvrJpoH7cXIbWAyrm2FyjSPn+M49IbqPbCYsNvX7mfWgyiOFamTx/LIq9c
         BU4H6nTXDFLCWug9uC8RDv92fW5Eelyi8O/ERPYTehExckDOBdndqOBwc/ZLcaFR5h4Y
         wkONGy5lRXVk9ZBf0iIKkQf66yRz007YZJJW+p1azk+PGKSBzmhl88gizYFAMYNqmGkL
         oxxG9nVSD2G/VSQeNumgAl6WgZ1ev+fU7HcOcWdnIJlylly8+Zbpl+0MUtcSN5v7BP6v
         mqZTGbrSijWhR4sfciaKa/OH8RWOFr0W9AyCdugFGiI1qAYMG+3zms9hQY3rpsqiPmbt
         k95A==
X-Gm-Message-State: AB4q+uGS6anVVrOLDQx8SGg/6tf+ebpi+2BU5y0dYNAQ7TNkPnW7jsOa
	N0+GQcjxUrUDBeYcaE3t08+kSmpcng6lE7AEmLU7DfzAhS7jHNrUhQ7apbO6Z3Wd8L4iDMEebjH
	QAoioD/pQ7DweMaKA4vz4POEHPMDpXQatjm7hhnhjCC+zV9kgngsKJcfl4DCKk/OiAIiyYw==
X-Gm-Gg: AZFdTZen90UtFQIynnTxsLxqWZzxkjkz67uIJiofhWpcO0wvyqxWAEkLceezAQC/kjs
	gmZEkXomhDHgp4LJxLxVrX94fxTraR5/qoDT4BOimk5Vi6ccCMDQSX9MiA8F4YUgMWhR3/Cv0Vt
	1/mljpj0rjym9tXJTtEM9ccwDEJZy9n15gKmSWPif3EJtkREO9HLVO0tc2pHowCbUErnnzRk02V
	7viwSqcdKc9ULAkCJNiog2+lmUOFfOrvRKGm9taT7RI/DyW8LggpA+/OcrjcC1nLYwHYQpD/2SQ
	aTJhVAdamwFUdhtEkg9iFciCCbFEgkK/5pNRPZcQzdiTpFYfyCg1THhJkWgmPCBJf4g2lOA0kLP
	K9bD7IDubgKjySky9X8Q34/VD/2jh87Vcp7AZ/yJ8uOvzV9rmo5cAhPgVmL2QMK4+aXL1AqF8SI
	zfU4BLI7zgvDJ+A1MfkasThRZgQz04QcOibZ333fv7E16ybnqF+9WeeQ==
X-Received: by 2002:a17:903:32c3:b0:2f7:343a:648c with SMTP id d9443c01a7336-2f76549f851mr22879255ad.3.1797944929261;
        Tue, 22 Dec 2026 05:08:49 -0800 (PST)
X-Received: by 2002:a17:903:32c3:b0:2f7:343a:648c with SMTP id d9443c01a7336-2f76549f851mr22879055ad.3.1797944928753;
        Tue, 22 Dec 2026 05:08:48 -0800 (PST)
Received: from [10.133.33.197] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f71c35eb42sm53328345ad.38.2026.12.22.05.08.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 05:08:48 -0800 (PST)
Message-ID: <d7298fa9-0256-4dc9-9cc0-ec8335037030@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 21:08:44 +0800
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
Subject: Re: [PATCH v3] cpufreq: Harden boost state rollback
To: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>, rafael@kernel.org,
        viresh.kumar@linaro.org
Cc: linux-pm@vger.kernel.org, Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
References: <20261221150115.3387424-1-jiangtianfeng@linux.alibaba.com>
Content-Language: en-US
From: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
In-Reply-To: <20261221150115.3387424-1-jiangtianfeng@linux.alibaba.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAzNiBTYWx0ZWRfX6OIEgaEHjoxh
 s1ladL0mwQAi4mvw9vAmb9b8PVm1undgzPG1+vIkZysLqPqEikxLNXniYyF8sl10lEoyr/8fVUs
 g6cUbFQceYIdU/Ul6F5MliiHL4oi+cE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAzNiBTYWx0ZWRfXzNnkyHLRyK2G
 +7BHWEfGffaLeld8yyE8CLqWOoTIrIt7RM+lqUQ//9q5csWU+G02Yke1tfIwmbMyp2AtoZ7oO52
 2heHwhbG8gMFlP9i1fpYmD/Vdtr5b/KWeJJiCtX+MZFMZB6TSOxIyDhpQ6FL7Vl7qJvBRvBZiGb
 ApKlVWHqV7f5Us8HIRSu0/Jc8dA+CcdehndJyqoONlsyzev9I0ayjqqbMHuYRwbsNa8t6r7UD3U
 +OmmYJ+EuXe+9h75MWueNT5bQiashdva4BmtokUsW+sSX7hRJRGFbGWQ9hV2OqAv5fAE2BH4pL/
 p4s23ooXAY8lqXqENV9UpMLQaUT/F3uHQJbETMeMng1/AJYnIoxr9r26lOk5Oc2/LNG+fkd29/M
 s9ea9qwbsmJMO60DE1qFS5DyYXOZCV361qpSX7If84ubvBPrQmonChtEn/gy8NCzZ5KXO1iYC9k
 0qHX64G1l0qEK7LIz5w==
X-Proofpoint-ORIG-GUID: rh9wHKELOpKsJyP0ir0U44eVHA3fY4HN
X-Proofpoint-GUID: rh9wHKELOpKsJyP0ir0U44eVHA3fY4HN
X-Authority-Analysis: v=2.4 cv=B9EsQ+tM c=1 sm=1 tr=0 ts=6b2a7662 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=SRrdq9N9AAAA:8 a=EUspDBNiAAAA:8 a=KKAkSRfTAAAA:8
 a=sdbOS8EQGFjm2HnkKzIA:9 a=QEXdDO2ut3YA:10 a=2VI0MkxyNR6bbpdq8BZq:22
 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 adultscore=0 bulkscore=0 lowpriorityscore=0
 phishscore=0 spamscore=0 suspectscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220036

On 12/21/2026 11:01 PM, Jiangtian Feng wrote:
> A ->set_boost() callback can refresh policy->cpuinfo through
> cpufreq_boost_set_sw() before reporting an error. Save the complete cpuinfo
> before invoking the callback and restore it together with the local boost
> flag if the callback fails. Also restore cpuinfo if updating boost_freq_req
> fails after a successful callback, and report a failed reverse callback
> without replacing the original QoS error.
> 
> No current in-tree driver has been identified that leaves cpuinfo modified
> when ->set_boost() fails, and normal live policies do not provide a known
> reachable boost_freq_req update failure. Treat both paths as defensive
> state-consistency hardening for the callback contract, not as fixes for a
> demonstrated driver or platform failure.
> 
> Qoder, an AI coding assistant, helped analyze the state transition and
> prepare this hardening.
> 
> Validation: v1 ARM64 W=1 object and complete Image builds passed. An
> isolated KVM fake-driver A/B exercised the unfixed and fixed core. The fake
> driver's set_boost callback invoked the real
> cpufreq_boost_set_sw() and then returned an injected error after the
> frequency-table refresh. This
> synthetic fault injection reproduced the stale cpuinfo max on the unfixed
> base and verified restoration of the local flag and cpuinfo min/max
> with the fix. Successful policies and global state from the partial-enable
> series were preserved. It does not demonstrate a current in-tree driver or
> platform hitting the path. v2 only initialized saved_cpuinfo at its
> declaration and did not repeat that A/B; v3 changes only the commit
> message.
> QoS-failure injection, reverse-callback failure, concurrency and real
> hardware validation were not run.

The Validation history(v1/v2/v3) should belong below the "---" line
rather than in the changelog.

> 
> Acked-by: Viresh Kumar <viresh.kumar@linaro.org>
> Link: https://lore.kernel.org/linux-pm/20261221063353.2460905-1-jiangtianfeng@linux.alibaba.com/
> Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
> ---
> Changes since v2:

It would be better to summary all versions changes like:

V3:
> - Reframe both paths as defensive hardening with no identified in-tree trigger.
> - Explain the synthetic fake-driver fault injection and drop the Fixes tag.
> - Rename the subject and update only the commit message; code is unchanged.

V2:
   - xxx
   - Link to v2: 
https://lore.kernel.org/all/1c98066a-2603-4736-98c9-622de48e3889@oss.qualcomm.com/ 


V1:
   - xxx
   - Link to v1: xxx


> 
>   drivers/cpufreq/cpufreq.c | 11 ++++++++++-
>   1 file changed, 10 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/cpufreq/cpufreq.c b/drivers/cpufreq/cpufreq.c
> index 48b2ccaa8c0b..ac6d37b65a05 100644
> --- a/drivers/cpufreq/cpufreq.c
> +++ b/drivers/cpufreq/cpufreq.c
> @@ -581,6 +581,7 @@ static ssize_t show_local_boost(struct cpufreq_policy *policy, char *buf)
>   
>   static int policy_set_boost(struct cpufreq_policy *policy, bool enable)
>   {
> +	struct cpufreq_cpuinfo saved_cpuinfo = policy->cpuinfo;
>   	int ret;
>   
>   	lockdep_assert_held_write(&policy->rwsem);
> @@ -593,13 +594,21 @@ static int policy_set_boost(struct cpufreq_policy *policy, bool enable)
>   	ret = cpufreq_driver->set_boost(policy, enable);
>   	if (ret) {
>   		policy->boost_enabled = !policy->boost_enabled;
> +		policy->cpuinfo = saved_cpuinfo;
>   		return ret;
>   	}
>   
>   	ret = freq_qos_update_request(&policy->boost_freq_req, policy->cpuinfo.max_freq);
>   	if (ret < 0) {
> +		int restore_ret;
> +
>   		policy->boost_enabled = !policy->boost_enabled;
> -		cpufreq_driver->set_boost(policy, policy->boost_enabled);
> +		restore_ret = cpufreq_driver->set_boost(policy,
> +						       policy->boost_enabled);
> +		if (restore_ret)
> +			pr_err("%s: Failed to restore BOOST for CPU%d after QoS error: %d\n",
> +			       __func__, policy->cpu, restore_ret);

poicy->cpu is "unsigned int" type, it would be better to use %u

> +		policy->cpuinfo = saved_cpuinfo;
>   		return ret;
>   	}
>   
> 
> base-commit: daf3a6de9acc6b1a219992d432a93eb5a74e0053


-- 
Thx and BRs,
Zhongqiu Han
