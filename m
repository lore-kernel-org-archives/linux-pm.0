Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796643622;
	b=KNHDVIzSidUfSFqBdiO/NqK6ao5r/JyNv0Kav3r8H470SZ3I88XI3CK+HIY27Rc6r1Xo
	 tAyuB2LgGUims9nDEOg2e6cxYkCP+m6p0a4ZXGD5wUnwaznEtrFkF7dD8jLS5F21rtQHM
	 5SRg8Y3CJcLrJ2P0Rk+DgD2Qi4yz4l21BU9xFSvRqsquPxeiFXdcLoPjpmCVl7JzuebsL
	 FvYyVmPR+0TbWJ3zjMSps96kVizlL7xgzHl3HYCgq7644+PnYUj/uEZpYEfQmhXm2Ndwk
	 3EZQV4HB3Zf511iAhBdMmD4+zrG4LJusxT+N/bBP8B/RzkIobM0rzOxej34FoeWGUHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796643622;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=quDhsi68oXzOX2YKIj/PYRSUnrBh350oZpnpAzskbu0=;
	b=z3b0D97xfJf7Q1W/+VVtn5/6ckk3q1y/zKKaDyrMwNfdugV67TsRO/hBt/NehXa9lwmc
	 uzgRFCbzP7+Sd9rjzCtwOdMqz8DBYOjtXxDxhdV+uRcwqOXq5ytutHgxHrSE2vgV9QbfE
	 H+yEemu7AxHdnkMlVI+trHASUP8jufZSM3iAJvBt0nnv13Mbtmk0FsLt4tpQf191Jjutc
	 BVY6PaqRTjNtELvCVmwSIao3Gqyy7jfOuPuSRwAbq310Ej8ny53BPmzzhsKIFs2wrlFcz
	 4bfbRqSx6CSxqWpqrBzQD0wJ8UI4EkUvzcORLaPa71a5jVWEJymQiIVAeaeLKF/3nOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BR72dcW3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cBkY2LAx;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51134606A33E
	for <linux-pm@vger.kernel.org>; Mon,  7 Dec 2026 11:40:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51134606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BR72dcW3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cBkY2LAx
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AR7Ks840444
	for <linux-pm@vger.kernel.org>; Mon, 7 Dec 2026 11:40:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	quDhsi68oXzOX2YKIj/PYRSUnrBh350oZpnpAzskbu0=; b=BR72dcW3pAD3BWU1
	co4kdOB9nw2XylXoXMxKFedcYCs2K5iU9+x9mnNSvLdgJW/28gaWi+TDstxiQKmb
	ikucB/PjbZeyiLaVTRRdU2dYz5UlBfVMVxBoBdH/P0lKSQTs+CDIZTyeNTYklFlR
	0iXYVK7IuXZwKqkdXK3zoWt40fzF8ATXrqKBEcY1wBQYz7r2i6lh+wOQCMAlZ9kg
	05xzx8A/cnWQNBLdg0q4UgsCCqk3Oet3Uw13pwrB7Cbv3f6RfiFNfScl3rmBNW6I
	u3c9CBA2/FvwMBY4ww2bHUU158dQWKoI15SfyOao4dBGmIwHnymJ3dqcKDCuCf09
	CHAJMg==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdqt9hafk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Mon, 07 Dec 2026 11:40:21 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55dc6fc65ebso6355791cf.3
        for <linux-pm@vger.kernel.org>; Mon, 07 Dec 2026 03:40:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796643620; x=1797248420; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=quDhsi68oXzOX2YKIj/PYRSUnrBh350oZpnpAzskbu0=;
        b=cBkY2LAxmV2G9UyCp3DYi0az3xOUoJBkGDAIuEpo8LeqPwSR0IfwGgPilKlSwygRn5
         ln46AFKw1iJh0FWs0kmVeoI3xt6sC2K+lB3m4lylVpg7ICtmOj30jylPDILOUhniCOqk
         BZOp9xm6BWRcpJzQv3EbCEOPiSLmYKKARMytSerJStMEtVKF1ZX+9hKnLdU4WRPmS4Gs
         qD3BqXcIv6UEwcFFhvpY9eI2eV/V+vhDGLXJkwVgMc4JRM02r5iCuvEQIH5vwN3tySzb
         UJAguKf3WVoVkZe0+qHbJrcCqLK2SHeF72jeJHLpF5GAqyQUhk40VMSesgUIfwKpYgVb
         AUVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796643620; x=1797248420;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=quDhsi68oXzOX2YKIj/PYRSUnrBh350oZpnpAzskbu0=;
        b=cctUVh0aMC51SymFi37h0v1YYoZQBOeqLJvQrD6Fi5EYSnyITrhM3qnCpz66uzUnjO
         XxTmR507+312YAcNldCuC3tcclQDZj1i4Q85vOE/p4lViEcyia68sOJuQ1jojqIvr8T6
         cNGhX+sKKDryVS/zRIjlxoOTLuH10kZnbdd9XujRg9yZu8sXe5uLLLBFR9psEKxd2Yy4
         UuaVn6k6w0zFGi7ZaxuOB92E3RzcsX9aW0q/oi3oFVTEPQreIks5B+2q9WOzaNnKmWze
         3t19pZJUX5UG0IK6YtGiQ4EME+C3KqSTk+iXIqOXfQakdFBPv+0K8NGcwGcfJV3FAYSp
         6j2g==
X-Forwarded-Encrypted: i=1; AL+hErGzcmnpowbLu7Jv9whk/Hg+hQfakJeqBRa7MeE8vjhJRVLHFXswAG3ctA8UrDJj7oMPEz11p9XJLg==@vger.kernel.org
X-Gm-Message-State: APuU4Z9bfnUkaipMnzyh6mHm8EwICtk05Kt/buB5ldTj0H7y8ANS/4c3
	H0WqFPmww6YoiowLblMWZxxluVGo36DDyLKOAaBKGqqIGblE/LurEHej8YGwLISF6aGzraw33vI
	LgXOH37r6k1UhZbBVv4oNQjp9sjENu1xDRWS8yF58eYe5+gxzHhrKVI2Q3wjIRQ==
X-Gm-Gg: AZFdTZfpEUJzcO9kFZzAkou3OEOBqZsIBqPjErzDdhpebNn5d8FMEw97XBF80Ki9Mvn
	+6yRmRvTCku+BMj09vC9IT0IMkFKoh+NLh8tcF8qRknvFKGK+igIMocOlaRpeW4C7HlEMpQZE8c
	Ql74g4q+ZkxV4C9Z7+duUY+lIy3ywaM9fuBHiHDuEBRdXtTzRkk2/Tq57U1JaUTOQ7T6KKBM2t9
	A+9uhvm7rhCgmHEBQiBWxOY2Q2PX429TARItsgeKLlVSGkBYtnQmS4+IliCsys9b9B9tuKn8s6/
	7gVqHN31WQq8Ztz5+cT7joa23hueesxBbrVyjaUK8Itx5nJ+Dubp3t/P1oYfRL49efeCneExqw5
	x9QJxZV2pvVU8ZcrHfeYNyzhWeiO//eaIjIGpOzg9OjlFqQx2/pqucnxz4XOTsCeP0/QoiQ==
X-Received: by 2002:ac8:6891:0:b0:54d:2f0d:a83f with SMTP id d75a77b69052e-55e460abd90mr115087921cf.3.1796643620175;
        Mon, 07 Dec 2026 03:40:20 -0800 (PST)
X-Received: by 2002:ac8:6891:0:b0:54d:2f0d:a83f with SMTP id d75a77b69052e-55e460abd90mr115087531cf.3.1796643619663;
        Mon, 07 Dec 2026 03:40:19 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b3821basm419595066b.30.2026.12.07.03.40.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 03:40:18 -0800 (PST)
Message-ID: <92d4a506-d4c2-416f-8920-4a0a2f9e3748@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 12:40:16 +0100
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
Subject: Re: [PATCH 3/3] arm64: dts: qcom: sc8180x: Add BWMON nodes
To: Val Packett <val@packett.cool>, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, Georgi Djakov <djakov@kernel.org>,
        linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        devicetree@vger.kernel.org
References: <20261207090656.158494-1-val@packett.cool>
 <20261207090656.158494-4-val@packett.cool>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261207090656.158494-4-val@packett.cool>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzNiBTYWx0ZWRfX+0rLo6FTY1jQ
 FUSbFOhDg4XDxX/+/C2tO0LG6PTieHyAWxMA49m40cGpXrp4iNfH+xJ7Kou4lcGLsVRaVax7qgB
 KnGkGzaDN8CZYAXfEKdLuI5C/atBT2tTwGzoymQetyEJ7vJxTgTZVqt6jdefQufoc3SQR+mEf26
 rmnut2xtCXpK6zUx1Bf7B0r6uJ6bJzEwtww8JDbo3r52fSNkwo8DhhjYqcCuNclN/fpPlwiPxgs
 me04OHhQrxqZ48tUeJDSQKLfrv3rI5ypd3hb/urEZcLJ0lxG1nGJstf04fjg8ux0nGBhRuLOZsz
 uSxo4F/s+Zsk2GznQ2EOY5zDyv8q9yqFdAauyM2duRqK5qoF2wG8Yu+5q8O0e8615Z/QQw+rg3E
 hgmpaDidH7qJvbRlpucMNGRElJpRfcFSmCa5qjVG8wBUCv+J3dtfzTodwAPztgw5LnHmBJ0J2JK
 AYK3sEqC07b0WAIa2ug==
X-Proofpoint-ORIG-GUID: 4ZF3ien1_T0yyG1RlFrm_hxHQYFFJr_l
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzNiBTYWx0ZWRfX3yQ18kbrOnq5
 UfygO1Fu9PksR/RD7LaYTQeryVhBhFHZj/VJ92QUVB3YadSOqU1hXa5lNEaOzMpobqgNc/WEQyF
 eGqLg4lFwencHwkEOltVF3UmV0Syj44=
X-Authority-Analysis: v=2.4 cv=eoBKXYpX c=1 sm=1 tr=0 ts=6b169b25 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=4ES7SQQCHAAzjnMDieUA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-GUID: 4ZF3ien1_T0yyG1RlFrm_hxHQYFFJr_l
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 phishscore=0 adultscore=0 bulkscore=0
 spamscore=0 impostorscore=0 malwarescore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070036

On 12/7/26 10:06 AM, Val Packett wrote:
> Add the CPU and LLC BWMONs (skip the NPU ones for now) on sc8180x.
> 
> The OPP table is derived from downstream sm8150.dtsi/sdmshrike.dtsi
> (which should be identical to sc8180x). Tested on a Surface Pro X.
> 
> Signed-off-by: Val Packett <val@packett.cool>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
