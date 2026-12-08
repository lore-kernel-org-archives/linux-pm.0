Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796759819;
	b=j+WO9YNH6vg7dnC51waTXHByAI2NZILSaTEyTL65NJMkwHYuGbpcAIGERPNTmYhNoU5y
	 RkV/YOYa+7nOgGVfJ1uoOqJ7k/K3AnhYpfH3p1bxwKcxu6Nc+rutGywVA/lLsKQ4rFxDk
	 Kk3wGQmYC2o0imJIEeE9Vq7WtfwGSSVa7AhM7VSfjJs1/qUVAXyR3e2U6OvbiLkyP+R1b
	 yeOuSi1l7qUuwSsr19YoqKqJOVha9GfnNQGPz+kDxhZuBR37nYoE8b5GsyeG3nnhHTwug
	 fIOyVeQH6FbRL7l3gQ43C1oTADNU3NVVptMjqdCfgEbs3yAeYTv/2W8gl0gF2c50lcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796759819;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=yrecNQz4gSY9Ql4W8QTJ2fA35r8PQ3RDEQLWLshM6+A=;
	b=ya6RafZUq4dpnNEYssCMPC2EpWETX/Kqr2XEMQbDbDXJco9HDPlbOSvlciC/hZ8uyEoM
	 OT4Y3DSXsvNYGTB97BUMoMRBvpEqS2Bp1HiK7qJa5r7Prd+Pb//NgpOJHQRi6YB0v6Bic
	 LVqYbHvc715ETOjTsXZaF9wuCNcuP0uvpCW/IQtKw225+VaDX0Ye1zWzzxjs11vyeQ3QZ
	 v9kUlJtSkECxSRekaO5FNxvxuXv+QzGqv1nPj8xXoD4dcWFicooehp1IviE7v9bD502oB
	 wnanO7KDSjzFSZXIL9gHxW32gm3ceTFvdstHXh6U/8UmpvaEQ2zk0c9pgMSY0MeYrnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=G5BTjDeb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jmrL4I27;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EF70606A31D
	for <linux-pm@vger.kernel.org>; Tue,  8 Dec 2026 19:56:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EF70606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=G5BTjDeb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jmrL4I27
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8IqIC33610186
	for <linux-pm@vger.kernel.org>; Tue, 8 Dec 2026 19:56:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=yrecNQz4gSY
	9Ql4W8QTJ2fA35r8PQ3RDEQLWLshM6+A=; b=G5BTjDebqnuP47Hb8nWD/in7YjM
	dM/FzsQF4DI4M0RzlI6Z/L9YRHYgf69kzoIFaS0PSoyQmlAW/JafIKMegshq3I/3
	j6nOPSjnBJP0zTjI/imb4iIcBK0x5c1ML6x6D4zj+EYo0pVD0WXpCbXvaVZIO20+
	06GFhfY/SU+MY4KV9s4qkWTswTfM9wzUsfZGqLbNJAr+h9B0xeZBRrgWzv/W1fdj
	3noASpsrxQWjYIKIImVCOZTpRQ2sygswjNKiRlj8wrWX8iWiiGK4CyNw0aQUxU4f
	GqGbnTz9P+bpmybCRLEP3Bf8DUJEleLSvu0r5Ji05kBjeeq31p0kQhIaueQ==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeqh1883g-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Tue, 08 Dec 2026 19:56:57 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f0651873abso2055605ad.2
        for <linux-pm@vger.kernel.org>; Tue, 08 Dec 2026 11:56:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796759816; x=1797364616; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yrecNQz4gSY9Ql4W8QTJ2fA35r8PQ3RDEQLWLshM6+A=;
        b=jmrL4I27NYMatmlQrFZRAEWiAFLuNBlXV3TuxhO6NWLmbiVUsij9R774mHBeIjCWza
         9iyViFevjpYYs1VWDt7OYpxTBiHfoF5Z5382m+89IaSdjJXdDCGCdLeTJH4NFp7A4Oww
         1+zpkciwMvy9pOioRPenEUXi0pDIcTtxRtRjhQwY+PXfeMH6Tu1YsOG0HZKxITBLTW2c
         3liZzgVJcGYVu+KDXMKY5oxx/i1Bhnqr7O4dHyIsaeomkKoVK9ZDjuibzlPR9FBy7F8/
         trTHG2ebzyf9CQ5iA9xkbjzdBdFZwWet9oa1dBxr8XgfRhvMIBUZkU594ALFUuOBmrid
         3ufA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796759816; x=1797364616;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yrecNQz4gSY9Ql4W8QTJ2fA35r8PQ3RDEQLWLshM6+A=;
        b=H5Q+hcs1rlKxxqifRucj3rKEA7Dj/7uHWpIYf8+XBJAgSYoC4WOMxcbieiVYyhYxPq
         2DgqkmvxzC0JykBrh6MmQcfGpOlqBL9UJwHaggG2aWaugoZRmN6+keh+qt0YllVujmGR
         yjCW5NA271iW2ojNlbyq5kcDdIwPNCtvvbuGcx8uLIXDMiuWvx/VlQ0RwN6M3tWLhHug
         Cz1J69tKNWllrh70S5a3mY5xzsagdCT5RIKayvQx3HIBi/1+5Xki3QMGJA7CTzdA5wEE
         ZqG+Bq0SuxKkmg4AOOLTu+P32Z4N00P1VdVTiKnh/GgkwD8n8PubGaT6Yc0A7Rk6ZcS9
         OrDg==
X-Forwarded-Encrypted: i=1; AL+hErFXFjiKeQ1iSw1DWyDhQR7B1dtJnOMBrvvmHxqZXbksdI7sW2mCtT6OEgijeR5ElasDK7PRHrK3ag==@vger.kernel.org
X-Gm-Message-State: AB4q+uEMzzOTPtlykAQAjypJQpN2GRO8s0C/n9qdsdmobs7ODX/fCnDQ
	ZhWZqMHjuvOibijlbruZMrEi/GqqkwuQfNe+Yc0glRVxGjRNhTy+oFONrjvuqBLtVueTugO8oIx
	Sx/ACKiTiCl073QW4wb3EYXjLEmRwtQQjo5vRjMxZxOkdmiVfWxBbKyiD9mo7hg==
X-Gm-Gg: AZFdTZfup7VgDdV9AlDbkmFsGsDrRbuMZkVY1LccNKa+6DKFc6acHTWeLxlBCDEQi90
	YOH5iJ3QpDRJFunRXA5w3d6BP4PjQHAJItWB9CHSJqVUyoxZsGLt4grVhsYJhbJJHN+/eqxSS4z
	ug+rIps+25pnalVICruHXeAicPmCH8nxulAxPWRsJKdhcLYyM1egwHsRT8Kt09DqMKau8d6N7v3
	8aXtPRdlpU0gcL7XU21g/NQv5yR/Pn0VnFjK9mJizcMXEuQLcNK7rhmIX4Nrz4sLaPW8lytXU91
	TJ0akKTr7a9vIGpeuQRqT9AoizLjNmXBwbHp8off1sF8u5n6bizdM4YkFzq5yYU6+xCr+Ft42kL
	j42J8iuBXd3xpzIr6KxG4zu/s36FvOAZxT7UTSgrIuEIzrmQwk351+l0dmX6N5XcjqjrA6Y37fP
	zeVg1tTEJoOY5ZwOibT1vgDpQk1hGgpPEUcUZxJmCqe4LKl0iOu+Vb6eI=
X-Received: by 2002:a17:902:e943:b0:2f1:8fcd:80d5 with SMTP id d9443c01a7336-2f42c34ab0bmr3402665ad.2.1796759816157;
        Tue, 08 Dec 2026 11:56:56 -0800 (PST)
X-Received: by 2002:a17:902:e943:b0:2f1:8fcd:80d5 with SMTP id d9443c01a7336-2f42c34ab0bmr3402515ad.2.1796759815715;
        Tue, 08 Dec 2026 11:56:55 -0800 (PST)
Received: from hu-ymg-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3347a3sm1491925ad.1.2026.12.08.11.56.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 11:56:55 -0800 (PST)
From: Yadu M G <yadu.mg@oss.qualcomm.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Amit Kucheria <amitk@kernel.org>,
        Thara Gopinath <thara.gopinath@gmail.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-pm@vger.kernel.org, devicetree@vger.kernel.org
Subject: Re: [PATCH v2] dt-bindings: thermal: qcom-tsens: Document the Seca Temperature Sensor
Date: Wed,  9 Dec 2026 01:26:42 +0530
Message-ID: <20261208195642.929657-1-yadu.mg@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179630525743.127483.4498258982260539674.b4-reply@b4>
References: <5eb53455418350f2f2a515ff39c95ab438eb2a05.1796213729.git.yadu.mg@oss.qualcomm.com> <179630525743.127483.4498258982260539674.b4-reply@b4>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: yvEd8dvfJqOR5pD0G-ZbxRRBw0Fh3ICU
X-Authority-Analysis: v=2.4 cv=Wc2Z+EhX c=1 sm=1 tr=0 ts=6b186109 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=TL66iaURr4ayr_qNRisA:9 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA3MiBTYWx0ZWRfX1aYjUub5N2YQ
 EKvh3da4S8jxweLIgv1U1+cdP5sTHNCImYfe49lp5DH6ndtIxtPydvLZNPSWh3VAOt3/qFG3zDa
 jS2rDaykZRUdYO+PI0yaHwTCvRMNe9SCj5wibt9trRHrWN4EiUFV/B2Fm9+p5QTgJcDUCFw8B4l
 pE5bUdX1BdJdWTn3WWda+zlaV/D+GNnvnraXhh/H2nsjdPH0rJSkOO5yV8HntwQNh8AK07O9XUU
 kB4Oj9n1Q2YuapTH9H75KI6IAYhJ2eUiJLJuEhBmQn6JMXp9EUxHYUfm17uptOS8ZEi6X0VDT2E
 qURItAOLDWTvEqir4W8L38QMFCH1J238+l9XHAYYjfeaQRDG1mCyZg+mMCYM6firH5Rg4GH973C
 2OyAYN0WI4RV5FkoYVcbxczCoNCfFX4T2a5eWkjve37mz89XS/xvmTAPYrZeXVjTLmLiKK1/T2o
 Nm3xv6oMqNwf4RgTCHA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA3MiBTYWx0ZWRfX7oRXYVX03vdt
 XwcSK5tEGGQZgzxDvbzmxluJ4wq3STBLkjc+Irx6RvBUIp33EZ1rCrwQABDybKoqNN1wiawTaV+
 F8AALPEVeD6jvatt+SuU0+2oCY/Mehw=
X-Proofpoint-GUID: yvEd8dvfJqOR5pD0G-ZbxRRBw0Fh3ICU
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_03,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 bulkscore=0 impostorscore=0
 lowpriorityscore=0 phishscore=0 adultscore=0 spamscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080072

On Thu, Dec 03, 2026 at 02:40:57PM +0100, Krzysztof Kozlowski wrote:
> On 2026-12-02 17:45 +0530, Yadu M G wrote:
> > Seca is a Qualcomm automotive SoC.
> >
> > The Seca SoC device tree using this compatible will be posted
> > separately, once the bindings are in place.
>
> Same questions.

The SoC and board DTS using this compatible was posted the same day:
https://lore.kernel.org/r/20261202-seca-base-dts-v2-0-43d1951f68e7@oss.qualcomm.com

Sorry, my note made it look like it would only come later.

Yadu
