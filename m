Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797004770;
	b=oOCZD+4obJ+yAeLSPreTg6X6/DvAcBjKktFk8Jg4u6439v/6mdGM/63BINuZ+cge0GsR
	 mO2XdLp0o3ujZbRQsPh2dLJOOtrJFzRVNWs9cj6yXQ7kgqDNcT476RYLhXGpkUCdE0gjG
	 hkt5pZc3/FcqsvJQUnLd4sm7tQqOhs4e8VVv9wpZ66fNMDAmSLYQQoEhGU1ncV4CI+3Q7
	 0J1GHDHdAj2CbJZPSoruXGFV9JbXlnwCOByrvVZaGdqJuwY+rcE/qOUhCE7PSDHBdCDEH
	 6XhQFIP40XcIppZQ+MDOoe6mwxLuU0APEuVgX38uaxiPwiLUV5BUQiW+G00/AxaCFXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797004770;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=fkIKEMtCGQVVRnWyU8gylsDy2EyC1fV4f/RFiDLt2sk=;
	b=yMXmdcBwJicqJElp3fOl25SXT9rozC4OSPde/tJSnkHGq500k/k7idU8WigTJ7djx/Ym
	 uelf3PALNlcCoBSqBEUVoBbxlr4V8knrxWyqsLolRi0nGIUJS7oYYjxbuuP83I0EIv+x4
	 KwUM9BY/ZnqKEfKl4Ww3vKZtP++gJvPqmzKkPNaE6DSSvhBBz7cRofyVKLlXyfiQSTzW7
	 zjR5MJI9dF80AK/Z06Z20P5OMw1KkvLD27R4FS91fccYej7yh8w/+vLeytqZXQvMdcV/M
	 2yGOJlu6a5vHWmgK9OzrS5uLSds2rTpe3q8kXGh2vgpqi8+2mkLP73tECepKvmLJTcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Pcoty+Zb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dOUJTHT6;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 795FB606A335
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 15:59:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 795FB606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Pcoty+Zb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dOUJTHT6
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBEvMMQ2303957
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 15:59:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	fkIKEMtCGQVVRnWyU8gylsDy2EyC1fV4f/RFiDLt2sk=; b=Pcoty+Zb5SFVx8cS
	NeuEQbACKX3YvF+dY9ahRQcvFReb3Sw068k5jtdnP10VrQnzTnfxB3xi5oBE1247
	D3nrLdoqKJzr0ovGgZODvWQxnC1ecGgXu5djP/N3OGJUwJ9Oymkq1hF1jDo311ev
	R+affVveZ0DvR5vY3vPbya78KIZVR4CLhSDGo610CNgybgFAKfyS6bGWvrIo1hEh
	77xqOGIJBbCiZtsWa/ytcTO60gdgo1Ow4dS2IjfeSCQbZ3rTdjU8NyLm4JsGrQ1R
	z9ZyXohYSSpLf2vcFumVXWWNz3ZKqRSnmGyR8Gpy45f9CJov0mC8AHT10hYiGr85
	ENUdHw==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbukj2bf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 15:59:28 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-5476f5bd009so3989781cf.3
        for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 07:59:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797004767; x=1797609567; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fkIKEMtCGQVVRnWyU8gylsDy2EyC1fV4f/RFiDLt2sk=;
        b=dOUJTHT6qN3r3cprD3EFb4nq2mBCcwnMM2LWyty0sN7gWOo7Spq7rxnqr9JBmPU9/e
         FQAtXbArVBiMCCy9Wkd9U5sxGVwOeZ7oCD52Xg8pFf1trHGshJH7Bmgf3vIWKYE9u7ZK
         IhRowbHMDKSUX7YA9wbWMcalkc/MhkZsAiODNFHLhuNUuB3JrRE3DqfU9YHavHLn4rXx
         OweQE1+aI/CuiyYsS66FPZBIPmxYk7+E+yQL1Eqk/6J2jfukslCu1/NjjnTUAC9CwP9B
         bvpxkLjEeSDLN06akmDJTHadIdYd7o0MyGpVW9KD5EIAcbfi2edEsVG6FRFr4211CvpY
         4CBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797004767; x=1797609567;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fkIKEMtCGQVVRnWyU8gylsDy2EyC1fV4f/RFiDLt2sk=;
        b=Ifo7zF0ap7GgSd3xkAdNuoqYFArjowfzmLGrm/+U4gDST/lbJqwyLmWXPQfSGn4wce
         oewRyiCdySZJ0QlypLk9/1UxXS3QD9A7h+eFYVzPnkLMt+GNEC+ird97TZeVSWVYDg4m
         f+tMwf4JdDa3j3hBclCK+JBSdT6kdo8VV8c9zU56vpNmqpuDoU8czw2XEksn2Wg86pFp
         4Mexvk6ODLkZMbVKGf6wyAdmO0+Wy06M31DcjL+f0odzhz2X38YK0mRb+UQjkiPDqRQS
         /cIY3zQspRTJedXv//H7Tx2+Fnv+jn83COFtaOh2Nee0fk9YQcLCyCKzAy1LJ3ftHlw+
         Q0HA==
X-Forwarded-Encrypted: i=1; AL+hErE8y/T8dPsu1uOxaZVXJWU1StIsJZVHfJWqj+/XD6pP27d3MwwH5kb+Qrlfz0RFiGKNxFVt1gAhkQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z+OoGhywpoopmFBOryiTmHw7bUI+VUiSuc9zBeQU0cf6iTdet/4
	h8xu+L9k26DzAFNo6lfyMECZJ4jD79muNfYwk57TxklMp8z7sihsoJJOe4OtMguqYPri6JbQPlw
	HZFJ43mRphI/M9QD15AYhFtadBB9smBFoWUbhFts8ce5q6ytQ8Vqx1VBniQtUXQ==
X-Gm-Gg: AZFdTZeSszcmPgyzT06Vuj2UU9uVK9MEFyqODSDybN2s0QHHwF+TsFpsHqhH2XHWqmJ
	5z29Jls2YP1t1KO0j4feBVbMs2uLZZouv0Nn3sdeDXgK3LYFVf43pDXHxlOorIaD4UDnUfMjpGn
	ZPVdjDBy9MKz1tjH7Al8v2h+PcgpC7F4Un5zl8mSmDn8aLW5pamVwreB5ylBrj2mTWp9oaQAAaB
	QRCDMqsOHmltnoa5R8uuNcsz1if2RwmME6awjMXwa4aMkilS1kPiWAhSg25WufyQTMh9eOUQgBq
	cVZAeCzhjRIa2jhcwI/Bt9ibLka+6jPNya2CetsR6uK9odPMBKdhwMvqyyYyPpAkpO5Q/KltRsZ
	i3hFTHO1rrq+TA37E7Klm02UKOl7br2X1tcJ4a14g9bXaGIfWONQdf2c/BZ1gt+xW2w/a8xQ=
X-Received: by 2002:a05:622a:a1a:b0:538:40e2:ba55 with SMTP id d75a77b69052e-55e9fb7b48bmr27703701cf.0.1797004766549;
        Fri, 11 Dec 2026 07:59:26 -0800 (PST)
X-Received: by 2002:a05:622a:a1a:b0:538:40e2:ba55 with SMTP id d75a77b69052e-55e9fb7b48bmr27701631cf.0.1797004763856;
        Fri, 11 Dec 2026 07:59:23 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d095085fsm94800166b.23.2026.12.11.07.59.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 07:59:23 -0800 (PST)
Message-ID: <f95c566f-b0cd-4368-a472-c0eadc456679@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 16:59:20 +0100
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
Subject: Re: [PATCH v2 1/2] arm64: dts: qcom: sm6125: Add cpufreq-hw node
To: Majid Hajiheidari <majidhhdri@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Viresh Kumar <viresh.kumar@linaro.org>,
        =?UTF-8?B?QmFybmFiw6FzIEN6w6ltw6Fu?= <barnabas.czeman@mainlining.org>,
        Roman Linev <admin@mswin.me>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-pm@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261125215550.1834075-1-majidhhdri@gmail.com>
 <20261125215550.1834075-2-majidhhdri@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261125215550.1834075-2-majidhhdri@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: n2hPhvqxTQ3kJlWOOZ_bP14-VimL8tYk
X-Proofpoint-ORIG-GUID: n2hPhvqxTQ3kJlWOOZ_bP14-VimL8tYk
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA2MyBTYWx0ZWRfX+5Y0LTsxGsvh
 p8cnNLhf20GATZo2USiuRvUOtoJ6BAMpYhCvMsT0IycLQHotFmwCyCiRfows7sQrqNLZB5nAHK1
 Epi/BOuKGsvO4GCBxasjrGFrSgWLr3BcyR+FaPddsRkwI2vJqjMtVVLdnzkTO+BWXlul4s+Uz+H
 0LozTjCU4okdMY84t0JJedqWyTs0iwI7pwN8uT0OkBtxxbS6oayhzTj4ZE4sYATQVNMxUDkTlKN
 H4UWNDQBs6Xlum5dFHuc46u2GhWE1EJ6AXx5XEtC+g+VJoHlffqmd8v3c8eKMOK/vgZAC+PnWcR
 TWZD+QGDuSTCa1alxqJ9bpuLFhkNhes9HxzKOSz0VOoI7BxW6QTA1V9UDeJqJgw3j4ZJK/wGHVn
 FJcjVwhKU/hM0Vy/DSaptl5YdhjxE00zPR1QHAomsoRHUeuC/1LyGYIUj1ZlZD+6rZWpHawMd/7
 qZU7iAUk+g2HOH4N5cw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA2MyBTYWx0ZWRfX8lpKoIzKHAkH
 ukKpeSp00YfluQe5amNjrf9iXQvRuV9hdmN/qM8WJn+N1b1sGe+d9jyMOFmKPm4BrzT2/0cBy6P
 NYLW0sqR7OvUhkuLENaaqgGCNBdq2cY=
X-Authority-Analysis: v=2.4 cv=BNgmP1QG c=1 sm=1 tr=0 ts=6b1c1de0 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=ophQJqPJKwR5cvLhMcwA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 priorityscore=1501 adultscore=0 spamscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110063

On 11/25/26 10:55 PM, Majid Hajiheidari wrote:
> SM6125 has cpufreq-hw (OSM) blocks at 0xf521000 (silver cluster) and
> 0xf523000 (gold cluster), each 0x1400 long, per the downstream
> "trinket" device tree. Describe them and hook up the CPUs so the
> frequency can scale instead of staying at the bootloader setting.
> 
> GCC on SM6125 has no plain GPLL0 output; GPLL0_OUT_EARLY is the PLL
> itself and is used as the alternate source.
> 
> Tested on a Xiaomi Mi A3: policy0 300 MHz - 1.80 GHz, policy4
> 300 MHz - 2.02 GHz, scaling with schedutil; a single gold core holds
> 1998 MHz under 7-Zip.
> 
> Signed-off-by: Majid Hajiheidari <majidhhdri@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
