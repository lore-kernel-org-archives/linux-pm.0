Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797000267;
	b=kHVdluLpXCFawdXCNCj+Gky7yMkmw2ES+HvXkc4Gr8xi6s1tq/8xXyoBoOjPpsLw8xkZ
	 pXoTGX7B3qmPli2g/Zc0+OSCGmUMeiK1NZ5Xj7caJzDNbQMJX08hcJAJ0pcrWco4WKBlv
	 FLKUcXyglP9z7Ohtp95XOfcQK1gmYXU8rHUz+BZluLh4v17GcnBo17Vg9bj9lgkDjF+P7
	 2StcDSiJji9XAOFTCuWeChoMnbBujJIpVeLx5ZfsqhUVoB5mW62dk98Xx6WrUWYoeDD5A
	 9Hb7XDKrBjT3823A+3OQ8N4qt2XWZzEIkPcfCD8a9/3N6p+q3EYBsNPCs+o9V3rF4yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000267;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=zFR1dHph0Csnh5vYiykQUymo/rneWMFXrJiWHgt/ZnY=;
	b=LSsQsX8uvfDVrv8vTJZHj4abhLxrBImATteeuhv+Sa56R8GjbZ7R228P3fu/j+aJe4M0
	 x6NL1M13XPzbxNYSErNZHO9amiGcONyEoGxBvcMrRxq5cXrAQOe0slEhKDytxlp6ZJ55L
	 V+sBUJTCLFgRXR/kYKwIYLiOXfFur9tv6G5WNfPYKFv0Qc2iaNqJS2McFjzIhHHv/Tscy
	 RX3XJpjRXkw09/eF/+UVO6W1ixznNRNbaS//7wCEh8C2GhCKQgmh1Ri3kb1p0N5M+XJK3
	 amEbgYefkiIDmcUKLKL2MiKfQjkp4gwSDYsILHon92/zSR+2e8pTi00mYA4TzqHxvJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ItsH74AV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ETacgP3W;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6342606A685
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 14:44:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6342606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ItsH74AV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ETacgP3W
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8qEq53115273
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 14:44:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	zFR1dHph0Csnh5vYiykQUymo/rneWMFXrJiWHgt/ZnY=; b=ItsH74AV1n08K22H
	/emFlfQ912vOmvopGzr9D2kUSRxu4/n/nfE5uu2aWC7N7vtBNnc55uebygLj4J6z
	GG3DXkUWZ5FFtdweiQw4/dpY4q+qX4ZwOdJxZI1DBQrFMCwVEyebY/dwfBsJsMjE
	28035LFiiKl76vx0kQTxtitOZn1lIIfFvNbRJRZ89Y8kqjgze94zAmqpn/YRv00L
	eQliewIaqNtLqevV9pV3aRin9LI7eAbE1CRBJH9utRxrze/Mx897aMOFTk4UY243
	foLnhslBT61LZLhGZ9O83jnTpl3KtDllEgrGz5wu0NXkfg9PUdh6MxTGBmSc7W05
	GUR3Vg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg3htkdef-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 14:44:25 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-949664eec1fso6741685a.0
        for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 06:44:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797000265; x=1797605065; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zFR1dHph0Csnh5vYiykQUymo/rneWMFXrJiWHgt/ZnY=;
        b=ETacgP3W8cxJ1xKn0ZbjkchpUD5vEmYiRqD3N0JibYY3RsQWVillvstQXBKhpueUg9
         c6zr3n/wLPPwSJO2mY/PVmeQxt7GDPh1+cmH/4RZtFF2nulsElFGb0ErEEGfYwEEPqDd
         aaTEPLG6JBOoJ8HKsuubvgNfiALLsrL6byEEZbC/wVVp3rzOgskDVFPXIzvhp3lkAcYe
         GpSxYQRRwX7aDhWFBdBYH07lFStAPBW8R5jf1jksiBEl4uM8uMLiNGKBMbN2ZBZECozo
         bHt/VmoxwMjlycsrONGpTQ/RYDQ42NlhE1+nM616BxC8+tADowbIXUhd6GEC05qnJYsT
         Us6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797000265; x=1797605065;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zFR1dHph0Csnh5vYiykQUymo/rneWMFXrJiWHgt/ZnY=;
        b=FcadHzpDbxM+AwmFcRHTu2HlSfY1gU7c4Mb14jSlFke105e70tz3MWF7urZZeTs4zQ
         5XOx5a9QiP6iIQDQm+ueS0OkBsHRcEd2TNEu1CDoq0b4LijDLDdgOPN2pDnM/LhRkOOw
         ckwoqgPKy1zjDYZFKLwd1ao6aDqbCu/UYcZQEcb7Olw1Mn5Oldj70JVKdj7I1zCdm9yP
         1ZLk0LeosK1oThHN+uEDuyMv/9gv5g2f1RFtkoVfkyAT/FP0jeOFsBXym+ggAfKx5Zk7
         0I22nS3BIEcfWTXcFSth187Y8v9RFNM4gd355zJAfLFKT5ISpTeRwgI2t+2QyWLzD7tk
         dZ9Q==
X-Forwarded-Encrypted: i=1; AL+hErH4rDS0CScfLvcxIZ5kGUuFoCBB+bjm1K2mtgwjdkJRiN5VvW1uuRpDf/iCtbis1KYJTUNNs91Jaw==@vger.kernel.org
X-Gm-Message-State: APuU4Z8Bi/FHx4LHsAOmeV0TO1jhQ/SY8BAXj4fA5J7FgQwOnB9R2+Du
	Qk61tlunLLkJNAyHcpOPY356RtIJduUr6AsIwcGt+eRuTSuSPxCWQt0RsTf6MrrImnWA+nLu8cS
	3QNfWEr10OmlsP83b0TmugUIUyerkP4b2DTLdHIi8iVZALaLgp0dUO+74ASqqbw==
X-Gm-Gg: AZFdTZdP/YRBf/uaXkz1BJ9eAdZAKHav/SsdqT4VTC52qxO/tHmifmKpJ8DfaGKA2Tt
	1Ofsku03xlPmsGQGRc0feeDEh3DhJvAiilOiM8CrB5v7R8DsBWesvdrFyuhzD2SJA1bx4Lzf5MQ
	7aBIcwahvPtutswXd3XtR1fBjOvIGn7ifOCxLobpZRD2tBcktodFwNcPORSOHoclQZp+bq8i2Wi
	rW/vIyI8oB8OEe2SGsXH0R3SvMUph3twMAPv1JXvLr57gdss6aTJ0txCtpsxubR1oD0GLjUS8GI
	t3jIsa6W3P2e/McUXrNxaHKKvmnCeywuKM+ytS5UASnyCektwoNB5nkCnlT7UMzjhnxCnEoy6Dw
	A0XS5JAHdZ/Bkmlces58O8uaCLE1TXhjTyCzIEtOaFKCkEwGbNV9lbMZi4KSijOGPkRxP/WQ=
X-Received: by 2002:a05:620a:a0d4:10b0:94a:26da:35aa with SMTP id af79cd13be357-94ae6db29c4mr367440485a.3.1797000264996;
        Fri, 11 Dec 2026 06:44:24 -0800 (PST)
X-Received: by 2002:a05:620a:a0d4:10b0:94a:26da:35aa with SMTP id af79cd13be357-94ae6db29c4mr367432385a.3.1797000264249;
        Fri, 11 Dec 2026 06:44:24 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c504a14af0sm605657e87.22.2026.12.11.06.44.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 06:44:23 -0800 (PST)
Message-ID: <539040de-e051-46fe-a2f5-58e38d9d2932@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 15:44:20 +0100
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
Subject: Re: [PATCH 03/11] dt-bindings: regulator: qcom,usb-vbus-regulator:
 Add pmi8998 and pm660
To: David Heidelberg <david@ixit.cz>,
        Alexey Minnekhanov <alexeymin@minlexx.ru>,
        Robin Snyders
 <robin@snyders.xyz>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Wesley Cheng <quic_wcheng@quicinc.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Casey Connolly <casey.connolly@linaro.org>,
        Sebastian Reichel <sre@kernel.org>
Cc: Richard Acayan <mailingradian@gmail.com>, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
        Sebastian Reichel <sebastian.reichel@collabora.com>,
        linux-pm@vger.kernel.org, phone-devel@vger.kernel.org
References: <20261031-pmi8998-vbus-v1-0-4d805e5a0f27@ixit.cz>
 <20261031-pmi8998-vbus-v1-3-4d805e5a0f27@ixit.cz>
 <8433ec2e-0f0e-4816-b3a5-6cdd7a6d1040@oss.qualcomm.com>
 <3c21a85e-4aa4-4c95-808e-a73a6e4f43ab@ixit.cz>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <3c21a85e-4aa4-4c95-808e-a73a6e4f43ab@ixit.cz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1OCBTYWx0ZWRfX0t6n3M0zDD2p
 +LphYr4dSWmcJPP2QRjEKLF7lMwXLAKguwhVkoMSSOIDaCL3rpq5E1SILt/2u/zMxeuQJcaWhpp
 JcO0rqkPwOYBGKU840QFLZi54fr1Y7dd9vQosqGkXrnjG4tr2/kEBG0Vv7RRF37fl3p1rzOxmp1
 BcAZwl05mkgEK0TwFBrZibRHxcbXxxr05MDLcsMm7n5f+UqFOcUF/zupH3Rl67WSbrv0g/2Cxsx
 syR9fFUz/fVGc+VuWlbdm3tHr3mAvrt1v34Gijm8CqwqX1r29D/z+7KriZ4k+1W20BaKykHAcPm
 BUhZdmi1DSX5/lU/4NfW5W5c90wAXUEqAWmuvjiyPXO8AY7SUDTNq0ita7RLJelMvkZvzDZ2JbX
 8X9OD9w1qcJIUzA0WJ1KwHdjnIOc8lnRqJ7LOCFnTx3U6OvAOwdiLU4jNEFRof9OsYgnTjFkRKk
 MCziEeswIoJjD7NH/pw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1OCBTYWx0ZWRfX1you1+1BKioV
 62jAEiKlNfyeLcPdyjxZqRGHzJ+BSgcFcmz3vQxWkWtTJsYpd9H0GrgKs5fAgiKEaJ3kmTf09Yj
 a6hNlJ/6CG7aVbZrwQzYP5n6JuXTWOE=
X-Proofpoint-ORIG-GUID: TiX2uIr0DDgg_hxKN-ei8P8gaMmVQIZX
X-Proofpoint-GUID: TiX2uIr0DDgg_hxKN-ei8P8gaMmVQIZX
X-Authority-Analysis: v=2.4 cv=F+HC5ahN c=1 sm=1 tr=0 ts=6b1c0c49 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=soiY5HRRP-u14HR2CXIA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 priorityscore=1501 spamscore=0 impostorscore=0
 phishscore=0 adultscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110058

On 11/2/26 11:04 AM, David Heidelberg wrote:
> On 02/11/2026 10:58, Konrad Dybcio wrote:
>> On 10/31/26 4:05 PM, David Heidelberg via B4 Relay wrote:
>>> From: David Heidelberg <david@ixit.cz>
>>>
>>> The VBUS register block on the PMI8998 and PM660 PMIC shares the design
>>> with the PM8150B one. Define corresponding compatible string, having the
>>> qcom,pm8150b-vbus-reg as a fallback.
>>>
>>> Signed-off-by: David Heidelberg <david@ixit.cz>
>>> ---
>>
>> This is absolutely not true. They both have a similar CMD_OTG
>> register at +0x40 which makes the driver seem like it's working
>> for you, but otherwise the register layout diverges a lot.
> 
> In that case, since current skeleton and implemented features are common, I would add separate pmi8998/pm660 compatible to the driver, without functional changes AND without the compatible fallback to 8150b?

Yes

Konrad
