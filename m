Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797004863;
	b=4aqjwaJY8a2SWrBcS9JN7Be3LlSnxk5ELFxyecO8NgvXk7x6ZIGmGLTJwt8kZs4xC4Xx
	 IvaGMLiuwpStPM70qtIMSERrTYw55Y8a3DEYaezGz7D991lg8xRLYL9dSsB6PJHevXcPo
	 LrhUThgJ2TaF/L97zT6VfCngoz90XTCtTKoJ9M9Ab0RVARbHHKrcoyPkUeZOLftYD93eK
	 3eqGF5usjjZaa1lWbN4QQCQyO6H8bkRfEN7Ck5+6ATmNKE/R6uaJSMsKuWRZsapebAmmj
	 f8lyHEm8mgGQ//cR2snVvZnxau+ul75O7xLZYJrR0GEoCU1hS8+e/wGVWL0ps5N1vkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797004863;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ncjp/TXevi9eO2/HS301q+JtX1mofJ7GAT84cI/hi58=;
	b=acgD3XV3LR1kQGKOK9g2BF6B8ivkGqgzuZlzHz2PbzxMSWDbFbGBUTdAYaj5L/Dfcs0d
	 RGJX1isJoCOpzHi8IVIvIDHK4F3TItpyNt2nUjRmzJ2YbNrlsMA9PvZEAR57iQMZVwdRn
	 gyxtax5AqCcD4pTRPXCrDEToUzRC4toOYbhySoDfOng70QEVdZ5Pwk3H2oDMX1cgLP0oe
	 NMvHp9kUa7WDTjtYT5chcVgU8lJjDbheMygURu3WdVeV9lqLkFHwD86/aw2Y6cZaSyENe
	 Pf6jvACkDw0HKB9PRg+Gj3XD+pEvEiJ0gquvxauOaTO80ELUjoRi3pF2mvKhQVDLYmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OsRNlKLJ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jsyaYJKH;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 700AF606A31A
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 16:01:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 700AF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OsRNlKLJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jsyaYJKH
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBEvZMA2282423
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 16:01:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ncjp/TXevi9eO2/HS301q+JtX1mofJ7GAT84cI/hi58=; b=OsRNlKLJICQNtsXu
	T3HBruqpGsmZ/+qrqJWjj8ZijMHRJn+//p+s9i2uRQd7YmYRdlYbC4DUt8N8WjoO
	CG8bIEJhUkO0gwx2ujTe4H7kGMEXRyVKsCal3uc4B2MYLziXAXLui4BqC25zkeCf
	/GkJGe7KkEg6R3xwFxakeEgStd+EiZya8G1u0W4odzR86ndGrXb37/+ykXP6jdqd
	89pAzkmivat6gJDEZthICL4bdb4Zpms3QDNZA4recg2AhU/biLoTHwkOKutWzl+3
	nqBd8yGohJZ91apPU4BGtdmrhcjXutJEkUMKFlTE8GhkWUz0ChxuPQiBd0WOb+mj
	KjkUjA==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbtf23h5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 16:01:02 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94a82728c30so7646085a.2
        for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 08:01:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797004861; x=1797609661; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ncjp/TXevi9eO2/HS301q+JtX1mofJ7GAT84cI/hi58=;
        b=jsyaYJKHXKOoY300WFtBWxvax9nR9hn/CPaZSzMWJvhpCpFAzMzaOYmyyfm2YVXjzY
         NwGYRp3Nn1uCcbZT1sb3wRFZiXZLyr9tp3rb1IxlcVnokSiLzfVuXl6Z0K5S7dg2kUlY
         SVek0D3yRIXNEASPJQKZFxxTQzsIEXIdwN/9D/UrplYfWs/DoqX5MC9Q+oWRPdihBqR8
         DamiuOJuaCjUqaHCHZaSyOnN5UoKX/6w8YojbhCFM5Q+M3SlIdHfBmE9nbMo8oiMhJvc
         LC1JTQrtB2Bs0G59AJL4RQODrWt9cUscv060i9l1fngbiInDXeqdulV0d/8FEnB3Ythb
         2NnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797004861; x=1797609661;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ncjp/TXevi9eO2/HS301q+JtX1mofJ7GAT84cI/hi58=;
        b=OO0RdFPnHaojtOQz9r/adAx4FqXe4LbpSzeAzBRZytlMX4/UUOgrW2QZFvrLqK64DI
         6CL/EB8zlNWE3O/APo5indUP1ii70CniaVs4mlTHqH2xaSYibGAuKCYd+kyUdGuCJcsR
         hK3uVlopJxrZ2tN1lGowdBS8lKE82bVq3qt7NNkCwPQaRu0xZFZQ8GVvOf8n0JEyHoqe
         biAZ94p1IDzdEGIolRz3mSod/TFRqoyf8tL0nDCkelLqfUG4AFkjBgmy4Bt3rBaP4Dzm
         l6CfL/BPoXEgvi656zuvOKrYSnL7dMvzTWTM3SKCgQ6oA0Efn/gRKfMgVQGoDuzId5hB
         Ub4Q==
X-Forwarded-Encrypted: i=1; AL+hErGKKd+6iOGe70igEKTZzYKqEF3J/69mVJKricPxtSRTNWXGEYZ+nwLd4m2OwGig8Boso1vZWW3umA==@vger.kernel.org
X-Gm-Message-State: APuU4Z9rTWDZ/kMoOJk5275IpO+1uOlEWtTh2XZd+TS9s+FhvMon3WZb
	HWekgV57HJI54BwVyEt//i3HyRK4m+KkrQD/lJ5eVjZiC0IC2e/yrhLDqnU6OCuGdzhvfNOQQMx
	PM/aAuWRsKHt02WR5/9MNO/309oirWAD9SPxDqAUpJBXwzIAFqwxcXiUM6lryeiVSCGtXYA==
X-Gm-Gg: AZFdTZcsQgs+QmRs51UTzw4Kog+23ZKowio8XzSBtkFwFZMIfqpMI6c5zgVP9nVnmzm
	C8u9woipFDeAek8b1bBUtGBsrD6e+7xsAFU7IcG5LZN99IbmtRmvlg/CljBkGr9LwoSkIqt09rX
	KFxoSGN4DmNSp5TvjK5jn1WExnb622aWQn1iGARPhEKwdQKQ7huM+qADvgujsxVhjqeo18gSTm3
	z4kPpqqhqM1cnAefcql57tNAkaX4T2EneimbBi2DsNFrhKsG9My5/dLNeKFK+7aDkla7GTjkCXi
	1jA+yO2OnAP2Q2AqWA8eYhgcCL/A+0dxleqDqHsdeR2h4eVDOkE3gYS9++PoHk0JnGus6ynruzR
	LqIb1KaBEiYZVNWTY3bpWFUGMT9RELNqSCn8Pg+SYYYL8IhZdOTrKGm0uObwTUim3LBkkF/I=
X-Received: by 2002:a05:620a:668f:b0:949:7a4f:1604 with SMTP id af79cd13be357-94ae6ee3257mr416690185a.5.1797004860852;
        Fri, 11 Dec 2026 08:01:00 -0800 (PST)
X-Received: by 2002:a05:620a:668f:b0:949:7a4f:1604 with SMTP id af79cd13be357-94ae6ee3257mr416661285a.5.1797004858620;
        Fri, 11 Dec 2026 08:00:58 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0bc65e6sm95348266b.72.2026.12.11.08.00.55
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 08:00:57 -0800 (PST)
Message-ID: <4c592ccf-1842-48e8-8f3f-e5c65402377d@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 17:00:54 +0100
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
Subject: Re: [PATCH v2 2/2] arm64: dts: qcom: sm6125: Add CPU idle states
To: Majid Hajiheidari <majidhhdri@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Viresh Kumar <viresh.kumar@linaro.org>,
        =?UTF-8?B?QmFybmFiw6FzIEN6w6ltw6Fu?= <barnabas.czeman@mainlining.org>,
        Roman Linev <admin@mswin.me>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-pm@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261125215550.1834075-1-majidhhdri@gmail.com>
 <20261125215550.1834075-3-majidhhdri@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261125215550.1834075-3-majidhhdri@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA2MyBTYWx0ZWRfX7WQdVwQIhgeq
 KRG03648oPpfHfUqkNQvkYGiQCMKyf3kjZ0Yl3lCFyQUoCtQmctHONt1FVorMpuhPPYAQmGdMpa
 OYsqU7QMOu7HOAOYXQL+VIyBAxVuKGk=
X-Proofpoint-ORIG-GUID: qUuwRXozYR5RuhJy_mkW7kbO4h17iLeo
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA2MyBTYWx0ZWRfX3G3/jLM1by2i
 o5uvsubAF7kyjxuMCQSwiIkeHTBNTQYBtnbXAHAwXClw1KLHJSW+3zCN9yKhsvKiToHB0GvvIpv
 KdU55fZIbsB18WWIQu076kixsPDg60k+N53HsDyORDpGiHr9/wAXh9Nj8466XCAANL9lMRY3DPm
 2e79bJl79GZu5MqowEFzLggwqyyR50GYfpXfvEcVCIsaq6gstagKWZUwp1QWolhXa2RenfYZWuK
 doYMVooNF0BGdyoCb1jAohJTzh65bqmZl7/9YLQorK8iLS1L47NGfli5wkO0aBsI/a+529Dx6AC
 ljYS7qKGNQWaem7wPUZMVxD57RBOlbQpK78xEL4z5GmCplW55+Dp1i7QoXvaeIysJclFSN9deS4
 1i6w5BgdyrS84JcvVetquEgC2XWJgfKGlsMbzevTBdwqXwusAvTCjt0D36hrzVSbPA8ws9FjZiD
 wpqkLuj8kIf52vbeDnA==
X-Proofpoint-GUID: qUuwRXozYR5RuhJy_mkW7kbO4h17iLeo
X-Authority-Analysis: v=2.4 cv=AOscPQt4 c=1 sm=1 tr=0 ts=6b1c1e3e cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=IIRzOrr3bYH70qOWrVEA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22 a=mxCLXI9J2Rxn9BLtpMwc:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 lowpriorityscore=0 malwarescore=0 adultscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110063

On 11/25/26 10:55 PM, Majid Hajiheidari wrote:
> Add per-CPU power collapse states. The downstream "trinket" low power
> levels use exactly the SM6115 numbers (silver: entry 290 us, exit
> 376 us, min residency 1182 us; gold: 297/324/1110 us; PSCI CPU mode 3),
> so reuse them in platform-coordinated mode.
> 
> Cluster (domain) idle states are left for later; their PSCI parameters
> still need to be checked against the downstream levels.
> 
> Tested on a Xiaomi Mi A3: WFI and cpu-sleep-N-0 show up in cpuidle and
> the usage counters increase.
> 
> Signed-off-by: Majid Hajiheidari <majidhhdri@gmail.com>
> ---

You might want to add the remaining ones (you can ask an LLM to
translate trinket-pm.dtsi into arm states) in a follow-up

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
