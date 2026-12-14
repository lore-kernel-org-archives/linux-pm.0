Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797246469;
	b=j1OHMN5J/eXVpcBeePe2vsH+jeVEGZE8yORUIf9yrWMutA84raKgYiqafUyU79uMaBdQ
	 nMkWlZMLjL+rognFoUr+N2zU5nDWSH/dLyTwXAEVlVBb3lbb1E9vfuZjqt1+b72IUGuYy
	 hyaTAA7ZEFbdppdDu6kgG7F5sr33UqLqMsCOUbP7AMz1Wz3KOHkqV26WEqwvtCl4xxno3
	 D9dHf+MO8q3m1tc2eFtOZVZF2bLL1wDUSOV2czYzdytA/nnA/yzw8tjawD6fziI9O8NIv
	 RHH+xROOCVlbvDi3K1QS+EmH6qG7+b2qQI9FjLS4v+bHMGIU9XDa/loPYC5K5bWBP3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797246469;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=5c+YQXi5laPqqsCQdqfhisiIN23K8TL4lI0kH5U4ccE=;
	b=qBKfhSXJt5DyUWU4ry0GYlhP95zbaXvnwdVgfyhCdGj2A81xWhGefQsBUu1uW+WF40nc
	 yZz+7P/4++usMa4iom0I9vajng4wm+QP2j97J9pDErjVVwhVYkoe2KDo6mUgdYsKGNMCh
	 Bny5dQhpWA3skTWQqJoSvvaIdVdwPN24f/ziSDfN+OwAAtV/r7Ptm8XVaYdQ5b1HuT2N8
	 W3n9hX8YuYu9CVx5pbtNsDWRXMHZRZ/9NO8/FwC3bPaFBs+vVfyWe7eQE+lvxcuTxsq4g
	 lWFLXZKruX3/7aqqnK0KU61MRbWE7Gh0EYbgIApX1QkSDeZRR5n/1MLJbdC3afNLsDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y0qKcRRj;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=M1pxBGxI;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88EE9606A330
	for <linux-pm@vger.kernel.org>; Mon, 14 Dec 2026 11:07:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88EE9606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y0qKcRRj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=M1pxBGxI
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEAhZ521890304
	for <linux-pm@vger.kernel.org>; Mon, 14 Dec 2026 11:07:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	5c+YQXi5laPqqsCQdqfhisiIN23K8TL4lI0kH5U4ccE=; b=Y0qKcRRjzaMdanqw
	Dhd3XSu3uBiEtibRVVVouCP6XhEVheUbLlcR0Lpc0I96Q/r/MxFEG3K4n8YRGOdW
	WAZQyfozJWx+GOVGp94tOGM21WEH3yDtbIFQb+fc4zL1Bow7XZnzDtUqt0ISRBmZ
	67TIpMZQp7K9ljKAlNJykLoS+x1MKhxUxtz93GdWxab1pAhqUbXk/xUsMwNX/0ee
	2oGZe1arjjFudzG17ZJrlTHkFo1HP+K4bCgUsRHUAA4u1S8xbeCZh8NX7vxdtuIL
	UXXCjPbl7WhbUPyvCcjIySw+d4GDeylxckQZyFBRG1Ymk9+otVMd8uV0Gi/yPFib
	ErPR5A==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjdnu8dun-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Mon, 14 Dec 2026 11:07:47 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7cc450e6e1aso116127137.2
        for <linux-pm@vger.kernel.org>; Mon, 14 Dec 2026 03:07:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797246467; x=1797851267; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5c+YQXi5laPqqsCQdqfhisiIN23K8TL4lI0kH5U4ccE=;
        b=M1pxBGxIoFNdPYA75kyq1BaL7rW1CZ2VTzVXDxDV5ZDl2O2XqNUIqHLL6NKqJiMb7l
         j0yVCdQ6F6xAJFcLe3HA9XWY+5DlaiUoLTEBhxN/c1KpBRuVoskUGYi0LbbHTX7PdM/A
         LodIwuFwwOGvX7CEKESElNyTqKaXEquzccP78xXj+HoG+AxsTvd16Lga/GCD0D7afEFC
         oxRTuWK7+feHeTB06ZZDgH0sqQ7g/1iQPLewYIaouAcfilcv6jnxvPagI/7yOV8DmXvq
         inQWLwAlQmnZ2ra5I270V2i6SkyvsDd0zx7cd44JEJ3e7o4NrfnQdYubpqSJ1Ei9zkgx
         aBUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797246467; x=1797851267;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5c+YQXi5laPqqsCQdqfhisiIN23K8TL4lI0kH5U4ccE=;
        b=S47V+S3FW+ylqXRXXVTHWe6PtVb1k6y9C2YxfIHtM68ETDqF4Z6AGA/+PB+HE38NAY
         Mvi0jmv9IW6sxZ67SHZ3IMhOcikGFwCbhWgerNICoqDwZ9fgnN1ETDHtOxZAQEZxHJw1
         rx2uCFM7aolqBIl0p8SZZj5z9xhC60b++gt8mkPe4mwlSZO9nls+CwOuyskALbaojhSU
         Qaioqreig7JkGfzVslrd6WYfvkpk1LLWfZXnGDwvAaz0Ru7nFJAaMjB7cD68Y567eX4W
         MmKrPSgTiaqTyU/efmKUivI8/kvjjuaRxkYg/aQjgZTXCOKmaMUFgGrrBpX5vuX38eEt
         17oA==
X-Gm-Message-State: AB4q+uEYeNo6NE99v1Z5QHgwcBNjEQq4RA8VjQ6EN3X4729bDsVYgsQD
	fvFFV2r5EEn3HIotp0bL4jp30Cqv3nsj4JnO8RwZIsBdN1wukArok1obHLnV5oD6XQ1TmUkkvOT
	KHS2XhQ70e6tjIOURLgHZP5Gu2nDmoiHl4QdYusZ8VDA7f0WkGijxpsFf8opTrA==
X-Gm-Gg: AZFdTZfhTA/xPHQXLR++1V3RCm+FPw3kcy0vMSIQh8q7tHbGWQ3lXJqJO0ITuCJm4nM
	t71fiJ9L5om2UnK9/rgrSNZHCeQRvM1XrJaojVXykfosbX3XH1QJAvpbH2IQ0jCfHYbCPjoQkOz
	AolXv79z5rMkYHlw78G8JabNTt6kkbgdejnDvz69qaNMsCPbdegxvG/d7m2HYE6D5n0hj0ep4f5
	7mbC4cjOX65C3tzq0cZbdpfrMglq/T60tyV1a/c28RPJv5T5EeifQN0Mnub18GdwrkNqdHtXtKH
	IblW6JrvaKzIbpr0T17pd7tTsjHhk1DncJmrj/Hp6lndGq3xQIPQ17lkb1FF4DjN4gWxf1lhBpt
	IkU+psFCbq/ZPEaTNoC6qdLGEpD+GeC0Y3/XnELisDVOcx/NhJNYdl1GR0b/tNXEJ8wVzfds=
X-Received: by 2002:a05:6102:1677:b0:7d8:d919:d151 with SMTP id ada2fe7eead31-7db87251126mr3273066137.2.1797246466870;
        Mon, 14 Dec 2026 03:07:46 -0800 (PST)
X-Received: by 2002:a05:6102:1677:b0:7d8:d919:d151 with SMTP id ada2fe7eead31-7db87251126mr3273051137.2.1797246466367;
        Mon, 14 Dec 2026 03:07:46 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c40d04ada7sm1881875a12.11.2026.12.14.03.07.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 03:07:45 -0800 (PST)
Message-ID: <ed3328cf-132a-4aaf-bb13-58f8e2cbb931@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 12:07:43 +0100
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
Subject: Re: [PATCH] pmdomain: qcom: cpr: avoid 32-bit overflow in
 cpr_interpolate()
To: Jingyi Sun <1045704958@qq.com>, Ulf Hansson <ulfh@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: linux-pm@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <tencent_69A770EE44BA7F15E94255F0D968242DA608@qq.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <tencent_69A770EE44BA7F15E94255F0D968242DA608@qq.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0NCBTYWx0ZWRfX78VTUq2Bv0K2
 yauPeWohYWQyuz5EGmI6xJJQKDEhIAsDkVlAax9WBd54Rz3wRr71IBDMz5e/JbyJWSZ86XiUZfZ
 PPmT0jHJ3xzX+535xxnvRcTJkFRF9N5+KmDIM2BHC26BNylCLt+bey7dA4VMCQ3xpEhkObyWriH
 lwq7oFalDcs3zr5b/ryH3R1GfZ7MU9doBpWvWnhw+Lza0+nHxLkM0fvoVfztUgEzYK9SyH4cZaX
 5lgfcBqMmKqD/+OzMM+MuBOt94r7vg1MssBvJyViB9virTIDOfH4AGcmG6htyC/B8Ih/c4JRlcL
 VKXU5qhA/7CLUNSfW+8A6/eGxXI2KgB4XtGGAKr0Gpz+oRlnIAnJZMxeQavPXk5WWhpC/UV9798
 QXqWIVuphIK1tYvmPWb98ZE2KDje+lBUJ7PHJA4l8o8OlV7dgs7c6PLEkkZMJKOAuxFIr/J3w3I
 uZFvnSnsk5GLwkW5HKw==
X-Authority-Analysis: v=2.4 cv=KqzYSmWN c=1 sm=1 tr=0 ts=6b1fce03 cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=VwQbUJbxAAAA:8 a=dZbOZ2KzAAAA:8 a=EUspDBNiAAAA:8 a=RMfEcbvsf8JM0JnZggEA:9
 a=QEXdDO2ut3YA:10 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-ORIG-GUID: ADCLOVDcOtsnGYOi2p6xNU2LqAW5uESZ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0NCBTYWx0ZWRfXzR1AgoEwJrf2
 gREtbCkK0Jc4xPuqspKNWHycFDnE2PyseFmySVegbq8n4TBd/TcCukNgg2+KeAuxIu66l6WgJMU
 uIuWVylMgqVtJWKWiGSyef+ARJtgFBY=
X-Proofpoint-GUID: ADCLOVDcOtsnGYOi2p6xNU2LqAW5uESZ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 phishscore=0 impostorscore=0 priorityscore=1501
 bulkscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140044

On 12/14/26 11:14 AM, Jingyi Sun wrote:
> In cpr_interpolate(), temp and temp_limit are declared as u64 and
> divided via div64_ul() and do_div(), but f_diff is unsigned long (in
> Hz) and both (uV_high - uV_low) and fdata->max_volt_scale are int.
> 
> On 32-bit architectures where unsigned long is 32 bits, both products
> are evaluated in 32-bit arithmetic before widening to u64 and overflow
> whenever f_diff exceeds ~2.15 MHz (e.g. with f_diff = 100 MHz,
> uV_high - uV_low = 100,000 uV, and max_volt_scale = 2,000 uV/MHz,
> temp wraps to 4 uV instead of 33,967 uV and temp_limit wraps to
> 2,431 uV instead of 200,000 uV).
> 
> Cast f_diff to u64 before multiplying so both intermediate products
> are computed in 64-bit arithmetic.
> 
> Fixes: bf6910abf548 ("power: avs: Add support for CPR (Core Power Reduction)")
> Cc: stable@vger.kernel.org
> Signed-off-by: Jingyi Sun <1045704958@qq.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
