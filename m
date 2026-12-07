Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796643601;
	b=Em/TwR2pbQJb/JK0A1Sri91N1LtgSxA3hVejB4kXAmA/cRbR9lzyiU58DYRwnu5MGxC0
	 npIIxTiof8uOEGJjTBnSoLRI7TInAsn1ZMBLZiwlnR3L/h/AkEd/emooT+HHQi31MyVjJ
	 00bmHkkdT5phRTCCWWm4A2vQb3TBpfUr/ky+AZMZLj193ZZuyWywL3B8UfJ0itJzOY/Fp
	 GBNOi6KYi+lppmGoJvoHkm0lLlbtIPXw1qk7bSKXWzgRjCfORubXVvrobU7QBujgk5Zob
	 Ty888yo2xc1jRzMUQSRdnINRRMXl9369JA1ntLC5Hv5c+me48QFfT45zZ8/fnVVaLGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796643601;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=0Rtb6h7hHYcJuU5fNvsBNrzFi3GPccT34vYkf/2DptA=;
	b=AwJWLV+mJ+28TSn78B4HPem5YMl9+g2SB1uRXHHYIS6BPvRaktkOfeDdwqTU+1fAlMhp
	 lzv/9ebI98sexc90tx/9HIt6bskd+mS+xoxhp2Yr5VVwaqixCQ563s1530Cb6kquUVoZV
	 DhFIog7Y4owaCzoRThVDcVa2dFevWF3BmLvy01F4RKtyUUobUd2ImxS9sCq4F3Gil/iHQ
	 x81FblwH6xyM8TAJ8aCUQSotgzh/SyEKnMyr57bDN3h+tam4AnR1Su5hiAIobIQoeIOf6
	 bTH80OFCtKwwDTRCiJkqYNGXMzHxPndS2dXaFGC+YS4/JLtrwcoWAajTaJZW+SmX6tQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=S9sa7j1o;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T9e0vhtW;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0D94606A330
	for <linux-pm@vger.kernel.org>; Mon,  7 Dec 2026 11:40:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0D94606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=S9sa7j1o;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T9e0vhtW
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7APxvC2875728
	for <linux-pm@vger.kernel.org>; Mon, 7 Dec 2026 11:39:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0Rtb6h7hHYcJuU5fNvsBNrzFi3GPccT34vYkf/2DptA=; b=S9sa7j1oYN9fly39
	+j6yA5iGDcDlKqX8l5nfnaSh1P6Xr2l466C7zerNq4o3uL00vMFBs760umRWk70L
	c90LSBXb1jgvuT8ebnvE0VQ4bcWbRQ+ADsYJyAosCcLfDc5oaabnoZg+FKDVe+YS
	BiDtorJZ1IqUZdauQpC0bWqhwi3IVLMm4K1gbLdjHHXILiKwukUYbJiVnqVkdyGm
	puG0Y8C9yw+MWLyjp2hzGv03nmu81a+i98YZX3DkACJzoukSA+3fF508DspXcsTp
	w4wQ9DZHXJ7boJTOCU7dVogiLQav7XhulwAERg4sdce1IGxs0l3nreQZwFy3W1fH
	CZSi8w==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdtau8ehp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Mon, 07 Dec 2026 11:39:59 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9460411fce4so49571285a.2
        for <linux-pm@vger.kernel.org>; Mon, 07 Dec 2026 03:39:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796643599; x=1797248399; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0Rtb6h7hHYcJuU5fNvsBNrzFi3GPccT34vYkf/2DptA=;
        b=T9e0vhtW2gW+/JX+VBa/ibxVF7KnwmRift29qgvjZzobCCjVPmAdS1fv9b0bMHQqAK
         +hfDamYoAeQ74PDKzouhVQRQiLsGz2ToCjxAV5BVwVyrsBWsVGSWPzI43W0uUu0yUg4u
         uM0PPfYzF5GKDaHg0bqGLFsepWJuiQJJA0sBIk5++EacFZ+2EI11CEucU/xmHheHlx/J
         EKLjyN2dRy9HfY2hfkYBZEmEZeii4LZubTYbSdxlXEh0dRBSZjjq1D6MokJ5iEujtZFg
         9uqJExR14gu6XDpo/V17JEK1FzgVuhzyZOezCymZr/Hf1+2jg9jl5UeJRoHGNghVQiUE
         mOUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796643599; x=1797248399;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0Rtb6h7hHYcJuU5fNvsBNrzFi3GPccT34vYkf/2DptA=;
        b=bBipcPHziXoTdQ0vB2cPu30pVWrqhPnCOUHEFUNtA2XK8lAVKQox6msOZC56fbHsJ5
         nZXqsxDdXqIecTTWrY0ANyqI2rbHKVTWrRnr9oMkII7bG/qS3jeqGkuMaipehqodPIxb
         DkgqgQwmkBCGQ36bwYqzOZqP00BsUn6V2wnf9BCVRMUsnEkam5+NNJYbztsdIh61aUcA
         UDaqkOkSrCUA6vo9ie5U+FoKp4gZxqw1jX1RDtjzAYk0zT3uYjUbdS4g7Msmgkwk7Epi
         ZDqxJP4+NgB7HoDlcGfe4WuX+UHNGrTP6aYl4+xDb68GFWQRvUZ6HsGeYZjNcq63VKwy
         PXkw==
X-Forwarded-Encrypted: i=1; AL+hErE3psn4SfG1b84RMRuaYea6JSg8lsrgn77d9po+5zlZOhdrBWiWaTsOZdFMlCpHqh3w7anZci2Kog==@vger.kernel.org
X-Gm-Message-State: APuU4Z/oMVkhxmcTP9aSdRuVL8wkGSKGZZcpmYTcTbSwWEqcB9vx44dk
	w9A97XMITz023AcV+vuf5+YDH3WGaDg+UltGgM5PW6/N6Etvd35F9z+Y2cACxlDsq20mELGLnDt
	skLyE+QjDsnAb8iY4E3Rb89Gjhy/CkV2AeqfHsDIzO5sAKj8TLZTVLMZEyPokLQ==
X-Gm-Gg: AZFdTZcTTk7zmUsjxpiZrhxfNE3GbNhPKdS6nWB8VcU/tI2gq2FdCjGtInA+kVPvfDN
	NWhHXwnZDRbQDAoXcSI4H1yUCfOE0SOtyR3hSjHDI+T21+jZ7mAY3x5Vnk49k9f4sVRFssoDpgi
	vEX0HtofE8CozSDcjV9ptFDoSTefsXhre0tHA/Lo6L0qlchuzftl8pB9cAdXizDoO5UIFT7AIcS
	bGJK9T25KaQ+4BChCIeTe1IhNrqzvKGz4ANotdDBjSaGWFfXaqY6vWC3ybdVcgTVbC1/QxqXBh0
	riBWkF/mJqiZtc/VunGZVrFvWylkR3iVDvQa0xzDNbKSYOmkq4Ci2YevQztlQ1I1wU55rWDl2Fi
	nRS4S6HGDEczp/GoDXCl9WZaoPUAMpdX0/+IIpwKo0h41MO+CBPgiCuV0bSw1VT30JkZmHg==
X-Received: by 2002:a05:622a:e614:10b0:55c:3b7a:3cb2 with SMTP id d75a77b69052e-55e46018f5bmr102762601cf.2.1796643598770;
        Mon, 07 Dec 2026 03:39:58 -0800 (PST)
X-Received: by 2002:a05:622a:e614:10b0:55c:3b7a:3cb2 with SMTP id d75a77b69052e-55e46018f5bmr102762271cf.2.1796643598314;
        Mon, 07 Dec 2026 03:39:58 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b37fd40sm422280866b.20.2026.12.07.03.39.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 03:39:57 -0800 (PST)
Message-ID: <dc9f7c05-f82c-4691-b8cf-a6d12d106a40@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 12:39:55 +0100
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
Subject: Re: [PATCH 2/3] arm64: dts: qcom: sm8150: Add BWMON nodes
To: Val Packett <val@packett.cool>, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, Georgi Djakov <djakov@kernel.org>,
        linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        devicetree@vger.kernel.org
References: <20261207090656.158494-1-val@packett.cool>
 <20261207090656.158494-3-val@packett.cool>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261207090656.158494-3-val@packett.cool>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzNiBTYWx0ZWRfX3esMj2Fjq619
 rhzJC2LBtz6z59X3HHShfGOuKs+zYv3GSrTJCwNequ+aGNxLrUi76TDoAQj2widzujQQ5JxmRli
 ZFy/vzeixsnM+zvmSguuOuZQuw7oUgM=
X-Proofpoint-ORIG-GUID: q_ES38Y3M2pZwoeuRivsO51L-00gz1S_
X-Proofpoint-GUID: q_ES38Y3M2pZwoeuRivsO51L-00gz1S_
X-Authority-Analysis: v=2.4 cv=HtbjiETS c=1 sm=1 tr=0 ts=6b169b0f cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=jTyTHdmRRXAO-zSSZMoA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzNiBTYWx0ZWRfX2I0uPzoJU/6T
 kdSa1YeAAFi5XeW4zWfOVlCkK8wNj7NzPw11dirJDCBUgkdyh+kFq7gB6TLf23Jrm0vpeBnm0rP
 JYOzLw+qCCX742bc1dSIdsNmbG5bIqszeYEMc5YMM9kPndTZE32hHbpgwyTO+cgc1RtKLxtvUiX
 7iBX7ffaNLranUA68+xy5ClPcxXJhfVRvn1HucE6ThXgyc33ztbB115BKkI6Up8LBroAhbz8DAc
 lM6jtfm8GESMA/i3+L8VfRIQ7fLmaY4jkk8xZ38rTsIfjUlhfvkeDGWYwSgeGp9y0er9t0/bot1
 NXwcVZ8NvrSRVw5WVqYeuKrNyULt02i5HGgS/jeHl9/AHeLnk7NiMDW02Ss6SNTdG09gSsDjGuP
 VW30pAaAKbzAPEbZ/053bVSY8dvlRukajDs704u0J8NqcZkCTPuBnDeYrmqsiwsMWmFt0SqOdns
 me3S3LKmHbJKgKVg2zw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 clxscore=1015 impostorscore=0 suspectscore=0 lowpriorityscore=0
 priorityscore=1501 bulkscore=0 spamscore=0 phishscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070036

On 12/7/26 10:06 AM, Val Packett wrote:
> Add the CPU and LLC BWMONs (skip the NPU ones for now) on sm8150.
> 
> The OPP table is derived from downstream sm8150.dtsi/sdmshrike.dtsi.
> 
> Signed-off-by: Val Packett <val@packett.cool>
> ---
> 
> Compile-tested only, Tested-by's appreciated.
> 
> Though since this exact thing (sm8150's table) works on sc8180x, I
> wouldn't expect it to fail on the actual sm8150 :)
> 
> ---
>  arch/arm64/boot/dts/qcom/sm8150.dtsi | 100 +++++++++++++++++++++++++++
>  1 file changed, 100 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/sm8150.dtsi b/arch/arm64/boot/dts/qcom/sm8150.dtsi
> index cef84fc3da3e..78f428ce74ff 100644
> --- a/arch/arm64/boot/dts/qcom/sm8150.dtsi
> +++ b/arch/arm64/boot/dts/qcom/sm8150.dtsi
> @@ -1831,6 +1831,106 @@ mmss_noc: interconnect@1740000 {
>  			qcom,bcm-voters = <&apps_bcm_voter>;
>  		};
>  
> +		pmu@90b6400 {

This needs re-sorting (also the llcc node)

The rest looks good

Konrad
