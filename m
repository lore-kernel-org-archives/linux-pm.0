Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796729183;
	b=tIXFDadDJVijtlPOwuRCy2/eaK/8rcC5rGKhBRj6rkd6/cni8tLouP/8tmMoh6O8hbhq
	 8FwDF2vIKyzjCB8p53xnu/CBhXiwS1bv9uMXWOSZb0GwPOhLBZn9Fy7cnEYF6qyI31U7b
	 vloRaDHPJ6If9bGcm0RuCMe6hRIhW/+yow3SVU3aSQbvc/z88PgAyeii2K9efYXdbtjJA
	 4VI7MgkrS4aegJGNHUfutDG0I69r3R+s1tV2BYcJhoLd3zp4HPuJT7sZ+GrEbqC1hjKxb
	 kHoIyqZQBLthgmFbmhwfsap7ZRRVpcCayBoYoA34mXsCNpLlyJbUsUQcwFd/NUbpcUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796729183;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=k113fL22EqaBT0fOmoVBNIjul10ZB8WV5dyRgltnRv4=;
	b=WHVYzm24FaxiEHavGdVTG/ZotOuM7Z+gY8xkT4qmLXxceC6JjN9VOvmSqLmetoR7TBzp
	 XUJL80C+tjcH9VjXTzVLD17x4UyMNRa8Dp0C2SLNSXmnRv6OQx25uyyksScToSCxhpi/0
	 7AN6mQQNM+ZMliGOj+2Gw/cH36IFjfwYNMVHpW2HZFVbFQKfO3r9CwxTd77/H/MG7mmPa
	 Tt6YdZucp7P2lT0LNajLpYmSAkF1eNjMC7195g9oLV5OBZePzPJBLCaRlKSr9nY9vmov9
	 Fh43vNjf9aeSIPLtqSm6ZmFGoyyo3pIbFf6mhowzM5LEkus5xPcmASJW5bR4Z7khzLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bmM7mvoE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=U0CqWd0u;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6573606A31D
	for <linux-pm@vger.kernel.org>; Tue,  8 Dec 2026 11:26:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6573606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bmM7mvoE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=U0CqWd0u
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8BQLmO566239
	for <linux-pm@vger.kernel.org>; Tue, 8 Dec 2026 11:26:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=k113fL22EqaBT0fOmoVBNIju
	l10ZB8WV5dyRgltnRv4=; b=bmM7mvoEgRib/KPB9Vkm9So3/X8gizqB/G8KHRqm
	eJE5XSCuigGSl8Zsvfc/aCGsmFoOW3obb9RvpY9a3j4Si1LisBAxiKoko+ChajAl
	hmJuxsyTot6zbLOsa1I+Ko93+NqlpTYdugwFVrC5sxhrwNeK5L7ZiIgnq/DlSdmh
	RmH7MuCtk5GOR2bNV4ZSm7//r3Nw1VlWgf2cJLzjmGrRV+WfNtCOnGgM/IhS6JqQ
	t8l9uQPu+GIngAJ+oRQK+geaquvVVU6RRsTk2I1ub77xXWRsQ2VckTqygTRFLzKB
	W9qJhieZq2hEmg6ejx5SRiRCQNQTHGFmwzF7QQXYs3bOSg==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee890n9c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Tue, 08 Dec 2026 11:26:21 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7cc4149b885so3368553137.2
        for <linux-pm@vger.kernel.org>; Tue, 08 Dec 2026 03:26:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796729181; x=1797333981; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=k113fL22EqaBT0fOmoVBNIjul10ZB8WV5dyRgltnRv4=;
        b=U0CqWd0uwaOEwQLvuvtz92krP6aQEjrjScyD9RL+kMvEflQCEo124xKVhqWdDi6TgZ
         eOnwdelb8Cv3mt1m8ueSPhVhg2y283wvegXrhXOizBUkcOtuNMWfSLXHC5bz2dGYpvJ8
         xKq98BpxaEcbT0xfntZHXTuu2Ij8GZySivuK75HswIGGIkAckSp3ZYVbikZy5iTXD75s
         z+GmaMY+ff9cPZlrl4n+uKcq7HVmD12wDwGrLdRdcNdO7fV6GRFPzoXEuQJu2e/Gkcx5
         KnOhd6MLiC48asCQMCR2X5NOrCdWxs6qN5OCfQHKssll+S9K+xXljjVlU3ZhaGf8o0Du
         fNoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796729181; x=1797333981;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k113fL22EqaBT0fOmoVBNIjul10ZB8WV5dyRgltnRv4=;
        b=rUM+Z4etBXS8Mh8pxH6i8NxLlcSG400QhqnLbHnCDRcQ/sDINr/84jGBJAHZasKYP4
         9vS/gCwNVE40QaY5U5EO9L+v3vWc0C919Ry8aE8AAUPEHGJLjFXWXEIXOhDgdJYNTKi6
         hMGHQO7kBGG43YFQRFoJHDFiyWEaMRZvKVs1QI4mei2pOJbFBfOM1BZJUQiu36jdnBU7
         B1lorIYguIuWfEeq1QaK1ZBQeAKUSqKOugOmEQdKf1XWAKKUjcg2Z476/FgAPVeK04qc
         JSToR/etFQEdQg86HIAShyG5+NpxqwuplstoM8Rmdtilxt1Ffb6kiWG/w9pJIgq3+HYl
         M5rQ==
X-Forwarded-Encrypted: i=1; AL+hErF7gZgmma2qDEZlLR4isWilIW3D/YR6pBojDQNyPeqFxxieuSvZ2nIwDRpp2jDWaGngbocYX8jqgg==@vger.kernel.org
X-Gm-Message-State: AB4q+uERH0Ns1bDQvXefUFdfGK+DctYRumpSl91z1/Vlr6/f/ytM3GfL
	PKXjnRIBN2htzftw7DE04wIxDseqM65yA7hNh8W/yFh4daKgAnIqXjXuoQMadYNlWCunY2mfaBB
	2ywEWFx7t190HL8oT/10EDrWKC6zW8N1sObPN2mgSVPmXTDH2920tiVk9jIBYPg==
X-Gm-Gg: AZFdTZfV3eGDTGeQ7EqaCqiC5rxDHqJdWzZDTRIplqFRR5wbnTDHcXhh57vMIXevcxh
	87bmiv5CRmIUYwAsOThm+NmAn9XqoNFDkapSsHfCpaB2dL+3uuKK9ouGhiITX4BRjEU4Mof7z1c
	JkHHvbo5w6ZwzubfgNd1DcUErWzB63khQvkkwbECTt0s3ba7t1yl/LFMZVsj3V8LPAcCahPOds3
	MuUIAd/iY7qdwOIYYwVHGy82X4dqAlAhrF5qPodJDlI6p5kXSGTWLOxrWiSRKXUZt1/aNjCRedC
	TB8wEtPhJRrbEtV7q0fVD+06E12BRF80PXQZiC1FbBlPmqLk2h8ZuZlW3YPfJRR8DKeRsmxdpPI
	cPTHx6LExg2cmDku/oAFnOO3RxnvOdkTcmz+Tqit/tpl19625oO0t5RBSew/Lxg==
X-Received: by 2002:a67:ee4e:0:b0:7db:e29:cec4 with SMTP id ada2fe7eead31-7db0e29d5a1mr5339753137.12.1796729180748;
        Tue, 08 Dec 2026 03:26:20 -0800 (PST)
X-Received: by 2002:a67:ee4e:0:b0:7db:e29:cec4 with SMTP id ada2fe7eead31-7db0e29d5a1mr5339726137.12.1796729180046;
        Tue, 08 Dec 2026 03:26:20 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174ef2372sm31742835f8f.59.2026.12.08.03.26.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:26:19 -0800 (PST)
Date: Tue, 8 Dec 2026 13:26:18 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Yiwei Lin <s921975628@gmail.com>
Cc: Ulf Hansson <ulfh@kernel.org>, Frank Li <Frank.Li@nxp.com>,
        Sascha Hauer <s.hauer@pengutronix.de>,
        Pengutronix Kernel Team <kernel@pengutronix.de>,
        Fabio Estevam <festevam@gmail.com>, linux-pm@vger.kernel.org,
        imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH] pmdomain: imx: imx8m-blk-ctrl: Fix runtime PM usage
 counter leak
Message-ID: <vxp53xc3ic6qlpf3juanrm4cq2wznzs77jcuebiu4i3txakv3g@q4fyj3efy7wv>
References: <20261207171927.59379-1-s921975628@gmail.com>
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
In-Reply-To: <20261207171927.59379-1-s921975628@gmail.com>
X-Proofpoint-GUID: WKaB5-v7TbHfgvgkCNaLd8t9oxs9zWaJ
X-Proofpoint-ORIG-GUID: WKaB5-v7TbHfgvgkCNaLd8t9oxs9zWaJ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzOCBTYWx0ZWRfX9YgJxl6pQ2Gc
 SYb851zxNKYzzo021wUAl8jDeWXgQcuyhoS6uNGmnhrNsyifU9c0PkygUaPi8gy4AB6Q+nGzHoY
 hKXEQgLptEd5jnfabV7rPQuaYoWjyNcSz3APZ5tu8hJK+M6LMyiGi/QM6TNGHNt1fiH8/RzbDUp
 q8SyKMI4M2Q6LO/kpnYLTDkNicOmX6/FG+dPXOpVY/tJDG97Q6zJwWqhwmJWxBbir+Yd3yN559v
 0cXl+YKcI38bEzZ+nJimw9bvIsAtobb2YzrmoM4KP5+mq0QWSkFgarGfA//TxlF1iSk8T1TKzI5
 dhNsf47mhNBf0w8jBP19pN0VlTIzvVwPeLxE4RbbKoOE5ptlnnBQ8cO9TPmIJcliIxed/CB7ZcL
 DNhuovbGCj4xEk7b3W1+w1eBJVmALCEQwhlCKNco896lWgfC+Wb42YDqdvOJl+3yXBGuphQjVKh
 yrKz4dkGFnOqhqrHxYg==
X-Authority-Analysis: v=2.4 cv=KIvPn1Fo c=1 sm=1 tr=0 ts=6b17e95d cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=-Av990TKnvS0KlA1dWQA:9 a=CjuIK1q_8ugA:10
 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzOCBTYWx0ZWRfX4HOuraX/YaJk
 wQCbY+5FnITF8Pea73VZthnRN6shVHTyoHTFU9XPP3OUTtSvdovO/+idcdD4pl2TcSCnF6TxSHS
 7OpAMYg1TmkLIZAs4NvKA30WdyUV1Ag=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 bulkscore=0 suspectscore=0 spamscore=0
 lowpriorityscore=0 malwarescore=0 phishscore=0 clxscore=1015
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080038

On 26-12-08 01:19:26, Yiwei Lin wrote:
> pm_runtime_get_sync() increments the usage counter even when it fails,
> and the error path here does not drop it. Use pm_runtime_resume_and_get()
> instead, which leaves the counter unchanged on failure.
> 
> Signed-off-by: Yiwei Lin <s921975628@gmail.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
