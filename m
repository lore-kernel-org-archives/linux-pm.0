Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797350136;
	b=l3rNxBdzIzYzPAR43dZY+CLdqYQWUlYMo6jEgLWvk3B0hO2FnvsxxRnuutyjf+Wuf5Nc
	 vuAKcXum8wwEYkRUqtNKtKrc5yK9tZDfAXlRm+suDEatnjWOnkfKQgjUvatQo30DH0PBv
	 RoGNKwkV9TSpofNy25OC+tfDf3jRpTH3be2S/0TGNmNbEkXH8EVmD1PlR6TsigM7tBWZW
	 24oWFp4kTfZOwY3Za8ypW3QqiPxaAXQXq9sj9cwqpHkucZfi8RaHJU/Z+7E08zkjhWIWx
	 pOIj1C/OkqQVdYOAD+ut6NAJ1SlNMz2wcy0dVBROw18+KRSoubcnDBHpMsw7rhXiWYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350136;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Iowzu+2m+4G/RiNx2ZRqdrtQ9DAlCFNldnzRglY4AjU=;
	b=tXotPGcmhWpwrSnnUztPz/qmWRpcW8sCq0y0EWIeoSYEdW9XNHzhpUxjcoIuemgK05is
	 VOkIytskj1Kd8RQDNXDoV/MIxAP3tpUQnQ0gqgc+N/U2pXTxAch28ZfTZ0IFaCDu9gi5Z
	 Xj1GNvP2TVAcQowQatF1jtz19YaIqJ7U6TGA8HKCGyLdjN4+/16mWapGNCbjm8YuV4JmO
	 rt5U+/GHjS2nbEDE0k3vijv3h+bKhdo7FGTEqLvzdetYi4fKF+QQ+mPJ4Lr4xD6fKQ2rt
	 1Zk8EKAJoE9yDAYGNvKbU8iTtI2HC9z8DXeEDICIwx/Qy+ArRQz3V+jcCJDIHrPFG+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lZLVKOMI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eWfMQA+W;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 628AF606A32F
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 15:55:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 628AF606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lZLVKOMI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eWfMQA+W
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1f75867153
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 15:55:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Iowzu+2m+4G/RiNx2ZRqdrtQ9DAlCFNldnzRglY4AjU=; b=lZLVKOMIkhhXx+6Q
	oBiaprA1TjqK2TJR/3lXofFVYMiea+Gx3+sw9YqNt5rc2rzh5NPLxe1I+YYhDITz
	wDnmpNBXCwlD1uflJaC+7jDPu00W5i6CQfDrRcjv1N8vMvHlu8TtYFJqdNZCh2T1
	vieytRv5dPYEllALu/0DjnpPO6syzl4FWdg/+Z2W+WoAuqIJeaGE1KlKDoX7nx4f
	qUg7ZSqguk82i06g1LLwBF5sbeOfNNWrgolmYGTYPpAQPk2hluZ2DGRESXQTUizB
	aFB8pk2hwo09tgZPnJqz9KzFUMSKe8lkFvOm9FM/b9izeohEwG7k5Noe0AmM99kE
	etn3RQ==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjyh0apkr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 15:55:35 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-5602c9d9e1aso12925771cf.2
        for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 07:55:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797350135; x=1797954935; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Iowzu+2m+4G/RiNx2ZRqdrtQ9DAlCFNldnzRglY4AjU=;
        b=eWfMQA+WdLIIMPEq5MgzyhYZ1Dh2lQLSzG9sZSoPudlGUlNIMuZ4faPmlB+ppq8j2T
         HXIVi9hZEhEsQbfaJJqG4SXGtlKQQovMNq60f+C0TgNinhjpUqD1tcT2CeHLClW1b4OX
         SLwDFlA4GU/a/QF07rNdA8wH64JWpjm5Pur9iF2PSkZiDwBarmuIcyfDcIyBM/rxDgja
         QmCZPbqXL8AWNSKGG3A2xAJgGWrHMqobLQ7OohWcJ8jdWrXQY0rxw3WB6u9neOR9S0dR
         xlXD8b1mmoBzZ73yyzLiWLZUGK+bKbpB6hfiVWH9ZQPznZIueOUOPmnbu4a6xMXRFJ0y
         22pQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797350135; x=1797954935;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Iowzu+2m+4G/RiNx2ZRqdrtQ9DAlCFNldnzRglY4AjU=;
        b=b/atkiLTJLJxDTb36+RdVY5vnK14V2pJh1ifZoHemolusubMjjziVtwG26OznkDXmK
         e27QaAEyaGXPoTwCTp9Q/obtmgZrZhC2K0uRW0tzwjxmsEPMm2BjVcCA1YhQ6q9yQaV5
         bUIV9QKKJPG2Iwwv+a85/Nh3A4fxOEME8IrsIQZnXS7+pWe8AxL5D15cvYFicWhni/QA
         158lzJha/9wfNeFhmXbQuqOahN05LpHxRrp/0N2MPPLeLS3Y4qScf4mUAag+OYbHsA2A
         7E8sPC6F+oKU5sG5Wxvf83+HhUtU+fzm1hgRcdtp9ItaK990t9mwQrpFn/gVENXnqoSj
         BtbA==
X-Forwarded-Encrypted: i=1; AL+hErFXUWetQmYTBVN/YdvJCM5q/vUaRMEsGN4PuCNlEEXlHIXWco7jXg3QznEXFIIxrBdbnS4F1Wiypw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGFIqPht1+ESKAlk0/J9UK+2BCiq0fYtUHXs6S8/RJXelvHCaNT
	TwPI9l/pYnNOQC29Ffi7K/OrzrHgCXETfKo9S+qQrWc7YXDwETB7IVwYPQtTxmBQpAIkYF5UgZ4
	MK6ao6mGniVbKQk4dlh625RJZPo372BHYkwbNGbfCrk4wIVe/ZMIeNpa3PtGZ2g==
X-Gm-Gg: AZFdTZcIdlMkqjGS4UpRtzmIIKkwM0iCv9ldORlGZ+y7HO29hUsY96tH8x/uYCs7opY
	YPseRNlxsvtp7cZojGD53VDfL04uZH1iPoRd7tPrTA4sASN3DEVrMU8nhhDw+vcH5Os/ISAqPoZ
	FUpK/vAfAk73MSEhjIthEsGl24FYvG9C+KNP6zEHJpWe1T3PbKChXKOONwCKhi3+SBytdAlSOt9
	NcOsATZFlVlyN3GXsaplGWfCFS565/OLNL1dUYzhaw86ujchY/7oku1rhiWItbX0x+OvdY2/rzW
	9DOCzgUpJcAzAh4oh4BE1zCNe+akiw2n+0w0ckQ84onA+SYitGsmSEd8v53z8WLNwwX2KfQgCAV
	A85DzLHLUzPCzFyD7IRqa6PupIT7DY2tX29uZL46zN1iHpSyMZtVatE/pvJAKoXmsQS99GWmVRY
	eaM5OHyc8V5HVrSmX8bhFrbqS12dmdHg7h42w=
X-Received: by 2002:ac8:59c1:0:b0:560:260d:ca3 with SMTP id d75a77b69052e-560260d0ec9mr97931611cf.16.1797350134480;
        Tue, 15 Dec 2026 07:55:34 -0800 (PST)
X-Received: by 2002:ac8:59c1:0:b0:560:260d:ca3 with SMTP id d75a77b69052e-560260d0ec9mr97930871cf.16.1797350133842;
        Tue, 15 Dec 2026 07:55:33 -0800 (PST)
Received: from [192.168.10.120] (146725694.box.freepro.com. [130.180.211.218])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897b546fsm89129625e9.12.2026.12.15.07.55.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 07:55:33 -0800 (PST)
Message-ID: <518537f4-7b54-46b3-8368-dd01dd67e2ce@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 16:55:31 +0100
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
Subject: Re: [PATCH v17 0/6] power: reset: Introduce the Power State Change
 Reasons Recording (PSCRR) framework
To: Ulf Hansson <ulf.hansson@oss.qualcomm.com>,
        Oleksij Rempel <o.rempel@pengutronix.de>,
        Sebastian Reichel <sre@kernel.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, akpm@linux-foundation.org,
        Faruque Ansari <faruque.ansari@oss.qualcomm.com>,
        Benson Leung <bleung@chromium.org>, Tzung-Bi Shih <tzungbi@kernel.org>,
        Guenter Roeck <groeck@chromium.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Matti Vaittinen <mazziesaccount@gmail.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Pengutronix Kernel Team <kernel@pengutronix.de>,
        Sebastian Reichel <sebastian.reichel@collabora.com>,
        linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        linux-kernel@vger.kernel.org, chrome-platform@lists.linux.dev,
        avaneesh.dwivedi@oss.qualcomm.com,
        Umang Chheda <umang.chheda@oss.qualcomm.com>,
        Ulf Hansson <ulfh@kernel.org>, kernel test robot <lkp@intel.com>,
        Francesco Valla <francesco@valla.it>,
        Bradley Morgan <brads@mainlining.org>
References: <20261019-pscrr-framework-v17-0-69ea6cdf4731@oss.qualcomm.com>
 <85e8effa-dc1d-441e-a721-e4078388c9ef@oss.qualcomm.com>
 <A12AE726-6439-438B-B9E8-721179C47710@mainlining.org>
 <ax-ygsVKYVAGFGU-@pengutronix.de>
 <CAPx+jO_D+RwSHBFpKGYqzctLQa7nDktZ5ecWG8c1qv_ucFZSpw@mail.gmail.com>
Content-Language: en-US
From: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
In-Reply-To: <CAPx+jO_D+RwSHBFpKGYqzctLQa7nDktZ5ecWG8c1qv_ucFZSpw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2MyBTYWx0ZWRfX1HJv5gWq33ch
 ZI5IeDvc3SAysk2I6vkaoiWRofgCUDjexE6X31jL5PYUZ0nuJ5QlLkMfP33eCyEAlgEb+4YYx56
 tdI2suF+KCxhtTbjWDND6eBHlpNQzecJ7w+TTsccastINoRTw4fUw+rS8TGMI5EUkPmqQYk3WAT
 cD8Fz7Ze9Uv/4ce5dyK/cgJCXGOnEl7dvQgblW3yrgwBwQTQaVQ2I+H3KQ1xZ6ZhVEa5z7t/BwR
 +SBe6HyKCfoQVBoZlUXEkyxfNHZScF+t8ekfV447qsOSwjks8ZiIvg/Nmn7rw+ytHJ6Ml5E6sIS
 HEXQqawVR4y5HCVAE3P7NomotjpA6wlFiodzibqkFPxMNxaqJjLrNu5WvoB3/3U1LbtFFS0jCAX
 PFjj5TKCIfgZ4I23zVfNqD88d4r18oSjhb+d4s/qp499QksaOv3HV1Of1w5JeXVkA3m8NwA6sAx
 9X9oV7awzfbQhd0zkKQ==
X-Authority-Analysis: v=2.4 cv=TdwDJhQh c=1 sm=1 tr=0 ts=6b2162f7 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=uw/3876vWhRnNVL35W6mqQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=i0arM5Q4bOdGGHDWnUIA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2MyBTYWx0ZWRfXwHxx6Bq5b4RN
 UgWth5hPOwe1oUNU7IuRmNRAD9WG6JzNcfTZLadZfX6VAboa/87Qmqe68ZLCtpWhcwHVXrKbWXp
 2flOWHRnCSwiXqIc1RWoWDNkhHI3R/A=
X-Proofpoint-ORIG-GUID: qWIDO9Cri9rkMel60Z1a_hihZdaBZduM
X-Proofpoint-GUID: qWIDO9Cri9rkMel60Z1a_hihZdaBZduM
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 impostorscore=0 clxscore=1015 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150063



Le 15/12/2026 à 16:24, Ulf Hansson a écrit :
> On Mon, Dec 14, 2026 at 10:10 AM Oleksij Rempel <o.rempel@pengutronix.de> wrote:
>>
>> Hi Greg, Andrew,
>>
>> On Thu, Nov 05, 2026 at 06:25:29PM +0000, Bradley Morgan wrote:
>>> On 5 November 2026 18:22:07 GMT, Faruque Ansari
>>> <faruque.ansari@oss.qualcomm.com> wrote:
>>>> Hi everyone,
>>>>
>>>> I believe I took into account all the comments and got the different
>>>> reviewed-by tags from the different maintainers for the changes touching
>>>> the files out of the scope of the 'reset' area. Is it possible to consider
>>>> this series for merging ?
>>>
>>> This series looks sane enough to me. I recommend this for merging too.
>>>
>>> Let's give akpm a try because he does loads of merging.
>>
>> could you please merge the PSCRR series through your tree? I wrote it
>> originally and asked Faruque to take it over, so neither of us has a
>> tree for it.
>>
>> The series spans several trees, which is why it has not landed in one.
> 
> I was expecting this to be routed via Sebastian's tree, any reasons
> for not doing that?

The series is posted since Oct 19th, Sebastian is unresponsive to the 
different pings from Nov 2nd and Nov 5th. He must be very busy.

Bradley suggested to ask Andrew to pick the series as the changes touch 
different subsystems.

