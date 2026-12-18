Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596732;
	b=sy4IX0XlyK7rSGjE9gxGg6T/SJ9HWLQvQnENg0FHeJSYj954Qi2w2j0jy3mn9iknyEWp
	 GzQ40EXN8mr/Z60b148Grwe7w9HmfFrYsBT5FQL2mHfXSxOJbDAhEhK6B1z344ZHJnri9
	 hZi+ftyFpUQt1QURn7y5ftaPmALOHVx/BDWCkqzslv1F6FCAAtm5oI0KYvL3NF20rd6ku
	 B1yI3VuKlxtPzNAGyqECo+JkRhLhIY3m3eKWUNFYuNfjgkMtssUqShQwnmd+HJKMUSpUG
	 9I5OsQ1Vc9bBnykXztg3BkrR64rycvV8raM3Uncq8PWlzkHCXbCQKC6FdBH7/a1LfNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596732;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=FhcGdrU3AstJqJEmX/9XU0QCCI+ft6969nIxPm1DauI=;
	b=y7aZjU/fHicBUqYKvIIRVbXyRQTC69qFzZBEyaua/GtwUpEJSiaKAk4gIxt3OIryf7Wp
	 P3vEBgNdekCUmpXYqwr2pKlKyhdS/3pSWC30OGMwunJYLp1wgP95QOZffcsHwcRabMiD/
	 fgfK8F0SANRn9BDylGYHzBm/OFnzOIj7FOlj0kBD625oy3FgtJEkxkNf6XgOu5DAzeS8D
	 pN7RSHAgosQN/2ILr0MWFfp1ePIpSvLjzrLe5c5ED9UHQXW0mX20+ZLtxNhqptiF6PWjn
	 lVXzgXrBGIoTf2UaIhBw68fczamwe1ThgwdbHv5tNKQccgI/SPdL1zWzHY/SIYFfI/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GQ2GwTgl;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A96SDjft;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B78B606A32F
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 12:25:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B78B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GQ2GwTgl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A96SDjft
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfr0g2075045
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 12:25:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	FhcGdrU3AstJqJEmX/9XU0QCCI+ft6969nIxPm1DauI=; b=GQ2GwTgllR/sXdJF
	OlP+ToTZFgziJiwSkJWCt5Lk2KRRVdSx3f9oUz5MtKOOPdiZj/HwZTKScvBGqrAt
	j+KtIkITScTKt4SCPGphl8SARO+L6zlhOZtetbc4sPa6g3ZsIf8lL0pykzo4cgat
	fvrK1q87dKomBNW7L2vZlLxoSdyFb9wCVX6H/duJIlg3ZqOoWFvf7+/FOgf44gcD
	runXyuf2f1Tk1XP/QLWwpl8YY2GgYhbByQcrhf5xi6uQJ43c/bNfb25Pkc2n6rTg
	hTqYrn4zTrewLd7aQYyqfRRaIjY+ZJHwg0PtvqwChwYzxScWjbD+q9tBa19QZHxy
	wso7LA==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmum5aab5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 12:25:31 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94b0b5cdadfso182922085a.1
        for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 04:25:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797596731; x=1798201531; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FhcGdrU3AstJqJEmX/9XU0QCCI+ft6969nIxPm1DauI=;
        b=A96SDjftMPLrDIkCIWdmk6W/Vp1bzX5XoijZr3k9r6067kGa8KtYzoTaG8OHDSa/wA
         rezgXD3UTzxZKgPgM5b+UFm6bpni+UBhXq6zYmENRTSfCKgNkNH1q79W6MdMadWlKr9t
         e3sCVfsIspochpkrauksNegbGA/sAKo1FAOLYXFn8NiRPaUCmpaJqd1ZPEVi7aDVLCwF
         QD2zTkokLpM+en1VGTg5uwwbYC0IWUJpFlFdGLYnnSkVcA6yKtKNr3auEnBNc1QOrDGX
         r5hQ7LS5aOZLLGdeR5+/RJi2zy3xO9iuJqpb+aWtCBoktXfL/XL0QFEzOn3tVn1mG7uW
         KkSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596731; x=1798201531;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FhcGdrU3AstJqJEmX/9XU0QCCI+ft6969nIxPm1DauI=;
        b=pZwhmcquensc9fLv2R4XcuoAEtnvSlGzMwdE+Q1Zza80IexVFzLsPd67Q2p6v91osT
         SPHU8ikXMQ/k5oM/L18pvmOvMlB1BI5/G9GU/rcxyvybdF4NUyecMhZ3VXk1C8eWo1ri
         UFiFR/g+L3Bole2+HgVA1X0GQXXMLkuWklnxC5z+sppB/T3smkEm/Go6c5tZikNASqfZ
         NdM7pATedh4g6wI3h21Ieqkm+SbOtqeJGbbku1ICk/snq6joAo1vo3ZJBulR4Q85ZqFW
         rqdKN/IUBR087ChKLzB+KNZDxFyFo30h1BQGKPDV8GWLO/Y0MlV3H/7NVLR5TBjxFo1t
         D3xw==
X-Forwarded-Encrypted: i=1; AL+hErHpzXO0WVA+Q6oGJKlGYZo/8iLeg4QM6Onm+PMc8rYReONZ2oegCtv+2xSGyXhTJvwW+ijv806AgA==@vger.kernel.org
X-Gm-Message-State: AB4q+uG0s9DpswdmBdRGpZU/rk/cgJvq7bNdbtVqr4J6mmWpDwL/0pdH
	7lrDlSS02k+WSiTRjLLgY2LwCYk2YZXdUFih13QGtEGmXCubHs50qBMuqJ1iiPlraWo2/6azmwR
	GEufqf5/BIMnJy+yWkSZ3Rjn93h2xkgaXgk1HAqqNJVyNxGAX+1mVvDe3XiRrGA==
X-Gm-Gg: AZFdTZeg+I/wvyCVK/MaYu7jaiSa/hpEDYKROvMkmgaLXLZpv7hxobZYFS+9ilu237I
	TO8iiWZIAM+f8NeIPNZxC9XRsW1GbRIyp0gBk7dZBkN6bnyadbFasdMajwqb2C/TuSJptAjyj7v
	HSB3h89maH+uRwfzJm8Z9Du9q8Lsdv+kf230OR3apV3XLPkxk4mYb7D3prMMQscHxhiGsuSXp87
	vE85O+mA73ryulBYfzp1yCMp1VK6Jphy/oB94L8vaZoQk4CLg80K33fqMoEh0LItNVzmimMsMD9
	WRh7azLz/xdsVZoi4Xr14SZFQZOqPKPt6uxymUw4DspEzyij16t93fahaKnrkjO+1W0uAHBIJb4
	1peyBrGUECqDisEJw6V45yYm/aTjTs3D3npQO8ZKPloMpnLwU83dAsDOFc+hOIdIjfPMiCYRhB6
	VCK+jOnya5IbzlaHU=
X-Received: by 2002:a05:620a:4001:b0:949:8fcb:5cc2 with SMTP id af79cd13be357-94e6cb8236fmr1225242585a.12.1797596730579;
        Fri, 18 Dec 2026 04:25:30 -0800 (PST)
X-Received: by 2002:a05:620a:4001:b0:949:8fcb:5cc2 with SMTP id af79cd13be357-94e6cb8236fmr1225238685a.12.1797596730126;
        Fri, 18 Dec 2026 04:25:30 -0800 (PST)
Received: from [192.168.1.73] ([92.247.57.178])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670eb1a2csm254910266b.36.2026.12.18.04.25.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 04:25:29 -0800 (PST)
Message-ID: <3c2db406-2910-4c65-9e7e-e75cca4d0ce7@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 14:25:27 +0200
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
Subject: Re: [PATCH v2 07/10] media: qcom: cam-icc: add the SA8775P data
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, djakov@kernel.org,
        bod@kernel.org, linux-pm@vger.kernel.org, linux-media@vger.kernel.org
Cc: mchehab@kernel.org, andersson@kernel.org, konradybcio@kernel.org,
        abelvesa@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, loic.poulain@oss.qualcomm.com,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Prashant Shrotriya <pshrotri@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>
References: <20261204075339.4077387-1-atanas.filipov@oss.qualcomm.com>
 <20261204075339.4077387-8-atanas.filipov@oss.qualcomm.com>
 <66b06433-3463-4630-af91-db5ec9cc4bd4@oss.qualcomm.com>
Content-Language: en-US
From: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
In-Reply-To: <66b06433-3463-4630-af91-db5ec9cc4bd4@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0OSBTYWx0ZWRfX7/y2oBUf1e6X
 ednUnOKTktTrRkx47/4G4lEQxZv7CSPtTjWe62nT34xsMRTBgzPn2iTO26oQZiftMLAXv/6RjYp
 xRHsm9VGwCsx5zwkfzM+jOVz9c5PNKYfXldzB5pbkWknaq/BfHRuucqWN4Ba6v7nM7eNs6Aa+OQ
 JZorTbZDUEnkfl++y+Qw2cGqbCVgWgfuTE+UgghGxq3KKWBogDA18Nad4LXxFg/TdpwyKPflbKV
 k565KjWj4wlHJjwxPv9Dq+tCHfBQ7Hzp3pb1H2q7knB777GdOjYZ6EXqrCto2E1cPFlSEjhAsaZ
 jO6ek67qAdI84pYRau1vQ5CeOVcF+pA9o/m/yXGkJuupmlFN92fMrvzaU7o2AnxX2Nut30mPkHT
 uPlRUkmU5zoMprGibXXCpBqz10RPuqU6uRMJr9P9suPWvTM2hZEm1Jt4x1F4oo2t6X8ZrH/4hW2
 KMSGwLCQT9QW+BbXfNQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0OSBTYWx0ZWRfX8ADvaWGP88A6
 Cx/PwHhEm3oqZSviUn3GEIXi7qDGC/47zqp/XsBJl3R9sQXeeaMOI9djpsBI8nLLYjU7ZT/WUwm
 85IGpGvLQmsT3VoqwfofdZDUeJHPo30=
X-Proofpoint-ORIG-GUID: UFLy3riuYiWDercT4LwvowmQU1gsdtvN
X-Authority-Analysis: v=2.4 cv=MKT1C8Zl c=1 sm=1 tr=0 ts=6b25263b cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=ybD9qRDIDfZaXNPQ7Ca20A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=_dxAuWobT3OqyNlPcWcA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-GUID: UFLy3riuYiWDercT4LwvowmQU1gsdtvN
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 bulkscore=0 spamscore=0
 clxscore=1015 suspectscore=0 phishscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180049

On 12/16/2026 1:48 PM, Konrad Dybcio wrote:
> On 12/4/26 8:53 AM, Atanas Filipov wrote:
>> Add the SA8775P camera NoC nodes, MMCX and MXC rails, static QoS
>> settings and error interrupt sources. The port list, the rail levels
>> and the QoS values are taken from the downstream camera driver of this
>> SoC.
> 
> [...]
> 
> 
>> +#define SA8775P_RT0		0x6200
>> +#define SA8775P_RT1		0x6400
>> +#define SA8775P_RT2		0x6600
>> +#define SA8775P_NRT0		0x5c00
>> +#define SA8775P_NRT1		0x5e00
>> +#define SA8775P_NRT2		0x6000
> 
> I think it makes more sense to keep them sorted by address
> 
> Let's also match the names - 0x5e00 is NRT_1_NIU_SWID etc.
> 
> Konrad

Agreed. v3 will sort them by address and use the hardware names.
I will do the same for the other SoCs.

Thanks,
Atanas
