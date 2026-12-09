Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796831398;
	b=RQRl4YO1asLRqkiELsIXPIZpf0rpAOnELgbtX5iVkpRcUc1maSP+Wb5ogCXQNVa90thE
	 ii01Q+dtbxHAmAM7YfEBiS8lhepAvT7cfF3wEDfcc2oIO+gv1hKFlsz53QneRBXctynG5
	 xYY4BFFtxycKNnQsyXUJvvKLPSgPEPXVG65R9zz/+WDrJ7rDH0Sz/Q/fCRDhdH3a9yD6N
	 RoJ2Emp67DP2NC3utEVW6lpEHosVV+hb15/mby/KvRTgQarvCb+b04aR5MTQFfHkrLqc3
	 J55AGV8I1KLSJYKsm72hJfAZZRaICBNlOPiUJ0Af0ebWmk36TyzWfoifMcwqEs5d0AA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796831398;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9RjyjXwJ/RwdTNkmW1q1ygVHK0NRVkdXIIPw3Jj5Lmo=;
	b=aMAnL50+Z0VccR1/2i/n+7nNLWIfJMPhvWOwtkWAflwQvGYnLtaNlxTCahIjRMnLsZkl
	 xd2JIbP/5aNQQM15M5ObBzlKrLgoR3DO+QoYWEkVmUuscIZcBf+7OSZKijG5Lbdn5THAo
	 rDhU2Y2CDd7bSaaYVRS1zGOXMzNK40VnJWsO1HgVSS87pfnAtOHFLbMIzBJKra53Fk4Q2
	 BOtQ5ZkDHH+Y6/fmS9AG2ZfxkxIq8kWPddv4Z7ql0CDbi0pf3k4DW2rGbeT+M//95bD28
	 mAjLgDqBQFcsKfP5o0ZXoEefB6SzXQdNZ7CgOxuFfuBPeLDNHjgpdNuubQH5Kg3/3GQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EXRIMe17;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=f2byCi49;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DA87606A31D
	for <linux-pm@vger.kernel.org>; Wed,  9 Dec 2026 15:49:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DA87606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EXRIMe17;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=f2byCi49
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASngE2234460
	for <linux-pm@vger.kernel.org>; Wed, 9 Dec 2026 15:49:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=9RjyjXwJ/RwdTNkmW1q1ygVH
	K0NRVkdXIIPw3Jj5Lmo=; b=EXRIMe17b5ZUiCcLzStBkr9puJtGaBSNQ83+UZ+X
	4F7fL6VdmUj5SwwoNedOVNBc2TGcd/RN1SlvFeXwDQaXCrFn70n47IQRU7AhPzbV
	TifFkrsHV6Sk4AB4kw5VLzZ0rAU7hycYQz5Vp0EC2TiKK473z9accq6zZOVR2e+d
	4zcWOyonIitCn3uB9960F42kP8UaBFTdfz1xTROgE/TiESRWdBSat/lXJ/N5Tqc+
	ydPLUSSCLMtWZaFbIo1IQt5Am6lub+xaM0qvRlUmTrsB4WEDzBQBJSX+0O2cwf5H
	01QAMjMYgN6BNU+QgiLgDLX3EAB83cU753TsJxifoT154A==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jewtck7c0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Wed, 09 Dec 2026 15:49:56 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55e498d47efso18741101cf.0
        for <linux-pm@vger.kernel.org>; Wed, 09 Dec 2026 07:49:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796831396; x=1797436196; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9RjyjXwJ/RwdTNkmW1q1ygVHK0NRVkdXIIPw3Jj5Lmo=;
        b=f2byCi49De6AU3IxbLVsG6MJaL99eEpYIFTFoe863e8v3QmvXDltS02MT+iQkBT9RT
         RnnLA3/PeqWPNJvMZM6G6d/ACeK+00ejSEj9jLQL8SA2RUdDK2AgZEls5EASwjg164By
         0/UPTPEzlRqRrplpQlbYS8fssA6Tt1nLU+7W77KoLhBjphQntrDX8KcVwaxU67OwsK2q
         7ktWon8dmCDjcjI6wFxf+I40FGDXgaH/m5A5v3lZt2tn106XiMMb9kaMw+uF2rPoAopM
         4HtkQqh4uj7qjsSISEnE2gR+FSV0gqQGh8rKO8U84SQx2axETV4HllAAmRUyJakGsvGI
         MCkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796831396; x=1797436196;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9RjyjXwJ/RwdTNkmW1q1ygVHK0NRVkdXIIPw3Jj5Lmo=;
        b=2y4YXv6ezcSGBFjsVN7sb+vAEnBpl5vsuOzeD/yR+xotw9TG63IwkoGrJMYvTK+YMd
         g8Rm/GBt9SgjLWi8ATpsCNNGJS9LdJ6nsKmXFyNXvMRuY3iaaklZ+/z2sv1eZClhDucu
         /iMeysJba/Hd9pIPuTXue53wl8oT5HkcMHGtAk8giHWQdcx5HZ+wJzDAiihTyDzg9Dk/
         qBpWmNULdfVhnWYW/B6EmVYyVqu26zTCf9TDr4eR/4iw4bqPyCzogaAKSw9waUm4Mfw5
         xbgd7jzajWDiQMBtu1VfBZvNtBcCd5Sr09XvRlDOPHs5xmWDwR2JGLL1Xxh4Xb84eWzz
         /v2A==
X-Forwarded-Encrypted: i=1; AL+hErF9NcMBhWbvJmJEouukea/ANhqHiEYdldVSzdgY9m4cduEWz6PUL6ACeJ44oPN/BfU3C+TeEIvjmw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHAEFDsGcXvDeUvGNjl5p2ocFhSoiAlAe9fqGq9JMeEqagw3Xg/
	L8uYrbycuFI+7GlRz+8ZZcU98KZqoRBpyeZtLbR99YAQGW9sVVhd+TRLr79Z4/wU0IldLYRauU2
	kYsJ7YinhwddIAzIqUSgs864nYir0gGRMmgx2CM05aEnBSK4zVb+f0EtlfZ0d7g==
X-Gm-Gg: AZFdTZcqHzbMnCqnASWGs5De39i95/uutBQn5zOaikcn7/dqCo5U1z6HL0661UkJ502
	w5UFFN5KZdxjX2PWiZ42P+8pQHtRn5T45pdTD/B6fFhgWp/xvmWXDKkrww13AFHtQmeC0Eotydh
	i4kuaEn01zvs1s6WUffLR13YnhemYUdd8LC7LGp6WNgy2Y6QUc78doIaMEgBqAKecMVRMc0aAsh
	0Y+qAZoaMT7OZ+jdiOlLkcgIhaye3DHcPy54gPAmtBWosYrGLHaWVOPWaiH9qnGGIS/raw80gD1
	ryfnfIYhWCIo9D4xm1JSsib0+P8cAcD0SNbRkoQDth/QoGvdsv474sFK/9gYmivuDpN+c0XfsEe
	XZGg8pAEAPKBGK9ZETM1+VfLHbWWRHh6jqjR8/3RpLs9mBDHwSf+RNgLN5XcU11o3IxiY
X-Received: by 2002:a05:622a:4d96:b0:55d:3669:e04e with SMTP id d75a77b69052e-55e7da151d4mr42179911cf.22.1796831396026;
        Wed, 09 Dec 2026 07:49:56 -0800 (PST)
X-Received: by 2002:a05:622a:4d96:b0:55d:3669:e04e with SMTP id d75a77b69052e-55e7da151d4mr42179451cf.22.1796831395424;
        Wed, 09 Dec 2026 07:49:55 -0800 (PST)
Received: from mai.linaro.org ([2a05:6e02:1041:c10:2e9d:5648:516b:2d75])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11d3ee92sm47317555e9.1.2026.12.09.07.49.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:49:54 -0800 (PST)
Date: Wed, 9 Dec 2026 16:49:53 +0100
From: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
To: Pengpeng Hou <hppiscas@163.com>
Cc: rafael@kernel.org, daniel.lezcano@kernel.org, rui.zhang@intel.com,
        lukasz.luba@arm.com, miquel.raynal@bootlin.com,
        linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] thermal: armada: select REGMAP_MMIO
Message-ID: <axl4ocLqwDr_O125@mai.linaro.org>
References: <20261130130142.78229-1-hppiscas@163.com>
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
In-Reply-To: <20261130130142.78229-1-hppiscas@163.com>
X-Proofpoint-ORIG-GUID: WmrZEIGZaa5kaQyQi0Xu7IrZPJlNQIkn
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1OCBTYWx0ZWRfX095NPO7ycEq0
 b7gw7My3NquxGPCYzOIO1PkCpAMdI0o5m7PCIg992KRFyts3OfP3NYap7tWP3ohepjaSpY7uyXb
 WQCetAaJEK0Rc3yQORhr+0+JO57h308=
X-Proofpoint-GUID: WmrZEIGZaa5kaQyQi0Xu7IrZPJlNQIkn
X-Authority-Analysis: v=2.4 cv=XLal2ghE c=1 sm=1 tr=0 ts=6b1978a4 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=Byx-y9mGAAAA:8
 a=Yhi1oHZ5zbdxLsb3pL0A:9 a=CjuIK1q_8ugA:10 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1OCBTYWx0ZWRfX/fnZZmKyZOti
 fvO5p8kCFDpQhkatPi1FeGn2Ni63HG3lOfhtmbN9+/Uu4Umywl5UKHpayoyLiNAEexjJuw6wIx0
 oAQJt1zoxhhoqNTfvnBTC1T3oTsI7ZFLP+CNC6KSCvaPG56H9dSXjhrKwSwn7ZhGilLEElnDIfw
 21ZvCQ6FhxhsRNAq2ZdR8Dl09XcWgr7RgTlFh0Q1IrfHsI0Syj9caz1BOZIPiRE2+hqMFDNc6W4
 EwVDnk+eBihu4yaSWAR+UMbT/jxePRJeZu7vIweOTjnmPw7JfHgpV2fkAj4OdFdwl8A9D3w9aUj
 GyHeNreAhWm3lMoDnW4HKikJ1SteeHuJeFWUVR4vSAtemfjIio1GP8iqC14t6pObSfLO8HehCV6
 YMVK691Z7XXcOgMXAaRi0NQrpu96CFiyzd2FxhOvTinwKOqBKCqAd/g6qHfLP/umc4AqKhjebML
 qoUSQR8DHbIqA8uyRPw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 clxscore=1015 impostorscore=0 suspectscore=0
 malwarescore=0 phishscore=0 spamscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090058

On Mon, Nov 30, 2026 at 09:01:42PM +0800, Pengpeng Hou wrote:
> armada_thermal.c initializes an MMIO regmap using
> devm_regmap_init_mmio(), but ARMADA_THERMAL does not select
> REGMAP_MMIO. The driver can therefore be enabled without the
> required register-transport implementation and fail to build.
> 
> Select REGMAP_MMIO so the backend is enabled at the linkage level
> required by this consumer, rather than relying on another driver to
> pull it in.
> 
> The issue was found by our static-analysis tool and manually reviewed.
> 
> Fixes: 3d4e51844a4e ("thermal: armada: convert driver to syscon register accesses")
> Signed-off-by: Pengpeng Hou <hppiscas@163.com>
> ---

Applied, thanks
