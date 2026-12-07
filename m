Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796618201;
	b=Jla0D4fW2Owjc0S2o5BW8nevVw0bTJJfFhOajmSN5B6PY4bB/iC3ZiJnGciIl1Z34P8a
	 fy8TOMbV3zGOQonaObcnTP35FWKntagFil2VhXk3vM0NeanHzJIoKeJXWqDEzeWnsNzWs
	 hlDlxN4VTs9wyMeS4kaITynLHYp4z/mtJVfwU/llg23bVEM9mZWWnktmsKz77l9TJfYOX
	 Z0lUmWLB1v6JWYoQ8diMdYrAN+YS87Gtu30ezKwE4l1y96/9lyus1CC9dCtMRubNBhN8F
	 7D+0zBLDRvAPEs1dW/kgfFLrcrl/ubfPA3OUsr5YEe+p2s8yFySCtD78cJY5swVYrkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796618201;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=DDMmmUbrKL5P10NACd4T5cEAp+SdIsqdwX0IgGLBoAg=;
	b=oFhHyAgGfdSmBKYMPi8vwUTrGT9j6v/2JIkXAxrcu2MqGj4apmK7GoUfyEC4plU61n1T
	 1oAK0XHgsNNggn9eOO2ezxY7eyEUWuvZPOegmIjKPTldR9M3bwcz1NnauG94XfW92yRkM
	 5A8quqFAK5DbkJJprjnAtAC8/J5NbNlh27+rEgTd8dMk5Ysf+gv3G4EmlA0VOGE8D3A1B
	 ccKknRPYaHaBDkzpvsRwUE6/hWju5w7tYSxFsE3I5F8T1TuEuCxicH+qxYQHhGikbYPpx
	 lj3IV56q24zlX6g+Wnxksc4NOSVAxlniP5kOlqkksbWO0lz6UM4H5sjHMStij+UNpvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HXVYlQPI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gYgYPL+s;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88C8F606A684
	for <linux-pm@vger.kernel.org>; Mon,  7 Dec 2026 04:36:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88C8F606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HXVYlQPI;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gYgYPL+s
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B746KoE1962684
	for <linux-pm@vger.kernel.org>; Mon, 7 Dec 2026 04:36:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	DDMmmUbrKL5P10NACd4T5cEAp+SdIsqdwX0IgGLBoAg=; b=HXVYlQPIFzQ4aSMS
	UkstQ5vFMyGbP3w3K58fGUYIX2/PD3p8Bk+fVQYaWb/RGNg3CZWxT4iSZ3XWxCUn
	BD898ADuAe1Lgh9BBBrrNrFv1q9S0XHHilrP7D0BWixTALq3FHTR0rwrzsuyl0mX
	GkSbF4ooxGA3p5Dx6XI9DCfxyNTJKMqvbq5Lhs+GChJJAKbi4t/ewYv4dtqxkzP7
	LcZnSpQnZqNtpZSUHOaOZOsuKAfE6f/tD7P5I/Gmbcw6yy45EU6xBLxjrXIJvE4m
	tZxD5gu3H02qNtaTRJ/7bTWdJmRcbcbSb0FCc1OUq2tt2Kku2vqol3IjQePm50Mm
	+HT41Q==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbjs5hf8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Mon, 07 Dec 2026 04:36:39 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b59530b9beso2477734a91.3
        for <linux-pm@vger.kernel.org>; Sun, 06 Dec 2026 20:36:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796618199; x=1797222999; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DDMmmUbrKL5P10NACd4T5cEAp+SdIsqdwX0IgGLBoAg=;
        b=gYgYPL+sCECnqUISvfQ81hAq8T3UmX9KT948Ru+/aTJUpWHcCN6u9osOG/QtEQeWJE
         PV2jCZI5s45g+dE7yaMvej4PVZoUnsVl//LOfrk+EAYa36ZjnZPEbyeDr+Jzhg6Lkxbt
         D6RaO7w2tolKRD7qw8wEHQ7laYkb/3auaD4mrtqtWLVTF4JWLLpTozf7c3a4+Yg+jJUn
         OjGNBP83flVqWalOe7SLeTU8wTeN/Jg8OX1iknFokxSXumxSGeMRBvjYvYho7ugJtbx2
         ZYfxyIqxCzd/AbqOUQoC+ICcQ/F+TB6p/lPMZep9yoi7Uu6AH87qwNLdQ8DMHC8krVt3
         H4kg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796618199; x=1797222999;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DDMmmUbrKL5P10NACd4T5cEAp+SdIsqdwX0IgGLBoAg=;
        b=hR14m43mSFJhlyL9fjiXhZMarNADS+omK+0Qz6WDwiFa2Fy1cq6I6pEOjuJptdIxrQ
         rX9Tyl2B9zAoHwUwbMEJeWKCEZZ7FseOYLRxxzEMbp7vCacWt1aylJUkGxSGAo+yobn+
         YUc6YSaozuY9uN5aKLJF18CT09WOFQ1EyzhZN0W95vW+P55Q37j6rU3b5FP8NDOKTABC
         a5XlBlOI6Ep728oeDSbfBEl/y8tJcPtJk3eDQ0++fEDvutGMG0WAgp48c0Xoz4yYtnvA
         fDfxRdicPdI+bNGVlvnz4yT93J6eC3yWx7Og04ZNOTQXnnJqEhg9tL9WBXHMwr2AJi3a
         kM8Q==
X-Gm-Message-State: AB4q+uGER10rS5lPz4hcIsU9EF2BdjR9d+NplvFAyO8pVnOUEHBbdOMo
	3I559Ct+mliaKI218zRNnCK3URPt2/GV/8Ind4RkGEjmKxIcvvEE81rhDqG/GZiWLIgIQDs6Ufj
	VPspI/8QlVYtiMlDcPYn3kRSdflO4Kt+50eZ2iRsygr4XjcTAqwkn8K3DL+eM3g==
X-Gm-Gg: AZFdTZdxq6tSyTtHJarXSBDUkrF6Dm7Hba7ia10T1GvR4S9lL3tBD3zBgFBOAL4mAvr
	+KGraj8ulyjpGXUyPTGVc7MdX1vi+3nK5YUehV42CZ70UzK3k0kPhcAfsjTx9GBAbJaIkgDt3MO
	sYzR+ru1o9TVGbunsLNwaf0ScwCuZTLM7sOp55OXbm2YEFk+S/U7NGQBwTO08+RCzp+O+wpyAQO
	088ZK8d0sIrgOTmIq9ge7KyB09bE9jNkfnK0NmQpzsLBPsOQeETZs2QYrsrwbOwYNLEMCHJcNPM
	C086ZLWNlzUhZblIEjroikDB1O6Sm72/6z6uLud+CJ2mY9WS2BIspTBU90xN3PGB8c+oH1d/kL2
	jnZ+A1nJQC9Uh6AwQqeCs3PrmUFuPbdAfoorrlEdT8SQHUSVyWHkmfQkrGakpKdPl8hb4lFffcu
	ILTQ02onrKEVD4xwGDjdcqiRHrPUsQk9RiMmh9HzK9BXs=
X-Received: by 2002:a17:90b:562c:b0:3ab:9c73:12f with SMTP id 98e67ed59e1d1-3b5e0635c9emr8572210a91.24.1796618198718;
        Sun, 06 Dec 2026 20:36:38 -0800 (PST)
X-Received: by 2002:a17:90b:562c:b0:3ab:9c73:12f with SMTP id 98e67ed59e1d1-3b5e0635c9emr8572192a91.24.1796618198234;
        Sun, 06 Dec 2026 20:36:38 -0800 (PST)
Received: from [10.133.33.84] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc15f49sm14576693a91.5.2026.12.06.20.36.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 20:36:37 -0800 (PST)
Message-ID: <3cefbe62-9b95-475c-bb90-93c2f23238f4@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 12:36:34 +0800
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
Subject: Re: [PATCH] OPP: unlink opp_table from lazy_opp_tables before freeing
 required_opp_tables
To: Ziheng Wei <zihengw03@163.com>, Viresh Kumar <vireshk@kernel.org>,
        Nishanth Menon <nm@ti.com>, Stephen Boyd <sboyd@kernel.org>
Cc: linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org, Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
References: <20261204031243.1758640-1-zihengw03@163.com>
Content-Language: en-US
From: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
In-Reply-To: <20261204031243.1758640-1-zihengw03@163.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAxMCBTYWx0ZWRfX2W9VPNz+hoig
 nd+VXvesgZmb/1nwq83mqF0VUs2602U1BtiPl1vTUkj8XFWC/whbC/wwDwPzzHmTbMgI0Mie625
 REZBdmkcTmKk1v9d1OZST2iibTAdN7/73svrCwT+WkCDqkhqRnYQb6J0yYWmy1x2+pv0T9ar6JV
 nIZBDtD5w+5ZOuJhNqfg7jWULBj0jPKoaJFYgcSOnPu+QyRgV6jRU14Dpap2Ro3p6jjEwuuXowD
 15maGAhAZC1x+shAwlNxgw5RK6LWxfU9C7H6++TIsxLLAmjwtXsVx/jroj2fxh4bdUTtkPN7IpE
 ZmB4GtBCwjQHi4yvpDbe+OXYBAJeVZ0jk92RrElceK0zbElOL+9+VxaYiG2H3fFbgFUIfe3ofUc
 /IXzWZ74ZIneVyf3flQEOrSs1qaXqQQMl2Nw1fDZ1LkmC/Nvey0iHP+5jlXPQo5XNeTyRCmJ28X
 9PqPbhyyxT+RWiXUGCA==
X-Authority-Analysis: v=2.4 cv=OqzaWC/t c=1 sm=1 tr=0 ts=6b1637d7 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=Byx-y9mGAAAA:8 a=EUspDBNiAAAA:8 a=a5ZwJjRnDhLTsjx5mxUA:9
 a=QEXdDO2ut3YA:10 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAxMCBTYWx0ZWRfX47V6uRhOqjgC
 wjNbD7/K4lrasGF9Tuj3iIFfZmU+ibYcMMYgTrGrOcrR1YfUqNJGtbVFXQ9OUG3hW/+fVU13h0M
 uxKFWmaiK0WWXfVhAl/WRZIemvmn2ZE=
X-Proofpoint-ORIG-GUID: NWsdS_WJx-CuhPjdBr42SMGdzv48djJU
X-Proofpoint-GUID: NWsdS_WJx-CuhPjdBr42SMGdzv48djJU
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 suspectscore=0 lowpriorityscore=0
 spamscore=0 clxscore=1015 bulkscore=0 phishscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070010

On 12/4/2026 11:12 AM, Ziheng Wei wrote:
> In _opp_table_free_required_tables(), required_opp_tables is freed and
> cleared before taking opp_table_lock and removing opp_table from
> lazy_opp_tables. A concurrent lazy_link_required_opp_table() holding
> opp_table_lock can still find opp_table on lazy_opp_tables and read or
> write the freed required_opp_tables array (use-after-free).
> 
> Unlink opp_table->lazy under opp_table_lock before dropping references
> and freeing required_opp_tables. Release opp_table_lock before calling
> dev_pm_opp_put_opp_table() to avoid recursive locking.
> 
> Found by LLM-assisted static analysis. Compile-tested on x86_64.
> 
> Fixes: 7eba0c7641b0 ("opp: Allow lazy-linking of required-opps")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ziheng Wei <zihengw03@163.com>


I reproduced the UAF on QEMU (KASAN enabled) by adding
a delay around the kfree(). It goes away with this patch applied.

AFAIK, The same window can also:

  - leak a reference, if the required table is linked after the put loop
    but before the kfree();
  - hit a NULL pointer dereference, as the count and the array pointer
    are cleared without the lock, so a reader can see the old count and
    then the NULL array.

This patch fixes both too.


Reviewed-by: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>


> ---
>   drivers/opp/of.c | 6 +++---
>   1 file changed, 3 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/opp/of.c b/drivers/opp/of.c
> index c773766e7..cfe5b8111 100644
> --- a/drivers/opp/of.c
> +++ b/drivers/opp/of.c
> @@ -123,6 +123,9 @@ static void _opp_table_free_required_tables(struct opp_table *opp_table)
>   	if (!required_opp_tables)
>   		return;
>   
> +	scoped_guard(mutex, &opp_table_lock)
> +		list_del(&opp_table->lazy);
> +
>   	for (i = 0; i < opp_table->required_opp_count; i++) {
>   		if (IS_ERR_OR_NULL(required_opp_tables[i]))
>   			continue;
> @@ -134,9 +137,6 @@ static void _opp_table_free_required_tables(struct opp_table *opp_table)
>   
>   	opp_table->required_opp_count = 0;
>   	opp_table->required_opp_tables = NULL;
> -
> -	guard(mutex)(&opp_table_lock);
> -	list_del(&opp_table->lazy);
>   }
>   
>   /*
> 
> base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa


-- 
Thx and BRs,
Zhongqiu Han
