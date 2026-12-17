Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797500001;
	b=gmSIA/Zf/9adffniC7AcbcDHCIwcblMRe5f594WdvemX4PBMC0SCY06tfmNVg+/sALJK
	 U8yRz7k+D5TR5Hr1g+ZCbj4GOkQykU5L8wA1yoyam9LWd4RPVuDGNPm1nErGl4s7suWO2
	 lnxLDyWYixvryuzczobaQ10mQOM0QwN63MS4LKFh3vsUysMUCGnGqZNCHmsNs14VCrKI8
	 JNE8sEvE4yeou9K15XLvpNgbU2183b0NVpc/IEUarM7dGFZT4BS7nQteKNof2auk6IyqS
	 LBBhrBWwy0SLIGNCbVys8y21P0gWZCdSXJZS534ulpiNfm2iur+c7xEZnfjUCPJCESw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797500001;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=T+FhvkyXmxxq5HmMU27myIJtIfFOwnibHIW05B4peZs=;
	b=kdSkRm1myzcn+GuNOcu2GC/LxiWEv8CVrUxxqHTUyiNAAQwVrVoLaztENbbRnKlTuAEi
	 OoVJtm1RHEZSz/Ac5E6bM2jsiZpn9pBA6g2557ear/VWX0F4g6r0AcQQPV8b6fQS2scgY
	 cWxLheQrhW4MQTeNNWMqs5Nz28spJudoS9b6EgfGwgYo8kozlLsPcXvcn4Y6Ej0nOA8Qn
	 kFKIILuY2lc56bwhqRxiIqTu3iJHT79XHmEei8ASQe7zdEPlvKxm7SUI9qSyjHelpdlYG
	 PBSZV0Wi5tBvaO1wBsDKUXl9TzbGv9Bq2iupLqu61xpwBSjyXc2x3Ewc6KKW3lcdEBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hGx39sPB;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DmUQioaj;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5FFD606A331
	for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 09:33:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5FFD606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hGx39sPB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DmUQioaj
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7c32V1996313
	for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 09:33:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	T+FhvkyXmxxq5HmMU27myIJtIfFOwnibHIW05B4peZs=; b=hGx39sPBVGjpHwuS
	GDn1DwpcZ1ds0hCVT5Xd1VU7L8KpPWMrSd6CoNHPMpeDQiVQ8B2bDxPNLdN4iHED
	yPzLX9+sDr1vHGXShRcxGql+NG7wRvyqrH4tksGUavYvLbHBnef9jxjnpOa+cuSV
	nT5nSJptf+wMpTUS63iAftOWSpWBUVrE03EN84uVH9dhS6EJWKvaZ0ncwvEsMVI4
	cNpG/OoyuxhhyeuiRS2KMqLgnkUFPrLw41jy3WMDRwg3D4HTXxR1Ddao+KfSqNc4
	m8QTQfj4NoOkyREtCaPKbkbF9XDmJr8TwLRtAiULWShTjlYoNPEyLpPbHVBCT5Us
	nXyZmw==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkxrbkj83-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 09:33:18 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55ece5baa1eso1239991cf.1
        for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 01:33:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797499998; x=1798104798; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T+FhvkyXmxxq5HmMU27myIJtIfFOwnibHIW05B4peZs=;
        b=DmUQioajNEmsASXPnYXvvvz737GaLhwoZQN82k6wWssgmtfNM4nLyavry2cDrPfU21
         1YC9OSRK3dikVwF/Ta4o68VrbnCAQrtvIE52UZcSED128TMM6K2H1oBMIMqobH70EGui
         i6W9CqvwBUYsbeLaOGXTkqgCs/Tyv21tVrmCQTBKSQKvFObG9I3+4bnna6EdpixijPlq
         GNFo6dt3GlJS5X64G35QGPdpN1DJ3dWf2fa+JNtenwEWeqAZl1VuxjZzMg7LBuDuVUzg
         eizUGE/eb7nkOMCe8bt0NP3RuesskcwlaqfEKEnTJj4GlndyItk+TIKrynWTWIpcyMcY
         2vfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797499998; x=1798104798;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T+FhvkyXmxxq5HmMU27myIJtIfFOwnibHIW05B4peZs=;
        b=FL+TaOxCDp7PwJYkT4BLHYuZyYdChQWluxlX+BBb6VvGwlj3MGunZ3ITyzl48HbtsU
         FrHRH9Zf1IS5YU948L12znqkPmxcisnESkcNcLN0o2RZbAm5jiXk981OIWzN+3HfYmKU
         UYjINYD/i0JBhKpoZ52RQmmdnJ8m61FQjYFxwolLdD6iHweZBarZBRxMTDdYVGWThwCW
         +sa9WcUpCMWU/n4MQtxOYR66byKHllAUrCCGL6U1+G7O6opvh3FNX5TvxdeRtCWDK4xL
         2NhVYHU2Xi/6DQlr8WUgixGBMkEyLdIQRs8WMEtNVfaRwb5RlZwtVmk20gcFXQPmpwXG
         Tgrw==
X-Forwarded-Encrypted: i=1; AL+hErEG01X81iWAemxFEK/7rfqHKjsQpRfVV9w/yU+jDBnLzlynK8BtHUDX50sLAVTvZFoCcXC0gBFFoQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGH3NGreAZtI7fJKne3cEOuSKNn9Qkft5iLs9HVS3WEfnnUfnrc
	sheIqp6o5NuYmOt/O93YesZGOSrjlUORGvuQC+svo7oNtx12RYg9l7cENPSARCbYsn1SvMSpyEL
	79yV/Hae+VCS429hYaHs9OxcZIxKhq8kegeRZ8YOs4hzxwjZu0rB76Xfd2mb1bQ==
X-Gm-Gg: AZFdTZf4mwyTMy92FGF/ABmeVrHgaxN8htZEaAlDOx83mbmzNl2dzSK3Zz2Nqc5W0ZM
	25g7CP4Kg4UtjTPJJKfGF5Xvkc0MWHeRekUSpewPqHcmVxBnFpK+g3UREVTX0ireAtyVA77YQWD
	CHiFxauyr/cacjs5qqB7NpLdEB59Qe5FG7O2erIdHvt+iLqbLakhp/lUxJVHvJEfQhxGhcij9qt
	y3Td6kXgcxkhYn2fTStWblWAmIQ6qd82CDxZHV9mz+aCOxu7LHb5Vgvw0TKyQLhnL4lSkL5Pmhp
	qaQJ7i7QYdOmLxZwzb+FXkHYAfRa5fA0yQzU7BKOgs46oRUz9njGz7flPdNwen5HxeS6hZbvukN
	KFROMrfE/FwUHGUVDDxpaVG2+wgaPKy4vOp92BY4t4QrvpW1qxOfbrtlJ2zGUumiL4/dlodXwqU
	oQEFo4AQ==
X-Received: by 2002:a05:622a:a8c6:10b0:55f:fe2c:92ed with SMTP id d75a77b69052e-560508a1882mr16925771cf.1.1797499998080;
        Thu, 17 Dec 2026 01:33:18 -0800 (PST)
X-Received: by 2002:a05:622a:a8c6:10b0:55f:fe2c:92ed with SMTP id d75a77b69052e-560508a1882mr16925451cf.1.1797499997477;
        Thu, 17 Dec 2026 01:33:17 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c569682a870sm53604066b.23.2026.12.17.01.33.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 01:33:16 -0800 (PST)
Message-ID: <77006048-bbd9-44a7-a468-89b4a97b534b@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 10:33:14 +0100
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
Subject: Re: [PATCH] pmdomain: qcom: rpmhpd: don't clamp gfx and gmxc before
 sync_state
To: Ulf Hansson <ulf.hansson@oss.qualcomm.com>, Oleg Keri <okerixx@gmail.com>
Cc: Ulf Hansson <ulfh@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Rob Clark <rob.clark@oss.qualcomm.com>,
        Thorsten Leemhuis <regressions@leemhuis.info>,
        linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        linux-kernel@vger.kernel.org, regressions@lists.linux.dev,
        Konrad Dybcio <konradybcio@kernel.org>
References: <20261021080517.2161-1-okerixx@gmail.com>
 <CAPx+jO8N4yLD8pZ2vr9_3MD9==FFMdvQG+=1JjDoe2kG7DR1iA@mail.gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <CAPx+jO8N4yLD8pZ2vr9_3MD9==FFMdvQG+=1JjDoe2kG7DR1iA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: iEJb2Qpg1Jzg_E-4LqGzvBnqHOLtYPvH
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAzNyBTYWx0ZWRfXzZERj7yiktIL
 BO5Rh2+KR7SjIHhxfoXwyT/YkO+Mh9alFs+iYSFRmcwZ+x+2mxaHFOZLefrcm68ig4BWuVIM40t
 MeY1kKHszy0kWMz/y7bkOVoG+fjVTB0=
X-Authority-Analysis: v=2.4 cv=BLgmP1QG c=1 sm=1 tr=0 ts=6b23ac5e cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=uzq87I_vzesIHzksNa0A:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-ORIG-GUID: iEJb2Qpg1Jzg_E-4LqGzvBnqHOLtYPvH
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAzNyBTYWx0ZWRfX0AYx931WadlM
 J5H965KjwyPv+2QWpAV3OnHScCKb+2qQlqYQB9C0P6dQcTbb3vXShnnG0kekIzAdko9q6eXEoq7
 /QKxflEALCi0ApzoPQQfsg6jaPFxsG1sE+4bBMOYza9VrQ4X+/w4zsKJ00c55/7NHRi7lF+WVEs
 zapsvAYO/p0CcDxkg+zzjtshsX0HMcBCnBU+nl3mRm+c98YmcqN2E2EJNs5BexpUAiXBNSJ8kaX
 zkE1e3Yn5FIcqNWTwJRiXuU9fdfJO5Zi5J3vdQ6Y8suwXLwHXtaHAfNdGwFgygiJkhDAJKfnMgD
 ltdlmE3dIaGQBbVGDi74xoemImZlUPNZsmpoGl82TGoGnfcXem4e6ius8S/UC9XxtJifdoYYes5
 FPNGahWy5plvbUhR0m3RU1D9lKXWByvXNzwjQYTieAcucS8s9Jjk38EEIVISUBT0eSUQtMzZamI
 t5XZbNdWjkVKf6GNWEw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 lowpriorityscore=0 adultscore=0
 impostorscore=0 bulkscore=0 phishscore=0 malwarescore=0 clxscore=1015
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170037

On 11/13/26 6:48 PM, Ulf Hansson wrote:
> On Wed, Oct 21, 2026 at 10:05 AM Oleg Keri <okerixx@gmail.com> wrote:
>>
>> Until rpmhpd's sync_state every vote is clamped to the highest corner,
>> so that hardware the bootloader left running keeps the rail level it
>> needs until its driver takes over.  Nothing the bootloader leaves behind
>> runs on the GPU rails, but the clamp hits them anyway: the GPU clock
>> controller's probe runtime-resumes and suspends its GFX and GMXC
>> domains, and from then on both rails are pinned at their highest corner
>> until sync_state.
>>
>> On Glymur gfx.lvl has 14 levels and the clamp holds the rail at the top
>> one, 0x1d0, while the GMU's own performance table ends at level 11,
>> 0x1c4.  With the GPU driver and firmware built in, the GMU boots long
>> before sync_state, and its CLX DCVS calibration does not survive a gfx
>> rail held that high: the firmware gives up with HFI_F2H_MSG_ERROR
>> 0x007306c7 (ResMgrCalibrateDcvsLvl), the first HFI_H2F_MSG_GX_BW_PERF_VOTE
>> times out and the first GPU init fails.  On the Lenovo Yoga Slim 7x
>> Gen 11 this means the compositor cannot start at first login.  Pinning
>> gfx at level 11 or 12 instead fails the same way, level 10 and below
>> boot fine, and pinning gmxc alone has no effect.
>>
>> Leave gfx and gmxc out of the clamp: they have no bootloader-configured
>> consumer to protect, and the GMU votes them through its own RSC.
>>
>> Fixes: 93b6c8d10fad ("drm/msm/a8xx: Enable CLX feature on Adreno X2-85")
>> Link: https://lore.kernel.org/r/179248663855.32151.9955864156939592299@gmail.com
>> Acked-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
>> Signed-off-by: Oleg Keri <okerixx@gmail.com>
> 
> Applied for fixes and by adding a stable tag, thanks!
> 
> @Konrad, can you please confirm this makes sense, at least short term wise?

Sorry for the late reply.

Unfortunately, it seems like it does. I'm really unhappy about it,
but it seems like there's not much else we can do.

Konrad
