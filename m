Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797430906;
	b=sl4O8DKCtK+WzVPPUVo8TENagyzzlilZI0cSJjlaxFf2QjgWgBzAcr6ICD+CszaFcMrY
	 2+UJFdIxmz3KhbhHHXEgJzaXYMp/cay378cUlNbJcsYmLRwaIK2K335ZpiSKd8Fu6Aq7t
	 nceeCnhPRAIutiBfv88qH06Mvkt1UC+oqEararVP0Zn9D5qZL4Jf2g3BaYrswtU7FjYrV
	 BTsMBS3pLN4N2v/4Jtxx7Qdtu3D8yMcKYtMTzeOxPJNXqMxHIKyw3PXl+4FXeIxH4wwjM
	 q2ce93dmpOjjSVJPT9q/tH2ynVulFyVHnRXFEq9gYPlYfGG/iZ9rKc2gbQyUFHueJKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797430906;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ZGyLuMuevk8gi52Dh6FfVas3SS3Ii+PIvEhDm7HNEnY=;
	b=1gAKWETkqVScPOl+Ggk8hXXPGH54L4hu+K3g5A2f8+eNd6STfoyjuoAhISCnmT7O+gTw
	 vaV66WzjZO+pDWTkF+lp0am4vJni4DjtNxvzCy9UpMl1X1pLifYk/oLMKyxZIKIHtLbNi
	 wCcAaWm7lDta7IwHiqMDgTHBdiGkrBnYommI32xqKPVr2iek5A1NQ2WxC+ImJih7DZQrz
	 7rPwZDTS0NyUeXk+9Qf900pyvmz3NVNYxh5DxY8e4wgs2FLloutBls1cf2kCG3rrjpNVC
	 SzFpkcgV97E7AzobN4zaAZp31Qg/Irgpjv5rqHwhO+yB7n/pvRd8R03jvJroCKma3Lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IgkSXvS8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=APJAiEkk;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE040606A321
	for <linux-pm@vger.kernel.org>; Wed, 16 Dec 2026 14:21:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE040606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IgkSXvS8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=APJAiEkk
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBav1Y102055
	for <linux-pm@vger.kernel.org>; Wed, 16 Dec 2026 14:21:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ZGyLuMuevk8gi52Dh6FfVas3SS3Ii+PIvEhDm7HNEnY=; b=IgkSXvS8OUd2LJB1
	pMULIy9KdkZj1uN81FQxEH97Um3bhvrfqA527qiHMEMI8bGZl3AnftymHZJImO1A
	A1nhIJY1PFlgs5E5N+PrZS3qrrF8z0EEYhZB97mktaJnObVvzdAnO5Iri4jnAv3c
	eaa21HjRr6rxNE0AB65spM4T+DIdeH0VuMIwoqRJGPu9/V+kbgJCvn/J/gkw4lQT
	diq13WiZZMy/tpxQhLZhzHriGkwz/OzllVi1PjjZajAqUXFI1mI92FtekPFz8txu
	imSoF7C/vSe5OhMkL9AnTJtl1oc/5aqVnIvlnOvvY02Hn1hsErFPi3S639jHeiNZ
	n5jx5Q==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkscsrsha-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Wed, 16 Dec 2026 14:21:43 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b539019e1aso1880755a91.0
        for <linux-pm@vger.kernel.org>; Wed, 16 Dec 2026 06:21:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797430903; x=1798035703; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZGyLuMuevk8gi52Dh6FfVas3SS3Ii+PIvEhDm7HNEnY=;
        b=APJAiEkkDXGsXS2rxU22Pjp4q9L/SpPUPorlmgNwMOrVPJ1QJnN593+NLoIuLPUB5F
         y1KvkNDCOcgq5WC+yXdWaBVUCIwlGZx53hoePI2fCEITV7BVyv2/M03O9MhLNadteoXx
         J3mfVJ0H69heC5PjUDnuouqc50ZCbSnEUeVl/K+YUmWv2XBIb2Td2cd0ZGGn39tj6Kwa
         53hGOJ62EVxt/omlnCDXx2LE2ojN3dnXUOQWZPiHY0GZcH1Q2p6qd/XCYYw8BFUgEza9
         +454UjDd5tu6Ao6TwiU/cIq4KW9buoF1QnyCU3wUmov6GeLUcotZzjDuxRvpUjDvoEeZ
         vR0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797430903; x=1798035703;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZGyLuMuevk8gi52Dh6FfVas3SS3Ii+PIvEhDm7HNEnY=;
        b=fbx+6UKsW3ZYu1fgTF5nQx6phwjL84e6SpkKYZfxcmYuM0KhljM7+nkjZjleYaH+dZ
         P3zlgOvXYdrENN7RiAgT47Bj8bO/Z3v0drfTAxmn0BmOuFHz9mKYKMzJGRrdjTLX4/ZL
         PiUYN+DBXqPYGKyWpvyAv/pAWqkCv8OhxpdF5h6JBktVL1DThn4rQCZb4LMkNxaW00tC
         sq6XiH9yl+98voehjtpiZFXssi+crckkh/hbpfbtFhyw+iQsLMoyivlJZxnIO+/KeXOM
         xBD+pAJzUZ4qfetfEyXuND04rA+9ApDBg/VaqXkHoRES4M0IZq7l8AQVSh59k+EyyAIG
         ZHcg==
X-Forwarded-Encrypted: i=1; AL+hErEuciuJjZPo6scW+0FM1awAm/+n6UrJfjWg2OBtGXPXX7r4ZBo02zqr/ehJnRIOwUM9dUKpTn9A0Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uH2l53TUtRnHhrNoi6MgwrM7ofNsccpPny7109u+k4EY8a04iQV
	RzP5amhDhGsfIfEeYg0ImdGQQxEBHnYyCpTyhf2VUN3Q9wzInrH39o5iN68r6Px+xJGiXs5bVEW
	4kXL16b9OJrMeVtCRqhm53axpwsrz3IU27L8bJXy69fOLhE6WPMFb93Cxc3DmAg==
X-Gm-Gg: AZFdTZfpYBDI3WZvqfgmanP9y1pzvu53ivAIFGXo5t+VtxWM0VJ1oszPbjPjsvtNhIb
	rrjLp68JMxa9JVG49nOVF9RcSzlP7jNjmwXbh+7sWj9Imu112JDclI027l6bfOsmBdDN+1JIj3T
	5jCWSf78j8nr1cyS6r3Dfa4Gw0OjTbpYSLIi5PRiGSRJ+7lVDCP+/CH8TV7B8xPw+Wy2Um91z2W
	A7Syd6TtURKy/zRKDOZp8eUu/U9F0IEFueIq9+K1Pg8Zg1ozNqiIGL6SXrOIdy7zJ0aZDiAFEj8
	vIhAMoUbYF/+QPWein7AQSH+BAkLXipvJyMsHOrM7bNQfhKrTli+OJa+ZbjNSmzitkYpDVDDpNI
	YKqsZWciHqe2r0GCxRxSTPNyXPjDC4r3Ufk5kN6i3GyoJSeDOX+UeSD58E4gsLEWlPD+ZMF/6PL
	hHJ3ZvbFbKe+8Ocw==
X-Received: by 2002:a17:90b:51c8:b0:3b9:3bff:434d with SMTP id 98e67ed59e1d1-3b94c90c0b9mr2135715a91.33.1797430903043;
        Wed, 16 Dec 2026 06:21:43 -0800 (PST)
X-Received: by 2002:a17:90b:51c8:b0:3b9:3bff:434d with SMTP id 98e67ed59e1d1-3b94c90c0b9mr2135670a91.33.1797430902495;
        Wed, 16 Dec 2026 06:21:42 -0800 (PST)
Received: from [192.168.1.7] ([106.222.235.116])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b94aee70ebsm2726606a91.3.2026.12.16.06.21.35
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 06:21:42 -0800 (PST)
Message-ID: <024ce09b-36f4-4a5e-a3c7-4955fd99bba5@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 19:51:33 +0530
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
Subject: Re: [PATCH v4 1/6] dt-bindings: thermal: thermal-zones: add
 hardware-binning trip properties
To: Rob Herring <robh@kernel.org>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
        Shuah Khan <skhan@linuxfoundation.org>,
        Randy Dunlap
 <rdunlap@infradead.org>,
        Amit Kucheria <amitk@kernel.org>,
        Thara Gopinath <thara.gopinath@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, linux-pm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-doc@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        Amit Kucheria <amit.kucheria@oss.qualcomm.com>
References: <20261209-thermal_bin-v4-0-5edbbcddbca1@oss.qualcomm.com>
 <20261209-thermal_bin-v4-1-5edbbcddbca1@oss.qualcomm.com>
 <20261211015243.GA122198-robh@kernel.org>
Content-Language: en-US
From: Gaurav Kohli <gaurav.kohli@oss.qualcomm.com>
In-Reply-To: <20261211015243.GA122198-robh@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=K4+3jCWI c=1 sm=1 tr=0 ts=6b229e77 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=SYo2sVvyZeVuW0nyWEYhkA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=alkQ1VY2AaRmlWq9YTIA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-GUID: fBMH0e4OTH0RR_g65dbey1kavNWZQtkH
X-Proofpoint-ORIG-GUID: fBMH0e4OTH0RR_g65dbey1kavNWZQtkH
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1NyBTYWx0ZWRfX4KwI2/LxQbWi
 OG/9me3+qbURbqOqsCQI9eEacZveCjbanCe/S5gsreLb9NjelTQXA8TEKak6Fb5nQofyi9YnG+t
 5o4fGn97GIPzXq7h4KBxns5mwzp0cT7v+eCW2t1CkZXso2J402s3o8Y0lcj/ZWjdt4Kbb1wB6F1
 J/CmHRM+NXmuQx/MWYKIRj90pJlCDgfYN334q7zokCEoMz0bivRxLVpW5qU/rLDkoc4G9giulwt
 ty1IcrHTT365zirr2YKezoCmf/M47fy7lMRaSIQJ8BsFZ/2kipKBrrskH6nzj2bi9X7a5icUHEP
 U0YRpe8srPdoaeUfYE/3nnHV+2hpS6hr7N/osRAVq8rHWWD6BQ1e54jSANe2GYYuv4x/W2X1qV7
 uKQK7x9//XyZeA+wd88vb5D4LBim8RN/Ex+JAxlDwnHsLzqNxmsq9FlJaPOtUkBxa/93BDL/np1
 NQOC9PXRfFKIMbPgzBw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1NyBTYWx0ZWRfX/8yHNam1KGbe
 ldqCwtqkjdDNLdjFudOx8TK42k1HtSNgLlbIGXkSFDlwmg3zSnLVllfYJfyDNJFGc6U6kHtmNVa
 M3q+4bye9E5egS0VZ94EEkvnlbEKcik=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 suspectscore=0 phishscore=0 clxscore=1015
 bulkscore=0 malwarescore=0 lowpriorityscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160057



On 12/11/2026 7:22 AM, Rob Herring wrote:
> On Wed, Dec 09, 2026 at 02:57:30PM +0530, Gaurav Kohli wrote:
>> From: Amit Kucheria <amit.kucheria@oss.qualcomm.com>
>>
>> Differences in SoC packaging can be used to provide multiple SoC SKUs at
>> different thermal and performance characteristics. The underlying SoC
>> remains the same except for how much heat the packaging can dissipate,
>> thereby influencing the critical trip point at which an SoC SKU needs to
>> be throttled. This SKU-specific data is typically burned into fuses
>> during manufacturing and can be read back at runtime.
>>
>> Add two optional trip-point properties to describe this:
>>
>>    - 'temperature-bin-millicelsius': per-bin trip temperatures, used
>>      instead of 'temperature' when the trip depends on the hardware
>>      revision encoded in fuses.
>>
>>    - 'thermal-hw-bin': one or more bitmask groups describing the hardware
>>      revisions for which a trip point is valid, modeled on the
>>      'opp-supported-hw' property of the OPP framework.
>>
>> Signed-off-by: Amit Kucheria <amit.kucheria@oss.qualcomm.com>
>> Signed-off-by: Gaurav Kohli <gaurav.kohli@oss.qualcomm.com>
>> ---
>>   .../devicetree/bindings/thermal/thermal-zones.yaml | 62 +++++++++++++++++++++-
>>   1 file changed, 61 insertions(+), 1 deletion(-)
>>
>> diff --git a/Documentation/devicetree/bindings/thermal/thermal-zones.yaml b/Documentation/devicetree/bindings/thermal/thermal-zones.yaml
>> index 72e419124f98..f98e40a19c56 100644
>> --- a/Documentation/devicetree/bindings/thermal/thermal-zones.yaml
>> +++ b/Documentation/devicetree/bindings/thermal/thermal-zones.yaml
>> @@ -152,6 +152,60 @@ patternProperties:
>>                   situation where the trip gets constantly triggered soon after
>>                   cooling action is removed.
>>   
>> +            temperature-bin-millicelsius:
>> +              minItems: 2
>> +              maxItems: 32
>> +              items:
>> +                minimum: -273000
>> +                maximum: 200000
>> +              description: |
>> +                An array of integers expressing trip temperatures in
>> +                millicelsius, one entry per hardware bin sub-group defined
>> +                in the thermal-hw-bin property.  Each value is the trip
>> +                temperature for the corresponding hardware bin.
>> +
>> +                Use this property instead of 'temperature' when the trip
>> +                temperature depends on the SoC hardware revision as encoded
>> +                in fuse values.  The platform driver reads the fuse and
>> +                registers the hardware-version bitfields with the thermal
>> +                zone; the framework then selects the matching entry.
>> +
>> +                Exactly one of 'temperature' or
>> +                'temperature-bin-millicelsius' must be present in each trip
>> +                node.
>> +
>> +            thermal-hw-bin:
>> +              $ref: /schemas/types.yaml#/definitions/uint32-matrix
>> +              minItems: 1
>> +              maxItems: 32
>> +              description: |
>> +                Optional bitmask(s) describing the hardware revisions for
>> +                which this trip point is valid.
>> +
>> +                Uses the same format and semantics as the opp-supported-hw
>> +                property in the OPP framework.  The platform thermal driver
>> +                provides N 32-bit values describing the hardware it is
>> +                running on, in a platform-specific format.
>> +                Each trip node may provide one or more groups of N 32-bit
>> +                mask values.
>> +
>> +                The total number of 32-bit cells must be a multiple of N.
>> +                Each contiguous group of N cells forms a sub-group.  A
>> +                sub-group matches if, for all i in [0 .. N-1], the bitwise
>> +                AND of the i-th mask and the i-th platform hardware value
>> +                is non-zero.  The trip point is enabled if any sub-group
>> +                matches.  If multiple sub-groups match, the first matching
>> +                sub-group selects the corresponding temperature-bin-millicelsius entry.
>> +
>> +                When used together with 'temperature-bin-millicelsius', the number of
>> +                sub-groups must equal the number of entries in
>> +                'temperature-bin-millicelsius'.
>> +
>> +                If absent, the trip point is valid for all hardware.
>> +              items:
>> +                minItems: 1
>> +                maxItems: 4
>> +
>>               type:
>>                 $ref: /schemas/types.yaml#/definitions/string
>>                 enum:
>> @@ -179,8 +233,14 @@ patternProperties:
>>                   The active trip type can be used to control other HW to
>>                   help in cooling e.g. fans can be sped up or slowed down
>>   
>> +          oneOf:
>> +            - required:
>> +                - temperature
>> +            - required:
>> +                - temperature-bin-millicelsius
> 
> Sashiko is right. You should allow for both and your .dts changes should
> keep temperature so old kernels keep working.
> 

Thanks for review, Will update this.

> Rob

