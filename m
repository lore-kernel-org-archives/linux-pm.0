Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796583270;
	b=XPfNCjM5+A78dg1vqGP65VqiwTq/ioBLaKVUGBcNIZxSnqYgwA6mxS7icJ4Nz3TU/7xr
	 uDpH13humbeZDyrVD8dPwTJx1nkg1SDHslFb018ZiKNCjPwANe76NRm4QrnbmtB/UDOyX
	 NUOURkub4hksXt31NbP5qOFLtHyHcG8q6za9nVGFBZNYVTUAgULEuY0aveH2cHv93Ii/6
	 T9NftvUNBoFMpXQE/PlYdUmprpE9QSAur5odluyI0KJDxXvOkRDPK5ODFocKGJuRcArkI
	 ln5nzqLyFE0ZMsC4HCpYY2jUgN+m+/aNyIGMgw17o3zNfv+ZyjAbKru+gvsI6yWMxtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796583270;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=HN4axjPiahTFrAisnL3/L4I7dajhfLD0O5P0T2t/92U=;
	b=FD4lsdbyhDreUiEsV+jOp4bU8g1BkJ9W+bh3wA+4BQHQhjb/2KXXtLkLiLRGxzpX8OAq
	 O3kH3lGHVj1KQi8NuRsKjhe5yc3aXx4mt99oYRsaFff/TwreMbk3CBPmgp240bM+xXlTi
	 FnHlXqADQgHB6od+sRKAJQAG5K4G6iIXSLEES6ymc+kDZkcpbSc2NcbW2/a0KAIf7jGdr
	 dtVj49sAQ+uGsO2yG0pg7H9XZHkfniYwYNzqKFhhxvW/idEV7V7MHNal3pBoq+rlRUldI
	 +brMwKLxQslSdir1b64qTpB2VDQ7zruiPI1saZTir3+b3QXikz6nc7pk9TbNVaqXJEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mKRPkMZm;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Xwo3Z3OX;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4952606A31F
	for <linux-pm@vger.kernel.org>; Sun,  6 Dec 2026 18:54:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4952606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mKRPkMZm;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Xwo3Z3OX
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B6Gk0wq1861035
	for <linux-pm@vger.kernel.org>; Sun, 6 Dec 2026 18:54:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	HN4axjPiahTFrAisnL3/L4I7dajhfLD0O5P0T2t/92U=; b=mKRPkMZmqCi11m2h
	g5lh8eB0VG8vzW68mULtONJ+grBr/TKZL3TQijqutDE15ZrtG7YnJCQ6Q2VVqfOA
	IZLA7MFoUiXZCkeIvPSY/ju7xsUWaXCxpFzeD812f2pULiCbIf17d8Uar1JvCeSe
	5LkrgvYATBbEf7JeFa6x/FIBUE7QmK1yoPB+PMke5SfjHdXHCb/bkaFYuJk+8Cjs
	agcm40crDQNXeZy/Cj0mKWtC9ufp0RmSSjQZnwpcGa+Zb5G36VTvVqE60ZgngWOp
	UXzV2t3OMbEAhvpqVGyg6F9DunffTAkrmmcBvmJqje5orT4Cj8VlmqAN4a4r8uZ0
	pU+QNA==
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com [209.85.221.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbmwv9rf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Sun, 06 Dec 2026 18:54:28 +0000 (GMT)
Received: by mail-vk1-f198.google.com with SMTP id 71dfb90a1353d-5f01d5f4d19so505748e0c.3
        for <linux-pm@vger.kernel.org>; Sun, 06 Dec 2026 10:54:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796583268; x=1797188068; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HN4axjPiahTFrAisnL3/L4I7dajhfLD0O5P0T2t/92U=;
        b=Xwo3Z3OX8d1F3nl7wE9UUVPcPhJ5mNLmMLfTlW0u+HaznlIaGdEuMdMWoW8iSwyiw0
         C3bCx9wSlYn1WhQvWMyfX+qK5LewqukcaEDSbWYBis0KMitaQGLuaAdFR/zZ7r1CyC+x
         mlE+vkYwYoRkLhL4dE9su+rFDfd2JS78pAueNTxxiA57PotAhogQXipkOjruMov6M+xh
         i2PBkXA8zW+3vH4/4cX4En1x0wotUBAp5sXZ7akw3eeR8CFN07wHKKyf4q8Cus1TurSW
         VN5bpOjqK732+lJolhlLRXVE5Q3w007k34OuSlG7u9ejJfiNz5zOAJwqnvBUr+FLRteq
         QtwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796583268; x=1797188068;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HN4axjPiahTFrAisnL3/L4I7dajhfLD0O5P0T2t/92U=;
        b=Mhfh8Uq8rTenqr8S7MQ/o1B/b4HBf03KlX/HnlmKvb9WwyKTNU0PjwG4F6cxEkqzvH
         SCJEwuRmj8/+NrrAwjD4VyUFJBQlzUhJGtv/wN22BdiS/JWx8C9tZHN7NtG/Q5dyW6LB
         Fl845cAVMvdNGfpUwz9+dekUX9MRFkTEEuFvglAGfI0ZD+TnvdIOnRo+z+HX15z7OZa+
         sLWc/zpQUFzmijy91hAiMPfPl3o1508CgO3pOxP0JBPByOuDYkrY5quucA6gieBMC0BC
         RxDmNu+NrQjkx8+WRe6JCq0Eud/FYoZn4iC/aYgHA6dyTqO+97bPteG8pNpbBvBz8YsE
         ucnw==
X-Forwarded-Encrypted: i=1; AL+hErGEf2+nTlIGOedBTSIP2xjJFL8VpM4ZGeSbiBsBrOxw+Kfr2lfSQDSilgTElo7b8VdwCLpGQgXWtA==@vger.kernel.org
X-Gm-Message-State: AB4q+uH/u2RgbyDTWDHDsVv9k8LkQlf0ZW1T3/WZDObdc3PSfURMDk/B
	9vPHA9oq8u4zOWypkZ2t13Xs8HPxUaIVzoSi+5rlWYnQ1kUAwGdtA4ulBIUagyQHQvN01PuUaw7
	IsdJP2audaYUDKfnJwNSAXVruz9xi++3FwszBDLiaQWJYGkPrEfYoBIFzSe4ZfsSbBBY9Xw==
X-Gm-Gg: AZFdTZfteQSS6Bs1zGlVurzAuy3IklvUlYA8MF0dtSjj7OYbJ2CBlAP38bFv7HC4jqc
	SuBMq3rvDhYn59paG2reaYtxAPL/q4LStoJsKbFMOoN9N9pjE+u+FEGNjJ8WmBXqJT1/FmH1PSO
	o1RFdi16X8eTqV29J0J0Nh25e6IuoMZHaFkkC8vz4hjQc9tGqxprmY6kbCVtHcNqnpxmRew3Nvi
	tLGF919R7kQqdF2AqwQSkdK83wf9HW++WXy4r0Ar7GpsKpkKXEOFtB5T4emmDyNgg8fCNyWwscq
	LKkuah3LBK1+xwyf8b1KvYUEwtPltL4NnPkjy82WZy7G0NwxxiNMtFyTfOsqUzopFGaPtHIUbmT
	5IYaM5TJaLrXHgOuAwWcrj6pL10Ap1b2hNLwK9XOtKbzyLuSYZaSiDv1rEMA89wKxFd0212/PDv
	FBvCvHdaRbV7BLYF4KvxI/FoVHplkRaFtLvw==
X-Received: by 2002:a05:6102:291e:b0:7db:d7c:d5da with SMTP id ada2fe7eead31-7db0d7cd917mr2353302137.4.1796583267644;
        Sun, 06 Dec 2026 10:54:27 -0800 (PST)
X-Received: by 2002:a05:6102:291e:b0:7db:d7c:d5da with SMTP id ada2fe7eead31-7db0d7cd917mr2353292137.4.1796583267200;
        Sun, 06 Dec 2026 10:54:27 -0800 (PST)
Received: from ?IPV6:2a05:6e02:1041:c10:2fa6:c674:d4b2:6090? ([2a05:6e02:1041:c10:2fa6:c674:d4b2:6090])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d172f363b8sm18793220f8f.22.2026.12.06.10.54.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 10:54:26 -0800 (PST)
Message-ID: <874db29f-3f27-4142-8c7e-992e0446147d@oss.qualcomm.com>
Date: Sun, 6 Dec 2026 19:54:25 +0100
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
Subject: Re: [PATCH] thermal/fw: cleanup dead files
To: Julian Braha <julianbraha@gmail.com>, rafael@kernel.org,
        daniel.lezcano@kernel.org
Cc: rui.zhang@intel.com, lukasz.luba@arm.com, linux-kernel@vger.kernel.org,
        linux-pm@vger.kernel.org
References: <20261205182111.3229485-1-julianbraha@gmail.com>
Content-Language: en-US
From: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
In-Reply-To: <20261205182111.3229485-1-julianbraha@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: Obm90EAmjLJ7FuSabTmeC5-8D7qxSdAs
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA2MDA1MyBTYWx0ZWRfX3B9i9dpfPI+2
 +FT063BTJgH4OHpSeYIEq5JwZI/EHwOOOcAEVFePgUEDhnBoSkKQn1ES8a58X/1fntzmAQxtE32
 TN1k3FHWC5cQ4NccNh8Ts6Tr7lDJi/Y=
X-Authority-Analysis: v=2.4 cv=ToJzFzXh c=1 sm=1 tr=0 ts=6b15af64 cx=c_pps
 a=1Os3MKEOqt8YzSjcPV0cFA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=pGLkceISAAAA:8
 a=Bzp-ICZ9r8_NsQv6RGAA:9 a=QEXdDO2ut3YA:10 a=hhpmQAJR8DioWGSBphRh:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA2MDA1MyBTYWx0ZWRfX0PcMV4jxj1CZ
 chE3TOMa3pr3PoTJ9qB+6DDoBLONTiejgqm9RZy3c2FYUqtjS2dbYulgoFFC3oC3oK7TNqtNNWr
 sNOq3cEPtmeAGmmngiUrXg1t1O/K02vakrs2op80Q0WwcxS6LZ5BDNfcNaKpEBqPWAB9tOGt733
 v3D9kVxKRYKj2vcUIzPklWUDVOZ79qjLv/++pQcPMtED0pjXmW68V0WpjuJb0I6U0Siogi/55uL
 obOWlL/tltOQh9yqFCTXmv93srSnhIzyx9JirS1LAwm8rHqGoVWMMvclmvmfDQGMZWa0qT9+1jk
 JZViSc6hoT9jtO983qW6E08o512gaD7/q+Kldm8yzX82bzLir/l04oOapkS6TITrTqpHZ9AADrK
 6juKreIFIefvzyRqOgcmEV2vziAdzodyXITZ4PxKFdI9O/8rsfXIp2mTe9oPmtEDbMi+DGG1+we
 JWvPaH8YgqduvJ4004g==
X-Proofpoint-ORIG-GUID: Obm90EAmjLJ7FuSabTmeC5-8D7qxSdAs
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_05,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 spamscore=0 suspectscore=0 impostorscore=0
 priorityscore=1501 adultscore=0 lowpriorityscore=0 malwarescore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612060053

Hi Julian,

On 12/5/26 19:21, Julian Braha wrote:
> These two files:
> 
>      drivers/thermal/thermal-fw.c
>      drivers/thermal/thermal_fw.c
> 
> have been dead since they were added in
> commit 55c16e15ff9f ("thermal/drivers: Remove redundant error messages on
> IRQ request failure") and may have been checked in with the commit by
> accident.
> 
> No Makefile includes these files as targets, and no C file includes them.
> Let's cleanup this dead code.

Indeed :/ thanks for catching this up and sending a cleanup

Applied

> 
> Signed-off-by: Julian Braha <julianbraha@gmail.com>
> ---
>   drivers/thermal/thermal-fw.c | 12 -----
>   drivers/thermal/thermal_fw.c | 97 ------------------------------------
>   2 files changed, 109 deletions(-)
>   delete mode 100644 drivers/thermal/thermal-fw.c
>   delete mode 100644 drivers/thermal/thermal_fw.c
> 
> diff --git a/drivers/thermal/thermal-fw.c b/drivers/thermal/thermal-fw.c
> deleted file mode 100644
> index 47c557e3244d..000000000000
> --- a/drivers/thermal/thermal-fw.c
> +++ /dev/null
> @@ -1,12 +0,0 @@
> -// SPDX-License-Identifier: GPL-2.0
> -/*
> - * of-thermal-testing.c - Generic Thermal Management device tree testing support
> - *
> - * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
> - */
> -#include <linux/platform_device.h>
> -#include <linux/fwnode.h>
> -#include <linux/module.h>
> -
> -
> -
> diff --git a/drivers/thermal/thermal_fw.c b/drivers/thermal/thermal_fw.c
> deleted file mode 100644
> index 7c28bfada386..000000000000
> --- a/drivers/thermal/thermal_fw.c
> +++ /dev/null
> @@ -1,97 +0,0 @@
> -// SPDX-License-Identifier: GPL-2.0
> -/*
> - *  thermal-fw.c - Thermal components creation from firmware description
> - *
> - * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
> - */
> -#include <linux/fwnode.h>
> -#include <linux/module.h>
> -#include <linux/platform_device.h>
> -#include <linux/thermal.h>
> -
> -/**
> - * thermal_fwnode_cooling_device_register() - register an thermal cooling device
> - * @fwnode:	a pointer to a firmware node.
> - * @fwn_index:	a cooling device index in the cooling controller
> - * @type:	the thermal cooling device type.
> - * @devdata:	device private data.
> - * @ops:		standard thermal cooling devices callbacks.
> - *
> - * This function will register a cooling device with a firmware node reference.
> - * This interface function adds a new thermal cooling device (fan/processor/...)
> - * to /sys/class/thermal/ folder as cooling_device[0-*]. It tries to bind itself
> - * to all the thermal zone devices registered at the same time.
> - *
> - * Return: a pointer to the created struct thermal_cooling_device or an
> - * ERR_PTR. Caller must check return value with IS_ERR*() helpers.
> - */
> -struct thermal_cooling_device *
> -thermal_fwnode_cooling_device_register(struct fwnode_handle *fwnode, int fwn_index,
> -				       const char *type, void *devdata,
> -				       const struct thermal_cooling_device_ops *ops)
> -{
> -	struct thermal_cooling_device *cdev;
> -
> -	cdev = __thermal_cooling_device_register(type, devdata, ops);
> -	if (IS_ERR(cdev))
> -		return cdev;
> -
> -	cdev->np = (struct device_node *)fwnode;
> -	cdev->of_index = fwn_index;
> -	thermal_cooling_device_init_complete(cdev);
> -
> -	return cdev;
> -}
> -EXPORT_SYMBOL_GPL(thermal_fwnode_cooling_device_register);
> -
> -static struct thermal_cooling_device *
> -__devm_thermal_fwnode_cooling_device_register(struct device *dev, struct fwnode_handle *fwnode,
> -					      int fwn_index, const char *type, void *devdata,
> -					      const struct thermal_cooling_device_ops *ops)
> -{
> -	struct thermal_cooling_device **ptr, *tcd;
> -
> -	ptr = devres_alloc(thermal_cooling_device_release, sizeof(*ptr),
> -			   GFP_KERNEL);
> -	if (!ptr)
> -		return ERR_PTR(-ENOMEM);
> -
> -	tcd = thermal_fwnode_cooling_device_register(fwnode, fwn_index, type, devdata, ops);
> -	if (IS_ERR(tcd)) {
> -		devres_free(ptr);
> -		return tcd;
> -	}
> -
> -	*ptr = tcd;
> -	devres_add(dev, ptr);
> -
> -	return tcd;
> -}
> -
> -/**
> - * devm_thermal_fwnode_cooling_device_register() - register a thermal cooling device
> - * @dev:	a valid struct device pointer of a sensor device.
> - * @fwn_index:	a cooling device index in the cooling controller
> - * @type:	the thermal cooling device type.
> - * @devdata:	device private data.
> - * @ops:	standard thermal cooling devices callbacks.
> - *
> - * This function will register a cooling device with a firmware node reference.
> - * This interface function adds a new thermal cooling device (fan/processor/...)
> - * to /sys/class/thermal/ folder as cooling_device[0-*]. It tries to bind itself
> - * to all the thermal zone devices registered at the same time.
> - *
> - * Return: a pointer to the created struct thermal_cooling_device or an
> - * ERR_PTR. Caller must check return value with IS_ERR*() helpers.
> - */
> -struct thermal_cooling_device *
> -devm_thermal_fwnode_cooling_device_register(struct device *dev, int fwn_index,
> -					    const char *type, void *devdata,
> -					    const struct thermal_cooling_device_ops *ops)
> -{
> -	return __devm_thermal_fwnode_cooling_device_register(dev, dev_fwnode(dev), fwn_index,
> -							     type, devdata, ops);
> -}
> -EXPORT_SYMBOL_GPL(devm_thermal_fwnode_cooling_device_register);
> -
> -

