Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796121851;
	b=uIK8fA9Jub5fYlGxw5nEzZTrkX6cpRmmwtpPZtmykcsDOX/gRzWLqKFyYxWhKkfceJTF
	 5uhYSA4QlYr+e49nx/uZh+/rjEXZhoJfjgrUdE+l4B5RCkSpxkjeUfG38amPoI+S9nQbQ
	 +oY+70IXJ6u9rG9m6uDDOqujV3JNZfOyOjh6volhowcUkofunuH+GQl1/cJs1uLqBdTU+
	 3iav/RbJB9wZZOCv4Lfo+2rGVq6xhYTjjRCVjBy337G+mQySvx7aKiS8tfB1KX0ZzDB13
	 AJsL/xcs0HSo743wWg1j6KpZDTjK+ivndZg7UqPYneRzrXwao0WuJ+qCjxkSUlXz7hA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796121851;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=yHGFOKdI0Xr8BHm1l/uUiqoHK0gPK9dbedAObtEoBz8=;
	b=qa9MkWPJHo930+snPHWPOoodJF99qkczllh/lqIfl7g20J6y8e0rF72Uhg2o0gPYL5LX
	 kwcbUhDgo01ygPgBFE6ysteEAIOpT08rrbeIt+caBPzhO4ByGMOvr9MHZKsxJtH/tssAT
	 DqIrZ5aPl6JsS7YOyk8xv+debJFYMAqoIRDTLPkL7DwLxbJ1cmAN1Ffy8sDviPLF52Jds
	 y7kMe4+AQoHbehLm0S1NyS5F7sEGhY5X7+cBGefR9IJZJ4k/GKgRVmU3AjgWGlQ4NKo5/
	 4hmGD7qPYd94wf7AMogRb8VxQc4+1doTiohTT475SJNMjN0C/RKf7xoWk+pOp/UGU4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AlZWBVXC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SggWcBPT;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DE3D606A320
	for <linux-pm@vger.kernel.org>; Tue,  1 Dec 2026 10:44:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DE3D606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AlZWBVXC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SggWcBPT
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1AQDBD455694
	for <linux-pm@vger.kernel.org>; Tue, 1 Dec 2026 10:44:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	yHGFOKdI0Xr8BHm1l/uUiqoHK0gPK9dbedAObtEoBz8=; b=AlZWBVXCKkiDq/VE
	UdB4bd6vmOvG8y/E6kW4wQ5Gb8bXSVP9IGBG3YLNnX/YwHf6Ipo9SIhEc7BpLKfj
	vSJlmFA0zBIoUagT5OrZF+E292zrfFreCW2XYkeS/SFnlgmucBRIVXZckQ9UrzZY
	7e9eQEP57QN/IqblLuE1y7IbtVMOIRxcPh343gefQrOJqVxoAy/hINyoMCOLpu6e
	4U5ue+WmWg6nBnEcxt75VRrssNVUAgA0CzDTLwobZv9Z+8ffLo3JoZeDq/xGebiA
	ZWcxWXB0iLX06/0+jxFVQcO2PWgg6U9iBwUNCK+cd7GEwfUsHDWTU25kZskAXVIA
	vKCi2w==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9qth1cy6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Tue, 01 Dec 2026 10:44:10 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-53635fe2335so16778451cf.3
        for <linux-pm@vger.kernel.org>; Tue, 01 Dec 2026 02:44:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796121849; x=1796726649; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yHGFOKdI0Xr8BHm1l/uUiqoHK0gPK9dbedAObtEoBz8=;
        b=SggWcBPTtiOLAuLUNrDUXM4V3bAxmND4sJzQ7XC0+Ds8DjwIBh9Xn3L9mYZpnm6NUc
         TgnNDqjSg4xe5McCHdrvzlb8hQjkmhoE19suuH+SWlXWtZzeTQ8LE+qmANjrs28i1NTE
         ov80pivoLQAmbXmLzj4rFlvRv5V5BIDx599YjUehJBOHvxLuM6Ts9BNUP/3r8Wxel19N
         49QjIUnjkPbrHrowQkcYsZMYF1ZzysbudA0zksUY8LUtH9j5LiNFWk9yXbDYXviC4/qM
         0uofP9NXMIjhB+d2NG9YSQKavWyHc6o/xCF6XqI4mPi8mkNQVfd92PhS3pfSjybnH4ib
         p7lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796121849; x=1796726649;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yHGFOKdI0Xr8BHm1l/uUiqoHK0gPK9dbedAObtEoBz8=;
        b=wkg5uYZ3dttuYJjLRsXfp+vAFxF02JV6/2liNmAgY/lN7Hr/4IyxT1OMLWCpwN6oTw
         37W0kPb6gWMh7cMjr+5w3BQflMrMoNATdg0PgqjagMdbdy6IUfv5WtpCKtrtxyY0K26O
         LWy1LNQgzbLYWcO7Li8LEFl5Y7+OscSuiLQPyeG1muOV2PaGSQjchsBnF+TXLjMqU8qm
         DwoxG2LqBlpH9WPzO79YBjEYsdCHKnEkitIPOYIPlTw6zfb/BZWeAOQJ6uytOkMVOECK
         pM1BfLZQbL0yFhR1c+NiZr8w4FXI3Fib+T/QUPgPCtqsuxuQmDXqd9OlveJnAmN7zkrM
         mVAg==
X-Forwarded-Encrypted: i=1; AL+hErGN8p929+7mNiOH3eP2WJtejW2YEMLDB0Uy7YWKhxshh8zh8v1w9KQnRObkSQGxfrac9KNr1GuIeg==@vger.kernel.org
X-Gm-Message-State: APuU4Z/6s5Kcfy62dnzLze1vH/d/oUl2h6msackiyn2b0/SWpLtfySfm
	iWOoVZFa/tjNBb3UaQDyPGpVLq0VkdjsijOp+67L3K9n3j461tkKWbyXbHUJr2q9P8sloxiZAx5
	Rr5yg9pNeQ6zMU1W9yYRPolSkeChsGF/mjpfJP6Sp6syhM3mRHBrh7QrvaECCNQ==
X-Gm-Gg: AZFdTZfLXO6T/q/6Ku3t+2l0VJ+tX16WahBaxkJQN/ULlqmmJw4xNOBSRrdUM8Zcttu
	rTmQ+TrThB7Rqb3Ysi8tvAlZzCkwV82RZlVzvq9HZKEcEzeQfXi7V53oXeHQlr6FepPnb3TMXm4
	mABT2FJGsNJJ05F+uKp3+NWCkAy+/hvVw73DhxAoF5z8XE7pYD//NQJgaIvSv6va+rVmXhgOwgW
	/+gV/gYwDQ6jzZmjOhO1ypVhJ4790mmZCZvy+PasOurPMyN0rWwNmvW4/P7vJFe3AHByB3PXYH9
	DFnbvqicUBp4oBHAiKmsaoq1kyxcbftbTRQrUjkWpbkBOehYp2ukIZ2imhqEQehha8rOycCiWEu
	0BV3brmOvun+V7AXHe1lSirT0o+D4Xm6A/s2+YrPdNLZLYH9Lh68VhwxEGVefByodfyyUfA==
X-Received: by 2002:a05:622b:57:10b0:536:61d4:cc80 with SMTP id d75a77b69052e-55d76a6b28dmr628436201cf.5.1796121849331;
        Tue, 01 Dec 2026 02:44:09 -0800 (PST)
X-Received: by 2002:a05:622b:57:10b0:536:61d4:cc80 with SMTP id d75a77b69052e-55d76a6b28dmr628435811cf.5.1796121848813;
        Tue, 01 Dec 2026 02:44:08 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba36e35ca6sm15488172a12.4.2026.12.01.02.44.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 02:44:07 -0800 (PST)
Message-ID: <f86abf69-8e3c-47d1-ab73-b6847963142a@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 11:44:05 +0100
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
Subject: Re: [PATCH 1/2] power: supply: qcom_battmgr: Apply a USB input
 current limit set early
To: venkat.yadlapati@yahoo.com, Sebastian Reichel <sre@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        linux-kernel@vger.kernel.org, Joonhoe Kim <26rote@gmail.com>
References: <20261116-vantage-battmgr-v1-0-7b59157377b7@yahoo.com>
 <20261116-vantage-battmgr-v1-1-7b59157377b7@yahoo.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261116-vantage-battmgr-v1-1-7b59157377b7@yahoo.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: pYTY8V4O6D83E0dypshVfDWEEKuBT6Os
X-Proofpoint-GUID: pYTY8V4O6D83E0dypshVfDWEEKuBT6Os
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA0MiBTYWx0ZWRfX0gvRvqLRLpfL
 8FuIfZqN6kWUwoyoE6oRU2foIqaE5OQnirVQAWm8N0KOvZw0bG03jPB0yi32qw94rV9qvaJH+Ag
 IA9IbIJl+cqSowlAyR4M4gBM+byvW7E=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA0MiBTYWx0ZWRfX0MkSe2ZA2Kbp
 GQhxZvmSYfq0calGeqLa/VoxH7PF2BS2E7H2kMyt0V6gYfH5ON2cY9k/7a33+K77NfMFa4tM468
 z2jNdl5Pok59W154xt+uNBwUe1D313gQNVX5dBS1GQmzsremU4FMVEo7wcnk2/6qgSCucjaalXX
 ITwM1tNto23IIXIG7q86GXpOLKgMflgCTiWgViV8g50azEwRDO2bk9iZNlVfcXU2YovIvmZnK/6
 zGUdzQ+hhs6bT0tEVjUi/vOZP0qGb7MUGrhBwFDAK0w4cfJ0+eUZ3Lfk61QFOg1vZiJzV1/hc12
 w9KwmdaZxfbvCA73LLTIwEtD+QyN+eT41UguMbUCpvD9ijZbMEL0w4i1EKgZE10nKx3pchUm9BQ
 lanN2o5WD+WJTK4cJXvNXvFfvIwTGvHuKDZWoajrS0SUKxorOE8KnL7P1QafgXi2TmHIwl5qq1A
 PP+jJjQbi0Kc3EIdKNg==
X-Authority-Analysis: v=2.4 cv=MLn1C8Zl c=1 sm=1 tr=0 ts=6b0ea4fa cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=CjxXgO3LAAAA:8 a=2ueYr67G47rI8CukiLgA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 suspectscore=0 clxscore=1015 malwarescore=0
 impostorscore=0 spamscore=0 lowpriorityscore=0 priorityscore=1501
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010042

On 11/15/26 9:20 PM, Venkat Yadlapati via B4 Relay wrote:
> From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> 
> The USB controller can report the current a USB host grants, e.g. with
> the usb-psy-name property of dwc3, before the battery manager service
> is up. The input current limit is then rejected with -EAGAIN and the
> firmware keeps the 100 mA allowed before enumeration, so a phone that is
> in use discharges while it is connected to a computer.
> 
> Remember the limit while the service is down and send it once the
> service comes up.
> 
> Assisted-by: LLM

This tag is no longer valid, please switch to linux-next/master as
your base and run checkpatch

> Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> ---

[...]

> +static int qcom_battmgr_usb_set_icl(struct qcom_battmgr *battmgr, u32 icl)
> +{
> +	int ret;
> +
> +	mutex_lock(&battmgr->lock);
> +	ret = qcom_battmgr_request_property(battmgr, BATTMGR_USB_PROPERTY_SET,
> +					    USB_INPUT_CURR_LIMIT, icl);
> +	mutex_unlock(&battmgr->lock);
> +
> +	return ret;

guard(mutex)(&battmgr->lock)

return qcom_battmgr_...


> +}
> +
>  static int qcom_battmgr_usb_set_property(struct power_supply *psy,
>  					 enum power_supply_property psp,
>  					 const union power_supply_propval *pval)
>  {
>  	struct qcom_battmgr *battmgr = power_supply_get_drvdata(psy);
> -	int ret;
> -
> -	if (!battmgr->service_up)
> -		return -EAGAIN;
>  
>  	if (psp != POWER_SUPPLY_PROP_INPUT_CURRENT_LIMIT || pval->intval < 0)
>  		return -EINVAL;
>  
> -	mutex_lock(&battmgr->lock);
> -	ret = qcom_battmgr_request_property(battmgr, BATTMGR_USB_PROPERTY_SET,
> -					    USB_INPUT_CURR_LIMIT, pval->intval);
> -	mutex_unlock(&battmgr->lock);
> +	/*
> +	 * The USB controller can report the current a host grants before the
> +	 * firmware service is up, apply it once the service comes up.
> +	 */
> +	if (!battmgr->service_up) {
> +		battmgr->usb_icl = pval->intval;
> +		battmgr->usb_icl_pending = true;
> +		return 0;
> +	}

This is the easiest workaround, but I fear this may spiral out of
control, as the same would apply to essentially any parameter
that's writeable.

I'm thinking about whether we should perhaps defer the
registration of the power supplies until the service first appears.
I'm not sure of how much collateral damage that would cause. Upon
a "service goes down" event, we could keep the "return -EAGAIN"
behavior

Konrad
