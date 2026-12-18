Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797587740;
	b=2Zxv2uoY8EXB4fkcV1ycHj3uH2V7tAZYXQPOWPGT2TsFN0kPAELigZRxUJE/+9vnQpos
	 VGbNwsOeBK9lmx8LAOKLgDE51Y0YpqS+9AU06wIUQmfe6NqqhDuR71A70c6rstFq/PB8O
	 pniH90PRSZwHKYr+WchaMCtJQd8+Akwb8LLbn+qGGKYgBN8HUpK+RHpz3vl7cYmy9apA8
	 glZdlSUKwUa8j3wut7GFEu0jU/79dk9N520fJ3G1nzeQwhS7AzXqvIzZqnurzkP1lbM0w
	 4V1hLaX+IAWMR4fMGrIvraboHtwNKLoOJba6cNViQZQBD97zfFxW/Vhf2CHLSHA4L+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587740;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=56Tkbdg1Ixu9TJSasLwqayyhG4HC0qdvBXep79C3F4w=;
	b=NsouZTd8tUxSgK937E2g9paF3TrVV/sIyU5HyCnPpvfRfiFYGmBlvZ/TuV0TtWVsjrlp
	 j+MFTzT7jMeZ3dp53UDAJOlRCGG1qh6eILnajzb4arwfJZZydHhbYg5aNOw0ncxVZKe1V
	 b9e4rxMrpy1oEpayoqi9irO5VV49L5fAD0syDZJnvUA/Gw8xYwn2PqtWlU3+186XCvqhh
	 gjAkfgXSQrjhwbUAhNYK8cY0kOwQD7Qi+oOuTTt6juQadUoptB9oPTUzoi0GPFYbg3CHu
	 fgEESwTHfbOZOYNL8Awd0+YloIc3LgVFQ2ddOYL+bRERluzNUaBFCWbIe5Y8WZZ2yyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fPgpQJBV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VrPqAsTP;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6A86606A32D
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 09:55:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6A86606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fPgpQJBV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VrPqAsTP
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7PwBZ2852140
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 09:55:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	56Tkbdg1Ixu9TJSasLwqayyhG4HC0qdvBXep79C3F4w=; b=fPgpQJBVp/K8eGN5
	u7g/vGO9AyaGsd2Geohe1yiKrgZ9JCZJc/oymH1eovpDTgIg589pG3maXYeXNdjg
	NeUy9kt+9SxgWYfJxBtj+HQIsXojTFVtix4ATYbs1iCsJ92UXAsNMxQEWzS/qgSj
	vsUTn5gB6lD+I2rcXuztxHEiUUfoL+/F0aSGVU7BIv7nqi8M/5aGBg0RvfG7L6Hw
	yR8UZ7/fSzZW0udBrgWkAU4Zi4ZuC6TvdWSeoPg7dEigVKdpfBRAGmNFFhEnmjyJ
	7qiKBfl0XywyhnxdN/dYYtBxonUpRrEyuA+i8F4dhlpWE9/7vylPysJbFmuZ65oj
	Sq23hQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfb8tuc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 09:55:38 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94b075c37beso440398585a.1
        for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 01:55:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797587738; x=1798192538; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=56Tkbdg1Ixu9TJSasLwqayyhG4HC0qdvBXep79C3F4w=;
        b=VrPqAsTPGnEwF70fSmRZMT6bjiezz4n5ZsAuzGM5hTMHdTfdW2tBrd6OiAZ3PisjCW
         6/qiMwNTEAsLdd6fGx+LOJ2/7Blaek4W0POCXQcavVpk6rCILlQ9GywnG7v3Efp8xyIG
         ueK7sVzNh/7/TfjM79mUkRlyw3Jz6/xEhp/HPaek7Cwb3Ql8oXZlLTPmDBpW0ozXdy04
         Aj7AfkrQFysep7khBjwpEuLnJz7Z9TUCahunkXhy4pfemGEF2VuPRkCmzoiu20Z9kbsZ
         iWGlfhtfSQ2q03FskaDL3H01g8PnSItb029YHgpvVoEZiEP48Dsx23foDw6ibwEB/aYE
         pjEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797587738; x=1798192538;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=56Tkbdg1Ixu9TJSasLwqayyhG4HC0qdvBXep79C3F4w=;
        b=isoBBQKQswX6Qn2U58/9JYzuVgKNdUPnsTCVRhxQDq+Q7fOlWEznZZCMxfTyXfauXi
         AODMW/Qc16iTm61vzMCMtRjYXMycliZTkuz+7wWyaB83Y7N16+U4kPiLaJefIYOixlav
         SHwo9jtgTDDXHMv8mt8j6ws7DuRgl0IXCT7Zuh0CZId1vUykjHQb9LLHFNPchF7XtcsE
         Npb6XzxR739tRaR/9jewwW3UQylUf4ea4IYgbimMZI+aSGqFDlvAXLR8aFHMMffFwS0H
         7jXAUJ6+ryVZiKNxwNkyWiLedi/mogAcv9xo7CngEhk5h0TPYPSrtAearVi2/qw4Dw6S
         9vHA==
X-Forwarded-Encrypted: i=1; AL+hErEncUIZYeYHrLz605F7FOP+zZpv9Px/IHDZXYy/nsU76Wl71l1y4t/J3SkJWpDYzDLDPI9MmZIJyQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGvDSXCP3jkFPFDwgUNPCuPWEhgAP8IgvCM+XeZw9yrDEt/gjP0
	cKx825+VFryw825As3QBD8e/TsfO8smj6efQHiC8iAgvWzKBwfDFwlSfPAnwyoTsEdYfHO4FCNu
	BFINOQI4nB3+ih02Ms/Cwtv5GVhUypN7VfRPjINAzWWLpsnkbXsrx1Vo7Trdmvg==
X-Gm-Gg: AZFdTZf2EqWZ9bgGzSX9xxAMMQCIZDNmaU3Tfy5ZbM+cLs62pZvSpqdCLIwPLDuKLGv
	32af/4JJ7fyAfWXo3Zz990bF6xzae5b1lFqy8yZLnaj0SyefDQO6O0DL0uqiA8Gm3UEnqfAHwch
	b5oTF62ZxZwBGkkdJajrNru5GqNzkwOKEmzEtw/QABKOF/oC8I4T/vQmR88wbNEVn4tB60f+Vxq
	zxp1Pjh14CUR4ubHLHZWHay70qohH/zU46jmAVB1KNXJAa4hO6ypSYA8O3y227Vx6KDog3TLVsH
	EzJKKSgxEgculaDpMQnQQfX4Se6nOpIqBfOqZoKUzJuOV+zra5gH3QqSH8lYWw00u1V5LoYOINF
	xDUjiCMBTHN04Ffa9ZsNSuBcwhSDt8uRk3mqJrVQiv1Cyd8azDT8nu1t4AyHKupEFptmSOgd9gW
	DtsrNMhyDnc1Vr2+OzAG39f3Ta
X-Received: by 2002:a05:620a:3711:b0:949:c60b:7b5a with SMTP id af79cd13be357-9504e682fb0mr339468485a.52.1797587737914;
        Fri, 18 Dec 2026 01:55:37 -0800 (PST)
X-Received: by 2002:a05:620a:3711:b0:949:c60b:7b5a with SMTP id af79cd13be357-9504e682fb0mr339465285a.52.1797587737293;
        Fri, 18 Dec 2026 01:55:37 -0800 (PST)
Received: from [192.168.25.64] ([94.155.124.210])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8064d8d15sm3829499a12.34.2026.12.18.01.55.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 01:55:35 -0800 (PST)
Message-ID: <05923476-5ece-43cf-a7a3-30e85268238d@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 11:55:33 +0200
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
To: Atanas Filipov <atanas.filipov@oss.qualcomm.com>, djakov@kernel.org,
        linux-pm@vger.kernel.org
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261215093620.3244788-1-atanas.filipov@oss.qualcomm.com>
 <20261215093620.3244788-2-atanas.filipov@oss.qualcomm.com>
Content-Language: en-US
From: "Gjorgji Rosikopulos (Consultant)"
 <gjorgji.rosikopulos@oss.qualcomm.com>
In-Reply-To: <20261215093620.3244788-2-atanas.filipov@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 2vEiSlAd_qUutNv2CGq5ocIPHRrIuS21
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX4o61vmyhP/ya
 f1veZ6T3L9KukcOUM6tA0qKZwSFQPL/UE7ItdVgGs2jz50IH/tGpjOIARgYVFMzvYd1aZ4WpFLq
 +iL1/kNBpiL/BG02M/0S9TsMWjzm3f4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX8SCcR2lQpwAr
 cE4d36lNEKmpn2GzIJRbq76lQquexM3pzvkhhWo0ktksiliVv29LdPqtDyQwyw0uC4Rb2Z+KtZ5
 vReUGByiZ6IGsaTnhDhzFoXpsgdeYEzJ+tavVwV2BkXMHqAl53k00anR7EYPlPWxm8NhYpnBHrn
 hdT254jpTb+Vp4fUPeCIaR9A1EQwehQMKnxgji0nuGwsOFwRL0qTTXbZGHkJVmstCXvhQ0v23KU
 Bj2G/FjIVmmmOx2zwu5sWpc11hzvTFtlglGjCRguxLwVpFRI1Tjk45Kt4TynCWbRUbMAjHvnmc+
 abzMiBs1+ihfmP+sRkHSTNtcbuhrNDTmacYddHj3Eh4T4Vyw92PXWZxGdAHRJm3trfbLWKtOjp2
 dEIATerwX1ooVCngiEQVH7A9zcwN0iaweFKiSmO24jD271z1sC94k+xwxUT1AEy/3oEo5zfamk/
 0dugA4vBMRHB3cYIzOg==
X-Authority-Analysis: v=2.4 cv=GuHXaU1C c=1 sm=1 tr=0 ts=6b25031a cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=eGCDHFSXubCXFTSSGhjuOA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=tmWNZkHCUQxXw2BDXGoA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: 2vEiSlAd_qUutNv2CGq5ocIPHRrIuS21
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180039

Hi Atanas,

On 12/15/2026 11:36 AM, Atanas Filipov wrote:
> set() is called with icc_bw_lock held, and icc_bw_lock may be taken
> during memory reclaim. A provider that calls the clk or OPP framework
> from set() creates a circular locking dependency, because these
> frameworks allocate memory under their own locks.
> 
> Add an optional commit() callback. A provider with commit() records
> the new state in set(), and commit() applies it without icc_bw_lock
> held. The core calls commit() from icc_set_bw(), icc_node_add() and
> icc_sync_state() for each provider whose set() succeeded.
> 
> commit() runs under a new icc_commit_lock, so the bandwidth values do
> not change while it runs. The lock is taken only for providers with
> commit(), and paths with such a provider must not be used from memory
> reclaim. If commit() fails, icc_set_bw() restores the previous
> request.
> 
> Signed-off-by: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
> ---
>  drivers/interconnect/core.c           | 92 ++++++++++++++++++++++++++-
>  include/linux/interconnect-provider.h |  9 +++
>  2 files changed, 98 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/interconnect/core.c b/drivers/interconnect/core.c
> index 802f07e806d5..4a88c8c298e2 100644
> --- a/drivers/interconnect/core.c
> +++ b/drivers/interconnect/core.c
> @@ -31,6 +31,7 @@ static int providers_count;
>  static bool synced_state;
>  static DEFINE_MUTEX(icc_lock);
>  static DEFINE_MUTEX(icc_bw_lock);
> +static DEFINE_MUTEX(icc_commit_lock);
>  static struct dentry *icc_debugfs_dir;
>  
>  static void icc_summary_show_one(struct seq_file *s, struct icc_node *n)
> @@ -301,6 +302,26 @@ static int aggregate_requests(struct icc_node *node)
>  	return 0;
>  }
>  
> +static int icc_provider_set(struct icc_provider *p, struct icc_node *src, struct icc_node *dst)
> +{
> +	int ret = p->set(src, dst);
> +
> +	if (!ret && p->commit)
> +		p->commit_pending = true;
> +
> +	return ret;
> +}
> +
> +static int icc_provider_commit(struct icc_provider *p)
> +{
> +	if (!p->commit_pending)
> +		return 0;
> +
> +	p->commit_pending = false;
> +
> +	return p->commit(p);
> +}
> +
>  static int apply_constraints(struct icc_path *path)
>  {
>  	struct icc_node *next, *prev = NULL;
> @@ -319,7 +340,7 @@ static int apply_constraints(struct icc_path *path)
>  		}
>  
>  		/* set the constraints */
> -		ret = p->set(prev, next);
> +		ret = icc_provider_set(p, prev, next);
>  		if (ret)
>  			goto out;
>  
> @@ -708,6 +729,32 @@ const char *icc_get_name(struct icc_path *path)
>  }
>  EXPORT_SYMBOL_GPL(icc_get_name);
>  
> +static bool icc_path_has_commit(struct icc_path *path)
> +{
> +	size_t i;
> +
> +	for (i = 0; i < path->num_nodes; i++)
> +		if (path->reqs[i].node->provider->commit)
> +			return true;
> +
> +	return false;
> +}
> +
> +static int icc_path_commit(struct icc_path *path)
> +{
> +	int ret = 0;
> +	size_t i;
> +	int err;
> +
> +	for (i = 0; i < path->num_nodes; i++) {
> +		err = icc_provider_commit(path->reqs[i].node->provider);
> +		if (err && !ret)
> +			ret = err;
> +	}
> +
> +	return ret;
> +}
> +
>  /**
>   * icc_set_bw() - set bandwidth constraints on an interconnect path
>   * @path: interconnect path
> @@ -718,6 +765,7 @@ EXPORT_SYMBOL_GPL(icc_get_name);
>   * in terms of bandwidth for a previously requested path between two endpoints.
>   * The requests are aggregated and each node is updated accordingly. The entire
>   * path is locked by a mutex to ensure that the set() is completed.
> + * commit() is called after set() under a separate mutex, without this mutex held.
>   * The @path can be NULL when the "interconnects" DT properties is missing,
>   * which will mean that no constraints will be set.
>   *
> @@ -727,6 +775,7 @@ int icc_set_bw(struct icc_path *path, u32 avg_bw, u32 peak_bw)
>  {
>  	struct icc_node *node;
>  	u32 old_avg, old_peak;
> +	bool commit;
>  	size_t i;
>  	int ret;
>  
> @@ -736,6 +785,10 @@ int icc_set_bw(struct icc_path *path, u32 avg_bw, u32 peak_bw)
>  	if (WARN_ON(IS_ERR(path) || !path->num_nodes))
>  		return -EINVAL;
>  
> +	commit = icc_path_has_commit(path);
> +	if (commit)
> +		mutex_lock(&icc_commit_lock);
> +
>  	mutex_lock(&icc_bw_lock);
>  
>  	old_avg = path->reqs[0].avg_bw;
> @@ -755,6 +808,11 @@ int icc_set_bw(struct icc_path *path, u32 avg_bw, u32 peak_bw)
>  	}
>  
>  	ret = apply_constraints(path);
> +	if (!ret && commit) {
> +		mutex_unlock(&icc_bw_lock);
> +		ret = icc_path_commit(path);
> +		mutex_lock(&icc_bw_lock);

Personally i really do not like this kind of locking scheme. I think proper way is to 
have apply_commit function to be called outside the locking section. And as i can
see there is already such call. Can we get explanation why we are doing it twice i 
am little bit confused :/

Maybe i need to get more info why only set_bw lock is in the fs_reclaim 
lockdep.

Just proposing. The your first your proposal to have worqueue
for calling set rate maybe make sense. We can just expose one sync callback to 
the nodes which requiring syncing. So that will limit
to just call sync on the nodes if needed, the call will be outside of the
locking section.


> +	}
>  	if (ret) {
>  		pr_debug("interconnect: error applying constraints (%d)\n",
>  			 ret);
> @@ -770,6 +828,11 @@ int icc_set_bw(struct icc_path *path, u32 avg_bw, u32 peak_bw)
>  
>  	mutex_unlock(&icc_bw_lock);
>  
> +	if (commit) {
> +		icc_path_commit(path);
> +		mutex_unlock(&icc_commit_lock);
> +	}
> +
>  	trace_icc_set_bw_end(path, ret);
>  
>  	return ret;
> @@ -1100,10 +1163,14 @@ EXPORT_SYMBOL_GPL(icc_link_create);
>   */
>  void icc_node_add(struct icc_node *node, struct icc_provider *provider)
>  {
> +	bool commit = provider->commit;
> +
>  	if (WARN_ON(node->provider))
>  		return;
>  
>  	mutex_lock(&icc_lock);
> +	if (commit)
> +		mutex_lock(&icc_commit_lock);
>  	mutex_lock(&icc_bw_lock);
>  
>  	node->provider = provider;
> @@ -1127,13 +1194,21 @@ void icc_node_add(struct icc_node *node, struct icc_provider *provider)
>  			provider->aggregate(node, 0, node->init_avg, node->init_peak,
>  					    &node->avg_bw, &node->peak_bw);
>  		if (provider->set)
> -			provider->set(node, node);
> +			icc_provider_set(provider, node, node);
> +	}
> +
> +	if (commit) {
> +		mutex_unlock(&icc_bw_lock);
> +		icc_provider_commit(provider);

Already to complicated :/. I now we need to set some bw when new node is added but
i was with impression that we will limit the commit only in set_bw :/

~Gjorgji

> +		mutex_lock(&icc_bw_lock);
>  	}
>  
>  	node->avg_bw = 0;
>  	node->peak_bw = 0;
>  
>  	mutex_unlock(&icc_bw_lock);
> +	if (commit)
> +		mutex_unlock(&icc_commit_lock);
>  	mutex_unlock(&icc_lock);
>  }
>  EXPORT_SYMBOL_GPL(icc_node_add);
> @@ -1250,6 +1325,7 @@ static int of_count_icc_providers(struct device_node *np)
>  void icc_sync_state(struct device *dev)
>  {
>  	struct icc_provider *p;
> +	bool commit = false;
>  	struct icc_node *n;
>  	static int count;
>  
> @@ -1259,6 +1335,11 @@ void icc_sync_state(struct device *dev)
>  		return;
>  
>  	mutex_lock(&icc_lock);
> +	list_for_each_entry(p, &icc_providers, provider_list)
> +		if (p->commit)
> +			commit = true;
> +	if (commit)
> +		mutex_lock(&icc_commit_lock);
>  	mutex_lock(&icc_bw_lock);
>  	synced_state = true;
>  	list_for_each_entry(p, &icc_providers, provider_list) {
> @@ -1268,11 +1349,16 @@ void icc_sync_state(struct device *dev)
>  				n->init_avg = 0;
>  				n->init_peak = 0;
>  				aggregate_requests(n);
> -				p->set(n, n);
> +				icc_provider_set(p, n, n);
>  			}
>  		}
>  	}
>  	mutex_unlock(&icc_bw_lock);
> +	if (commit) {
> +		list_for_each_entry(p, &icc_providers, provider_list)
> +			icc_provider_commit(p);
> +		mutex_unlock(&icc_commit_lock);
> +	}
>  	mutex_unlock(&icc_lock);
>  }
>  EXPORT_SYMBOL_GPL(icc_sync_state);
> diff --git a/include/linux/interconnect-provider.h b/include/linux/interconnect-provider.h
> index 8a2f652a05ff..c8034cfc1abb 100644
> --- a/include/linux/interconnect-provider.h
> +++ b/include/linux/interconnect-provider.h
> @@ -46,6 +46,12 @@ struct icc_node *of_icc_xlate_onecell(const struct of_phandle_args *spec,
>   * @provider_list: list of the registered interconnect providers
>   * @nodes: internal list of the interconnect provider nodes
>   * @set: pointer to device specific set operation function
> + * @commit: pointer to device specific function that applies the state recorded by @set, called
> + *	    after @set without the bandwidth lock (optional). It can be called before all nodes of
> + *	    the provider are added. icc_node_add() and icc_sync_state() call it with the
> + *	    interconnect lock held. It must not take device_lock(), must not vote on paths with a
> + *	    provider that has @commit, and must not be used on paths that are used from memory
> + *	    reclaim
>   * @aggregate: pointer to device specific aggregate operation function
>   * @pre_aggregate: pointer to device specific function that is called
>   *		   before the aggregation begins (optional)
> @@ -55,12 +61,14 @@ struct icc_node *of_icc_xlate_onecell(const struct of_phandle_args *spec,
>   * @dev: the device this interconnect provider belongs to
>   * @users: count of active users
>   * @inter_set: whether inter-provider pairs will be configured with @set
> + * @commit_pending: internal flag, the provider has state that @commit has not applied yet
>   * @data: pointer to private data
>   */
>  struct icc_provider {
>  	struct list_head	provider_list;
>  	struct list_head	nodes;
>  	int (*set)(struct icc_node *src, struct icc_node *dst);
> +	int (*commit)(struct icc_provider *provider);
>  	int (*aggregate)(struct icc_node *node, u32 tag, u32 avg_bw,
>  			 u32 peak_bw, u32 *agg_avg, u32 *agg_peak);
>  	void (*pre_aggregate)(struct icc_node *node);
> @@ -71,6 +79,7 @@ struct icc_provider {
>  	struct device		*dev;
>  	int			users;
>  	bool			inter_set;
> +	bool			commit_pending;
>  	void			*data;
>  };
>  

