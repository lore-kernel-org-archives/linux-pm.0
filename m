Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796647807;
	b=0iXgnuo5YHcE0BcIh/wrgA4KX85kMXjfstvivOOESf3Ge1+NCJ7i66GZLeDvluRQU4EP
	 kt0X17cLyOIT0zgnCgspeomIsURPoTK7oAQBnsg8Kwe+PFYV+zuPIvF5de7jDfc52Y3M9
	 l0+Hm+8xPVTY3/swj6KUsVyaYKXY2P1hQK3OSPSaFVXNKmffsAffd4j2oMDS3X/Y/mJ5c
	 sORP8k7zZnDegSHdfTjG0sYgxeFosN8MlA2IqrogjEs0ZgGTZAly5h/0gzs7FPVhqGxTP
	 ZnM6fOZOrnmGVckhZdr7rzUnKs2tLadubT2RyWd9SiFznXOiG1A0mijDFT4Na1dJIdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796647807;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=0CD+cmjFStMF4SqLACD1aVX4p3koDGB66JjCt0n/Jqs=;
	b=RAtiwe+UiRMjW9BtpGVtYvlExvBRCN04mgQq9Gz0Ttn/Cck2jOGCdaoPmUC7W/ZZw7ix
	 CNP8dp5hqpKBB4w4eHURtaASXGjEthffNXARYhBwU+Po5NUc0hdMdLp8+5gaENz3wpk2Q
	 P+/Wwh19TZRwZVjOmzhI8ZfusaGnim4oriBmLanZATH5Nlpw0F7s4xVm3EvdcThhOw8Da
	 9jse2BKaNd1rAiH/iQDKNwelTlpNncyWR8MxVyDcSaLeB9N7raJ3DRSVXrlW2jSfioU6X
	 HW95mZi2TBfYVY17Zg8gzJd291e8Ro9J0dBdD2IeD83+ajEU98+9KwVln5/CuNuVlgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=C9ekvbnx;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j1PaciZs;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66406606A332
	for <linux-pm@vger.kernel.org>; Mon,  7 Dec 2026 12:50:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66406606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=C9ekvbnx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j1PaciZs
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AjbSI3091218
	for <linux-pm@vger.kernel.org>; Mon, 7 Dec 2026 12:50:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0CD+cmjFStMF4SqLACD1aVX4p3koDGB66JjCt0n/Jqs=; b=C9ekvbnx9WW9aXdS
	zrh9/ylDlUzuOW23+Su0TR+OaQoCW7Op/2bAG2F5t/VEBD0iqkDlhvXnfoYYenNr
	RfDx2M/R92hBI+18Rvr5VAWzgS0asxrN5M67CsRqU4WMDpHM08m7At99wCsjGcTn
	21Nu/7w1mkGSPtb1FRgn26cytojVatAHlYgR2DMMiU2cM6RWrDLJv06DVf8j0PaZ
	zCO8lFtdNmV/kjfcWqn/lZZ9AttGLTOuBSX0EaEtDAMNaOxOhV6KYHJrE1TDyvS9
	XfSktH+itYAq0kBagwEmQuO0rd5mPw0aAtBNArFsBc8YDEVqEgRp2zlF9NafpKtH
	mzL6kA==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jduayggy2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Mon, 07 Dec 2026 12:50:06 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-53657d237ddso5665441cf.2
        for <linux-pm@vger.kernel.org>; Mon, 07 Dec 2026 04:50:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796647806; x=1797252606; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0CD+cmjFStMF4SqLACD1aVX4p3koDGB66JjCt0n/Jqs=;
        b=j1PaciZs7DwB24mceOu3ZXRAmxWaFS8EuHgGoqrEYJu2WBAsu/mA/gsoO7Q4cd16zJ
         UjfMTp9Oe/gAWkUlY95y/S4U9R+FDycBNTy/1HemGC2TEtAvv1QP+1RLrLkRM20dg3UV
         CA5ljiSN0P27TWjiPsaLTnQSudvTLh2g5TrTLoO3yzFnKRSSPj5U5pJXzSM9we4B1Ky2
         uSweYvmHP97M1PvA+0vcQg510EBnysXBlnJtPoPTvtG5KjPc97vc5SyNKfXwif09XkRd
         7O19mLEBcWb7AU9GIvlvB4Pt8i4hQGSN+hc0UjVmDBh49HzBEJidMUyQcXerohblK+uw
         B6sQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796647806; x=1797252606;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0CD+cmjFStMF4SqLACD1aVX4p3koDGB66JjCt0n/Jqs=;
        b=RlDKL71gZbcm1GJvoiNUBEEYS3RfOZeTlQ0r63fD+JQj6TNelU8FVXYrlDhylOA7XG
         e5oqTN/wPIezSc4ArF+7q6YvM0bfTwY+H2LhGxuroP7NG7luAMe3Gnn8i3kV7nin6oJP
         CvLSRuf69zgUqTMiZWuesUJE7rTmcm39WiVz5+LlTKahVLpUPh+xaPvv1z6VHWrOYNaq
         IZUnnWgilI+xr5k8nmE6kMPSomtnsilANsOzVOa8g76F4fgvpy12mVWOU9U3GN3G1AdY
         iHkS0zpZT60nUUgoNF4Hjsg/dbM66c8A5QmKkHH+tdFe4P5CKDTOIiL8u8BtpI/9bY9D
         YFyg==
X-Forwarded-Encrypted: i=1; AL+hErH+AlJhlQA2e7ml9WO2FiKP74U3ee8xuVu/j2YX9TtE+GRuHHoRlH+3VjakGV5vQTmn8Hh7PdUvQQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z9sqngGodGQt8By9hihIx58ZHNG0V4LTyiPfetH1E6MKdgshljG
	HwVj4HRKV0ggQpI7wPDgpRakDxuyl/Tx+bx9TDkxrI6MGJRqpq9em5cx/1XMtFNGDqJTmm8DB1P
	2e2XbXFOuykB69B6bJIgbw8Ph1Th/1Ph+0iFDn62EZbgE+COXZ2dajLVe1zRjSg==
X-Gm-Gg: AZFdTZdza5eEaJLWaFNCbjjF+OfvZMgn31McrLcNCjXyJMohGPaIvBqp+1qBizn8lhJ
	CjmB7Ug37XNU8LQKssXnu4urW2NiMP1jxLjzJY5favv0NIHgByuoUuEtJ5bQcFxQUYS7SUrtUWo
	4xxotmE4NJlI5ma5iSCwoYU9nqeLLyjIE9rWtTyxOHgYUYNs9LCj7sHJ0UY0xHF7/qtw2f7X7Bq
	UHgmf4OkQW1VEKsIHkbGCiSV+6fRkcdImAsdxXMjq+ykbkII5sGE8aFnPbOJuTZXXDe+RUH93dB
	4VJpURCkgNBj0KKe2DlTPLF1jt9yrtix1YIAZg7c4X8O863cYH3AxVwzl44TLgFYl1HVPO2rjbm
	2RkPkMPlB+aGLk0HshQMu8Jius7HEDX41FPl2b1M9PZlSib/xcRTeg7kQeWgVEpRMgydT7w==
X-Received: by 2002:ac8:750c:0:b0:55d:3211:e2e5 with SMTP id d75a77b69052e-55e45ebb3a4mr123148851cf.0.1796647805527;
        Mon, 07 Dec 2026 04:50:05 -0800 (PST)
X-Received: by 2002:ac8:750c:0:b0:55d:3211:e2e5 with SMTP id d75a77b69052e-55e45ebb3a4mr123148221cf.0.1796647804819;
        Mon, 07 Dec 2026 04:50:04 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b380adasm421372466b.15.2026.12.07.04.50.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 04:50:04 -0800 (PST)
Message-ID: <c72ff4f0-89bc-49fe-901c-ce9748120234@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 13:50:00 +0100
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
Subject: Re: [PATCH v28 08/10] arm64: dts: qcom: Add psci reboot-modes for
 lemans boards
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
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
References: <20261127-arm-psci-system_reset2-vendor-reboots-v28-0-da05a33b08d8@oss.qualcomm.com>
 <20261127-arm-psci-system_reset2-vendor-reboots-v28-8-da05a33b08d8@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261127-arm-psci-system_reset2-vendor-reboots-v28-8-da05a33b08d8@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA0MCBTYWx0ZWRfX5cfNgIygeuX7
 IQe9ZUkkBCLVy8TfXvIkDgrlLWRkPlNVYdaMG8vBsRZS0W6E/20/2rT7ITLNW1FcezxG8s+/wXY
 diPB10A/k6xaPEeqcSPiB/R+NWmukcMln/1AxVNtp5gtNUQkJwUvYRBDhWublIsv+IqVCBVepDo
 Yyswz5/FDZ5SSx0yO1AdhIGUl1qjKN06diB/ZskyYaqlZtvgwI3v1/BwPD0LpB69GQVi/jRk+mR
 PyR+WO97FlqHwrvy+NtR/wzAUL8WnaTuFhE+Xd3b0GJKNxxoJPPwUfLxBP/5yF7RGRdhyrWqNuJ
 qsZxf4ccXBuzSd2VNQU9oTuaOTbBsM7Wke+PGsGGEdIpEK8kPuEeOmHWYvAQ4RlVTs4EePCsTUf
 27LZEi8/npgpNQUGh9isgwosEnwQDOzJry27BiZ2Yl7jiN9oguq3K6LX53Gkd6Lvp6CN+WYN0Es
 IxfGZ9xphcYzGEDN6kA==
X-Proofpoint-GUID: IfcC0s4c3e90WUaFmuQjWbPNZiB7wI5w
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA0MCBTYWx0ZWRfX+oRGfLot8NL9
 9oUKchfYo3TVdntmVmzrRXr33nwdsqnTCsG/OQCZIIyB4N88LiknuNig2KOQR+uaoECp19yh+Ed
 5wWaLexSM2yW/47trb5emnH0fdBgIUY=
X-Proofpoint-ORIG-GUID: IfcC0s4c3e90WUaFmuQjWbPNZiB7wI5w
X-Authority-Analysis: v=2.4 cv=HtbjiETS c=1 sm=1 tr=0 ts=6b16ab7e cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=4wuITOyn1pdjjq_Hru4A:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015
 phishscore=0 malwarescore=0 suspectscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070040

On 11/27/26 3:27 PM, Shivendra Pratap wrote:
> Add PSCI SYSTEM_RESET2 reboot-modes for lemans-evk and
> lemans-ride-common(sa8775p-ride, sa8775p-ride-r3, qcs9100-ride,
> qcs9100-ride-r3) for use by the psci-reboot-mode driver.
> 
> The following modes are defined:
> - bootloader: reboot into fastboot mode for fastboot flashing.
> - edl: reboot into emergency download mode for image loading via
>   the Firehose protocol.
> 
> Support for these modes is firmware dependent.
> 
> Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
> Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> Signed-off-by: Shivendra Pratap <shivendra.pratap@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
