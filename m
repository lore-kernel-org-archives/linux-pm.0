Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797607301;
	b=kb349AhaUWIvN4BwFTCICijvcG1LRY1pZ6KGoDYcrF1OuZpWfPWKveLvAvl+SVjBRSCm
	 R6Gpq3zU5WsB8l+BMBozwWQiLXQYBTfCxyH6lxbbx6tz6UQw1mmCgBamUcI11xdni6DzN
	 BBoHQ+VDMQM7G7LG4ueCZSRVvStvzIEVbvrVnlQRtEzs9XcXFKMEGfq9nbCEaZPALzit7
	 tIu44wxGBn+XkqEtT0qBlNHHofzi4g0VVCyYkKNOhZ64ybILDCX589ACnOED1ARuZqm0w
	 RP6A13sKAJSWp24jkZcgEhhIxZycKpQ/FpaRHZF1LKeUtIsyBs4EgyBHI70HtyqM5Fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607301;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:From:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=H4FmHjlT4M9OF+Zc6ou80k4vGFt8gnT1HOKIdRge3J4=;
	b=nXLbaQR8Ddb5qSNzOkGRT/KThlHzeBBy6ZEi+r3ciQ3LBaVEgVwi2GS4qR1rsQ5gJCp7
	 2zX96MWvGdvVj2R8a0m5iY6d9ZtMdv9+ky9C83Atht7/OyhuuLl2HzCqP7c6kNcVFYYEi
	 N8GjyYf5PvmrSorCkDYtzJMscx8ufsnHByt1M6FTXgmOSVzRhzOFPnK8XVFDgeHJNVCff
	 LD7GuuzN8bfMzDxtaqYejkQpAQZ+7jrIPkI19LPoOcOdJR0fzHdnlQTq2yue2x6S8GIwT
	 fuhyXv9xJNxDHHZQRpsqC09U6n/rsAT9htUPfCWUAudp36A7ywbFfzH9FH/ptmryw1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jTqHEF28;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BH07CE1E;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2512C606A695
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 15:21:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2512C606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jTqHEF28;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BH07CE1E
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIEbvdT873658
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 15:21:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	H4FmHjlT4M9OF+Zc6ou80k4vGFt8gnT1HOKIdRge3J4=; b=jTqHEF28Drzsu7z4
	FZzC8c3mVhD7ir2EXvlV2KRkcBrX5Lk8WTxQU3JkNDH3TNj3XA0j+e2ko3ntbCWB
	GLT48RG3iTirPivL4cU2IbJsXbsjJK7Vu734IBsoo7UrR2NrqClrGpP3gmzqPXyK
	h26JKxUBlSqsmDG6RebpB+pyWFzkpW3714zsnQKr28jC36wnbdf79HgPgP/662Yn
	zkpeotQ8S+lSWdKOA9h4PnQJ8xyIJt3R3jvkNQMUO1r+jmX0pV3NGwj8cEZvtmke
	44X76Iinho5tcRwPZ/qEl3uLp0yhbfnwITCpvtRlhJ6WZlYdyv2yb9XczRjIv+mG
	RlZUUg==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmwjpak0x-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 15:21:40 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f2373e9b4so244709985a.1
        for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 07:21:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797607299; x=1798212099; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=H4FmHjlT4M9OF+Zc6ou80k4vGFt8gnT1HOKIdRge3J4=;
        b=BH07CE1EHW5jYP9nNnRxDT625T7o81pEMxmer4qRBCTipM0t1lmWZsb/TmM3sz42uc
         AjZmJtu2L3MEqlPTKKCx3eoFhevoS8BZX3h2NNKQJs1tDFgHnfIW5dttsilFoznFZA0V
         nTvV3fdaZmRGmX+Ba7KdQl4/BMF8tJKyDKHX17TCpxAsybrFvKSMNkp+B7AW99AQMryU
         91mYERjL5wixXOHCb3emWyCALAZSbjIoIAIaWghtILd8n70A8/pYjNZeqVTel7cqGH/E
         u1LHok0yzTZnqdJUchgN7VH0kS/T2B9H3eCKs1rbZ+fN/qvH6uStlDnUO8VtSe53hfyy
         pyXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797607299; x=1798212099;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H4FmHjlT4M9OF+Zc6ou80k4vGFt8gnT1HOKIdRge3J4=;
        b=yD80aGoUPArFGcBf9bcRquwdcQM3KXcektPn09AzwqbymWOXb0D6Odp0XHrR5OsPff
         x50jk4112tGM1OKP8HEqZbywTilz2JkCws4NWBB1F8gpBLS36X+2gzycl3vN9rQ408eq
         XmW6qfBc5lP7e+35hkzF7shunTJQLaLJ+1RUyt2fRFdDL4rMx+Y531n7FkQ56It1rorc
         bthog6iToBd+0HY6FAZA6aTtPKVcLlHdun7oZ9iqteyUBrf3JPjaRK3HBuzXAzFWIeGP
         vY2/kGTHWEKW02cHXgsDoDBLjlgCJXoBnLO2BBlA8GQRlq6YekhwuFDfBsxUg9u84ZTf
         bPwQ==
X-Forwarded-Encrypted: i=1; AL+hErHMbho5WNuF3UytyLnhQMfyJ9SVTyDwDZ3hRK01ZEo9EwWUG6J+oWNPC3K3NQMBm0w151Qqc+Z5hg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGcXNRjtLK8mxgiSvD6/a4i5eIdB4R3rALw4jRHrV71V20fru1A
	OL0bvUqCLJwjLbtPJsmWR6gWKJhwC4U1jnWFKZuvw6JJEsPELC5VN3W5zYOlRi87vqrhPCi+vaU
	kzfnQwvgt10XfV/w3Yg91gH3TilYO1SWO8WW/RMkNFiwrYRuF9BZnYdG48ln0UQ==
X-Gm-Gg: AZFdTZcSlGd5Ikxs3a5GhgEq/m+LgEmKl4asestmERdh6ALO+L7GgnfR7LF8KZJeVGL
	R13q5Qw9mHGvwCTZbv0v5bxpFRRsg6qGJ8z+inwFwYa0MVrBuHUaJAccwSvyBynkvvkjiS7dcJc
	m1UcrCL3IAlGoqxb9CSBCSwoXjxuvYVAO6uvpJQUX4oQRQiIep0eVdaeYfxNBOvblN+si+K9ARe
	Ukcs2wbQT8mi76Z3lo+GC1bVhwuAtmMMSIb9HDjW0WBoB3hpkDbN9sTmryXiBFir310BwaNtEVf
	MZntl6lpg1MfdGvJ1ewv8utYVVctGXe0b5a5GBeOPWrGj9FVEeNGO8APohP94OKR+jny+Zomvb0
	Mrb4L5leRsTBEaI1dbBBO33iljTJcyX/k+oJNkvqCS8b6LRuaPFGwRY1GSADq98IoPG0mVvb1Wx
	ytNHy9PH056oVkRAkZ/OchrxjD
X-Received: by 2002:a05:620a:f02:b0:93b:eb9a:ca47 with SMTP id af79cd13be357-94f11810f22mr1076513685a.31.1797607298889;
        Fri, 18 Dec 2026 07:21:38 -0800 (PST)
X-Received: by 2002:a05:620a:f02:b0:93b:eb9a:ca47 with SMTP id af79cd13be357-94f11810f22mr1076504885a.31.1797607298095;
        Fri, 18 Dec 2026 07:21:38 -0800 (PST)
Received: from [192.168.25.64] ([94.155.124.210])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdadf5d87csm2806875e9.0.2026.12.18.07.21.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 07:21:37 -0800 (PST)
Message-ID: <0cd83e29-12df-4ae0-874c-8f36faa9ef4e@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 17:21:36 +0200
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
Subject: Re: [PATCH 1/2] interconnect: core: Add an optional commit callback
From: "Gjorgji Rosikopulos (Consultant)"
 <gjorgji.rosikopulos@oss.qualcomm.com>
To: Atanas Filipov <atanas.filipov@oss.qualcomm.com>, djakov@kernel.org,
        linux-pm@vger.kernel.org
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261215093620.3244788-1-atanas.filipov@oss.qualcomm.com>
 <20261215093620.3244788-2-atanas.filipov@oss.qualcomm.com>
 <05923476-5ece-43cf-a7a3-30e85268238d@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <05923476-5ece-43cf-a7a3-30e85268238d@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA2MSBTYWx0ZWRfX77ZZxkMvyqlC
 /Lc3RTOH2FRwSoGl9Tm5SeoHBz6RYV774dU64GX4pQ5yzW6jGHLTIIS6vLFf7dGyK/hwv/bP3/0
 fO+Vbkp4VQZDS/kMs9UzxXeXVDuK1tU=
X-Proofpoint-GUID: NcvXJO-cI5_-cDp3Ti2zHddyyR_n1P2U
X-Proofpoint-ORIG-GUID: NcvXJO-cI5_-cDp3Ti2zHddyyR_n1P2U
X-Authority-Analysis: v=2.4 cv=XuJvqlF9 c=1 sm=1 tr=0 ts=6b254f84 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=eGCDHFSXubCXFTSSGhjuOA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=05baYfSm0MJriGJt5a8A:9
 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA2MSBTYWx0ZWRfXyPRGDZstvN3i
 QtOR+C96OEG+NIofP7+eVnRa6eFyP0VFCeZnA4/cr6jV+a8o0rq3Gr0U11ShucP99YgMYvHlMNN
 VbnL9dZSnP9ZcHKMad76ABGJMCCT7GP7tZinrI3ieXNPyZ3GL3uopq/ZvUcCubsSHbHyrXOe6ny
 lTClfEkXd0h7nI2GYsD5ZWUlF/lQAG0uGiIA0IoSncbdA28FIBJTkpgoHqUOL+GZ8lPa2+KUyaM
 K05ZKXwYY/MRxSgLgwDdoMp1+R3gBMe92Zac/SbZcioKh3ydlQsFhChg1U/aY0WczV3oTo6AjOq
 8c5g/RferxhCtjnAAsbSqRmIdj0YOF117Ba/VbnlCxavUnbZ1xHHZ4OFW1Hx+sl8651zZa+lw4q
 Qk746XU7y0RzLYpUMEWrg21734RboBcNiRRCLodsxdfb78K1fuZL37isdUpmu04YuTvXGq+YaAc
 1b0Xls9Dci25FEYlTcQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 suspectscore=0 spamscore=0 impostorscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180061



On 12/18/2026 11:55 AM, Gjorgji Rosikopulos (Consultant) wrote:
> Hi Atanas,
> 
> On 12/15/2026 11:36 AM, Atanas Filipov wrote:
>> set() is called with icc_bw_lock held, and icc_bw_lock may be taken
>> during memory reclaim. A provider that calls the clk or OPP framework
>> from set() creates a circular locking dependency, because these
>> frameworks allocate memory under their own locks.
>>
>> Add an optional commit() callback. A provider with commit() records
>> the new state in set(), and commit() applies it without icc_bw_lock
>> held. The core calls commit() from icc_set_bw(), icc_node_add() and
>> icc_sync_state() for each provider whose set() succeeded.
>>
>> commit() runs under a new icc_commit_lock, so the bandwidth values do
>> not change while it runs. The lock is taken only for providers with
>> commit(), and paths with such a provider must not be used from memory
>> reclaim. If commit() fails, icc_set_bw() restores the previous
>> request.
>>
>> Signed-off-by: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
>> ---
>>  drivers/interconnect/core.c           | 92 ++++++++++++++++++++++++++-
>>  include/linux/interconnect-provider.h |  9 +++
>>  2 files changed, 98 insertions(+), 3 deletions(-)
>>
>> diff --git a/drivers/interconnect/core.c b/drivers/interconnect/core.c
>> index 802f07e806d5..4a88c8c298e2 100644
>> --- a/drivers/interconnect/core.c
>> +++ b/drivers/interconnect/core.c
>> @@ -31,6 +31,7 @@ static int providers_count;
>>  static bool synced_state;
>>  static DEFINE_MUTEX(icc_lock);
>>  static DEFINE_MUTEX(icc_bw_lock);
>> +static DEFINE_MUTEX(icc_commit_lock);
>>  static struct dentry *icc_debugfs_dir;
>>  
>>  static void icc_summary_show_one(struct seq_file *s, struct icc_node *n)
>> @@ -301,6 +302,26 @@ static int aggregate_requests(struct icc_node *node)
>>  	return 0;
>>  }
>>  
>> +static int icc_provider_set(struct icc_provider *p, struct icc_node *src, struct icc_node *dst)
>> +{
>> +	int ret = p->set(src, dst);
>> +
>> +	if (!ret && p->commit)
>> +		p->commit_pending = true;
>> +
>> +	return ret;
>> +}
>> +
>> +static int icc_provider_commit(struct icc_provider *p)
>> +{
>> +	if (!p->commit_pending)
>> +		return 0;
>> +
>> +	p->commit_pending = false;
>> +
>> +	return p->commit(p);
>> +}
>> +
>>  static int apply_constraints(struct icc_path *path)
>>  {
>>  	struct icc_node *next, *prev = NULL;
>> @@ -319,7 +340,7 @@ static int apply_constraints(struct icc_path *path)
>>  		}
>>  
>>  		/* set the constraints */
>> -		ret = p->set(prev, next);
>> +		ret = icc_provider_set(p, prev, next);
>>  		if (ret)
>>  			goto out;
>>  
>> @@ -708,6 +729,32 @@ const char *icc_get_name(struct icc_path *path)
>>  }
>>  EXPORT_SYMBOL_GPL(icc_get_name);
>>  
>> +static bool icc_path_has_commit(struct icc_path *path)
>> +{
>> +	size_t i;
>> +
>> +	for (i = 0; i < path->num_nodes; i++)
>> +		if (path->reqs[i].node->provider->commit)
>> +			return true;
>> +
>> +	return false;
>> +}
>> +
>> +static int icc_path_commit(struct icc_path *path)
>> +{
>> +	int ret = 0;
>> +	size_t i;
>> +	int err;
>> +
>> +	for (i = 0; i < path->num_nodes; i++) {
>> +		err = icc_provider_commit(path->reqs[i].node->provider);
>> +		if (err && !ret)
>> +			ret = err;
>> +	}
>> +
>> +	return ret;
>> +}
>> +
>>  /**
>>   * icc_set_bw() - set bandwidth constraints on an interconnect path
>>   * @path: interconnect path
>> @@ -718,6 +765,7 @@ EXPORT_SYMBOL_GPL(icc_get_name);
>>   * in terms of bandwidth for a previously requested path between two endpoints.
>>   * The requests are aggregated and each node is updated accordingly. The entire
>>   * path is locked by a mutex to ensure that the set() is completed.
>> + * commit() is called after set() under a separate mutex, without this mutex held.
>>   * The @path can be NULL when the "interconnects" DT properties is missing,
>>   * which will mean that no constraints will be set.
>>   *
>> @@ -727,6 +775,7 @@ int icc_set_bw(struct icc_path *path, u32 avg_bw, u32 peak_bw)
>>  {
>>  	struct icc_node *node;
>>  	u32 old_avg, old_peak;
>> +	bool commit;
>>  	size_t i;
>>  	int ret;
>>  
>> @@ -736,6 +785,10 @@ int icc_set_bw(struct icc_path *path, u32 avg_bw, u32 peak_bw)
>>  	if (WARN_ON(IS_ERR(path) || !path->num_nodes))
>>  		return -EINVAL;
>>  
>> +	commit = icc_path_has_commit(path);
>> +	if (commit)
>> +		mutex_lock(&icc_commit_lock);
>> +
>>  	mutex_lock(&icc_bw_lock);
>>  
>>  	old_avg = path->reqs[0].avg_bw;
>> @@ -755,6 +808,11 @@ int icc_set_bw(struct icc_path *path, u32 avg_bw, u32 peak_bw)
>>  	}
>>  
>>  	ret = apply_constraints(path);
>> +	if (!ret && commit) {
>> +		mutex_unlock(&icc_bw_lock);
>> +		ret = icc_path_commit(path);
>> +		mutex_lock(&icc_bw_lock);
> 
> Personally i really do not like this kind of locking scheme. I think proper way is to 
> have apply_commit function to be called outside the locking section. And as i can
> see there is already such call. Can we get explanation why we are doing it twice i 
> am little bit confused :/
> 
> Maybe i need to get more info why only set_bw lock is in the fs_reclaim 
> lockdep.
> 
> Just proposing. The your first your proposal to have worqueue
> for calling set rate maybe make sense. We can just expose one sync callback to 
> the nodes which requiring syncing. So that will limit
> to just call sync on the nodes if needed, the call will be outside of the
> locking section.

Digging more in to this topic it seems that the lockdep was added from those series:
https://lore.kernel.org/all/20230807171148.210181-1-robdclark@gmail.com/

"Anything that
can trigger reclaim, or block on any other thread that has triggered
reclaim, can block the GPU shrinker from releasing memory if it is
waiting the job to complete, causing deadlock"

Because camera camnoc is a separate provider maybe it make sense to add
a possibility each provider to provide bw_lock if does not want to use the global bw lock.
For sure some rework will be needed since bw_lock also is used for path creation but
i think is doable.

~Gjorgji

> 
> 
>> +	}
>>  	if (ret) {
>>  		pr_debug("interconnect: error applying constraints (%d)\n",
>>  			 ret);
>> @@ -770,6 +828,11 @@ int icc_set_bw(struct icc_path *path, u32 avg_bw, u32 peak_bw)
>>  
>>  	mutex_unlock(&icc_bw_lock);
>>  
>> +	if (commit) {
>> +		icc_path_commit(path);
>> +		mutex_unlock(&icc_commit_lock);
>> +	}
>> +
>>  	trace_icc_set_bw_end(path, ret);
>>  
>>  	return ret;
>> @@ -1100,10 +1163,14 @@ EXPORT_SYMBOL_GPL(icc_link_create);
>>   */
>>  void icc_node_add(struct icc_node *node, struct icc_provider *provider)
>>  {
>> +	bool commit = provider->commit;
>> +
>>  	if (WARN_ON(node->provider))
>>  		return;
>>  
>>  	mutex_lock(&icc_lock);
>> +	if (commit)
>> +		mutex_lock(&icc_commit_lock);
>>  	mutex_lock(&icc_bw_lock);
>>  
>>  	node->provider = provider;
>> @@ -1127,13 +1194,21 @@ void icc_node_add(struct icc_node *node, struct icc_provider *provider)
>>  			provider->aggregate(node, 0, node->init_avg, node->init_peak,
>>  					    &node->avg_bw, &node->peak_bw);
>>  		if (provider->set)
>> -			provider->set(node, node);
>> +			icc_provider_set(provider, node, node);
>> +	}
>> +
>> +	if (commit) {
>> +		mutex_unlock(&icc_bw_lock);
>> +		icc_provider_commit(provider);
> 
> Already to complicated :/. I now we need to set some bw when new node is added but
> i was with impression that we will limit the commit only in set_bw :/
> 
> ~Gjorgji
> 
>> +		mutex_lock(&icc_bw_lock);
>>  	}
>>  
>>  	node->avg_bw = 0;
>>  	node->peak_bw = 0;
>>  
>>  	mutex_unlock(&icc_bw_lock);
>> +	if (commit)
>> +		mutex_unlock(&icc_commit_lock);
>>  	mutex_unlock(&icc_lock);
>>  }
>>  EXPORT_SYMBOL_GPL(icc_node_add);
>> @@ -1250,6 +1325,7 @@ static int of_count_icc_providers(struct device_node *np)
>>  void icc_sync_state(struct device *dev)
>>  {
>>  	struct icc_provider *p;
>> +	bool commit = false;
>>  	struct icc_node *n;
>>  	static int count;
>>  
>> @@ -1259,6 +1335,11 @@ void icc_sync_state(struct device *dev)
>>  		return;
>>  
>>  	mutex_lock(&icc_lock);
>> +	list_for_each_entry(p, &icc_providers, provider_list)
>> +		if (p->commit)
>> +			commit = true;
>> +	if (commit)
>> +		mutex_lock(&icc_commit_lock);
>>  	mutex_lock(&icc_bw_lock);
>>  	synced_state = true;
>>  	list_for_each_entry(p, &icc_providers, provider_list) {
>> @@ -1268,11 +1349,16 @@ void icc_sync_state(struct device *dev)
>>  				n->init_avg = 0;
>>  				n->init_peak = 0;
>>  				aggregate_requests(n);
>> -				p->set(n, n);
>> +				icc_provider_set(p, n, n);
>>  			}
>>  		}
>>  	}
>>  	mutex_unlock(&icc_bw_lock);
>> +	if (commit) {
>> +		list_for_each_entry(p, &icc_providers, provider_list)
>> +			icc_provider_commit(p);
>> +		mutex_unlock(&icc_commit_lock);
>> +	}
>>  	mutex_unlock(&icc_lock);
>>  }
>>  EXPORT_SYMBOL_GPL(icc_sync_state);
>> diff --git a/include/linux/interconnect-provider.h b/include/linux/interconnect-provider.h
>> index 8a2f652a05ff..c8034cfc1abb 100644
>> --- a/include/linux/interconnect-provider.h
>> +++ b/include/linux/interconnect-provider.h
>> @@ -46,6 +46,12 @@ struct icc_node *of_icc_xlate_onecell(const struct of_phandle_args *spec,
>>   * @provider_list: list of the registered interconnect providers
>>   * @nodes: internal list of the interconnect provider nodes
>>   * @set: pointer to device specific set operation function
>> + * @commit: pointer to device specific function that applies the state recorded by @set, called
>> + *	    after @set without the bandwidth lock (optional). It can be called before all nodes of
>> + *	    the provider are added. icc_node_add() and icc_sync_state() call it with the
>> + *	    interconnect lock held. It must not take device_lock(), must not vote on paths with a
>> + *	    provider that has @commit, and must not be used on paths that are used from memory
>> + *	    reclaim
>>   * @aggregate: pointer to device specific aggregate operation function
>>   * @pre_aggregate: pointer to device specific function that is called
>>   *		   before the aggregation begins (optional)
>> @@ -55,12 +61,14 @@ struct icc_node *of_icc_xlate_onecell(const struct of_phandle_args *spec,
>>   * @dev: the device this interconnect provider belongs to
>>   * @users: count of active users
>>   * @inter_set: whether inter-provider pairs will be configured with @set
>> + * @commit_pending: internal flag, the provider has state that @commit has not applied yet
>>   * @data: pointer to private data
>>   */
>>  struct icc_provider {
>>  	struct list_head	provider_list;
>>  	struct list_head	nodes;
>>  	int (*set)(struct icc_node *src, struct icc_node *dst);
>> +	int (*commit)(struct icc_provider *provider);
>>  	int (*aggregate)(struct icc_node *node, u32 tag, u32 avg_bw,
>>  			 u32 peak_bw, u32 *agg_avg, u32 *agg_peak);
>>  	void (*pre_aggregate)(struct icc_node *node);
>> @@ -71,6 +79,7 @@ struct icc_provider {
>>  	struct device		*dev;
>>  	int			users;
>>  	bool			inter_set;
>> +	bool			commit_pending;
>>  	void			*data;
>>  };
>>  
> 

