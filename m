Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798103599;
	b=VrMs87vCUoBxEiXWovu36cJBBOAmGtsz5yQp322A1H2jccKoVMAGPAtNoPfhjWvRFVRe
	 Nox7vRrOZxfq6+L7uHEIosurdV4Cih+3OOAU2LKuOrs8uEl8HGFjHnpbtHg+qETAtkgLZ
	 dhu4xhDOKcPHLvaivmbgkrcTp/CucvheB5M9XzUii0NfkzUG4nHQqFDS0+Tj2OcKkO7wx
	 Po7SwBSbG0VFvzE2s056Seu0zI779htAYeyLQ28rqPlPB0is5y2DO8EeiHRF+JsJFIhOs
	 4WZqiPy7D7G8SvBbr+o1EW8xGhRgLeYozPgWEp5TkVtPtvIxq0JWgjoarDd6jLWxm9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798103599;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=xjCFjCXPlkx6bLR24Bs9jtC6SKNGbpLKf8+0+48I0A4=;
	b=U9ddal+8nsumvLURG13gUYX3CcHcpyS77UiT4Z/9aXYsK29GONqGhS+NntdPqpzktZtY
	 s1WgepC3YAJr5JeHuAYt2OkLP13yni8p3+EFKDznzm8j9x+v07vSp27b9/8QaLeWzgdY4
	 jF3Nd/kL9D8rel9cG4Xd0LSuupzFD+fdaWM/nohDO0YtCOXoFQaRfStKNkJAxyJ59pFwa
	 7ZEupLn5ko9e15hvYsoGZsOtTVa/jMwttO16gTt36F2wvhcgU3hn8uTPbx/fsua7oAjJz
	 ew4nbQM2k7Y7jVKCkrewvKuscZPnepdYFFxkDIai4IXOUX854uN7Ube9n3EVCaP2IVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=J44vJy85;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NV618Sqd;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B1AE606A31A
	for <linux-pm@vger.kernel.org>; Thu, 24 Dec 2026 09:13:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B1AE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=J44vJy85;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NV618Sqd
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO93UmR007729
	for <linux-pm@vger.kernel.org>; Thu, 24 Dec 2026 09:13:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xjCFjCXPlkx6bLR24Bs9jtC6SKNGbpLKf8+0+48I0A4=; b=J44vJy85wvRLaQVG
	iokEmP0PVX1C8xumqycTOJuyfNOYkJQcm/9XYy7V3CDyhfH+BWC5mu3vxGovJcGT
	14Nd3GXujpaOYF8pONGMv08RxgcBjPgQ9IMUE8aTGvf46/z5tPt4WudmWmyIThn6
	oANVhfB9LrFfu49ZReP9073I0vVF3mwMNi6kHwWLPH5hZd3V2eQ8Z24iIgMucyLj
	uMoYN6PCaRC1hl6nJvtqmqzO+rZXynop+yInFXl1G9hDja6y/npkyBLebLhX2+7B
	84TavjMuVFB/162QkdFQbJaZZrPZd3RvgPAiVwFfDNcGymklf0j7R5jEJMuMzxJ6
	LgLTeA==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrfbcu5tw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Thu, 24 Dec 2026 09:13:17 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94b075c37beso610176685a.1
        for <linux-pm@vger.kernel.org>; Thu, 24 Dec 2026 01:13:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798103597; x=1798708397; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xjCFjCXPlkx6bLR24Bs9jtC6SKNGbpLKf8+0+48I0A4=;
        b=NV618Sqd/wAoOEA5FbPgJnlb5D1jA7L6ZQnDi7gGSjGd2/3DREFuMw3V97ctSwQ7Wk
         qhiCQ5K45IHehRz5/TO2+jK9j0ggIKogC/1NNUQuEsH5LBaYO2NJc7mK/zMgefQB4ENr
         14NR61QdZidWirirGtlw+PE3VXk0TKlaCWlaprNKeSQ++Dv5Vnt/ihxewWbmkK1X6HIu
         kW+NH+rgn2LHyF23Feex3bckkz2be5OwZwFhAlq3XaCkAEk2+bw0FejRutmvyJyuGRFN
         4yGp92X/yWm8oDPL4iKCXsVwXq/+ycWom8YIyfRXdfCIRnusBalKbiM3l2QLWYntBWGb
         FFNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798103597; x=1798708397;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xjCFjCXPlkx6bLR24Bs9jtC6SKNGbpLKf8+0+48I0A4=;
        b=tRxhDXgF0hu3okXPFw2prs910jLV4pfEWsBMgzdtUJIyFav4FbMzyeIM68a6J4TnNN
         LwAEZHMIb7oadtNkld4hz2HhWytFq/cO0f6xQThFdZFNGsfeNDX4JqW4gla8RgOfxIKn
         hE1t/MsbwNyryxtgvRyWL/TymS99kL+dM2z4K6CS0uL7zg+tVpOOpghgBQdA8UWOa8lO
         yTqRuyKeySY+0N9HVc3hmKQkqYHawcYtz7OVfTlYxFk74Zbn2G5O92d9m5sVrE6tUrjb
         Cm9tghZK6YyxEjLgpcYdeFipr0YykG+DsWs+gaTUKgGzLWcJayV/sj97DFqdeLoh5bdA
         25ew==
X-Forwarded-Encrypted: i=1; AL+hErH6/STpoHT3Zb2S1o5n22Dsxw2EGSZvFBrmYVvMkED18UYBYXZ/axmfH73+cF9Ez3m2qxyzQf3rhQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGJVLqk0k/C4vXO93Yh3WjA/CkIujOvwsZtlEBHJEtrTGT0NYX6
	ZezCr3s0gCLa87KpmaUyTJzVVbL7CPXvL4/PxfwDLpZzUudwvR1ln717N7t1YLjCuEqvPax/yPe
	QgV8kgvEdnfLVgYnvVwLrJNOPFnMZXavciGLgkYDZ+6Rg2eNq5N8Gv54qyx0Kw+sTFfP1eElF
X-Gm-Gg: AZFdTZfOygXIeg5o3GimpV315kF506R7eYbFLCX0kuVuFCuismLsKZJ73KjMUHCRTFm
	4/FR59O3JH5+yL2+yoGnRhk1NIUDXJdHPD9MuxC8st4uq0IGeKmu1hKwCMEhoOYO2bbh2/LfMKy
	P8+FMQwsbI3z/JdnOJjwzXFlYWKPCy7Q21NkD4Gkmwk3vmnKDEcSj/BylEhE5meVxNkV064JLY9
	Yz3YvW0ZCxFZOA2S/kUCWxm7+cOkceEPLc0wUk31aMFd9fd7vvWxOBTk9VI/kRv2FXj9vmVsHX5
	Oz4D9RL9mTGFR9U8pFbGxmu+g8csyLB1fIfpOzel0fZc5a8s6nx1ugfETIDHlkC0QTGo7tnRD0e
	9SXTxHv6PO7b9k7HdUHMGhPArLBJvrFZK9etoqIA1X6FRlpg3VPYn1dBcO8UXfOF8VLS7kA4Ua2
	jfAHFXCI/ZR5lWnHy6xW/6C7Dh4nRyF6k01zJeQFjKizPdvQ==
X-Received: by 2002:a05:620a:1984:b0:94a:7665:6ea3 with SMTP id af79cd13be357-9562cca291emr1584865285a.48.1798103596585;
        Thu, 24 Dec 2026 01:13:16 -0800 (PST)
X-Received: by 2002:a05:620a:1984:b0:94a:7665:6ea3 with SMTP id af79cd13be357-9562cca291emr1584861285a.48.1798103596053;
        Thu, 24 Dec 2026 01:13:16 -0800 (PST)
Received: from ?IPV6:2a05:6e02:1041:c10:ab1a:1013:b557:2a52? ([2a05:6e02:1041:c10:ab1a:1013:b557:2a52])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda84c0980sm187376795e9.1.2026.12.24.01.13.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 24 Dec 2026 01:13:14 -0800 (PST)
Message-ID: <fe08d78e-0797-4553-a393-8661b0fe1dfd@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 10:13:13 +0100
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
Subject: Re: [PATCH v1 00/13] thermal: Hold a reference on thermal zones
 looked up by name
To: "Rafael J. Wysocki" <rafael@kernel.org>, linux-pm@vger.kernel.org
References: <20261224091139.193182-1-daniel.lezcano@oss.qualcomm.com>
Content-Language: en-US
From: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
In-Reply-To: <20261224091139.193182-1-daniel.lezcano@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAzNSBTYWx0ZWRfX+kztAvBswJ1W
 0CeaDs8lnElb65n/3WvuDH2Pbx+bfhjqiwHbE4xE12MR7pWMENSplIKIOekduX7LGRa4p7MO4Ce
 pv9r/mg0VIDbRZG+RdIaAbxHjBkie9k=
X-Proofpoint-ORIG-GUID: rznNlg4ypXFSRMKnF1CWM06npHz7tt2c
X-Proofpoint-GUID: rznNlg4ypXFSRMKnF1CWM06npHz7tt2c
X-Authority-Analysis: v=2.4 cv=fp9J914f c=1 sm=1 tr=0 ts=6b2ce22d cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=b-WmDtw0uj-SqYV31zUA:9
 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAzNSBTYWx0ZWRfX8F/NrqTvRBV2
 JQ2GChoV4Ln0lnPbH19KH8qmctBu+GqUiDl0bs6YvXD3hcExEHr07dW/ocgtFr8mxFQqwo5u9Bs
 oYU1qLeadiyDFcftbHmTE2brJ8mB7hBApR6cuROXYUkHJHSoV5ynYMB02JzO3uZdhD0pkL4SqeK
 0nkQrp1m4bnUXvuoUxddE2AvmATDDISKpHEDQxp/XKzPVq7A6Vg6V2YVslsjcMwH8ILzzb/p/Ap
 BsRRCKZnShIJTsaJwSGv7Yw9Lup49DEphfrPwStVd3qHekxDgvE7WnRGx3rK8P04bAUhE9DaD6G
 gS+f8QVe0I5Fx2mD+zjpVrxB/NpWudBDyS7Dnj0srSrhJB6SYHQBynT3h4HMBbIFjsWmV4zYPQv
 pKxtJKfCU7SDehx+4NXHFb20ZG8Y4g+g6JBVttvXNIbGmzNP6wDhgsjkuwAIoSXU+se/ajrz/87
 7hRdEbB9egSv3l3HYZA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 malwarescore=0 lowpriorityscore=0
 priorityscore=1501 impostorscore=0 phishscore=0 spamscore=0 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612240035


Please ignore this cover letter, it was not meant to be send

On 12/24/26 10:11, Daniel Lezcano wrote:
> thermal_zone_get_zone_by_name() returns a pointer to a thermal zone
> without taking a reference on it. Its users are drivers which do not own
> the zone they look up: the zone owner can be unbound or unloaded at any
> time, thermal_zone_device_unregister() then frees the zone and the user
> is left with a dangling pointer.
> 
> Five of the eight users store the pointer at probe time and read the
> temperature later from a worker, an interrupt thread, a power supply
> callback or debugfs, so unbinding the driver owning the zone is enough
> to make them use freed memory. A sixth one, ti-soc-thermal, does the
> same for a zone that no in-tree platform registers. The two others look
> the zone up before each use and have a narrower race between the lookup
> and the use.
> 
> This series makes the by-name lookup return a reference and converts
> all the users.
> 
> thermal_zone_device_unregister() waits for all the references to be
> dropped before freeing the zone, so a reference held for the lifetime of
> the user would block the zone owner unbind or module removal until the
> user goes away. The references are therefore short-lived: the users
> keep the zone name, look the zone up when they need it and drop the
> reference right after. When the probe used to fail or defer because the
> zone is missing, the probe-time lookup is kept and its reference is
> released immediately, so the probe behavior does not change.
> 
> A reference keeps the zone object alive, not operational: the zone may
> be in the middle of its unregistration when the reference is used.
> Patch 2 makes thermal_zone_get_temp() return -ENODEV for a zone being
> unregistered, so that a user holding a reference does not call into the
> owner .get_temp() callback while the zone is torn down. Readers keep
> being allowed while the zone is suspended, as some users read the
> temperature from their system PM callbacks.
> 
> Series layout:
> 
>   - Patches 1-4 are thermal core changes: internal reference helpers,
>     rejection of temperature reads on exiting zones, export of
>     thermal_zone_device_put() and the new thermal_zone_get_by_name(),
>     which returns a reference.
> 
>   - Patches 5-11 convert the users, one patch per driver.
> 
>   - Patch 12 removes the "pcb" thermal zone support from ti-soc-thermal.
>     No in-tree thermal zone can be named "pcb", and the zone cannot be
>     looked up from the .get_temp() callback, which runs with the zone
>     lock held and, at registration time, with thermal_list_lock held.
> 
>   - Patch 13 removes thermal_zone_get_zone_by_name().
> 
> The driver patches depend on patches 3 and 4, and patch 13 depends on
> all the others. The simplest is to merge the series through the thermal
> tree with acks from the maintainers of the other subsystems.
> Alternatively, patches 1-4 can be merged first, the driver patches
> through their respective trees and patch 13 one cycle later.
> 
> Other thermal zone life cycle issues found while working on this series
> are not addressed here and will be handled separately, for instance the
> user thresholds being flushed without the zone lock on unregistration,
> or zone callbacks other than .get_temp() reachable while the zone is
> being unregistered.
> 
> Testing: build tested only, no runtime testing. Each patch was built
> with W=1 on x86_64 (COMPILE_TEST, all the converted drivers enabled) and
> on arm (multi_v7_defconfig with AB8500_BM), and the converted drivers
> which do not depend on CONFIG_THERMAL were also built with it disabled.
> checkpatch.pl --strict is clean on all the patches.
> 
> Tool usage: this series was prepared with the help of an AI coding
> assistant (OpenCode with the claude-opus-5.5 model). Patch 1 is mine,
> reworked after a review by the assistant. Patches 2 to 13 and their
> changelogs were written by the assistant from the following requests:
> review patch 1, find the drivers impacted by the thermal zone life cycle
> and how they use the zones, check whether the TZ_STATE_READY check
> should move from __thermal_zone_device_update() to the temperature read
> path, then make the by-name lookup return a reference, export
> thermal_zone_device_put() and convert the users. The builds and the
> checkpatch runs listed above were also done by the assistant.
> 
> Daniel Lezcano (13):
>    thermal: core: Add thermal zone device reference helpers
>    thermal: core: Reject temperature reads on exiting thermal zones
>    thermal: core: Export thermal_zone_device_put()
>    thermal: core: Add thermal_zone_get_by_name()
>    mmc: sdhci-omap: Hold a reference on the thermal zone used for tuning
>    drm/repaper: Do not keep a pointer to the thermal zone
>    soc: mediatek: mtk-svs: Do not keep a pointer to the thermal zone
>    power: supply: charger-manager: Do not keep a pointer to the thermal
>      zone
>    power: supply: ab8500_btemp: Do not keep a pointer to the thermal zone
>    platform/x86: gpd pocket fan: Do not keep pointers to the thermal
>      zones
>    thermal: intel: bxt_pmic: Hold a reference on the zone being updated
>    thermal/drivers/ti-soc-thermal: Remove the PCB thermal zone support
>    thermal: core: Remove thermal_zone_get_zone_by_name()
> 
>   drivers/gpu/drm/tiny/repaper.c                | 26 +++++++---
>   drivers/mmc/host/sdhci-omap.c                 |  3 +-
>   drivers/platform/x86/gpd-pocket-fan.c         | 50 ++++++++++++++----
>   drivers/power/supply/ab8500_btemp.c           | 38 +++++++++++---
>   drivers/power/supply/charger-manager.c        | 34 +++++++++---
>   drivers/soc/mediatek/mtk-svs.c                | 45 +++++++++++-----
>   .../thermal/intel/intel_bxt_pmic_thermal.c    |  6 ++-
>   drivers/thermal/thermal_core.c                | 52 +++++++++++++------
>   drivers/thermal/thermal_core.h                | 26 +++++++++-
>   drivers/thermal/thermal_helpers.c             |  6 ++-
>   .../ti-soc-thermal/ti-thermal-common.c        | 29 +----------
>   include/linux/power/charger-manager.h         |  4 +-
>   include/linux/thermal.h                       |  9 ++--
>   13 files changed, 234 insertions(+), 94 deletions(-)
> 
> 
> base-commit: d07087a96e3c6b823f7257ab162401fba4537682

