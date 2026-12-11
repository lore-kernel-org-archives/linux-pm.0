Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796980003;
	b=UNt+vmj+Wl4qyg0obnyl6DGFKdZGJAhBw571agW67Zg8c2Hu8WoprSLXyMnGWkwv0vDE
	 PwjbQATiZNgsHX+81++0qqmmjz3WxXLwEPSoI3tmhe/bWP0/qxG0T/gpWNKzs8djaSHUh
	 0hno4TD/lBUWNk6yMDNpvO23K9Wz9dsOjcfZWBot9v9l78Vcv6wMpOpwhj17/pd5/LjLb
	 lFNyblxU1ICubzqLVMgGj2jFi1DUrH5MqJszdK+ji/WCGbuqOtEcNRa+VBtEfQiOfehxT
	 UkkXNZc2RLZjGVYUcZAIoM4BhDy0wu9BnNtLn7V7iAHVMzrVa148a9tpHoDVq6gp9wA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796980003;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=dwZv+EUlvD1Rr6/rSHFVd2CmMzT+Rv3aNbqY/HkD/M0=;
	b=SNGhXWDEGjbwQHPFe0Mfzv5Cd3b6VNKhNaadjnYHlm2Z/fj7FmpFcwqrhDh9M+sdPbbj
	 fnb4uNyw+pbXNBZct9j84y+hUzLRISc3FMVctTE2ppE0hc2zddJ3mgEeuOBN8SgpIAcTx
	 5i1+15+QEwKv8alxDw/GtYkH9dvdWfJ86vNf7/OrC/jW1JnL0yEUUCMuHWBLbC3M1f+zn
	 6eVkcjeCLNZLdYz60egXxLNn/IsPKBwkZBC2eA2jwSg0EI7eW9DO3Zfvyqc3K+bBS7U8m
	 brupe6rsZRyLdpZyBhQbuoJyEBBb3EW4jN3L8knZm5aavnjPPrki0S3nrcWDPPyERBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LOQDWwYs;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ln34sIRv;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E4C7606A327
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 09:06:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E4C7606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LOQDWwYs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ln34sIRv
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pRko3405956
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 09:06:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	dwZv+EUlvD1Rr6/rSHFVd2CmMzT+Rv3aNbqY/HkD/M0=; b=LOQDWwYsv2uZLtf6
	EDjaO/0K+qltzv/NNCH13R2HXxV+zw62cay1BdeDsAKAYGrmBBfUIEHH0Up5rcIP
	RloUun8TF2yZTYMxwQSKOf3aGh3wXAmw6EyPf9j3Ay3J3I09/DByFkEG00dYRX2y
	/EhH4Ve8Ux58ATwWn8c7ccP5gVC5bleynyahwsXRKy244B+3UgWRXPuLRi6arVfA
	Poq5QEPa4Mkg+lbWKBJd51NWarn8R1DvfBrJgdaO6IE1yGf8ovbyjw+suA4Rm9+K
	BGKCzEVEyZ1C/EAtqZEhAgkxL+T9dRgrcGXEoUsg+d9AM2N29BrkXrAlyhpU7F01
	WAAxiw==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg5xb9tn0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 09:06:42 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-53630cded29so2295611cf.2
        for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 01:06:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796980001; x=1797584801; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dwZv+EUlvD1Rr6/rSHFVd2CmMzT+Rv3aNbqY/HkD/M0=;
        b=Ln34sIRvfnVgu8SH883vYaX/NiQJZ6FbGockBeIE/dqing7DZc9PAVCm3rrP14WhSF
         JswLzO1QAyPfj1cFKS3fDtHwH7WolWhUwL5s/4nGPvx9kDgO1dC9GKog8VTzOEA1l599
         qcJ4ALBT8clpQM/DZ7rBxOI9R+7v1IfEkTJPkW+cEqoVBowxH5cf3JPnQoNGPCMB0G29
         uXoRDsqSik/DbGvaFMmlPBICF8+W/Ouxo1haFN/DZKiTs+XhxweO7c+VqgP/cl2KwX2w
         PeyatFhlIInlu+8jxqWwQSIbtpFs5hdY9KFoEAUSRjETa0nBTqwRVgs2tqDCOnYvfdqY
         mmXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796980001; x=1797584801;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dwZv+EUlvD1Rr6/rSHFVd2CmMzT+Rv3aNbqY/HkD/M0=;
        b=XJPZ76wxP262fgkuwqDZHqu0w5oUenOg31EDK/ThnpBB95I9cHYI0Fz8d7wnKOHtPu
         KZuupAEByDnRpCSTzapPViG2FR8bTVo4QpHSfJKxe4JSlgIV1dlyJYRHQfb/Q36PBzmy
         GLMiDGes1eXjEVxY0ndj+bjqqTW8i3mwBnox8AbNJ+s8CooKcWaaCTyFo4u8ElaV3nda
         eln/87hk8FkNMmwCUybixV3kJ4fqC4omXGqldbWxQpMBBmFxYyHaTLnQj/5zLDDlPupN
         6YruhPK4X4XM9AgpZPJkXRt7/DKDVa0B6a2YW2Tc1hyZF4iGi8IZXi2Z2NjbYrleeEsZ
         iImg==
X-Forwarded-Encrypted: i=1; AL+hErEwg3big+7SWn06SyTFrCg2bPxCsNUK+x2O8MUXi7muI8tlFphbFxwBCiC3RNRTeiqrromeGRfbrw==@vger.kernel.org
X-Gm-Message-State: APuU4Z/HpCFdAJ74nM/putJVFHEMtbpbSmt4bGpZo1G4y+i3HJTZMxjn
	VXP0zilfEHr9jxVB32+H91fqBdpBIuZUnjEKYB9oxsTkchGK8KbXljERCYuSUOr539/Z82RpoAm
	u4GWsxJfbtnbGC6JFkWLESH/IHCtrb564Xmo8WB7LWTck8p1LytFcMOPLZ8xjZw==
X-Gm-Gg: AZFdTZdE/muQAjvIX4TJ66M1n70fVTxWndhCr6cjyS7Q7v0mTOKzb/d1aJlnImbxPe/
	wbtJ3EDqgww/ZAWE4dxrJr77lxzZHIhuVuLWwpOTXnbz4+mgpgtBF+ktMP3NMde4NFVJbUZ35eY
	ZipoC+VXk5MC9jkHZ+KTD9v3mAXNg0YeX/KQc1aKC/ZA2dW5mHtOLgtOSmqwxMVRzUgbMLH6158
	kLElP0ymcO5EZ18N7gSfpRi3MaFuJtLPUzpjgGERZWXO/fk+q+B05tXm6RyxpHZkbyQsajGCXW4
	wCzViPd43E7YEOxXLDqXXIg6oSaNBChfTDF0di+f42bOt5MeDc0ma++UHC6pkIu6Em1f/Sw3WQQ
	sm8F3Mr7jU3BelwDBfcfNGj1pjSVQQK6LpNmKD4nmPghR7oDWZcU/enJamOeNhCRY3aVWKY0=
X-Received: by 2002:a05:622a:9d8:10b0:55d:bbaa:fd0b with SMTP id d75a77b69052e-55e9fc49057mr6349331cf.1.1796980000822;
        Fri, 11 Dec 2026 01:06:40 -0800 (PST)
X-Received: by 2002:a05:622a:9d8:10b0:55d:bbaa:fd0b with SMTP id d75a77b69052e-55e9fc49057mr6349091cf.1.1796980000384;
        Fri, 11 Dec 2026 01:06:40 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0656aa2sm60254166b.10.2026.12.11.01.06.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 01:06:39 -0800 (PST)
Message-ID: <c2f412e8-5700-40a8-8434-ac23bf07d085@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 10:06:37 +0100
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
Subject: Re: [PATCH v2 1/5] usb: typec: ucsi: glink: Handle a restart of the
 remote before the work runs
To: Vladyslav Tymoshchuk <tvlad744@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Sebastian Reichel <sre@kernel.org>,
        Heikki Krogerus <heikki.krogerus@linux.intel.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>,
        Joonhoe Kim <26rote@gmail.com>, linux-arm-msm@vger.kernel.org,
        linux-pm@vger.kernel.org, linux-usb@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261129134442.579-1-tvlad744@gmail.com>
 <20261129134442.579-2-tvlad744@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261129134442.579-2-tvlad744@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: Cj2fyX__7c9TEjtbTlxnrpcYPjEvDfKU
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAzNiBTYWx0ZWRfXzzW2LukW6Q2/
 v48eF1jrluMqGt51LGeTsUp8AmmoPZDPWTHJSt4AuG2ulnAk5mXbZtzp2IalQSirRELf1jxL+Lu
 GEnzejGZAa6vwM8ogqUvOm3/D0o/ac90SqpnXq55W97fcq0HxfyJPM/zJTWRXPbi7E4IYHn0uZt
 nNl6z0+S4O/+HelUzALVcxC7PXINFyFGSEEIgaCgXnVAQXfbfUGyeEy/y7QI8ILSKKhs4baxq7/
 1Svu8C3uas1wJo3GofC9cGhKC+xk2yK5/D7RSCOS8rZ6fnfQLU0HtpdQ9RBg7YCgYY16nTY6Xw9
 wTmUVHiHLMPOk75mGWe2qBPD9pP3bFQGAkcDuckJqTeCIjULKs44JPGu3fIkW5zZB4cKmMRB7RM
 q5C9OoFFHzZJv4o+FMALKRgSs78iA/XydtWnBWqznSW/nWG4q0Z2IzkKt0jf2DbYnpK+Mqqvtlf
 PPOWkrkieN3Yp9g476A==
X-Proofpoint-GUID: Cj2fyX__7c9TEjtbTlxnrpcYPjEvDfKU
X-Authority-Analysis: v=2.4 cv=LLPz05W9 c=1 sm=1 tr=0 ts=6b1bbd22 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=8g8cvIIJr64e1QiM:21 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=pGLkceISAAAA:8 a=PPf8kqn2ulLSSKh5dDIA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAzNiBTYWx0ZWRfXyUYpw7VEKZ4s
 c3p25cXvMM/SxR7UjskhJas1TE5v8DpALPYvNguIOxeZQh6xj8BNOiHA59v5PCDUGV6QAXMfII3
 hsUk3MkfIuUg48XPxZa2WDvV8LxvyyE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 malwarescore=0 suspectscore=0
 priorityscore=1501 phishscore=0 impostorscore=0 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110036

On 11/29/26 2:44 PM, Vladyslav Tymoshchuk wrote:
> When the remote service goes down and comes back up before the register
> work runs, the work finds the service running and UCSI registered, and
> does nothing. The restarted firmware is then never initialized, and no
> longer reports connector changes.
> 
> Remember that the service went down, and register UCSI anew.
> 
> Fixes: 62b5412b1f4a ("usb: typec: ucsi: add PMIC Glink UCSI driver")
> Signed-off-by: Vladyslav Tymoshchuk <tvlad744@gmail.com>
> ---

Sashiko has a number of concerns

Konrad
