Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797241664;
	b=khJFkSdN1yJdnQ4ZE6pe2LubeWKqgAH2cMvB5nwHXzznr6pzBDUqUEpbTwfb+zUirUGY
	 nombcF6w28G7tdW2OEHwZGTBu6QwGZ2feFykuc5ZaCXcaP+7sZIfkBwy5DjqQE3tNzcL5
	 iLNo6e17C9bEOw7tbhH+jt1mIJC1CmGn8gn07QIiw2fICpDqbrblD2M1hqR9EKi4orofI
	 FP5yoQqbsXYtzU/N0jA/XwtXYqR+W7VfmVCZzVe+kUcunrB+k5yEaM2vW73pRZ5U6cZnU
	 CA73dIzvWhda6mQ6FbAVXSdS84oILRnKggc9OO0Y+SIBcQZBg6gnMoropT3x4fCl9+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797241664;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Qoe2tWQrbuBbnSsvlBXotvmfEyaX7yGHUPMBjuYL3Nk=;
	b=pPUXKxU5q0fgV1WvyCgwehYil8toHpoF+t+39SNSKTl88rUDRu6Roj3hepjMpF3zsn7w
	 6B4Oxk2XkTnlIGy7eii/jTaMoIrHA6v3dAEksFoqEks0+P74Z6dSULEnsqW/7eEeuwahw
	 AZHdyijHonNhCPaADteUjDUnMxxoXOg55LzYShg8HkAUEyJ/4rmMy6KhPtMJl0QIwVu7m
	 Hr0a74jsuNpX0rO7RGsUViuOO03yVN0guvDA8Ri2jXv5EwCWXbPJcc+kNt9v9ZpCvByYQ
	 bnO5JQ9gS8e4Ucy4pBPZQOMub1a8iDWFD9uBoG5fyUMb4Iai5Jfo9bEY8u2AJiOv7uQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=knHFHHPy;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IaFACwl+;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7089606A327
	for <linux-pm@vger.kernel.org>; Mon, 14 Dec 2026 09:47:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7089606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=knHFHHPy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IaFACwl+
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE8BiNA1569322
	for <linux-pm@vger.kernel.org>; Mon, 14 Dec 2026 09:47:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Qoe2tWQrbuBbnSsvlBXotvmfEyaX7yGHUPMBjuYL3Nk=; b=knHFHHPyEN5Ke2zK
	f8ZVlirWdX79fba+K3g6K4dAoygOS81LP3owhrF0sW0ptQ6o+1mVAXNCmtlRf2mV
	qRcPVj5O3RDfh61XJHgAVYltWmptTdKoPr3gEbjS11xpO95brjZ1khAYYQUXPP8X
	Rk5UR0n9WQt9LBt9cuHm/HR2QFRww5wXcHfJKcQzFSW1RYu+dIuC6IwHW0tSVao4
	E6avtWnVjd2ciU59bhwjvJCwtaFqsEVn8PCa8D++YH/XHRNrUDyy2EjDWPqfcFNM
	0OuZxixKLYcs6UXIF0UWS+t68bJdW9jSI33vNQwP5EpFR0s5hzpFfr996+6/rH5/
	ybHJWw==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjcqw0cpt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Mon, 14 Dec 2026 09:47:43 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55dc507006bso11009831cf.1
        for <linux-pm@vger.kernel.org>; Mon, 14 Dec 2026 01:47:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797241662; x=1797846462; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Qoe2tWQrbuBbnSsvlBXotvmfEyaX7yGHUPMBjuYL3Nk=;
        b=IaFACwl+Mr7BlsnBCEoigkboccZn4Bf4/sIuYprNDwofV2FZP6c7lZlKd4zImv29MX
         lfM9uSgcpqqJIYdQMb23WZ2uZWwpXaq0rr0a8z4H7UlT6+kVCY8/mr+Y2nHojWWuPnaV
         d3NQKQW9q+tiZz9td833zp2xnfUOsnoKZTzeEAxMVdzJ+D0pGeTnftRyKlQJW7DzYvQ/
         7Ir5EnZrhaPHp20YWiKXJzHmpN8QjzLD9zClYM1nQgl53Q2mAJJerBdV3trGJ94l1p3s
         o7CDrJPkh2EgkqJtxWGl4tUDyW+STv47NCpZHyB5v2c1ttlwvlz1dSUToOPTN0i3gyLM
         zhSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797241662; x=1797846462;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Qoe2tWQrbuBbnSsvlBXotvmfEyaX7yGHUPMBjuYL3Nk=;
        b=0VZNNUuLfIDJSGrDBD3N1ekoApyfmkgJ7inZ6WzidGK9uNpNQMeUxfoQ/S/njd4ZPh
         C0Uy0JcP8aSfxX8Nav7gCdZpEQLOWej10jilfuZfoO9M0YpH2iYnEH160f1uFcbyz5tn
         u8AC7lVVAUdeIAvVARJeRIq3wuFXDZvyxzPqnvPtzVigGS1HVofYnoBM6kVdW5a7M3JE
         u57Px07q4cWAne7c895LHt18xxFiMdvJzTvIKaOtz/lwf9KqPXM8mpPIVgOQO/pW/p2y
         0ACdghBuqFMLYDjY03vC/yTUG/+Sf7s1IzWsIK/mb/dj4iVRxOgf4ZN6Wg7UwhDU0qak
         anuQ==
X-Forwarded-Encrypted: i=1; AL+hErGthnmDVZS2N3eC/h+Jv11+XotR4HW1dYPflN4WSkVbC3V2G8LNULI5349TEnchhbVeIXbM7i0ySg==@vger.kernel.org
X-Gm-Message-State: APuU4Z8JG9n6/1j4iYDV8hdwpKwrjHsD7jFfhDr27VVwcdRfk0mEzuOC
	lJBdQGlIQ5LPLDpmEkuq4hG+KeTgJ6zikLsDMztn/iZ8ezCkmF6zbnVhKL3/A2yOuxX9YSEdLEO
	TPOgFyzEwZ1BON9iwx7N5DSNLSRBeVTL08OToJoyDT5uqN5LxD+VHwp5cNypp8A==
X-Gm-Gg: AZFdTZdW+G/lYyZvnPQSo0yRa5nhQW2sa9RBBzfgym9TUCYdP9usjjlSTse7B11aU3D
	uWx2+Tcq4XzYisQkH6+7v9XHvUC4xL7a9qaYlQYBNz5JK5iBCJOeJa6iDS0MpykfwD7ylDIKu9L
	sD91JFvecmRb4DDoLTqQGXb1mYUCgCj34SJqkdYA6UdM3vCsLPBzdRFcI8PAqPm4nqCtqPK5q1a
	uKajV/X9uT2XjtqSZvnI+OpMPlr3Zm8345JxfLagltIv6qwIkjLqeadYSNCJch/4bQ5GE4drING
	xcsBRVah0mZduc50oK0Giyk+71MnKivKvyZcfXuYOS2ji1qsWLfUZpOeQ+N+nFto1WJMvMRqt8U
	dGZ7kqwj50UFtBdWvZZ4z5y2I9308WACbXpRiOM+9QBh4Ik4vGYlDAu1+J7glc26znLLB91s=
X-Received: by 2002:ac8:4501:0:b0:55c:ce7f:400d with SMTP id d75a77b69052e-55ea6b5c65dmr151423421cf.3.1797241661910;
        Mon, 14 Dec 2026 01:47:41 -0800 (PST)
X-Received: by 2002:ac8:4501:0:b0:55c:ce7f:400d with SMTP id d75a77b69052e-55ea6b5c65dmr151423051cf.3.1797241661506;
        Mon, 14 Dec 2026 01:47:41 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017fc464sm154994966b.71.2026.12.14.01.47.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 01:47:40 -0800 (PST)
Message-ID: <5d32b392-8027-4fbf-bc81-7ff875f67f8b@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 10:47:38 +0100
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
Subject: Re: [PATCH 2/2] pmdomain: qcom: rpmhpd: Add Camano power domains
To: Aditya Choudhury <mail@inferno0230.in>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>, Ulf Hansson <ulfh@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-pm@vger.kernel.org
References: <20261214-camano-rpmhpd-v1-0-1bb34ea7914a@inferno0230.in>
 <20261214-camano-rpmhpd-v1-2-1bb34ea7914a@inferno0230.in>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261214-camano-rpmhpd-v1-2-1bb34ea7914a@inferno0230.in>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: SWIccZs0R6BHtSnTsK_X6sdAjaWnHY0G
X-Authority-Analysis: v=2.4 cv=LvoHWXdc c=1 sm=1 tr=0 ts=6b1fbb3f cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=xnrgZaW6P_KsM2KU5EUA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-ORIG-GUID: SWIccZs0R6BHtSnTsK_X6sdAjaWnHY0G
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAzOCBTYWx0ZWRfX9bPn8dbnb3Zo
 OSJBcBuQW4aJuwJd/82aMEaCR1UDehai5L8ZzSRMWwGTqsUSN0XINpCv7gIzcXAu5noYNV3gHyZ
 8qgKSirXKrvthQXSFzCxagD2CMEgzMaBqIAe6QogTAMlw3RQYIMsd5G+Pv/TPeXyZyhpEFAyyaw
 DuaH8rJHnaWAvcjPoW9ISVjRB3kdUCYiAaihHDX3hSWws5FxaM2dJUAjC/voqOefSycSSldbPaB
 h6l0zXcR/z2rSAq/FhxcV4ID6hrTNhF3Nav/zbh4xdzxkL6qlLb/enohU7xf7GRb/tdS8ESqxlz
 xs2ecNThs87itgJdoPQ1pNnHwom42ogo42fVpXAGaTPPtXwoeOWo3dZC99Oi1ovLduxeHjfQq5/
 Nk6qMAvJzev9rKHeTUtzXcm/WV4OnZ3fW+Zx2by56gpZrDfqMsqfyUcti+Qf2/2C0uLh3P5KDOx
 YrvuKuzSe85FVLpWRBg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAzOCBTYWx0ZWRfX5cBChodT5zjR
 GPhgWXlbjsu6T1ZB2uSSsrEDVxHcQEerJfKF5xscFRKU3seMgN0FWtVK7c0Ig0WRutWQ1a/x54D
 wLU8CYWNNOYIKNq+d5HmvcG43wPtN2c=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 phishscore=0 spamscore=0 lowpriorityscore=0
 impostorscore=0 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140038

On 12/14/26 8:22 AM, Aditya Choudhury wrote:
> Add the power domains exposed by RPMH in the Qualcomm Camano platform.
> 
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
