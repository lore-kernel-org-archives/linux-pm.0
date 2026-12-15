Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797322792;
	b=bJxmsfYQhRXuw698sgWDmbHnBP502yLmgkr7GAtbk/D9LMsB5RJDdlxMkjpM4KKTYTyq
	 OWbfncay90aEZcsHsfrtBdsCNYpL+iVlVnlrfSQxP7/GhB+vgxQ6QJwemVTe2xzDaJjg8
	 dGGCrhEn3RtnoC6MuGT1q9CI+zYLIqgjfLJeOSN/3W/3ZRku44bdRnVWUdNyhNJulvKw9
	 NedxZWASVl4Qr9D1WgiDlDfG4Rv2FYqH5FWNPAF/n1FgNy9mn2TssZozN67sARVfQjar3
	 0V586dquMXt64EYe3Clb0tLCXb8nwWWUfFuMs/AsGSI+fcERfTXVPOzhqBOTLg3qAOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797322792;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Px/9VJBS6mDsxb7te/EQd1nla8K6vUrzqGAwvXC0Grs=;
	b=sg1NUvTUeERs6G40xjc8FWerZQ9MAqk8nZVgLiaK6CDWPvp2mmnzcb21b+W6lYwEOJ96
	 GQg4o4R4Xbl93UZlZwhXQmKpYswWD+DcXy5Fj6RwRpwc5E95noQdaptGBYBiQhiBsv2lt
	 XYn2ynooMiIBU+lGt6wWByrt15w4BftDkdgQ5RfyxmBRNLuz85RvmVIvT0cyzTe0smLIf
	 InSuA41EiAggYWbNxNvXXf24rOI18mHk08GxZ5GAfsx3WjCicDNdZieJPeiFgXvo1/dpP
	 XdAKdpHdlPfKS9+gQqSov+02MB9armAXFMqr1jADnkGYY26OS/WtrweeCtoVRk6pKdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Iop4zsPS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KTf2wo1F;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F057D606A31F
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 08:19:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F057D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Iop4zsPS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KTf2wo1F
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF6nDEk1748462
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 08:19:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Px/9VJBS6mDsxb7te/EQd1nla8K6vUrzqGAwvXC0Grs=; b=Iop4zsPSQ0RxUg/u
	zz2awY9+SlyJqH5RPDF66+t/8KVRCCnXr22tqLZTuDl+7wEOPfDiSzVjX0q/pzOF
	+4n2mpfClkx7bHR6QZCZ6JSaoLuz0+EQpyKEYGgvv01hQaaSmZ2iwUmGKG+dYTCF
	LeWlp7i1O5gXFlnxLoy+XD0Q8zgbRT9mWPpSn8q/w64RUhrveXVZKbPeeK4O2eFp
	dO5RNd87xHf6Zi7rwpEnsFcSHKzlaCRFtmi/8m9qF9G2LFqe3UIcRI+0ahpFbgXL
	+55dHumq2afY9oWYOqoJTsLAJMJkhb+CYuNpIx9+XNnmUu7xjv1mlrb6FIp3HTCX
	n5kAyw==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk0ma0be9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 08:19:50 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94b08c7a969so13536885a.3
        for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 00:19:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797322790; x=1797927590; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Px/9VJBS6mDsxb7te/EQd1nla8K6vUrzqGAwvXC0Grs=;
        b=KTf2wo1FO/LFjnOCttCwd9TdGd1sxpbJHxykugMYXYerqeNANY7B+Ei+EGTW3lsI0f
         tLiLFZC/7sQJcXRkXo5PxCQlb/DQmBmyYqRSWI/nXGxJeCh5DCqY1wSZHveKf7omTt+T
         0HVbMl8v4QelGVb+8zxcH3vD9a/G/vROpUmmLjxQzoh29YufcOJIughdQD0HJssDHykk
         lLIfdTGyrgNy4CrddUplZivWhpDgkL2G4ovxSZ5Fcchnl9CxnTnpuuXAiCVMhigX/+WG
         Y2Lnd+miehntwqLrXdAAVoNIqjZlRsOCgolVR0dpgckR/rnBhHiBsqp5DmSLD/MMEV07
         MH3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797322790; x=1797927590;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Px/9VJBS6mDsxb7te/EQd1nla8K6vUrzqGAwvXC0Grs=;
        b=Ci4b9jjtQbq2lrLPQW6/m99jEDPYwO/8JLU1osnwHLhrT59YMyh4ZOJP8XZRppx8pv
         wW1N+kWM9qW09dsjnkxrOx9azm0hMYUet5ojM56nOfZpcjJbQITg8bpnPDAw8yboHxaE
         186C5bqKhDz1tKRZKDk+4+wS6CCI9x8+vbh+UpKTsQQ30LGOZPO5+esi/wpwUp5beXjY
         C2BUAdrSU6MUoAgghRtenbQ7+9pmDsBhxjT+9aK/tOCUlTxYtTbcGyL1OnkXBdLtEBX7
         sfHvGDyfPGr8hTttlo48N4+/hQyRW2l7Bu/Ou80tCMgEeznRi/txyAD33eLvvEubDK6B
         DbnA==
X-Forwarded-Encrypted: i=1; AL+hErHaXTpyqKwkjFwQ9LHni3jAHeQytOkgMbfXIQ/4vPva5288zQL+SDBc7ZJnZUBmHik1V3prJuDNwg==@vger.kernel.org
X-Gm-Message-State: APuU4Z9dhiTYJ52RMVt0jDkQqJ+4aY8P1MZESGcNEEkWsYcCqsieTzch
	yoZobUUxOauDqUTpKI1QvvIZCxGmbYIqfGtRIQaytYCQ10N2hZBZyF2A/81HB0zLy1FXlwzCL/Y
	0EoEd4cie9LxgpQoTPxIRZYtB0XE9ql5UhsS5jr5fX/qPwK2QLR4+Zm4PZEgaBA==
X-Gm-Gg: AZFdTZdMNDYwd0BRITpxyw2pFW8ap7Dk6txz06mHHkGqg+dt0T4NSaycG0zqO+nW3V0
	cEaRAvZgGXY/HKL29pLiKvJb7VH23taX8cDwaYwraDiLueJSmJ/H7Tifl9/l4X0FldB/4hNrLLC
	GBtNkw79mWgRFyc8uSKYsKLp3g1GCGKafsgux2MK8XzRb0qXrUh2UvBqTGurRLDs045R4WkbTnt
	LvYIS0LX2DYBIhRqlWiURpntim1Xgjk9j4ZofQA9109eyITYY0WzZvYEEgnTwugCXwnqd25PzIa
	FRK0/B8fNxzLTXwQekyHGmTAAHj4V6vxHkxm3ZS7a6Lqhkcv0X7w0zo333Hz4xx0E6q30Qx4x9C
	xVo9rtVfDq6oIvvU1zAlpYNUO1lcbfYtB5o6Nc8D3kEYI90ke/JMzXcifDssBvVsOBPIoK6I=
X-Received: by 2002:a05:620a:5395:10b0:94b:7909:b201 with SMTP id af79cd13be357-94caea5efcfmr214539385a.4.1797322790080;
        Tue, 15 Dec 2026 00:19:50 -0800 (PST)
X-Received: by 2002:a05:620a:5395:10b0:94b:7909:b201 with SMTP id af79cd13be357-94caea5efcfmr214535185a.4.1797322789379;
        Tue, 15 Dec 2026 00:19:49 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c803625f9fsm466333a12.5.2026.12.15.00.19.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 00:19:48 -0800 (PST)
Message-ID: <c11f48e9-9efc-4641-8735-3ece2cae2ee7@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 09:19:46 +0100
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
Subject: Re: [PATCH v2 2/2] interconnect: qcom: Add Camano interconnect
 provider driver
To: Aditya Choudhury <mail@inferno0230.in>, Georgi Djakov
 <djakov@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261214-camano-icc-v2-0-50874871a9c4@inferno0230.in>
 <20261214-camano-icc-v2-2-50874871a9c4@inferno0230.in>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261214-camano-icc-v2-2-50874871a9c4@inferno0230.in>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzMiBTYWx0ZWRfX/HVyVOsTuiEb
 Vgk0N6LA5RFq4T/4wG1lCTr8zlS4Qpxlumj7qkmPiIiX1O/YzU2o7YSfv1eyRhe9+4M65xjaWP2
 ivT6hDEUKH3LsT1altBBZE7wpSzTARo=
X-Proofpoint-GUID: 7TIOMS3zHFZTzsA3tN8Slpf7y6FNaJhg
X-Authority-Analysis: v=2.4 cv=Qu/LTlyd c=1 sm=1 tr=0 ts=6b20f826 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=fHhi9T83INmymEYXuBwA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzMiBTYWx0ZWRfX3euA/nku1NHd
 fPl10AM0KdpzBQLfT7yxkrzdom5Z6LgYnFPJU1Y2s2yVyGFqAgv4H1IQMpfpILv+j1MLvuw+BwY
 DsOst+fVYk+XaMEzkCgB2R+7kUKvfNzH0aT/YtM9q6HN2o6g4uYA3hKp0YqKE8SprAn2K6+/PDi
 B9zQ07TvUoAuVsgZnVfNIkekCUhuiAT5IjyziC2Vbuq9mYctCriTcmGqrALz8xoahzwQ8idNA/U
 VCrMS+U4lYhBbns9jVcW/BVNx2lgP31+DSNWRwJqou54owHJEH1CBlVs42i4JPXJkbCGmMWVVk/
 3DbL7IZtloqEk0BRj3IwBX24ZQ67cbgbxS4daXO8tmb8ihIxl9tNT7S3BIeiV0SmuxoaQSXdKFm
 I+/JxNMKp5in1guiLWde08Xnjl5edzbMJLJS+6ASWN4EEmKapQamxxTUQLieZGaB0+OLY8l27pG
 aM0s0tA5Zy7Hr6Lplqw==
X-Proofpoint-ORIG-GUID: 7TIOMS3zHFZTzsA3tN8Slpf7y6FNaJhg
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 suspectscore=0 malwarescore=0 priorityscore=1501
 adultscore=0 impostorscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150032

On 12/14/26 6:36 PM, Aditya Choudhury wrote:
> Add driver for the Qualcomm interconnect buses found in Camano based
> platforms. The topology consists of several NoCs that are controlled by
> a remote processor that collects the aggregated bandwidth for each
> master-slave pairs.
> 
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
