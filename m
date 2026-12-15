Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797342027;
	b=tXNMH5kUccJKn9hJbJMuN22LWDcewWNrPfKfV5QM96MPQaG85qdakyHFryJPqeT7nk9E
	 C65SJR6oc2RxGrl77xNBg4ZnVLkeP0FQ9qAM0ns12aSq/I4vexnJeAszdnbtJUtMT6cWF
	 G4PWNekC24E3kt3NYwiQDKwThoaG/recTx14JEkxj6h4a7fYO9CW0xOfAlstW2NoOuo/9
	 Xp7gkTizGxBvhA9s0IkqetVeFk45OcRQh32r4doNI8UkG3Djp2OGYVvxODW6CvvpEHMKy
	 AiNbFFOIM1s6m99MaBrKxuMUOu+D2V7guh8yZjyNr2PNWs6TZNk3ivhrKSDakxBhc1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797342027;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=pJtMvApwEZBN9BLitooi3DbAee4xcrFJxhOLRmt5gYw=;
	b=hFXmMcAYVaqd6axMSY2/Z8/HIVqsnIr5NHZbSrmqc4b4afapWOBOqWFS6IBx8CxguHb8
	 hwwVoCE57511pw8XimraVjPNPlzFchTFq4JGnSZi8I/Re1t38WeaJhzfoRK9fLReGeXPZ
	 D5oFSgv14qA5m7pLmd0x7l6sjHkhKCspZDbkt/QhmR9S92wBQmUAe2ECOTFgWQQ/JI1dD
	 0VO5zvBO8DawCZZV8gTb68GujvOjZXqv9zeNjpwJLXs6uGP4OVOuzKFi7his3TCt342pD
	 fH+5lpImiGhsX+qPcv02QAHSB4DvNNwVzl/3EJP9mdXmEpTro0jjXHTVUQZTyn+WuqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Fbey6cCL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i4wHosbZ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96511606A324
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 13:40:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96511606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Fbey6cCL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i4wHosbZ
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1ZX11263478
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 13:40:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	pJtMvApwEZBN9BLitooi3DbAee4xcrFJxhOLRmt5gYw=; b=Fbey6cCLgay/9M8w
	P2coFU2qrv7e0QegjTT7pxlheqZ6cVZ2A6lpYtomaRLyoAXtOputawplSVHkBiax
	106jNqaftvJgIv2xmY1KOtTlE0l83lEKdukXP/lN0sdV9uIKPGp+AOGKPy+X8Ya2
	pKJPAxeshd/Jn5ziiVzgfe22rUVCZazT7cwsaMkK5HsNXv7peNpvabVvHQEOOaK7
	xtlzBGvu7vm7b2ZFKhtAczeQvY0SRv3M+zkNKhSSy8CtiHcJhfJ9tF+VwyL9zcoq
	oQfEr27GCSZhWTZEGVSr4f1Y1Nxo5wGV8n45DRqI1U9stQIkTAJdBS/35xsp7oD1
	YhPSCw==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuf32fw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 13:40:25 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55dc507006bso1976751cf.1
        for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 05:40:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797342025; x=1797946825; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pJtMvApwEZBN9BLitooi3DbAee4xcrFJxhOLRmt5gYw=;
        b=i4wHosbZgwdkjtHQdHLSQNn/gAQSpoxrzl3TbCLHETWh94sUNUOs+EkDAi/XganNlh
         hbclVXzDYs/FzFNpTSK33Y2lNwxXLGeT/EaZCH19ZlkL1gYk3ijStd56gnCWXxDLlZvg
         QvmmSqZQqqcUSVs7HKhjZIm9IGGr2ujzEIU0EJI5Kw2Nir6Lj+oyOQZAxR9Tc2a6lh1s
         ZYDGVNlZ0RdR4h+zBGx8GMRGVA2BqRKCsbVBspuVx49I+LKTLliQRi2+JMf7J8mMpUsr
         lAB5BQWH/zQIoijPbsyQj6BNykQd3320CabtyxGKu/PxwdqC435vQ+S0SaIHsdr8MMPj
         UThA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797342025; x=1797946825;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pJtMvApwEZBN9BLitooi3DbAee4xcrFJxhOLRmt5gYw=;
        b=judHWc7jJATm0igp0taW1D1qLo/+LPoAGUYj8wL9vyMkEVCzLvJKv2KF6PH1RenFc1
         GENhk4M1i+FPOerj13rlgv4L907tHlVC1ObjZjvVxleyH7/47Wpgl24ZhSfBCMFoolKQ
         ObYU4mEZvWJkn413qjz4qZUIAMtvJoR4yrfQzeH86Dg+EX/MeKaKxiUwUq8jv2UB7X0k
         gDZJVlqEpGdFzFqqWlIGs2navnmy1qHLpKs8fhx7a7ze3I06amyGw2nK+o0iYarUxta8
         8OrYxGK+j5hWCIyN0BCY7JSh7Cwz+3JCO83mTwniV5L/1HFTos9NR+FhE5Yc9bv6CCqw
         o5yQ==
X-Forwarded-Encrypted: i=1; AL+hErHm1wwDc78RiE3qXv9Q5StpQbu7cCDKsdx3GJJ3ytGyhPkpePsPiZXKajL15ylsSXINnODTQLtu0g==@vger.kernel.org
X-Gm-Message-State: AB4q+uFMM8kkqbHQm0yBR0kEtFmF40qnE5m9PCGmJENXXhVKodlQb7ji
	cN2Dl0lfqX2xVLrw3VN2Xem4W1y2gPe2wNgkMgk3bzc1Z1xGc33X0xrm6QUn4An63Fw4BOGjMvA
	J4G9sI9dA2XtgnEXFpKyAf4ItRz25p8E7z5U4h3fla1SPGCOqEzqi//Xwk4U0uQ==
X-Gm-Gg: AZFdTZeucfdx6lO8WQep9BaoUTvw78s6j/9HVj1I4Gzg5z0BpRB5vOPwV7y6xpie/ot
	SzvddY6pVsONhJ0eYk0GIQIsWOtPXt1wBgbxgTlY8qfp5BMeYGcaP6s4MKHNiEavEVdYOhJIwAN
	VQsQBToCX1dkdg1FQawKRNNFUIdRahIejHz0TVrAbzukwxC2gjUxG9YlCApQAmQ/57jYViIRacn
	hm0I3ier6nPzfuKDzXFjwGk7kJxfwQ5gSQvKeOWEVRjj1CIyQyZTcKesufbmDxH7yoUt8L6A3mi
	DTJfF6yRKvcb05331/AQQl8nhxmyKDHU8Q3Z/FpnuLoHoT69VxtBjWOuveyLaeDfvBelbwsgHrW
	dreEU14XuKHBGLpRqdW20jqo6fS8AK5NcbWLBoSGUQlXCEi4nIlgxsFs7KNJRGXIJ8Gw5+sA=
X-Received: by 2002:ac8:45d7:0:b0:54b:18a5:ce08 with SMTP id d75a77b69052e-5602fa29c80mr42430021cf.0.1797342024709;
        Tue, 15 Dec 2026 05:40:24 -0800 (PST)
X-Received: by 2002:ac8:45d7:0:b0:54b:18a5:ce08 with SMTP id d75a77b69052e-5602fa29c80mr42429421cf.0.1797342024120;
        Tue, 15 Dec 2026 05:40:24 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56577f85d0sm61842266b.25.2026.12.15.05.40.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 05:40:23 -0800 (PST)
Message-ID: <311c2706-3e59-46cf-9e98-66bc26cef3eb@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 14:40:21 +0100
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
Subject: Re: [PATCH] pmdomain: qcom: rpmhpd: Don't clamp nsp before sync_state
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>, Ulf Hansson <ulfh@kernel.org>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>, Oleg Keri <okerixx@gmail.com>,
        =?UTF-8?Q?Lo=C3=AFc_Minier?= <loic.minier@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261213143151.99447-1-shengchao.guo@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261213143151.99447-1-shengchao.guo@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=cuoOAF4i c=1 sm=1 tr=0 ts=6b214349 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=z8aoAG0Qn0cvlr5a_1AA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-GUID: ZE-FP0uZf7WsqKzNn4Ed16wozZm2bWjT
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1NCBTYWx0ZWRfX6BnKzt3iW/V8
 q7wTxTy4ZZNAxqcnjXq9UF2N1bSKcwKpZoiwiK2BZHNFi1EUMu5TxftdCVH4W01R9NTt3glr3UM
 WYKfYCOcOkKAB0ulpc9+iMwPgWo55KPDjnwjrtESSwg8DS2r6ZUgP847QW1UhpbIKQ+oPt2GS+y
 sABrPcGY/mSgDE8iJRvfZ0XX4tXogDBMyPOyDNmi/5Q4/mBrgxblt8Hqd8VkUvYBvw8f0q3YQRa
 UKiMEAlgWoWDol/7Egg/3wvZDF3YHltP34uFEQO9gh2eWyN1RghmI+DUsebi6wFsKGTxHQzlVwb
 Xvo6A7cEd4GICGDtn+Sj64lrsCwPsW/cDiTK9eHvnAOm2kzyBrdzV92ybiSGxdbYfrVnS1ds3J+
 GdtjEdJ2t3gi+T8XxQygLkBS+Sc2Ex+Zd+smuZWVI5oAmTswtxajXb1wXAg4zUfU7DkvMcH4NUe
 mmZ4XHKDvwOcb8HNCmg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1NCBTYWx0ZWRfX9fNkGtZLEGDX
 sa1cUpjA98kYGPIY4+7hdzqTqEkrNNK657hoSTySPxdiSKqYOQmBeK4D9KwUGAO8ea27uKMY8jn
 CUWnsHxfBhAXfz9FAntRY/+sOrNfrl8=
X-Proofpoint-ORIG-GUID: ZE-FP0uZf7WsqKzNn4Ed16wozZm2bWjT
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 adultscore=0 bulkscore=0 malwarescore=0
 lowpriorityscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150054

On 12/13/26 3:31 PM, Shawn Guo wrote:
> Until rpmhpd's sync_state every vote is clamped to the highest corner,
> for both the active and the sleep set, so that hardware the bootloader
> left running keeps the rail level it needs until its driver takes over.
> Nothing the bootloader leaves behind runs on the NSP rail. 

I hope this stays true :)

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
