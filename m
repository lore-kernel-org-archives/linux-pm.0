Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796043571;
	b=yDQfK95pA31sjd+6UijaGyvVAn+G/m7Q1LeSy3/yKIS+GJNsg4lI8ysR6hRRyqDY0FOZ
	 s8+aeVNOJocQvyrpn04CeHQQplnKzfXn23ilOgm8ikCczcTS1YixnMHtWZeMVfqY3xM7K
	 PXWVcKEwKzB6kMpQxx9mcC+lENUsKavFevrVUS5QKrckNM5KkHsCiTaR4s02PvB5tI2BX
	 EukxH5zvZzP0o/eJ1/mE7y7I0JfQDG83Do6MnhFke2MUMxtJtH2e3bPVzApfczqqjCmsE
	 MYj5B5ly5/X5VSvOYE+blH18ITaobeu26i0MVgp50yh/jE6q/80jOliIxrOpYCPN9wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043571;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=KxCkV07hchGUJAXSirxYk4ScpAjhJxZlxUlMG/uCLOU=;
	b=fKm28+oToic8ASxJXv0Ui2OQ+oIyWp5Vaipxu//HcWXtMUg0OwYV805HZ80GuG0rYseE
	 BesWQ4TKiaqOMb6HhdWYL/u9OS0FeodNPKQDjsuh/LyAZpvaFl/kn3MZz8deanh/22VeA
	 0I2hpGyOXDbnUAsaI1xMnweDQP6/YXe/ZZqb+jjcO4oWnZESubzCskPIxEh9bZy7UKTbF
	 4I8A8K2wcdMM8/fxURpR0Q6FC2OCey+jV/ZnbbDmCWUvvIebmnEt8GXxddQ/TwVGIeCI2
	 JAgXXri1cddHhkTZlcMCTuzbIgKLVLg2u/ONpimB3yoKgZVkncDyWgxwHrvgQzOW5JA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JIgyH698;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R3oZpqbM;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D230B606A320
	for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 12:59:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D230B606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JIgyH698;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R3oZpqbM
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9VKTa2004697
	for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 12:59:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	KxCkV07hchGUJAXSirxYk4ScpAjhJxZlxUlMG/uCLOU=; b=JIgyH698NOHuFUk2
	Zgu8+bYMq6xvI9kxhR4UFwAti0HgZfKT7gg20WXMNlpEGJO9as+IMyQ/2uPiwXhk
	GXwTDCLz0vNRSDlfmRrMm/+is9ew9FKegDelCSOc8wUgmdeYmocW/HbRI/QCo7Gf
	3jrx/o7GvcnaPlxVQ1XLcE3UNSdIaTU5j10yq5Y4VQpSpLjkrsjRtd3j94M55hNe
	hBnQx/L1w4RLXRlizEG3BaYg/Y4fO5Qfo0p/LqeS1eXHumWDP18areWQajVJ1EOT
	kzrW82diLeobbB4DNPGybR5kcnIq2ainU3eNiPP021nwUwNssmL8pETZ6yy3Pbui
	o/RfzQ==
Received: from mail-yw1-f198.google.com (mail-yw1-f198.google.com [209.85.128.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9477hdsy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 12:59:29 +0000 (GMT)
Received: by mail-yw1-f198.google.com with SMTP id 00721157ae682-86c3a053d9bso136054837b3.0
        for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 04:59:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796043569; x=1796648369; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KxCkV07hchGUJAXSirxYk4ScpAjhJxZlxUlMG/uCLOU=;
        b=R3oZpqbMg05SU+I7pH/CxgelG0Ok9hWDMlgEthoJgcoLHBkHzal1h66O6DPWLEDw1e
         t0PFQtRV37uJlT4ItYK/9DQiQdAZncKDeyfdCyJviZUgxApg3a9SIy8HOuCME5jQWAUV
         v6PydoBubCg/BPybKwzFbswgj3C/zDFK899Cn1jqDR9bsvkJ2COsg1Wfl0C0CJP7NHqy
         MnMqT/D4+iThAR0doeV5yoQQdMHfsXtQTAzoBM5ouTHD10vTkaP7r7uGeI/XaVx6fGyB
         uUdPfn63llFj2TyOCCc6NwZsJJaOS+VU2ePjy+ZbLsPKgci7CZi09sCMBTdh+un06xgu
         ByGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796043569; x=1796648369;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KxCkV07hchGUJAXSirxYk4ScpAjhJxZlxUlMG/uCLOU=;
        b=qH33v3fSh+wRqPKc2icwlbwGwWA8OraU839D3JxdxrUmWlm2/6iCNkT1ajSa1DQliD
         t1ojQSQqh/2uHer6aypiTB2RzrjLf8F7R/6CiM7/Uy7vOHc1uyryLNAfAnP2oeDfxfRH
         9bg5hHuvaDtGBPPDSZdOW/yduN9kfHvvFj5G3WCBY5iRjpWf5ZnDIC6pVW71R7xTEZ29
         OQGZpEx+vbhTpOhzLTaMvDZydkVK+ax5ivsvmRgSgHbC45pTQtmMptJ0hUYik4/G+otw
         yBPSbiMPo0nxuBl95wyV2WzHSCM85hd41e/bBhFDMgSfZOIZLsLBTwxN+XWwXLXsk74P
         D3Hw==
X-Forwarded-Encrypted: i=1; AL+hErGt9PYLrNvHg50WjUVpKb85ByMH1f/Ft3j17YTQcxcCgQjknbemne56Ud1PWmuB9AnXeo+EcMG6yg==@vger.kernel.org
X-Gm-Message-State: APuU4Z/vZgPRUg1XK1s2CYrtWGbMHe6RGuHJozjrmVfC1OLeQf28muMJ
	j/gAUSSeIH4osi+x7uvabZLqLsGOt9Ys8I41vRtMsMyMpyyZFWLyJLpaUNGnIaqFmjLvyos3P1S
	f0qTWcrgd86jCs1/Rba/wMMbwHE16Wv9hTSonlCoZgQ6pW+ZYTedm9oaDrd4xhg9g2aWqE7ij
X-Gm-Gg: AZFdTZdJrZcDlM4NhtyNP2Ruja9pVsFHia2OkYKuQrO8ZSLt7YkGDdTh6LQ/EHcFrRE
	jYmcyG6pRaGvdUsFytZTY5A6FP+OmpV2Atu04fj90DOHhXYizcDuPaqbM/IIwXQEpBQ4tyh9aqt
	SAPfsYx48713J6x6Wy9qYqMb5G27Ou/0eXIjDHmWk/1joUKYdLd3+y11fixsJHMDZYIioc+8UHn
	0XgkZTQzNFRj/uBjeECFkkYWRdc8F04oihQdu4UrJmVVV7XPTCOH5ZyQtbNgQgdRFA2tKN+oVf6
	7T8buLrd7z33GAgOHaVmyuTl6dbnabrdX+Ht3aGnwyG2+qyKbqBZ1ZkiP7lD5SiqgEvr9Y/y/TN
	OOn/Hbr5p50AncVJjATE/a8n7UZ04hn3u4AMOxTq/Jxhj4z+Az4onfVngSIYa8DxvoJnpbtt1NZ
	KYBzf8
X-Received: by 2002:a05:690c:b86:b0:8b4:ed0e:7b11 with SMTP id 00721157ae682-8b52032939emr136783637b3.4.1796043569170;
        Mon, 30 Nov 2026 04:59:29 -0800 (PST)
X-Received: by 2002:a05:690c:b86:b0:8b4:ed0e:7b11 with SMTP id 00721157ae682-8b52032939emr136783397b3.4.1796043568695;
        Mon, 30 Nov 2026 04:59:28 -0800 (PST)
Received: from [192.168.1.73] ([92.247.57.178])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b2050f1sm62914365f8f.38.2026.11.30.04.59.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 04:59:27 -0800 (PST)
Message-ID: <890e6033-dc54-4025-8d08-b0eca8fd75c3@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 14:59:25 +0200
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
Subject: Re: [PATCH 04/10] media: qcom: cam-icc: add the Titan camera NoC
 driver
To: Bryan O'Donoghue <bod@kernel.org>, djakov@kernel.org,
        linux-pm@vger.kernel.org, linux-media@vger.kernel.org
Cc: mchehab@kernel.org, andersson@kernel.org, konradybcio@kernel.org,
        abelvesa@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, loic.poulain@oss.qualcomm.com,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Prashant Shrotriya <pshrotri@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>
References: <20261130104955.1288089-1-atanas.filipov@oss.qualcomm.com>
 <LeF5wj9mAGV9qktTGcFFg-rJ34vOamHo8dhvBjPSZ0bwETp_iXk-wstd0s5nBq40ORj1Q_Jt7hMFeeIGL56xkg==@protonmail.internalid>
 <20261130104955.1288089-5-atanas.filipov@oss.qualcomm.com>
 <9669aac1-da2d-4125-899e-35f2d93bad03@kernel.org>
Content-Language: en-US
From: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
In-Reply-To: <9669aac1-da2d-4125-899e-35f2d93bad03@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: lchPZSPcUKBAf72OdX42PaFypLNkx8Oa
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1MSBTYWx0ZWRfX0M4ywdRn74iJ
 1M7XGAzTXOHVVpNB3mQmyZZJiF6BKgq+p8hZnbEvvtosyNgNNtduudxuR8dQ4lYqooD09aoFTme
 g7XLKCKnTUnUqCx//U7tem+ybo9sl9s=
X-Proofpoint-GUID: lchPZSPcUKBAf72OdX42PaFypLNkx8Oa
X-Authority-Analysis: v=2.4 cv=CN6/zhrD c=1 sm=1 tr=0 ts=6b0d7331 cx=c_pps
 a=g1v0Z557R90hA0UpD/5Yag==:117 a=ybD9qRDIDfZaXNPQ7Ca20A==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=AE4ORiN3VHStGIZsChsA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=MFSWADHSvvjO3QEy5MdX:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1MSBTYWx0ZWRfXxabO7lHS4nHL
 Rb3SVTmdpMZCwHEG4XbMdCdKpWnYEzC0IMnELZWKdEI3lFI0RlcN78KnY7i9SMhLR0hpCJ6BxTS
 5ZrnhY8/UOSz0DkOVevidit5Fc5LvKwPkBQ4caXDxMJqtp891gPzace9jp9Duq4oJIaRLaYnVPu
 F0+Qwl05RvKAEKk2RjicPqAQ2u7kDy7nXSVC6+Y9RVAX+G8eGLKjLROTzTHd6bh2Zo69BlIWmcX
 XaMMCjb+c4k9Wx17Hl7c/KbVQM3dOyGYBGYkcZLPTXJBuFFOoKjobjmhXkVPUgVXgrHzPPb5Y6f
 XRTcKlXCZShyRBMCkvjY7S5fXHW2xpcK4iQWyGa3RCWry/OFvTFgj9SuuDwZC8LWyz8iIodVF68
 SCCLW5P5Hfq8AaMMCPTZZ5UGjy5HrLFG31V4IPJhWvzWLIfhQiIOhvKUm68gI6lBBbZkigBASoT
 WArgOdM9x3fApRjQvfQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 impostorscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 clxscore=1015 suspectscore=0 phishscore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300051

On 11/30/2026 2:16 PM, Bryan O'Donoghue wrote:
> On 30/11/2026 10:49, Atanas Filipov wrote:
>> Add an interconnect provider for the Titan camera NoC. CAMSS blocks
>> vote bandwidth on their camera NoC port to DDR and on the camera AHB
>> path. The driver sets the camera NoC AXI and AHB clock rates from the
>> aggregated votes, and the rail level through an OPP table.
>>
>> On every runtime resume the driver writes the static QoS settings and
>> enables the camera NoC error interrupt.
>>
>> Signed-off-by: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
>> ---
>>   drivers/media/platform/qcom/Kconfig           |   1 +
>>   drivers/media/platform/qcom/Makefile          |   1 +
>>   drivers/media/platform/qcom/cam-icc/Kconfig   |  14 +
>>   drivers/media/platform/qcom/cam-icc/Makefile  |   4 +
>>   .../platform/qcom/cam-icc/qcom-cam-icc-core.c | 635 ++++++++++++++++++
>>   .../platform/qcom/cam-icc/qcom-cam-icc-core.h | 142 +++
> Quick query on this design. I thought you Gjorgji and Dmitry had agreed 
> on implementing this as part of CAMCC somehow ?
> 
> I guess the conclusion here is that's not possible / undesirable. That 
> said looking at the volume of code here I don't think it should go into 
> a clock controller.
> 
> ---
> bod

I would say that mixing these things is probably not a good idea, at 
least in my opinion. I created it based on the existing code, and I 
think it's a good starting point. Of course, I'm open to hearing 
different opinions and suggestions.

Regards,
Atanas
