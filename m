Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796225085;
	b=ymxOglMTGNFr5UA9UxsFffJHUnXLU1UTADDeIp92T7rnH98Ov6NbGiBNoubOvA8lsG9D
	 e32NW6XNP8uMwEsw3Tpq+ssbxo0+sCCcOYoJqZJyLhQ+ilxydMoUU8aO7mfRe8KpmdNQJ
	 m4VEkk3lnWJqPJxT/cMekZAX6lnERXfhExIVX8Uc7WG8Q82qwFRlCXKijBaJ5+lZinGeO
	 kmS4YTzIhzgByXZbLZ+lKehw/EIf0XLNQmq5sCMW4uObudq21BaLJlJG/as7p3tNX3o05
	 gMEn93k545oAGZ0z58bBj8nVHhjB3nL6b0gnVoBgpo+X5Jb8MbdvWf5OQoIsrHFKXHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796225085;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=gUEr4x3iAYkRjekADsaKRPljGkAyvDSMEntuh6TmvR8=;
	b=EtcWUCTJ8rmv2wvrKvLs9TVS4/qkbNrxZaWjS+0c4gFt0SQGAtjCLVDa5ufHyV8ix/hU
	 6alJn1tuJfrWiCGJacdL7fdPM1EfSKA7uNkoqtPNLhm9CG3rdELMHF34lPVWdwXpPMJpu
	 IfU1bpsWalwFzGMmZ4ycnS++YPagw22qY7rEMdZFjmNcgdyKaK9N8yoenaHEQA96GiPiI
	 EnP9qJt4t6+Tu/BvNkCMhprSGZe94qOP1WtMzH1l3R1d6tjP6xN7w6JR5L6pde0Wu5SMP
	 ak48AUDHV7GbHuaENtxVXuN+U3xdr8/wT6Y5AwPyvW8cs48VaW+k2x+eL44xdk5OIJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZCm1BFtV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EvWDXYg1;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EEAF606A325
	for <linux-pm@vger.kernel.org>; Wed,  2 Dec 2026 15:24:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EEAF606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZCm1BFtV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EvWDXYg1
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2FAMPQ1807304
	for <linux-pm@vger.kernel.org>; Wed, 2 Dec 2026 15:24:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	gUEr4x3iAYkRjekADsaKRPljGkAyvDSMEntuh6TmvR8=; b=ZCm1BFtVahRy+Vc2
	rkWiUyAGIuLJXBTby91Ouqbd9UAtZ7aeE60H59Iv1D2V9hceZMawflawOKFNPo2S
	wzNr3x7ZXi5bq97lqd9IFNk2mmGMI/DSWfqqKkVO6fMbr+NHiDBn4yuGpeQS5V1Y
	l3smzUd8al8ASemLD8McIbGQDsw+QBXNr0n+trcFQrbar2/T0I+5ks9wF2Eg1xy5
	XLbqQM30+stdhLz/uirbzv/kY/syENin6av9t8N5CHInZt/2AHjETg8gAFyArbpL
	mW/ayF25RaBiCjGB2lHVFYK9V2serF5rWfmMY0SRu02FH45AHOJ9otjFZoe/773T
	MYmU9w==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4janr7020m-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Wed, 02 Dec 2026 15:24:43 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55b9c41fc3cso34548901cf.0
        for <linux-pm@vger.kernel.org>; Wed, 02 Dec 2026 07:24:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796225083; x=1796829883; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gUEr4x3iAYkRjekADsaKRPljGkAyvDSMEntuh6TmvR8=;
        b=EvWDXYg1LkG/62nJgRHhzy79RCxzzGRMwXW58ih5Y4Nl2XREP4wSTDHe0GDi7yedKi
         jx+/AP18xEP0rJLno/FIkMpdRDrYODMQUCyuI0H98k5rDpFp5tJ6F4ojXge26Qpvb8/g
         TkJ1R/UvmU5a+OclMnZa3G4mdwKUXgof6JDBaSGMn5jUmciZmv3uSw+e7JQlgQJTYggU
         l/AGk6/CTOX9XCjZP8FO2dxTDBX3X7L3SaZPZ71f+MkyZU8XIPlgv58z80VRq7Uimaq9
         IMksTq8klpS/bJzIFRBmiroxQ9L85V69HY71SQfsImpEIKkCgvk0/vrBb2YEv9wp97eN
         2gyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796225083; x=1796829883;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gUEr4x3iAYkRjekADsaKRPljGkAyvDSMEntuh6TmvR8=;
        b=1aEZCnTNdpprjDBB1hhrQju9cF+wHkC4DkwxHYReX2MQ8HDGCrCjiAglFcm6praWDD
         ua2rOge/V7hkJmjuj6VG9XG7KrIaBIQg0IVwyTKDfKBZX2fE2eaZ7GW7fJJqVdKOTTRE
         tPuLwQqwuux+dIf5uLE7lTQLDYHhzC2KG+vwR1IdfUU2lMaf/7HBmfjBJT2laOtH0vo5
         hM/aXL/Qu8iIkwLmaiiwSJ31fv16xupevJDfF6tTvyn6+pxMUOW9NeSobVcx+T4/mHof
         6d4MufTP1fdZFTy7lWLVfonatfrQkL8GKDDLwA56YOExkKlNi80J2Gkt2YpaRuJZcRdU
         6bzQ==
X-Forwarded-Encrypted: i=1; AL+hErF8yyAczIT7wmczCeC4WDL2zk28T6V0UXeGWeV7JMnDTE2FJObAOoQE5HaGtRMx4IpNq947mZo3iA==@vger.kernel.org
X-Gm-Message-State: APuU4Z8AcNfz1BH74DB3W14odwf4F+8uLIYwdKyj8mr7QRKJWyNe1CRZ
	BNlObBSSvv4FOIBtHPQ+i7MPAmmcjN49abASBkqyikM7o0V9SVbWC5yJd/psR8tOnYdtkY89tuQ
	DMGDD8JtnurGazIPRdp7Crpi8qqPomXFn7KRjqG8GOfnH7W7BbdgXbzeJsRT7Wb+AAtCqRg==
X-Gm-Gg: AZFdTZePDC82Mas1par1n5Gtzl36+Ieebqb9nu6c3QPgkoKUMWYcdBuwBz/4JiQg0z2
	SZ/uIxzFnOTd1eRNYY8CGyns1QIgWk+ct7pgkOyFQNz6Aub/DxCWsSKA0GCWbMrxkvS+3M4qKF5
	Xene6nKozQXNK8xqOP694bHw97UJw7UgQvMsEq956M6EG0OqgugVMWVbxdzhpDznuVCZA8qMKtJ
	ebBEJC6FzqkNYsuCcG7zSOhs8iM0Cplwjt+griaoWBfFGahxZ7GQm2edAmp9LBzRv4WVXkQ4N8i
	OnzDuEIk3rweXTF8TG4+KQLKv+4/lXR1WFLCxPMax6Rl8muhzJe2wrW6/u6NFf7yoztddQxhvxc
	XSFQ26BlApkXdnX+VABBbiasYX/a8fzyDYJY7hEU84tAMCES6LldEJSBgY3zZnxfbaHBLxQ==
X-Received: by 2002:a05:6214:1311:b0:91f:27f:9dae with SMTP id 6a1803df08f44-92134a9d8f6mr1053694476d6.3.1796225083128;
        Wed, 02 Dec 2026 07:24:43 -0800 (PST)
X-Received: by 2002:a05:6214:1311:b0:91f:27f:9dae with SMTP id 6a1803df08f44-92134a9d8f6mr1053693836d6.3.1796225082459;
        Wed, 02 Dec 2026 07:24:42 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3ae80537021sm92386391fa.28.2026.12.02.07.24.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 07:24:41 -0800 (PST)
Message-ID: <21f42e7c-1fdd-4081-8f94-680ace89fd38@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 16:24:39 +0100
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
Subject: Re: [PATCH] pmdomain: qcom: rpmpd: Unregister the OF provider on
 removal
To: Tian Xuechen <202300460064@mail.sdu.edu.cn>, ulfh@kernel.org
Cc: viresh.kumar@linaro.org, swboyd@chromium.org, quic_rjendra@quicinc.com,
        robh@kernel.org, linux-arm-msm@vger.kernel.org,
        linux-pm@vger.kernel.org
References: <20261202125250.183022-1-202300460064@mail.sdu.edu.cn>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261202125250.183022-1-202300460064@mail.sdu.edu.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA2MSBTYWx0ZWRfX2Fe9gVV9BUDq
 sb05ZhqztK1NJdykINvM9M0XFy7Opdz3xcpdVxdehyVZ4sn3PIc4JAzZAtDQd1v2ZTwgtQWBaQq
 vazOyyAXb1iAsdNeX6K5QxmFdtLhY7o=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA2MSBTYWx0ZWRfX16LRThJwUjgW
 2ibk6UCqlRofROeVVv8phdAFRersXU0H3TSRVc47Jhcdp5wbmTPQ3sJ9swpng7ukdPjwse7lhCR
 CGkF9Vlr13U2KFowEMu5zRKzXzGO0KR6V5mvkeXSsbJRXBuJq17eBj3OxdZCN2SnDIOr3O8IOou
 nJuXYovVfk+PNppuH2GrRQa1RK8Uh3I/BrGjzJMJIArHFuEEdlhtySOsYavrfdX+t2du3t3DRv2
 EkrhfUQCwR9dj7UVSBjzNXqHH0u83j6zALt5CDtYlmfc3ojf4SQ4AqP5bnayXoCWVSI7J0/DHmE
 naQIDGN+1AwQBKOgyfnJ+lKpGr8bVT7auDBWxA2T5NIg3AQNKNF3FWX/Hqh8Q27n3jZLYXD0lGG
 7rqPIje4cbuCUhvbPdkSDBKg6GdJ4TGeywOig/r5NoTy4HILbKWYfKomrfNAeYNpfA4AZn29i0V
 A93e+TglXiyzLXoy/eA==
X-Proofpoint-ORIG-GUID: m5DkuksFdfo5JD8iYHc_-bPIiIoEWqZ9
X-Proofpoint-GUID: m5DkuksFdfo5JD8iYHc_-bPIiIoEWqZ9
X-Authority-Analysis: v=2.4 cv=fYY4WEQF c=1 sm=1 tr=0 ts=6b10383b cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=c92rfblmAAAA:8 a=VxScbdXH0x6wK50_QzIA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 bulkscore=0 malwarescore=0 lowpriorityscore=0
 priorityscore=1501 suspectscore=0 spamscore=0 adultscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020061

On 12/2/26 1:52 PM, Tian Xuechen wrote:
> From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
> 
> The SMD RPM parent depopulates the RPMPD child when it is removed.
> The child's devres-managed onecell table is then freed while the OF
> provider still refers to it.
> 
> Register a managed cleanup action after allocating the lookup table
> and before registering the domains, so a failure to allocate the
> action can abort probe before any domains are registered. If OF
> provider registration fails, discard the action and return the error.
> 
> On device removal the action unregisters the provider before devres
> frees the lookup table.
> 
> Fixes: bbe3a66c3f5a ("soc: qcom: rpmpd: Add a Power domain driver to model corners")
> Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
> ---

Sashiko has some concerns

https://sashiko.dev/#/patchset/20261202125250.183022-1-202300460064@mail.sdu.edu.cn

Konrad
