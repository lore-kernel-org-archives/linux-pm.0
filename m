Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796834611;
	b=gVI5uLRpG9P1OpdrFKaiZO2ILRD3CS3bv/X2qL5+lEKGzCpsLHoyAiY+jTvArKJ/PSz6
	 F5dTa2AIWFPwSwVh7luj30F5uGoWOms9SsovkcP1eqY8ZAD8ISiIqGrPQU/iJaB7+yyFd
	 fqsVK3U+tXlpOQd4DRBphiGk5grD+w/xhGrpcG20gQnbd1USqFheAJPa7ybPPAuQqMl+0
	 V0AOk0sKqXXqNxeOB7259LgqjZP7coZtFi48tHdvdnfxDTHixNl4STvbnYEK1cWuLP6JE
	 uARRa177IE0Gt+EKp9z3WQXzUm+ft0ZMqXJXiy5KHqzd6DV6Hxh412YcqGtTZjqH+vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796834611;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=LM2eVmU8likeioR/5GlD2kAE8eHYvR+OvftVlZFIENY=;
	b=LaPLMjWq0Pxtr0hrQRTW8Cdjsnh7zGN1wmm9iUjFJ9EEgLUDTH7KKDuJlXcUcgQXCVRe
	 xhjFp/tpB6a6JmdwZ5SqCQ0Od9PO5YrqC4BWMD7jaEgkWASVx4bGawEXDT3gRWCWemuRK
	 ZUTJmRw0pRKI7ZKsgGwqy5UmKCtjQqE6qgCyDlSXHix5mU9wi5/04e/hBx/YGIpVRuNMU
	 g7tcCZNd/rN78HtXTNLaSBmPV8xUy1BE/jXjYkKheHHaDFS4RQusi/LyoYB2XudCR46w1
	 uX8aHsjOjhKglpsIeTizY3ruIoH7nvLjQB/5ESBF3U7rJI6IWLJDn1FliQEMNTMLm8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UkeRYqTr;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N2ZU6hw7;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D26760A2626
	for <linux-pm@vger.kernel.org>; Wed,  9 Dec 2026 16:43:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D26760A2626
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UkeRYqTr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N2ZU6hw7
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9FgOXo2096319
	for <linux-pm@vger.kernel.org>; Wed, 9 Dec 2026 16:43:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=LM2eVmU8likeioR/5GlD2kAE
	8eHYvR+OvftVlZFIENY=; b=UkeRYqTrOCoN3RK0du8RWe2v5cxZz//1nYXm1kwW
	VvaWQzuCheh9shRMqkHyQVxS5IHqsg30F682eeQAHVjWvvnL+mfSi/6av5yvf5kv
	rUTuc/z/v7Zgekv2MCUm0hu/HzPeZNOoJNzZqkK4IJixhgi2nJgKatjUF68WZ6I7
	5vDqjOWihGQv4oHygUzVwGHZ58a1DDYULa5z8jNeN2gPnL00Q6zaDcYJa3lm7uHV
	xiWxz69g6slApAaOXTysZOuT3jzJd2+lEq28U8xGsn3F5dClddyVuExBBJNQ1mXh
	reMT9F+3OI48XoWapnPsb/+woW5Dl9i4Y1Jlly8bhmiImg==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8mugjh9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Wed, 09 Dec 2026 16:43:30 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-536720195ebso17625261cf.1
        for <linux-pm@vger.kernel.org>; Wed, 09 Dec 2026 08:43:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796834609; x=1797439409; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LM2eVmU8likeioR/5GlD2kAE8eHYvR+OvftVlZFIENY=;
        b=N2ZU6hw71Va6vEd2fE0L9fF08fRhoM51yO2SWyt6epHtw3C/LvyPxhfGBa+GDI689G
         U7/BcbW6WuCrBJcF6q6ZTDTkj0ZC+EzFRgNf1gienyFR1Y3U4rvE9yWNzHGqZcB6WVkO
         YN5EgbZ0n+cz+lCgKp4BhZdXQRFLNg4yKYELSc+al5YXh5HQmCcNtAQclfFeh6vLM5Nm
         maMJjI8cvUIEWjEHlLLwqvagnqaFDqa5cL6NifxxTNrbFuZntDfRyneTSjhLvTcUfUD6
         M6SruQx+EcOgoHWXdzfdV0t/ig1T6VdjgsRPBaJE8IUthKJvkg6u1+JvxfvRnrzMVqNJ
         zAag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796834609; x=1797439409;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LM2eVmU8likeioR/5GlD2kAE8eHYvR+OvftVlZFIENY=;
        b=eMlgchdHKH1xi4HxsPd5YcDLd+MlV5U3V6W3z2vDDjoBSEPQN6mvaZiN+wPgDqYcjH
         wsmcon4pVovN1neH5VviP0UVIgMaMjX0uXS7Lhs0POv1dJalO2hvwn/TPDLYdcCzzvrc
         MsgyEozRsUNWQubopBq7Yoswe0iyLyK8SqI6bubzjn2TR9gk4R8fBzOSC+ZhFFQvdJIn
         Rct92JACvzT0XJISS0vDlwlAso0i1Vpmzf/a11UiW0ejQytVr3o2v2+6Sv7+qqcgEK/u
         r4pnigqrNE7O4jjTJxKa4Oy+z2Ig+Cg0c9V47NhwaP7RGZF7r/OOWu+7wWITJT/1hh+X
         N4QQ==
X-Forwarded-Encrypted: i=1; AL+hErHvc1IjoRd2ed7XdVPrbvqy+uWjZsryhtU0H7OVnLIzKarQ2bI4Sq0xFtN6EitIvf7ugr89C+a4Dw==@vger.kernel.org
X-Gm-Message-State: APuU4Z8GqJsFN+q3VC+t27YK/xNBe5XFvfgb/TZOw40Y7jIXMlax9J+m
	oQxBoJyTMBZ+jgNebyGzQ6dPDZtX7E8sZWgXg8ATYDVdxwzW7/f1HaCOLi4FPGsr9+Y3rSR2+si
	26GPA+FiLemFx+02YKPYNxadYxNfoBSBl99TwPYRzWIANX6zgolCHqM3YHR30Aw==
X-Gm-Gg: AZFdTZcPrxTY8qIUtc8wsrh3z07k0zcLms8RAWvtwFZOqBpl0MAm57qbWHzFX+b9sLg
	BR4cEQogwCvxoFhZFj2H/RJUey8YnwaG2H2RfLNL0Hi+IFOBiJ56u0R+m2A96M7xaucbHV/ktRK
	ChtVQ0tw6lhwTtaUTKaBPXljrGxHB5B6mAndheHBjPlI7amVJfaUcwM8nOqIidXA20p5MvxjWTt
	ukdphBSL25gAxiq0hYzgkEataX1w9SyRnMtKnsPmyiMTWHb1E/lVEP3nigP2TIm3GHKetoFEW/H
	UYXn65n3Z1HcQf6R13rtQCkEyaogLwtB8Piu2d3t0MliO6gZkSJd9hXyfkSfK9h6fq2LE5kXKU0
	y/Px7W3/ZDoIpeb7rZftr4DWGRdelTay8wfJM4Hq7r8lm9139ziT4HNc7aWLkbbeade4o
X-Received: by 2002:a05:622a:2506:b0:54d:ac62:b7f5 with SMTP id d75a77b69052e-55e7d8ca179mr45974811cf.3.1796834608802;
        Wed, 09 Dec 2026 08:43:28 -0800 (PST)
X-Received: by 2002:a05:622a:2506:b0:54d:ac62:b7f5 with SMTP id d75a77b69052e-55e7d8ca179mr45974271cf.3.1796834608271;
        Wed, 09 Dec 2026 08:43:28 -0800 (PST)
Received: from mai.linaro.org ([2a05:6e02:1041:c10:7d20:e20f:a77f:4ef7])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0f1e9e8bsm43349415e9.4.2026.12.09.08.43.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 08:43:27 -0800 (PST)
Date: Wed, 9 Dec 2026 17:43:25 +0100
From: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
To: Julius Bairaktaris <julius@bairaktaris.de>
Cc: Daniel Lezcano <daniel.lezcano@kernel.org>,
        Amit Kucheria <amitk@kernel.org>,
        Thara Gopinath <thara.gopinath@gmail.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Stephen Boyd <swboyd@chromium.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        linux-pm@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH] thermal/drivers/qcom/tsens: Do not arm a threshold
 outside the trip range
Message-ID: <axmFLZJuh9fJ64nZ@mai.linaro.org>
References: <20261206230508.629715-1-julius@bairaktaris.de>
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
In-Reply-To: <20261206230508.629715-1-julius@bairaktaris.de>
X-Authority-Analysis: v=2.4 cv=VOVIDNPX c=1 sm=1 tr=0 ts=6b198532 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=lUH9N0Gdr67yKwTaVhUA:9
 a=CjuIK1q_8ugA:10 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-GUID: q96NDfy0lJn4cYx1qaStRxrQrbOWG1qq
X-Proofpoint-ORIG-GUID: q96NDfy0lJn4cYx1qaStRxrQrbOWG1qq
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA2MiBTYWx0ZWRfX3WdOY2ui2g2d
 ZSed2wee3Oun235lKQYnOoKYbVyTOsiTlIA0F/oMfl8S9Efukf6eKvjvw5ncpCpto+MI2eC8I8q
 2rPDtntU2LA24E8uD68QwHBABij0Qew=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA2MiBTYWx0ZWRfX89kcasLU9yXn
 ACcxhULhnGcpD9Yc1mt/7lUsScBgNJQPezZNLGrdo6+03ASDC1jUl5R3WqHEGus9jXrHwqgwjF+
 +iiZKxq6tgG08tyIW+5ut9aL5n5ebIVDuVAIhZ9Np1bdyTKSiWpQoxEINcwPXke/WFds1yswZ9y
 qOZACh7I+zTMPE6FkhiTlnBwIJwkRXvThMFZW9bK2/IV5l0juGPKFBZb3lj1Nq5A0A0OKBuuoso
 Y8HnVmDNdkxvehRtmT4rrlQWjpLLYxXhAyYVn5/Qjw1JySSNSIJyPRwY7YjsC+Bq4IkqLySdFdx
 QKRf9yjaZqswmKhtCAo4EFSx95JcwcmYM38R3v/6rGpv3RA/MDqN1F4iF937hQzeJKMb1Gcyb1x
 L3c4kbLfr3oWMxt85bpx4zlBbNDyvKfMKwSVUKqzqcQn6EOceweDUKnz1NTdFy2MVLKNyeYsPjv
 uWLaIwjuVT3IEjGQEHA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 impostorscore=0 lowpriorityscore=0 bulkscore=0
 priorityscore=1501 phishscore=0 malwarescore=0 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090062

On Mon, Dec 07, 2026 at 12:05:08AM +0100, Julius Bairaktaris wrote:
> tsens_set_trips() clamps both bounds of the window to trip_min_temp and
> trip_max_temp and always enables the upper and lower interrupts. With
> no trip below the temperature the thermal core passes -INT_MAX, which
> becomes trip_min_temp: 0 C on IPQ8074 and IPQ5332, -40 C on the IPs
> with ADC-coded thresholds (v0, v0.1 and v1). Once the temperature is
> below that value, the lower interrupt is asserted. The threaded handler
> calls thermal_zone_device_update(), the core computes the same window,
> thermal_zone_set_trips() returns early because nothing changed, and the
> level interrupt fires again. The same happens on the upper side, from
> trip_max_temp up to a trip above it.
> 
> On an IPQ8074 with the lower threshold of one sensor written above its
> temperature, the uplow interrupt fired 42555 times in 5 seconds, and
> the handler neither moved the threshold nor masked the interrupt.
> 
> Arm a bound only when it lies inside trip_min_temp..trip_max_temp, and
> disable the interrupt of that side otherwise. -INT_MAX and INT_MAX ask
> for no event. A trip outside the range is no longer signalled by an
> interrupt and is seen only when the zone is polled; until now it was
> reached only through the interrupt storm.
> 
> Fixes: 634e11d5b450 ("drivers: thermal: tsens: Add interrupt support")
> Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
> ---

Applied, thanks
