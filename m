Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796304566;
	b=KeV0QAEUEXHOwkYc57CyvK1VtQaraS60lNm7YVzQM1LOKa2mWsRJpXG36K19nyZnuD7D
	 IGW/T6eh8ppAGlJCH4O8qJWzHZolTDpf1PXBh2R8gXbEvbFd9MQR+DA2t6sDovGtO2aYE
	 3zBPsbZ3DoUrFEdZcGFdbIJ6jMFq7ofU88R5S7XzhMrTKRIxuKfOqvCxgkn331b9pupdV
	 YSEXuk7snHfp4Pe/1HGb+m2+0ip+4lQUDYqC7jVo0DKw8GmAcCqX32NMRgXDPN7gi/Nzc
	 +0U/8H8e4JXR4mXYXygBA9XkuzPQ0FIBmKMvpdIbp44XnkXFr4YprUPLpukx8erB3GQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796304566;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Pd0tVFG2vvRe2zKxfmc3Mw5gvWlMZGzuGTKrs0JL0XI=;
	b=ylqWVnFzOGoejEgQyx77b96fZu4uS+zYmq9239ztV1a0ejg3iOAs7ukJQCU9cfSFgIzs
	 4QGf+EAtOZpX7FlDjq6kZpyIXY9E+mzoaHyUYLfrGtTtynp0jQBFUtpj98YIeXeBJoGhi
	 GlaOKo7lH6Nu+Rr+XepEMLSbJN3pQ5v24tAt+AGEQQm+bVXwd3e9mOzNjDBMnJqydnz+o
	 JraBiFCjr6Oe+PsTbd8FnK7EH6m/FWoNOefLwbU+qhvi06eDg2rgrJM7TGTDmCRR6ciP6
	 93K5+1a8756bTMl5MO3GWcq8gUHRKUUCcjz9xYvi3+vwisp3OxRRZCEuaOWvAQVr3gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XkSMNaMz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QZhZAsNo;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 920C6606A32D
	for <linux-pm@vger.kernel.org>; Thu,  3 Dec 2026 13:29:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 920C6606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XkSMNaMz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QZhZAsNo
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3DG8Sn186225
	for <linux-pm@vger.kernel.org>; Thu, 3 Dec 2026 13:29:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Pd0tVFG2vvRe2zKxfmc3Mw5gvWlMZGzuGTKrs0JL0XI=; b=XkSMNaMzFZw2gWuI
	SHk/01Dstz7rwtNj0ruJmGk1H8C+XvrYwQv0Jc0x5w8nP3kh2Mo1+J8si34L3S/C
	mgOfxkFa//zAoV7zII9LiWEShSKf4h5VdsLLpnmXD3564dD6T4+WSg1Bc2UbdJNR
	MDfJodqT1IgLaguR527OV7sY/02nW3Ftq2JfTBXOqIRvnAxAoZd+0UF+6OhFmPox
	BC7cdb6v5HO9BUa/Xx1GzHkRZ3RZSsGBG+Mqyt01xUj/qxiIPAmMaOpeVNfdBjP5
	5JT/DZ9bObuHNTQsK0Q5q88JmmywroGbj98wC8MQS0pXOZnzHmQGhyNJn0Tc74CW
	SSR4qQ==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb395hqhn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Thu, 03 Dec 2026 13:29:24 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-530cd3dff25so32230481cf.0
        for <linux-pm@vger.kernel.org>; Thu, 03 Dec 2026 05:29:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796304564; x=1796909364; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Pd0tVFG2vvRe2zKxfmc3Mw5gvWlMZGzuGTKrs0JL0XI=;
        b=QZhZAsNoQR0ohFbsgGxFZVSMuP19m3NoSVz6hoVf3Z6BlQCZJjoSBvT0dzGS6Zmexv
         5P61PLLZ35xChfdAsSpQq4N15LZ0QP+Z6q+GHVuypgUeVYKIgp+jWCYYRL1BAmhL0K0j
         tCTDjMypuVhdNj67TZ7+THBX/YwN6YOSdKlQ8nMJZPR6u0N5jkjrs2QiZV18jABPse+E
         hSyTe0YBd37Dh0yocWznT+f+vV6s3jN6acr+BqZA1VTn3QfEMarWWYdN+hGydjtGE0b8
         nElT2CPpXU5FXCFHlEePe0b2J4/xZcjlGB5Lq+kXHAskVmWgcRmLPItT30Um6Xr/mfwd
         QfjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796304564; x=1796909364;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Pd0tVFG2vvRe2zKxfmc3Mw5gvWlMZGzuGTKrs0JL0XI=;
        b=mD3YZL0Vf1G38NgQ22Og8+ZmavgcIguN7qbZD4y1Wx+Y+qCwiG8b8cN17mdTPWPKgP
         ZKWxn/h8InRGoI+ht1v8YQNVxakUlqND0HKF57ANKNY1Fg1LYFl4dAJwrsLpJql845NY
         DcUNULgPRwAbFJrE4lu/kZrzPk95goW3icIn5PhcvfDYZBp/0HjA7Zmbpu8tbwC/b5pf
         eHcAeUu8vL1tW9NoqgZ4nKytL+QsIucogd17NUvsI3c/ENimAQ7nMB+6987Ntn+PIHL1
         /VJ8G8h0ZNT1HMzBGl7FYU7t6L6JrkiWqtuouUBwHR31Ari1WI4cclk18s6JusFX7fwS
         AlZA==
X-Forwarded-Encrypted: i=1; AL+hErHpCgfkVWuAYi8bXatHNi8Ay3ik4nSTIRhezlgIMfkJ4P5IQ8GRhhHs70QHcVAuvT4q5v2mToOlvQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z9JQ8Pu70/Wqm4KjQT19E6WbLiSE2YVK1RMBKx4mKc02j6FFxiX
	kvwq+Bb5YtOFclV623+4RbXZlF0mEUC8+pgk7A5Q6+3DdY7hQFA2CVXUqBjlQC7Hz0lQlHkaYF8
	KXbpv+6LU/QJ7upBCHn0U0FpTiCjud5ePklTqhp0oSkKasst1hbWfsQ2a5DaLyw==
X-Gm-Gg: AZFdTZeDA9xxkLGnSnCHT5rOw04k79PKUnw3FyKxiEkbR3EO8InqgdvPoNf3HRP6xcw
	EZrlHud2YvB5lA6UD58D25kUb+RUmJjvGTbXGJfuaotmyhqbiVhs339dtUSbnYYBInOxz18Q4Eh
	PFmfeMYAT+ZUQkpE4phaTYuCvmdNdz7JW710lUy3bOQspxvIK1zuo/mx2Di3UgOjiH2fUCpDvu/
	bPVZSgZ0p65iG0bO+pkyAQSaTHXSVMTER9xkFYaD3zeA1OLPAfH4cjBpmNNVTDDX6pQci3EZ/OI
	LVg6qDulLVtCLD+IrfRO7zcr4uBc31fCd9fDbyyQ6s1fpaQakC23P4qPLvZ3bl2ZurUo7dNMEiw
	XubxNmpYVD2q9XMto5b0wijoGa+KURkyKB3PSJEcnKJ9ULijm4knTBl+UDdu3LJGdvJahoQ==
X-Received: by 2002:a05:622a:4f0c:b0:55d:3b63:28b6 with SMTP id d75a77b69052e-55e2a7d1437mr27966071cf.2.1796304563718;
        Thu, 03 Dec 2026 05:29:23 -0800 (PST)
X-Received: by 2002:a05:622a:4f0c:b0:55d:3b63:28b6 with SMTP id d75a77b69052e-55e2a7d1437mr27965421cf.2.1796304563140;
        Thu, 03 Dec 2026 05:29:23 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba36e35ca6sm17621720a12.4.2026.12.03.05.29.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 05:29:22 -0800 (PST)
Message-ID: <52937431-7806-4372-961d-2c67a662eeea@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 14:29:18 +0100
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
Subject: Re: [PATCH v27 07/10] arm64: dts: qcom: Add psci reboot-modes for
 kodiak boards
To: Shivendra Pratap <shivendra.pratap@oss.qualcomm.com>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Arnd Bergmann <arnd@arndb.de>, Bjorn Andersson <andersson@kernel.org>,
        Sebastian Reichel <sre@kernel.org>, Rob Herring <robh@kernel.org>,
        Souvik Chakravarty <Souvik.Chakravarty@arm.com>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Matthias Brugger <matthias.bgg@gmail.com>,
        Mark Rutland <mark.rutland@arm.com>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        John Stultz
 <john.stultz@linaro.org>,
        Moritz Fischer <moritz.fischer@ettus.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Christian Loehle <christian.loehle@arm.com>,
        Lee Jones <lee@kernel.org>, Ulf Hansson <ulfh@kernel.org>,
        Pavan Kondeti
 <pavan.kondeti@oss.qualcomm.com>,
        Abel Vesa <abelvesa@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>,
        Sudeep Holla
 <sudeep.holla@kernel.org>, Andy Yan <andyshrk@163.com>
Cc: Florian Fainelli <florian.fainelli@broadcom.com>,
        Krzysztof Kozlowski <krzk@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
        Andre Draszik <andre.draszik@linaro.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>,
        linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, Srinivas Kandagatla <srini@kernel.org>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
References: <20261029-arm-psci-system_reset2-vendor-reboots-v27-0-fa4b3ff1359b@oss.qualcomm.com>
 <20261029-arm-psci-system_reset2-vendor-reboots-v27-7-fa4b3ff1359b@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261029-arm-psci-system_reset2-vendor-reboots-v27-7-fa4b3ff1359b@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=DK8acCNb c=1 sm=1 tr=0 ts=6b116eb4 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=4wuITOyn1pdjjq_Hru4A:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1MyBTYWx0ZWRfX5HBCILynWtyR
 NxYSjYSRAW6Z9ey6NESN56XKFmlzpml5hHIja1d0fA6A9TPEQhLr+uxFo/FYsFw1vFWN1Y+TQQa
 Rpgb/l15zPJeETIYGHGiY4XmfalFLjWnQEwDAMxh4/F6RX9tEeIIPBAISP+Ez2c0vQNfPJ+hv5n
 O8GsnbfbwblROZ7ndtfMTEC3oXBiQ0ozIrKpHrM8teQXwyl0wLL742eqXF4OZQT6SX+of9695Yg
 KxnZyG6V06jejnfYk7rugHdWl1q3asf2/nwz4MXeOwGmgc7Fy2e5sE4gU7G7O3FRtABN7IlJCbr
 mrq6Vi6oSyEHyppXF3uqgOLklNXtlJUOwHFLX/L4bGWG1TR4YusD51s7PxVPm990s7sl2TiD6um
 8ssWkUpJNewpzTbpvUj5nwpoVbo29y8AWyP88aKE58x/vy5yLArFAHxDRuYWaMgfNhfbSg6NqAH
 OlJ1V9ejREpnCizFwRA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1MyBTYWx0ZWRfX0EOTtJK8ytmz
 9/YTm2Bk6gW07M3Mpdm6qfSeIvXtUXzad6PUDlVQafreLrYbAvKFZwh1Z4/4KslWdUHKYznFEbI
 KvotbVSPMo/sVXZuuwQAVawIlAJKbCw=
X-Proofpoint-ORIG-GUID: IKlrZP6zMT9RS6cz3Ej7dNMIo1KHsLdN
X-Proofpoint-GUID: IKlrZP6zMT9RS6cz3Ej7dNMIo1KHsLdN
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 malwarescore=0 impostorscore=0
 suspectscore=0 adultscore=0 phishscore=0 clxscore=1015 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030053

On 10/29/26 10:01 AM, Shivendra Pratap wrote:
> Add PSCI SYSTEM_RESET2 reboot-modes for qcm6490-idp and qcs6490-rb3gen2
> for use by the psci-reboot-mode driver.
> The following modes are defined:
> - bootloader: reboot into fastboot mode for fastboot flashing.
> - edl: reboot into emergency download mode for image loading via
>   the Firehose protocol.
> 
> Support for these modes is firmware dependent and not available across
> all kodiak based boards.
> 
> Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> Signed-off-by: Shivendra Pratap <shivendra.pratap@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
