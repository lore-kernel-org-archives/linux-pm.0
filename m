Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797489078;
	b=tE8/sfRCfzHW1+4+v/1XGcqs57P89k+tVK7ouw/ArzLy0ytpbgSw7QEPZfKFgI4DkxZC
	 oBSb9QTaTyjzMrKFC8vJ25IJSl+3CI7GqofJimpt8LsoUUGDakvyM2mbOE8G4Jjgm1eSU
	 dJdxTSXgLQNHKI8ZkIYbOqp6M8xqYAZK/teDBAOQNdjDJ/a2R+yDwt8C2d7kSPLgh2/UY
	 ldtl+gCKJ7Ec1zCA4xeXGnOspr3v3R7fBMWpOFVsH46sdZu15Q4W8fFnv/1Zrh7XoRKv4
	 eoMIuCCd4rfFFOhdgq72KCyf4V+m2Es3PmntBR60ZUuK/niOkqORzRuQKR9NWdMhuiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797489078;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:From:Subject:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=2M+z9z0X13qUihFHloLIevRyZ8RH51kUC9ivPCYwLZ8=;
	b=Ow7JM7lWaPvpvF+0EjdR/gOCq3PUc01MvvTZnjbvnUT0uRx5VAudmHfYoYI2Wtl8Hq6o
	 y5sIHsbN3TjuLWpvXbvTIeukfTB7LMBrK8zZnriMkLRUuaE6Fi+J9sm+vBXD5/R1nXfD9
	 EyNpuBnXyCTjSYHDAdE3DfczI2RuEWT10+/EZylsuo+T8BnrFu/mXPtnzjtGddh1z0u99
	 VD73V7srSFpjPt/6XUxo4Fm0mDleiZW+up3JqobOZb+Ir+BCx7TNzCu8bOg+nuMnVzZcK
	 fk7JE6ph4bq0Eu7f+m/oIk5Pqc7KwPot+T6Hi3ceSLx3zyKA6lA6cyN/8gaGEmDi7fQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="gOIjx0/2";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="kLQ/LqWz";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AD9A606A322
	for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 06:31:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1AD9A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gOIjx0/2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kLQ/LqWz
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH3bC1D1849586
	for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 06:31:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2M+z9z0X13qUihFHloLIevRyZ8RH51kUC9ivPCYwLZ8=; b=gOIjx0/2KSxhIO8k
	rEx8iriT+tHtjzg3LbznOOapln5AISNweW6U6AYlzackbUX2qXs49HD9z0yxOEgY
	EtI8PFeEAtlVPRQWNSS04JF9HrPLzf2GMEKMXjFxEFRD0Z29OO51p+w5nnpcwXSi
	wTaqKi3iQmdqvSCgmGRWhLRHaowVl8V4KvsQVGJ0qUpboG+l1m3MQ0tdjG+ozNll
	Ca9WooJ4YsCKqw+Tbjg9fqgOgSgubPki3so1KNAb7pkMT9qmFfWPVK9C5J3makH5
	xNbVWq7g2pf0M5+PMYe04WVABWhGAyv3v0QEE6tnznseOIfNMJdBWL0Am2O8kqec
	cC4e/w==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkxqxjw9k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 06:31:16 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-383ec96a7deso541049eec.1
        for <linux-pm@vger.kernel.org>; Wed, 16 Dec 2026 22:31:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797489076; x=1798093876; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2M+z9z0X13qUihFHloLIevRyZ8RH51kUC9ivPCYwLZ8=;
        b=kLQ/LqWzOUPVc9OIa86SJ4U3NkMLp53I9QFrPL7ai51l1AAQxv9RcPekMpnOw7HUF5
         kIf3BlZ6SJtx6fZ03POFr552e5q/hBQyWPdjYR1tWeljeN/eFogkFvPIYNjofJ9PrxL0
         /ARxFeeUWIFA5Am44xvAs2h502plrNh/O202rYm0pB7PFxV0AbB5ZR8bgFlG38PXUSap
         hLyreEWZAIwi13kHwHbcOSheOr9hkC1/RkSKDlwPSqM5yReIwugKmW8XqBC+9qx7K9OP
         C/BIwVu/c1m08wPtKzhq5s5Iwj4W5Wc5jns4M6Zish+6HTUp6VtPpa+0OmVCjNDeNYKe
         0H5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797489076; x=1798093876;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2M+z9z0X13qUihFHloLIevRyZ8RH51kUC9ivPCYwLZ8=;
        b=RNLYNaIrTnHnHIaLu0iKlUGb6VlnozGp1HQjr0J8FPrEosBInsZEu+IjHc6uQYkXFk
         3wOeH++OAPsVC9XG3v8Jei2bL6EA0zBlK5FnZjE4E726xGKuzvWaYEd6wVZxiV3clwos
         uZ3corB/268bjN/b5XYh5ceK1suK/du/mD/GP+H3/GoohNTEUnySYgBXbXPM2AmsQ2qX
         z9W1ruUBRxIz4Su2OwEg03jPbH4X24cWB/zBV6IL5ZBbDsimGhXuDjncY2RebAPAAR8A
         nwCcDwKdST3vmV6yKV2K/9NRFMBDZ3bE2FdI6bmldO+kRRTO/JYTEAl+RT1BiphaGkyy
         pz5Q==
X-Forwarded-Encrypted: i=1; AL+hErEZUor5mpTgRYf59305fXAG9eTh4YoCsOrlJc4+Pfnut4DxkQSh2ARhMUzEVOPi6X7KTyFFCDLyKQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGSuanTniTt2RDPRCXMI+/966a3iMbbKZYeToVUheoKw3VUwXev
	FuU7QkWyKLhQ4nwF1wHZb+vnr66aAZR830kC2krxKC/hC0osDb5jDbjnXWEjqg1EeTiZlDhqRmh
	bl14InKabedr1kzfBcGNF3JHyrsZpO9wAYQDsQ+HgbAOR+AasIhwnK9tIewBtFtFOrJQC
X-Gm-Gg: AZFdTZeRqPhLSty1v0GYFHDtsaLw7M9XuvWIl4N8nThzBBOC5ZKojhuCNU4hfUzFSK/
	gz5sweh3p43jAbU2ZD/tcoMYci0T0VJgf9JSZqH/Ff6OT+hgGQM5rL1oYcgOhf6IkdxizlweaBE
	nwJ9CJ15IjiSrHFE1E2fRD1dEv1byQp/WXKyR4O8s8I2yZWbjD7T6QIPY4/Kkq+HxDxDfrB+spX
	cR5XiXO7+kVv5Wby4xZp6KLcR8huMJrYGs8UximzZceeZzuYsqIR2iS4rliaSfz0DsdIYZdhegJ
	L64TigHYsB02fbOGX85AiTNKz3GOmAiPGH1j0FkyhTBI4IhtvEKgzVodUM4kwJEvvgi1bzs4mvZ
	2GlzQFBCeFYL18T95MFGkEnQiykVn+280YHH5Mow1mlIa4+WHbNexNPrgGuoTpr7ZvYehvWIr4t
	bcGZP9bjNE0e0o0vc=
X-Received: by 2002:a05:7301:6884:b0:386:c6f9:b56d with SMTP id 5a478bee46e88-38a7262d78amr1063443eec.16.1797489076162;
        Wed, 16 Dec 2026 22:31:16 -0800 (PST)
X-Received: by 2002:a05:7301:6884:b0:386:c6f9:b56d with SMTP id 5a478bee46e88-38a7262d78amr1063415eec.16.1797489075510;
        Wed, 16 Dec 2026 22:31:15 -0800 (PST)
Received: from [10.218.24.172] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419cdbf8sm17853635eec.6.2026.12.16.22.31.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 22:31:14 -0800 (PST)
Message-ID: <9373e386-da9e-4cf4-b8c0-48672e6af725@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 12:01:05 +0530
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
From: Faruque Ansari <faruque.ansari@oss.qualcomm.com>
Subject: Re: [PATCH v17 0/6] power: reset: Introduce the Power State Change
 Reasons Recording (PSCRR) framework
To: Sebastian Reichel <sre@kernel.org>,
        Bradley Morgan <bradley.morgan@linux.dev>
Cc: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>,
        Ulf Hansson <ulf.hansson@oss.qualcomm.com>,
        Oleksij Rempel <o.rempel@pengutronix.de>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        akpm@linux-foundation.org, Benson Leung <bleung@chromium.org>,
        Tzung-Bi Shih <tzungbi@kernel.org>,
        Guenter Roeck <groeck@chromium.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Matti Vaittinen <mazziesaccount@gmail.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Pengutronix Kernel Team <kernel@pengutronix.de>,
        linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        linux-kernel@vger.kernel.org, chrome-platform@lists.linux.dev,
        avaneesh.dwivedi@oss.qualcomm.com,
        Umang Chheda <umang.chheda@oss.qualcomm.com>,
        Ulf Hansson <ulfh@kernel.org>, kernel test robot <lkp@intel.com>,
        Francesco Valla <francesco@valla.it>
References: <20261019-pscrr-framework-v17-0-69ea6cdf4731@oss.qualcomm.com>
 <85e8effa-dc1d-441e-a721-e4078388c9ef@oss.qualcomm.com>
 <A12AE726-6439-438B-B9E8-721179C47710@mainlining.org>
 <ax-ygsVKYVAGFGU-@pengutronix.de>
 <CAPx+jO_D+RwSHBFpKGYqzctLQa7nDktZ5ecWG8c1qv_ucFZSpw@mail.gmail.com>
 <518537f4-7b54-46b3-8368-dd01dd67e2ce@oss.qualcomm.com>
 <A776F6A6-30CA-48C3-A156-75C7D89EE810@linux.dev> <ayHt_maLIjz7onaH@saturn>
Content-Language: en-US
In-Reply-To: <ayHt_maLIjz7onaH@saturn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: CedekQXfncmldORkrzQDs_o6OdyiezOj
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAyNSBTYWx0ZWRfXw1eM8az8MEBL
 7r79ZCYDl6vVbhtkLHKhl8/A7yqpFMNrdy5LCqtQCtvlhwR1PQKxWfLeAAKwXBwxe8Kdyhr1AWA
 yOvbbqwh5ho6Aa6X2hiZlJ+83bOO0Rc=
X-Authority-Analysis: v=2.4 cv=dIszC+Zb c=1 sm=1 tr=0 ts=6b2381b4 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=K77K02VTY8rowxkMp-EA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=bBxd6f-gb0O0v-kibOvt:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAyNSBTYWx0ZWRfX5SLKo776JRNp
 vWx3mPu+EFfgweE5abhRNSwXRbf55rMNRmvMcoYbKgMrdmCJUhlvaIvs87ztJBuIcS7uOWrU8j3
 8i28pI53NTnsYbBqNSUr5SpBKgtPfqYZJrVxZmBzzThdz12vvyp4YN6neNLy7VsT9RaORrmryZP
 MIozjuub5P2Ah25EL0VYZAc4ELHaytXRnj/hA2TGuXChRmIZFEEoLMLin6ZaUJC1+6xWvRGUCCP
 86f8bU0ZIsf+/ldiCSSa7hb/Ezj2I+PWYnIq+vClWTLe5RZsSrHVKTZwVidn+5zqnwtKMShWFIc
 AX4y8W0A9L1ndYZnwFy0kvDrwvUmQ9BXOQ8GS3wHyyR7ae4aYVTkDVFU7ZhGGCVjkC07FXyU982
 xkisLzzjxtYI55/ez8ZbL/MM08bn4zT3sf8Tgv/t9Ui6qIqzpNWjJ64N+b+7/fkO1EBqMR/RpKI
 +pCkyHtfOep3UAsOfMQ==
X-Proofpoint-ORIG-GUID: CedekQXfncmldORkrzQDs_o6OdyiezOj
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170025

Hi Everyone,

On 16-12-2026 07:33 am, Sebastian Reichel wrote:
> Hi,
> 
> On Tue, Dec 15, 2026 at 04:31:18PM +0000, Bradley Morgan wrote:
>> On 15 December 2026 15:55:31 GMT, Daniel Lezcano
>> <daniel.lezcano@oss.qualcomm.com> wrote:
>>>
>>>
>>> Le 15/12/2026 à 16:24, Ulf Hansson a écrit :
>>>> On Mon, Dec 14, 2026 at 10:10 AM Oleksij Rempel
>>> <o.rempel@pengutronix.de> wrote:
>>>>>
>>>>> Hi Greg, Andrew,
>>>>>
>>>>> On Thu, Nov 05, 2026 at 06:25:29PM +0000, Bradley Morgan wrote:
>>>>>> On 5 November 2026 18:22:07 GMT, Faruque Ansari
>>>>>> <faruque.ansari@oss.qualcomm.com> wrote:
>>>>>>> Hi everyone,
>>>>>>>
>>>>>>> I believe I took into account all the comments and got the different
>>>>>>> reviewed-by tags from the different maintainers for the changes
>>> touching
>>>>>>> the files out of the scope of the 'reset' area. Is it possible to
>>> consider
>>>>>>> this series for merging ?
>>>>>>
>>>>>> This series looks sane enough to me. I recommend this for merging too.
>>>>>>
>>>>>> Let's give akpm a try because he does loads of merging.
>>>>>
>>>>> could you please merge the PSCRR series through your tree? I wrote it
>>>>> originally and asked Faruque to take it over, so neither of us has a
>>>>> tree for it.
>>>>>
>>>>> The series spans several trees, which is why it has not landed in one.
>>>>
>>>> I was expecting this to be routed via Sebastian's tree, any reasons
>>>> for not doing that?
>>>
>>> The series is posted since Oct 19th, Sebastian is unresponsive to the
>>> different pings from Nov 2nd and Nov 5th. He must be very busy.
>>>
>>> Bradley suggested to ask Andrew to pick the series as the changes touch
>>> different subsystems.
>>
>> yeah, but he's seemingly busy too.. hmm..
> 
> Sorry, in AI times I receive patches faster than I can review. This
> series has unresponded Sashiko feedback, which looks correct to me:
> 
> https://sashiko.dev/#/patchset/20261019-pscrr-framework-v17-0-69ea6cdf4731%40oss.qualcomm.com?part=6
> 
Thanks a lot to everyone for the reviews — I really appreciate you 
taking the time.

I'll address all the comments in the next revision, including the 
Sashiko feedback, the ABI Documentation timestamp and copyright-year 
updates to January 2027, and all the other points raised in the thread.

> Considering how much core code is touched, I don't think this series
> is stuff to be merged after rc7 before everyone leaves to holiday.
> 
> Assuming the Sashiko bug report needs a new revision anyways, please
> update the timestamps in the ABI Documentation (and possibly the
> copyrights) to Jan 2027 and I will handle it in January after rc1
> is tagged.
> 

Completely agree, no rush — January after -rc1 works for me.
Thanks for offering to pick it up then.

Thanks,
Faruque Ansari



