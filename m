Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796680821;
	b=mPY9xF5b1Dtaq1XFsvbKaVO2UfNEuhM3NzCmtJ/I9JXASnwGXbhr+nCu9kGcM6XCn+HA
	 O7ITN5DOphU9FI6eUXr/pRoqEqw/bLcla+dEk/ftbqA0fCcH+2cyhC9RnHZKYyKOmiCrW
	 UIdmU1sXbWQtJ/B3ChxGRun8qDeUYndHkyBTcUv/pQC0Ed2eYFmp+cpQwOM1siiiikOQx
	 /Uw2y8G2JxP4iy0f2MvR0BTAtKNSM6T+Gej8iS33Xlmo7qS2lUHPWromZ64L4m68WTMPN
	 CMKJxmCGfN4tiPj5jNv9As0pK+KqO0CwRXEC0XwpoY4egznadHpEOh9NldhosSWNB5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796680821;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=JrjwOjEE+QG8MLeUEOPlyF5YrnpEOMIOzC3Aw/oMXhs=;
	b=2gKAt9fdj0o9ezzB+RvcGWiw27yrm9/jBO+W2oqcl8opuhPCyK56+gPI46nrK4rTYFl0
	 ptYkliNfY70C6EosN/wi6OCQL1blCmsM/q4FBlc9gd1lkyqaOpLR2e89XFyJvT2/isifG
	 vH+atOJzXIsE+GKRgipGjWkkg6asCG8QuRXn5xzPhOPgb7VFUGWtMlRXnP7Gbx7YTS+12
	 xcfJwRe8nFBVyaHfF5ALwLO6ugEBAngNwQ7RU6NQyrquwyLZn5zLtisOOh1YOcge6Ni09
	 20sosxRwN+3ZSpUdw2YGNiN4luvXecPH52/C3k1JbfJ1hKTUZS/dcupXeIckrypGeog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MjU2QOp+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CsRKlbiu;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C79B3606A330
	for <linux-pm@vger.kernel.org>; Mon,  7 Dec 2026 22:00:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C79B3606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MjU2QOp+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CsRKlbiu
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7L3KRc280523
	for <linux-pm@vger.kernel.org>; Mon, 7 Dec 2026 22:00:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	JrjwOjEE+QG8MLeUEOPlyF5YrnpEOMIOzC3Aw/oMXhs=; b=MjU2QOp+Z1gO9IQw
	3Gd0DXGLywQyx9fpUQX+9su5Iv/+RqKYkf38vCJPecvd2UsvGOZTeg4QJfLWNwio
	glmcSAPuQ3PwQfOXfZP9dlqTT0YMRDhAsEaje8rdGNsMQCFig3kMMjixLFk7tE4X
	neTrxNREf2tYG5RGdqJbeTloJulDgMI4TI17jUv/4qNxOmYAzxdFaZwghCNKIXtp
	6pzMzWPu78/R8kYgeh/+06Q7RrC/nO8YQHHNwk2M010Ln4MQ6JZEPluGYUs+zUIs
	BMnnhVBp9nMJ/og3ntg3pE3o0jlJp7KA9oJY1fJ7rthkppBbq8G6lELF5iuNmsm5
	nvhX2A==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jduayjuff-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Mon, 07 Dec 2026 22:00:19 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id a1e0cc1a2514c-990c957f129so243576241.1
        for <linux-pm@vger.kernel.org>; Mon, 07 Dec 2026 14:00:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796680819; x=1797285619; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JrjwOjEE+QG8MLeUEOPlyF5YrnpEOMIOzC3Aw/oMXhs=;
        b=CsRKlbiuE8jhOQk1PZUf+N7xTpcj/0Ru/Tv1xcgiErUZn5t9Zac9FzXY5MzPDJ62wX
         2zbz3OFh+3UTsiWYWowhQ7o/pZBFDxbzRtvjb6dPYSIfVfamp5YnRn1CfNVRe94nlMas
         YAnx5zoHXTpvIW73zYNtyyQqPkCItoWGKO8lx8rDLyQxHicMaYsvz8f7eMlEQwc9BMhH
         hs7z5VEBbNxLRZoxNkg5GooJY8rUAdWS5v+pfguDo7ZfBNhkjyYDKMuzjasedTfOuT37
         +wQOXMXhPL81QAgITcxoU65vvtsxcDXqrYYWQNkHWgiu8ReP5W1MLi9090To2Jo8gFix
         QEyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796680819; x=1797285619;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JrjwOjEE+QG8MLeUEOPlyF5YrnpEOMIOzC3Aw/oMXhs=;
        b=09MKZyxqoj+If+mr772Wf7Tp/9S1wyWYNLuJmC9E2WqHNzajXgOChW9PIAvER+vc22
         XnJdq7p1y6KDc1ih9qefUQ5uG93cjpemOqmwSz8QJBXlbheKedwCg+PSXYxfy8zSwBAw
         vs+VLD9toB68wntaCZ9DabBzj6QEndlFmFVY4PPuNIsE2dPncSe36SHiekM4AP2MEd6y
         VhXcJlUaFOtEeBW1UMxd7pVzWXOGIKAeHXSt36cMxf+9jNucfDjDT1xyWIrC2jR47kEq
         ge0kY8jWIl5JPwNmrLGaSMfFnBuEvn67TCC/FL4HnvLbotbVcyMq5htgIRcLwK3jg+xy
         mDpg==
X-Forwarded-Encrypted: i=1; AL+hErGDdoUsih/vMRyCwwEjTjR/aZq/TTZHpwpWfvoC/ElmC0/qQb2xjV+98Pychn9iIqee7suVzQsGIw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFCFTvO+aIAuE6kb/0p4fjqBKhoLDUKKBznaua0/+GBkGpPkNoD
	MiFWZr1KcUF6ai3YMhhjMfm8HmOaMD88P4vGRW4aERN1ZLol6Z3D6AkehEf/MoYB8f7IzKxEHxk
	vTg7BvFqoM9JhyhUONpnWRPDlZV9/MF4LlSZB/P6jsDQrbUiYtabNf8g3aby9Ew==
X-Gm-Gg: AZFdTZd+2hi4ActZeif0bflE2rAPjtT3PmTc80rFgu1sEeCOFfBS1oRkys6iEkp0wnU
	pdpdN+O85FEhGYW9jcNHD0eC4+Ar4n1+cD9sg0PygELKm59fi8jZNLyKLCGnq9hmUFh5eacWW51
	mqDf9LHKJEQ15kZS00hMZf7IgdKWryMGkeKWtvfZf9M5FBGD2Y+z3Nqsk4hHGx5p2pMk+v+zC88
	e42MPJ/cjsEbnaI2ujAgzwEVPV1TO98dY07qY2CMiShl4usfsHJcS+0UfOLNsz09PZfTxMHrtP1
	5n6ZKEHn5gyetiIkUFc1iRbdujN85fBxflRWWzqBjcBhC4gTrb6EJgNsI+si1p1GNQRH6gfSdmI
	Ygj4S8dMCinsLaAmgx1t7w/zsP4+vQIlgZNF1xRpC6QTp2gWUt7JNsW/vaJ2MlFAD8K28S37rN+
	N4+dNZ7436+/8JMtp6IIVNK9SNtuD/AENz1Q==
X-Received: by 2002:a05:6102:290b:b0:7d2:7c63:5a12 with SMTP id ada2fe7eead31-7db31914d4amr648336137.41.1796680818950;
        Mon, 07 Dec 2026 14:00:18 -0800 (PST)
X-Received: by 2002:a05:6102:290b:b0:7d2:7c63:5a12 with SMTP id ada2fe7eead31-7db31914d4amr648298137.41.1796680818312;
        Mon, 07 Dec 2026 14:00:18 -0800 (PST)
Received: from ?IPV6:2a05:6e02:1041:c10:959e:9be1:6523:696a? ([2a05:6e02:1041:c10:959e:9be1:6523:696a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d172e41e06sm26579069f8f.24.2026.12.07.14.00.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 14:00:17 -0800 (PST)
Message-ID: <34a60033-cf65-4d7e-a21e-ac3a72129959@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 23:00:16 +0100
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
Subject: Re: [PATCH 0/4] Add RK3308 TSADC support
To: Christopher Hoover <ch@murgatroid.com>, Heiko Stuebner <heiko@sntech.de>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        "Rafael J . Wysocki" <rafael@kernel.org>
Cc: Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-pm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-rockchip@lists.infradead.org
References: <20261130060147.4048953-1-ch@murgatroid.com>
Content-Language: en-US
From: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
In-Reply-To: <20261130060147.4048953-1-ch@murgatroid.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA3NyBTYWx0ZWRfX4WnOlRN3l7O2
 IWyySzMjaIw7JSDsbAdfFGOHWt+KzQYtByYqCxJ7K3VIDFDoV6kMAK57/PtSQIci8KigA/lBOpA
 Y17cB73ly1oTPem3r6SCSl/l7eZ/LkAxU5Z6/NLSz0V2Di7gTsGMlXQ4jQlxsevlz05g8tc0nC7
 RZiw3m7Il3jP6736TcQtblIEHfFNLh7w0YFBlfedaiWy5f0RDk5H9NvNbdKTspMjShRx6JkL3pa
 2KAKzZKOn7ln9FC6QKjgRYU2tp+LFPU9ZNWjjVGrAAp2+bdZ/PRNo1sevMZtWCdwz+UoBN67+YY
 FqdOKTZoC+G8CBcac1+y4aiul/N1P6p/ZzyZBl6v35xpyOvNiATyTNF3Xt/1bNCr6nZLETz3nDf
 7ANu9zl5JOfeJYQyEY3v02AgFaTdhdiaOasmqetZrlzQnS+MVME3MotpqBvXTzewfWE5aUinyu9
 rhArShm+0BpK9s4QBLw==
X-Proofpoint-GUID: VYGJCxckxuSHr3Ep9E2myuyd6y_4jZ3O
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA3NyBTYWx0ZWRfX/3MfzQYie9H5
 Rrq9uk7cA7z9kNaaWEnxF4ZSdzqJ7bXe1U+hc8Leb6R44zwM94aN4oHPcRWM2KVwRh+O9rND4dM
 I1O8x/7md90aY9FHV9QXzJPcTKkSw0A=
X-Proofpoint-ORIG-GUID: VYGJCxckxuSHr3Ep9E2myuyd6y_4jZ3O
X-Authority-Analysis: v=2.4 cv=HtbjiETS c=1 sm=1 tr=0 ts=6b172c73 cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=eIi_Q0kqzExiAt-39d0A:9
 a=QEXdDO2ut3YA:10 a=1WsBpfsz9X-RYQiigVTh:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015
 phishscore=0 malwarescore=0 suspectscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070077

On 11/30/26 07:01, Christopher Hoover wrote:
> The RK3308 TSADC is not supported upstream: there is no compatible, no
> driver data and no node in rk3308.dtsi.  It is an RK3328-style TSADC
> with two channels (channel 0 logic, channel 1 CPU), as in the Rockchip
> vendor kernel.
> 
> Patch 1 adds the compatible to the binding, patch 2 the driver data,
> patch 3 the TSADC node (disabled) and thermal zones to rk3308.dtsi,
> patch 4 enables the TSADC on the Radxa ROCK Pi S.  Patches 1 and 2 are
> for the thermal tree, patches 3 and 4 for the Rockchip tree.
> 
> Tested on a Radxa ROCK Pi S V1.3 (RK3308) running 6.18 with patch 2 and
> an equivalent TSADC node and critical trips in a board DTS: both
> channels read, in daily use.  The passive trips and the cpu0 cooling
> map were not exercised.  The RK3308B variant is not covered.
> 
> dt_binding_check (rockchip-thermal.yaml) and dtbs_check (rk3308-evb,
> rk3308-rock-pi-s) report nothing for these changes; checkpatch --strict
> is clean.
> 
> Christopher Hoover (4):
>    dt-bindings: rockchip-thermal: Add RK3308 compatible
>    thermal/drivers/rockchip: Support RK3308 SoC in the thermal driver
>    arm64: dts: rockchip: Add TSADC and thermal zones to rk3308
>    arm64: dts: rockchip: Enable the TSADC on rk3308-rock-pi-s
> 
>   .../bindings/thermal/rockchip-thermal.yaml    |  1 +
>   .../boot/dts/rockchip/rk3308-rock-pi-s.dts    |  4 ++
>   arch/arm64/boot/dts/rockchip/rk3308.dtsi      | 70 +++++++++++++++++++
>   drivers/thermal/rockchip_thermal.c            | 26 +++++++
>   4 files changed, 101 insertions(+)
> 
Applied patch 1 & 2

Thanks !
