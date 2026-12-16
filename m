Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797424332;
	b=M+Vz3nNJBU/XtBYLfBkAtGE6N1/lW76JBlX8Pq19PTeWuCKsQs27arcT/P170PTZyC6Z
	 SHR+oDqDT0t2Qys1+loBp3qCu+B451PttYJ87tT0j//pk0jpiXQkbOya3zJ+cSF1E2CWy
	 aZ3CxUKgD0XjYadIo0o0kTEdCmWn0abn/hzFHH4il00zB80Gxe2+VSKAWIaYBAUzgXIOA
	 GekVo5P2AQyN6FlxmLE7KD8px7g7cKtdzRG8YX1L/bKktMbfo6jfMgUY7ZpsGMybGnL3p
	 kcPx4bEKr8zSZnXAcMVVtxHFfN/MnwQzF0V+6NxK5b2nn5bPHa9h5X5npSEuqqiFpcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797424332;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=CqPc7i++OGXXO4D0GyID9zQgBtVdhmSrFF/JcQV8ygU=;
	b=Dc5RUlSCmn9lS4hU1kqqkg5q7MrS44I7cgSCGJw+oyHlQPnrYCAZW5UY4o+Vc6o2BLux
	 5j8fPWUoOidM5byzDW1ms5sfiLokQSCI5wK34BJDRy6dOXly7BpiRgbwZPalfaN6GCZKx
	 Q55slEQf4xNBgQoDKLcNYv9gNgVpYWbLx35oUcJ1mSWzdw5EMSM9cX8/VPPk2SiMeZ4x3
	 6slKNiiiJnCgg9sNGiZFrN2bkDGMQeIeC6yoTtvUu665lThzI2TIA+qhBMTCp7APSyife
	 x/YbE/mAf0ei3kfLil360X93BNdJSXgsayZ48m5ZT4OltEYW5+SOM3eFVV+BoNfvedw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JE6GYIT8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Tf/wAVc1";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB668606A320
	for <linux-pm@vger.kernel.org>; Wed, 16 Dec 2026 12:32:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB668606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JE6GYIT8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Tf/wAVc1
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbKgw1405477
	for <linux-pm@vger.kernel.org>; Wed, 16 Dec 2026 12:32:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	CqPc7i++OGXXO4D0GyID9zQgBtVdhmSrFF/JcQV8ygU=; b=JE6GYIT8sdYR1Opl
	wpt4Ix7l50CQSykOcFzz7ABTZeqOVH7esw7d+Ji2S2Nt3HUckLef5xcwV4giNSVP
	xTqOAlr+13UYxDRS8VljDWjlATxIi3uz3pIaF8dJVJSDshdFffI9Lgh8+AXTeubE
	b9jzqCT4XLCt3HyQtHwVZaLsyKBqexlu0ufd3ieO8upEiv3/b+e1EdKLfGo8DtH4
	UZo9MeA1gUGGhSIiAWTtafBhiQ9Ve5khxOMV00DLjeeDJFBdDFrfjxIBcsuI0+s4
	ARYHnN7IsUklwNRG0bSfvySdq5sxrhjG6psa/SlmPA71mc8RA1/9CoIzXrNY/O/h
	Ray2Ow==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbp5bq6b-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Wed, 16 Dec 2026 12:32:09 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7db10ddf63fso316938137.1
        for <linux-pm@vger.kernel.org>; Wed, 16 Dec 2026 04:32:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797424329; x=1798029129; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CqPc7i++OGXXO4D0GyID9zQgBtVdhmSrFF/JcQV8ygU=;
        b=Tf/wAVc1Hp9H+aofda0xssU43ysgtVQLSHgdm9pBtBuFG+jV+8ciGLRJfNxUvnjg+e
         ExtXzZ3w8TBzlxTC1QfxwOmxkEyKCswIxVD7LMVzYYskyuW0uZoyX62wkaISXS71EVyW
         9ezdQuu3iwv0Ce6ImyyvpS9A0wCGeqZ8oQJaX+vA8QLmn5jaONKkGQoPUSR/pvv45yGM
         X2j2YCv5U6XxCYVpAXJTP1/tJEJ48obUm0fYdVwJT1TpxEIehw5GcbDsXZnnGC/KNqnq
         NbNDDJ+fEODUgffs2QQhB60rpVePu8jK7+TnbLEgHnMNu+gRQvTQZJxAKVBncFVXKdUr
         uPaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797424329; x=1798029129;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CqPc7i++OGXXO4D0GyID9zQgBtVdhmSrFF/JcQV8ygU=;
        b=zG9KhTNmRGoU1te5CyoVT0++EG2FjvTOMoy4k8UWxDb3NUZm0LlI/1v9KljG9+U+kJ
         n4tuAMq3StBTpFW8ZTALDTpbnrAxuyytD8JU9uem5WCHq8b7w9cPmu+4PMJJK88RdO03
         0bvFVxefzojSHF5463Pv40OLQmYYgdCdKT6kshKd3ugtZe+btwhwe/p9cF8FXTtlvZ7f
         GBYjzFOXcxnXQsOk7+qo5s0RKcDiEO4h2prVNI0Hc9XTjnX+6ppQPFCnLeeo4Z7HxzOU
         ztgJZ/C4LWf0yJ5VY1Kg0NlZCRJj7ebhHSsQX8oIZ6aLvd+fYbaU5xHftvBQupYgDBw7
         F0ow==
X-Forwarded-Encrypted: i=1; AL+hErEmEFhyWR0hc0YLGGvL3HJLktLFtFdvHtQ5WNTevKD1bpsDIyVL//E/tgjDEq5X6JE/sDK/T9W2wA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFoGc/EOSmvmeFC7zem6EYnwNau5Jyk5zLBSA4TaiQRmPwj/9hb
	02LUhM/nZnsB08xR20DCZuT5fuqoxVbTUOhCrxyRhuII0ty694Ht/IkAlWhok9FqIqQD4wSCkvl
	6afes3Wbj8rrDa82oPZaoB9RAPDOfNn6VS0llZweM0osKRm2CG9pP1di4QnL6eA==
X-Gm-Gg: AZFdTZdXfol0vJV9Vbp7vEUG4ePhWiAs5Mio0ZLR2q40RG0AD/Zjt6//q8MUHBKSs/K
	2QwH+1vn2YCh1ciJG2MJjKidmmvsRUEB1DITQBwdrLJ2WaSDj/WagnD7uUmdNngmpEtUuu6UBkI
	jr7Upn7Oa+AoYlbN2sXgdCMxdkc95WeQwRkQW6DuracEPmJhi29Jj1XXScd6Z74bpa2oCRMhxsB
	GbcWL3mZtvASvNBYmk8NFlsSu51IwpFZQekVuybOEe9iDL6gAmhGE0wtQm6VaA9tdRN0+JTitVC
	uEkstlOhlxCZed+9Cg9PhJ2bHs0yOQepQqgaNVVLN4NNkt3cd6Ly8UGQkrOzSsVE/k9mikU5/Y7
	ZjbkWGHTxkcMl0/cJzSqv7ikEyEY4iz8oGRH7i/39AWH1bpp6M7qKpdIxHJ+4vzrPmdNgX7vCa3
	deEVi8fdQa0W6YW06SUzNO6XWOS6frm4oYfsTV/niy
X-Received: by 2002:a05:6102:3c91:b0:7db:85fe:4435 with SMTP id ada2fe7eead31-7dbd2616943mr668526137.33.1797424328860;
        Wed, 16 Dec 2026 04:32:08 -0800 (PST)
X-Received: by 2002:a05:6102:3c91:b0:7db:85fe:4435 with SMTP id ada2fe7eead31-7dbd2616943mr668516137.33.1797424328412;
        Wed, 16 Dec 2026 04:32:08 -0800 (PST)
Received: from ?IPV6:2a05:6e02:1041:c10:b6e7:fb2:3099:32c? ([2a05:6e02:1041:c10:b6e7:fb2:3099:32c])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c32805bsm5215357f8f.41.2026.12.16.04.32.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 04:32:07 -0800 (PST)
Message-ID: <4a844159-3d2e-49be-a834-af210e955d7b@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 13:32:06 +0100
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
Subject: Re: [PATCH v6 1/3] dt-bindings: soc: qcom: Describe Qualcomm SPEL
 hardware
To: Krzysztof Kozlowski <krzk@kernel.org>,
        Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Troels Vognbjerg <hekatombe@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
References: <20261215-qcom_spel_driver_upstream-v6-0-ba9d6842bd2c@oss.qualcomm.com>
 <20261215-qcom_spel_driver_upstream-v6-1-ba9d6842bd2c@oss.qualcomm.com>
 <eeb7dc40-d73b-4291-b635-032461832447@kernel.org>
Content-Language: en-US
From: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
In-Reply-To: <eeb7dc40-d73b-4291-b635-032461832447@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0OSBTYWx0ZWRfX2gi5OsrwzEZr
 rsJyopRRnVn/2+2FBAAy3ImQxNeDLP1+Cp1S6HvBGACavnjBM1QYDB8V8eRTQYa7aOCd9WfY3Mp
 ihJkm0sII0rBnMLGZCWhuRtj1OCe97o=
X-Proofpoint-GUID: Hab4F8fOVTFNJZ3bE5MgDNdHOkceZhlg
X-Proofpoint-ORIG-GUID: Hab4F8fOVTFNJZ3bE5MgDNdHOkceZhlg
X-Authority-Analysis: v=2.4 cv=PddqFShd c=1 sm=1 tr=0 ts=6b2284c9 cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=kDpRPQCD_wX7qpL5a7IA:9 a=QEXdDO2ut3YA:10 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0OSBTYWx0ZWRfX60/HOh4jryz6
 HqC+MzyQ71Y5YgG1dJ9K1FqNgUJneLHxYaRM7UEgt2UvmHUxKoQiurltHUfz1lH11JI5DbCSGPu
 dW4kDW+NjF+ITiR9hUulhzxX1tPk2l2hVHH2pm5B9F+UXe0DpxCJehBXRM7m/qeBNjNy7Kxn7aD
 aMHHp/CUfjl8QpJFh/srbMQzb51zOIIqVYPlCBD18uVlYb8srj7vXWjY45xAyNq3/ok+8gdobZN
 /7xRnBq9iOPRbt/mWLnTXO8xV/aB5dy2xfMHBrICCCC/0dp8amURF0+QxZnnfJE92QlcgAGqqYd
 v324B7uU2eV+Q9LIoMErI5aGSHAK9STrGLsNRgu9GdT8UG6wD5V4V0b3tTJCb3SLEPeyBhFyJMk
 sdUSQe3XSjAxo5P9NntmqY59huUxeNNNjMpPpfXKW/fCe5jAukXthdOsz8b88Ee0i6elJ6akvPm
 pXR5KQ6SMkgxdXOAvBQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 lowpriorityscore=0 bulkscore=0 suspectscore=0
 adultscore=0 spamscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160049


Hi Krzysztof,

On 12/16/26 08:43, Krzysztof Kozlowski wrote:
> On 15/12/2026 16:13, Manaf Meethalavalappu Pallikunhi wrote:
>> The Qualcomm SPEL (SoC Power and Electrical Limits) is a hardware block
>> that provides power monitoring and limiting capabilities for various
>> power domains in Qualcomm SoCs.
>>
>> SPEL enforces power consumption limits to prevent thermal overload,
>> maintain system stability, and comply with platform power budgets.
>> It provides:
>> - Hardware-enforced power capping with configurable power limits
>> - Time window controls for power averaging
>> - Energy counter monitoring for each power domain
>> - Automatic throttling when power limits are exceeded
>>
>> The hardware supports multiple power domains including system (SYS), SoC,
>> CPU clusters, GPU, memory, and peripheral subsystems, each with independent
>> energy monitoring. Configurable power limits are currently supported on the
>> SYS and SoC domains.
>>
>> Add a DeviceTree binding to describe the SPEL block on Qualcomm's SoC.
>>
>> Signed-off-by: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
>> Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
>> Tested-by: Abel Vesa <abel.vesa@oss.qualcomm.com> # ThinkPad T14s Gen 7
>> Tested-by: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com> # Asus ZenBook A16
> 
> Drop both.
> 
> Please drop the tag, this did not happen.

make ARCH=arm64 -s -j 32 dtbs_check 
DT_SCHEMA_FILES=Documentation/devicetree/bindings/soc/qcom/qcom,glymur-spel.yaml

make dt_binding_check 
DT_SCHEMA_FILES=Documentation/devicetree/bindings/soc/qcom/qcom,glymur-spel.yaml

They are not applicable for the Tested-by ?


 > In the future, please add only> applicable tags. Otherwise share how 
this code was executed and tested
> on the actual hardware (make process, like building code, is obviously
> not testing).
