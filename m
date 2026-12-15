Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797326798;
	b=b4zPJXKt/SaNeckDigKlet/XKQQnLIBUT9kjKuKeBtQBg1gKEvRT0cuG9/JITCYLzomY
	 fm42Zmwb9cudvzWBVu8GyprQK7qruVtF12pb/T2cDeemP+b5BI8z37H3T5z8/pU3Rgg6G
	 YksC1VtYAvcf9SQe/ucSKtT/u5ZPconX+4B+MyXQM1MlZWfOhRE+h+cvnjTgnRJFnlyeh
	 wyQGq8FXr5reRhS2vtcjjQeXU8vNWeba5S9qb6EOmc/F+Fq5HlJ7FXRpiKdB4wgirDt9+
	 qjnATTnKbhlYb8xxROiOIT7y0TdZ57uMYCcrgTQ594b9+cqHgdvPtvueYXFQzkFdT/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797326798;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=45VmjWinsC1J06LH23VW7YyM/nXQA8cTsvtDbT/DQjw=;
	b=yjLmpunkDNfag5UuofiObasmzgUsEatgKDbfZNJayM7avbku/y7WG7U19+tpZLsTcZuO
	 02y8OYtjEhnwtJyEb+VUvwkCC7h7AVdzEwQIl7gKb62hjX49B54MO+HUoHgzx3nFPWiF5
	 sDky1W+YEf6WLm5RmEeVRUSTWRuEQeQuZbe9BZd9cCaFolj3ewPDIyq0AzayrCkqiHlZg
	 qr301y6kxaJC0WpawPJyiuH8s3m34jVKp6qjXzPh9yQNqsQDJn6GCeqBBl0Zsa1XMAMMb
	 KgzVZKYfeQMCVQ4QtAqmnfbZ7of3NSUgR1h6Xm8fwBv8HHpWfAxCYWFVA82QYoJOlzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="bDMRH/VY";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EmagzuPy;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBE94606A327
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 09:26:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBE94606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bDMRH/VY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EmagzuPy
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF53KXA144823
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 09:26:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	45VmjWinsC1J06LH23VW7YyM/nXQA8cTsvtDbT/DQjw=; b=bDMRH/VYfbggJcn7
	3DDLKBI49C8NJ/FLRrnn4NW5hlXoW+gddi+SzoiaD/XhYUWt9QMx7iT49LxLMz5v
	fslAy48cmhI+8+M8TvwxrbxvUI3WmLzOhDFsOO5ePOgvbXbiqOsAbEeS338FqF+R
	bKmummVcOxVBnDWt+fADX0uafgMMlz1xsmBN4T1tZK/OhwCE1ppVRNVuiJlnK92h
	b2TypTcYSwRjrYiCHo6pZxzvoHfHWvJ9Yv9iN1NZfAgCyaYhx0VPTN/Ulq4Ydm5n
	kq1WDartbvtR7WbuKZTYIsCtF+yorkIeluwtGYHi72AMtZ5VH2BvUoYqHzzfVMx3
	KsLUag==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjy2mh1qx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 09:26:36 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-5602cdecf95so549901cf.2
        for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 01:26:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797326796; x=1797931596; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=45VmjWinsC1J06LH23VW7YyM/nXQA8cTsvtDbT/DQjw=;
        b=EmagzuPyrEni8KExBZvq0NY8HGSqmoNiqqeCO/0sJbXVwjwjKzh6lAnSnhS38XX7o7
         JuBra3uMwRk0Di+iLiIc6UbwcO45QKe0umMVyUHD/yOWqYXehCLG7IeQv7/tN8k5FtIZ
         t9//IghbwO1LdOvbLDZ9yY2fybI5C2zFCRXISlRP4oSmWCGoqNfsyQ/sY5LrelgSY9sh
         FXYe6e+wMXMJSs8nwmNtA5g26wEYK8rjnczxbQQ1WXluhzATAg2PGQqAfCb3V4XTpfet
         b6tCvskO+016g+NbLQ0A90O/Te0uKFZfJc1CWpNdDo16368z5Vh0sBcxndFUTGnxhtA5
         kXog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797326796; x=1797931596;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=45VmjWinsC1J06LH23VW7YyM/nXQA8cTsvtDbT/DQjw=;
        b=UBx7WYWBTC9dceCb23aDJRXskfAVvV66gLFJc0g5jcs0njFJnKm9m+ka3+4hw1h25W
         QxuEDQsAYCQtjA0BuMvmYT+/X4RO6TF/LjSvYU6IbukkWqjZuBm4yyEQ03FYtshf8LCx
         Ei0AM3mJ7OQqlrDITQQRDJHXJdoFJre6UBoStAA5ZRremAoz00zOOtUqQibRhbLOn1kz
         xB4lJIBKwXfCi+T9Bxnsw/u4o7otpXtI4IwzoouksSaiDNiOuc2CN7vqUN5U8EOeZVEe
         3ThUmXUKGA1gEV4EfQGEo2wi9PFyvFLi1G1/JAYYJQB8GwlDHkZ+iJhGjNCsJwIaltMo
         3Cdg==
X-Forwarded-Encrypted: i=1; AL+hErEO2tUT7fhtrAcV/AGKXUz/MxW20JJfsKhMD5AfBaH1tfpCLBZZpPQyvQkNvFkujU4WIgqLVLjS2w==@vger.kernel.org
X-Gm-Message-State: APuU4Z9o7qdu4m4sirTlWl+m8PDqimQpHFPbuDR7+U40KJF//Pt6QDVR
	ThRAz8sov9Ntvu1vHfkN3yzE5wO3pD2q5nyBTmLeFln8k7e319fgBACpJR9p1GUw/HAGl1XHvl3
	MP3pKYHyz6AH6oKhqU4PZFFFpnriB5k/XtYycq0yKAPxxq/v11a9YSkk6fvB4xw==
X-Gm-Gg: AZFdTZd1CxQt8gFs4pVFAEvN0vAEO7BnYgCJXbwfDPSjwnqIZuJb8TUqDnoWC1pPSI1
	z8xTRep4yFHATi6Oqx9bvjb1OGd5WyfRI9lvCOGC3iqZ/Ot0kxpluxxM6XCrEeafwvau4wbNaN6
	Sd+V8j/ZgYt2aP6y5DqgYa985Lw4eVcou1hcra36WUwg2thVRMObmyeX1LaFMWhvutriTzDTOo3
	CZ8XSdLqHI1Prna2NcLEC2x/1fmQHtPI5INackfH1lRJ1dySsXwWhP8tPpV59BikKvcPZG7L7Tw
	tfJnVVVknO9WB2fXJRWtvUFgun4nIJdvUHV8kKLtahnVg8JDcF9OgG6jWOS5kyqVYy5VgTJZF/3
	UpkJPERirmKoIEKdACXAEYXrOC5xGsQcwBzbtosG908fe5m4DehtODahqVjKj2E7X6ABWjUo=
X-Received: by 2002:ac8:6649:0:b0:54d:abe1:b2bb with SMTP id d75a77b69052e-560301ff45bmr28695781cf.4.1797326796045;
        Tue, 15 Dec 2026 01:26:36 -0800 (PST)
X-Received: by 2002:ac8:6649:0:b0:54d:abe1:b2bb with SMTP id d75a77b69052e-560301ff45bmr28695241cf.4.1797326795274;
        Tue, 15 Dec 2026 01:26:35 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c565783ee14sm35847666b.34.2026.12.15.01.26.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 01:26:34 -0800 (PST)
Message-ID: <d6fa30f8-8e0f-4385-a7cc-0b3891c991fb@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 10:26:31 +0100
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
Subject: Re: [PATCH 09/10] arm64: dts: qcom: sdm845-google: Enable 2nd fuel
 gauge
To: david@ixit.cz, Sebastian Reichel <sre@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: Richard Acayan <mailingradian@gmail.com>,
        Alexey Minnekhanov <alexeymin@minlexx.ru>,
        linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        mfd@lists.linux.dev, phone-devel@vger.kernel.org
References: <20261209-qcom-ported-fuel-gauge-v1-0-44e9c345ec53@ixit.cz>
 <20261209-qcom-ported-fuel-gauge-v1-9-44e9c345ec53@ixit.cz>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261209-qcom-ported-fuel-gauge-v1-9-44e9c345ec53@ixit.cz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: S3287t1pX5Ex95Uqs0RdBq57Tc0FOenU
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzNyBTYWx0ZWRfX6cHJjZueyImA
 On9likLuN3lSq3aMgydQokmdWc/Di5+dPgz5C0Btpvw4N9kOuHKqwVMK4KKIDjACg0Zc9uL2R4g
 kICBozcPNLJymFor6ycRy8yz8oHcynAaFdlc6EWs59MZBwy7z147Cbhs2hZZURyPgIvNUcVTytw
 TYjrcOXnmPzgemFwvMnAvJDeVzAs+/D6Dtrbqme5EwNNYx2JJHAUcBsH6AXHroUMTgO5uBJi4wu
 vsqmSpY/TDqtvjtk/Q2E1QU5Y4EnoI6+6mW0szpzkWGBpGQ5NiInztl1sPgXx4q1XM2NPnujpEv
 D2CaboHMlk5OUofWfQYzRhrm3vM8IcSKl2Np37ZfkbYky0VsO+iHnkY0vjrVgBqjjtPOhX7ckx6
 JoKBotHU86BdOFQGkXKRPbY4tap1q1ra8Csj1TTnf1u19dmyFunHSN/vPZLiiiWIDI8J66VAfeB
 Dg9ASau2Bw1bMlPF7Pg==
X-Proofpoint-ORIG-GUID: S3287t1pX5Ex95Uqs0RdBq57Tc0FOenU
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzNyBTYWx0ZWRfXwb9KdeFKrcmk
 72B5aYCiVENy/YrtsYBBI+qX+9kaBlbq+SpF/8QBnNk+rxIaofNNFH/KXiy9AAygBd1E2/uS3t8
 rDZ2umWLOVe9QNYX/lo4+s5Mjuvki9M=
X-Authority-Analysis: v=2.4 cv=BZlNQbt2 c=1 sm=1 tr=0 ts=6b2107cc cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=TriXAu4JL0vduCoyu00A:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 clxscore=1015 adultscore=0 spamscore=0
 suspectscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150037

On 12/9/26 2:15 AM, David Heidelberg via B4 Relay wrote:
> From: David Heidelberg <david@ixit.cz>
> 
> Enable the PMI8998 fuel gauge on Pixel 3 and 3 XL. On Pixel 3 is used as
> a secondary fuel gauge, mostly for purposes of Qualcomm charger.
> 
> Signed-off-by: David Heidelberg <david@ixit.cz>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
