Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796133254;
	b=helG/t2VfSa88X23LXiRbLVRt+240F4SH1GiZlQXXkJ9N+HvN2UQ3clWgIKMEKNb/Oaq
	 CX6EdYbMUhErmxcLwmjrxDTzzhoAD1SsjO5tNSRTBVvM98w8UQuNeh0fueGlyhmEGlhVl
	 0Gu7RGKXFTZQ4uFZwTUkJjuhtzllvNjabGIpbQJlFBJPGuRdsiL4a1u8agCWccLZyuDYD
	 /MRGEVUwHY36tamsG0U6vQ1GjWpfwJlz7IQi1FV8BxuB2b2OJ6SN/uwGYcJfRit5OwfTr
	 oTrk7K07ACMgmqbDGaYQkWnu+a5DscPwyXaSEQpDNcfrtmbC5Yj6Jzvn4Vo12XfzYHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796133254;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=mq9F8EjeOYg0HlVB7qapOx6hN6+7F7lgRB08Qc3Wsug=;
	b=viHvNkUPbZtT3ebuoXV3KHtaya0PfrAonuW/LGlPTqDdH++5DUkf46oEnQGzyRk3h5nq
	 V78+oD7ybsE3ExGglTOwJfqP+xjUwwSNWINWyd/Jw8e39izABK0o+arx8goffSJETq6UZ
	 mlJ8t/XFfy2VqwJxd0rGDzF3yoRoWxCs25ZrjBuKG342mZadMjMtamUjx+3M4xtPXfjks
	 kwKarqiWR5ia2f78e84zM0IkGgFzhqsx1+399QwE0i9FA4OPzuUbVE0Evyk+wnXdG5LtS
	 j1dsUqVqVnHlSNuSuPPJwd6VYIzazaHxw9Avb6F1zjR/LfC8sWQy8bnNbOx9dRxQH1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=o71rAHSc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cY7LzScs;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FC77606A32A
	for <linux-pm@vger.kernel.org>; Tue,  1 Dec 2026 13:54:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FC77606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=o71rAHSc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cY7LzScs
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1D1jQB1301735
	for <linux-pm@vger.kernel.org>; Tue, 1 Dec 2026 13:54:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	mq9F8EjeOYg0HlVB7qapOx6hN6+7F7lgRB08Qc3Wsug=; b=o71rAHSckF2WRuki
	WgH/o+c8a1JavC9TQPzeW/DkGMt3t9LW6uo1iekUrK9C4XwNKz8LMk3sFG3uRhmu
	0r1kCdf7Y3uCuUXqbRLIXvEJ5fDdg6fwKVv9JG27tTV2EoFYE3IxfM83C1HMZNmH
	frn9DViAM4IZKokELcVET0Vuf68fXw1ZtjThyovUZlaAl4CEfTL7j6xqwUKfAjcz
	8yC30k8mDom9KdwjnEMNM5BrvGn+bjmuzD25MahcNvFTwxN9Yrpx60o2JtrZOrO+
	QZCAPL759gCZu4k+bQHy2K36qRrXkMQucBQs2aA3eqEp+0pqAx8aQmp6TkkIBeDr
	AMWBTQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9sa21q35-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Tue, 01 Dec 2026 13:54:12 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93edac5877bso160963085a.1
        for <linux-pm@vger.kernel.org>; Tue, 01 Dec 2026 05:54:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796133252; x=1796738052; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mq9F8EjeOYg0HlVB7qapOx6hN6+7F7lgRB08Qc3Wsug=;
        b=cY7LzScsIDpNtNXF9B2f8TH7DZ3dFwOHC1V1lqM8E6u0O4ix6TkNjpgz8UnORYuHqz
         LjtB+KBtwc4dcwmNA4khKVF5B9WluAFfnnhU6Z/oOaw6zoCrZXTTtWyVBP7GkhD7xjG9
         CNz8sWZbFqNPCg6l5U/wUZ6XKMqzBLmkOgw2qWsYMkSN1Zy6juRGeial+9VSB45B/27j
         JvWU/d42iktg5cKJ9JfkWR5IsDPClAZYiFuftjsJHcmDCurNIiPTMTQtv7D3yzmwx0S8
         rTWo/Nh8Y3jBT6NJVqKCDuYyntJoYMVng0wPZl2wCN93Zj4MI6eiEFms/Gu4oZvS/6as
         6Qdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796133252; x=1796738052;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mq9F8EjeOYg0HlVB7qapOx6hN6+7F7lgRB08Qc3Wsug=;
        b=rEIQeGcWobPEW/g7diUd9Y71xZj01HbE3Q7dD50GjQptUYgzna4UZ6+EhFKqYSNMax
         ktqClfj6mtzf4k1HDswld4xDQeHJIde51z6R9z2bRQSSrax2CwXNlfQBkgaC3+m7m28k
         L+vKKKZvnBZdWoyTipQPzDOm3MQLYbFnaqi6LdO7FqohVxrXMcZuam0RzVVYLNtlV+ai
         YkfGbqvCi0702XPpRWnFfaA8bWWB+pyXqaQH41j5ynZ4HeT/Kgu8FWPZ67NGPvWHI/Wl
         93P9kXrdR9a2IcT1FTjA3x3o+UMA6+4LIsxZa0nplmTBsFxzzFVVcZY0S+EXcT9TkAXU
         ZrMw==
X-Forwarded-Encrypted: i=1; AL+hErFCxrdGLZxsRUuK+nDiHGNpz1goV8E9g7/tnSzYYVg2XGStfa/wUhdwc6yE6EhJeMiFkwZOC349vA==@vger.kernel.org
X-Gm-Message-State: APuU4Z9Rm/nC8qrzX+l9fshTvw8CKtLOp5NW671wmlRHiu/5A+p2W6e3
	MkAZJltDEW/1i8IUwXU5CSUkZA9ibAyr5P3U13VoWqrfwifeucUs5Hj7ezKnP38fe72XvPYkH+n
	xXFELxXpcrWfhkBweBrtaHZitl7a3PO7lOJpU2Y8ksqjZoUggKCqn6g8AP0wezA==
X-Gm-Gg: AZFdTZcH+kheJqNUfNR8qUzoiA8726mGvSaA9AulG5+YdwMrtXXthlF2w31jaY4UCWV
	e265337LFDUAz+MI55BiS6Pb5wq02DFd9JfAHfOkuzM8yAqGTkur+rSXts8+upVfntawjkad2ZA
	uAMpHL6O+IjnI5JW+uR4NaReDcvoWmtxIcWBKiscisDUaEZwEmhx7Lc43xLGWs5sIJl3F0wIZRL
	c5RkdxLO9RlpvnWsTltHaTnJbkuUemSG8bttH6HNaUkN6SfJy7siHgbM4fQI4l14esUSyBwDMae
	50jQvQyNTgocAjA8zMpxvkaHUcaiDjqZW8xdEC473H0H/rXLYq7EHcmoyrxS6bPhklSSqFCs0eX
	9V+MSSkXR1JsPc7ke4WqWe2a+qibj67PlbgSqqWH0enBNeZLPryVYy+i2DAwvkjyjjBav4w==
X-Received: by 2002:a05:620a:2310:10b0:944:12fe:c8f1 with SMTP id af79cd13be357-949ba68ae5amr6451532585a.0.1796133252127;
        Tue, 01 Dec 2026 05:54:12 -0800 (PST)
X-Received: by 2002:a05:620a:2310:10b0:944:12fe:c8f1 with SMTP id af79cd13be357-949ba68ae5amr6451529385a.0.1796133251674;
        Tue, 01 Dec 2026 05:54:11 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae8dc60sm1246436366b.34.2026.12.01.05.54.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 05:54:10 -0800 (PST)
Message-ID: <20d3cba5-74b2-44d1-8465-eacac6096394@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 14:54:07 +0100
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
Subject: Re: [PATCH v17 0/8] Add initial support for Qualcomm SM7250 SoC
To: Sreeshankar K <sreeshankar0910@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Amit Kucheria <amitk@kernel.org>,
        Thara Gopinath <thara.gopinath@gmail.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Robert Marko <robimarko@gmail.com>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Viresh Kumar <viresh.kumar@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-pm@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Petr Vorel <pvorel@suse.cz>
References: <20261201-sm7250-v17-0-1477c54422e1@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201-sm7250-v17-0-1477c54422e1@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=A8/5rKWG c=1 sm=1 tr=0 ts=6b0ed184 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=Qef4VJCfpaz8FoOcX3kA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-GUID: Z6yWcdaAo4GPCC1EhB1kqUZOAIwpn60w
X-Proofpoint-ORIG-GUID: Z6yWcdaAo4GPCC1EhB1kqUZOAIwpn60w
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1NSBTYWx0ZWRfX9ipug/b2rRg2
 ihQZhSLtJXixGRURAZb3b/BzHhG90De3ZTz9c0svznnNcmFOWGdwmC2iFOXx0lwc6ff9Xqq2p7X
 0OpmEtdjuN8klPGjd2G6xYEjTj89YGM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1NSBTYWx0ZWRfXw46y7GvLA92L
 IUi7UBNJwtcvmp4Ei0G6+uXj0NxVFoxMFWrM0u17mhL2ID6vz341ANwZkyBH4WxkdiDWeJLEX4m
 QwPLJkLa5zWt9hdHpyBXchcmQ8QtwP/vpokqi9HnpuIC7yMaTztyw6kmRteHGVCRBrAAuKNjGwr
 56XK8o63IBepl/PgVoV7o1kjmWhkEwzge4PnMmxZIp0kV1Ptcf1bW+6KEiTblI2U3HI40vVpHAF
 EWbxsVwa5RJz64/iRAskgNTwx0K+hKt+vTN60LawQJ9iaRnNochlJMYzZcxRK2N+WPjGGbB1Utw
 IV+xSZx/KU0BARFTw7hsjH2+4Vx3Tfj/rEjxYv5t0jWmcXJf1w9q9IQ8jUU0kSofUadyRvkl180
 qmBBiwqDymVqEfqUGJvi9W++uYlBYuFrmSFMcNlhWBPKc602rAeC9k7W6sg0HIFpTCUAQKMAbzC
 zgpCOSHCFzXUWGY23xw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 priorityscore=1501 bulkscore=0 spamscore=0
 malwarescore=0 clxscore=1015 adultscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010055

On 12/1/26 2:51 PM, Sreeshankar K wrote:
> This patchset introduces foundational upstream support for the Qualcomm SM7250
> SoC (internally codenamed Lito).
> 
> SM7250 is an ARMv8.2-A platform manufactured on a 7nm process, featuring an
> octa-core Kryo 475 CPU configuration (1x Prime Cortex-A76, 1x Gold Cortex-A76,
> and 6x Silver Cortex-A55) and Adreno 620 GPU.
> 
> This patchset is organized as follows:
>> Document relevant device tree bindings (SoC ID, Kryo 475 CPUs, SCM, PDC,
> RPMh clocks/power domains, GCC and cpufreq hardware).
>> Add driver support for SM7250 in socinfo, rpmh-clk, rpmhpd, and GCC.
>> Add the base SoC DTSI (sm7250.dtsi) defining the cpus, PSCI,
> interrupt controllers, clock providers, power domains, and reserved memory.

Please slow down with the new revisions

Konrad
