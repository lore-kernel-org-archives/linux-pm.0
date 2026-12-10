Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796924703;
	b=N85GLL6yz5A1W+Pigt4E9x1rSNiPCEnGcj+PZ6ud4hCCAE0OpDzT/wratu7xdAnXk6rR
	 F7JFmlwOWxSIKxSorkFfvVAQIvbBCRTMGRC47HDTZ/a8g30Q0Y9HMek1E279PKvUs9H6h
	 u0aA4cQspQTM1RQbWC/W1C+14KGgNV9YzQllAnxF4CTDsiRBieGG1NiESDkOa0W92mBSp
	 RQgSDE+urGACOW2opou2AVbYklpuG1fYZZQk4RpSjXoFbfXjZKvkWZkiZD1FNxtcOJWbb
	 uYUMBhR7pkzEo/Ao4achG7Yo/RpIaOhA296vpqgLHJUTllV3HUzv7V3UKzau5jetw/Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796924703;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=KkOJXku2pOmmDCayc+seyuUfWTMrdEd8wYtq6T3KQNg=;
	b=Szl/TEprgjDfRPtGv0IWpKQiqxWvq5ZdT/IgQDJJWH61x4T+iqM9LLq57vPDGIxPcHdG
	 pIGfkpy4MMg+nwTpHkejvStLN7XPiexJgLgvRDUqW6E7GECkgc/QxAdzQOcQoQLt9Uknf
	 T7fHbj0Qvbl6z+A8DHtKDFFKvSApyS9ypPsrZLqbEZdvycsS9I0pAhFJkIbS5tmPKr8Q9
	 mCCCC90xxBNHtLoEgdikTuOlaERzFCY52hYxz5fQJcQLXwhWCw559DHahNQz1i+jvAQwD
	 j3nHUgX5qJfM3i9SDzCu66Syv2EH+p+DDulMHgKaiTfiN6NfDrsGczINcoQIUP/rc5Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F+DnjDGf;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=e9OYhBFA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABDE8606A68A
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 17:45:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABDE8606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F+DnjDGf;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=e9OYhBFA
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BADU3GS1282474
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 17:45:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	KkOJXku2pOmmDCayc+seyuUfWTMrdEd8wYtq6T3KQNg=; b=F+DnjDGfvj/0fGrc
	fV9KVd7BEShT8zKUZp51UmL7d1L3vxbRusLsolLYFOmLRv57VJmnskL9pTBwpseY
	q+PNtpVmWQf1cIFyb+dCt+KprM3Zn8xvlUszU8TGpknBYVrXx6A5ZIKa+WnN0oZe
	hzwsqmCjSNsb92e+WRQq99AK5S0akMOxDv7r0FzGB1TQXDFFBibQYDrPGc4hkmb0
	/ZEYsV9tgUZGs7hF+B1Ynxv2iEYZsrxRy51v375QIXgAMM0qTmh9QegE2YKB7IoX
	NQA5Og/eZLCVavD2gTnBuncwTfN9+CV+DS12cV1p4n6O7BfoyKHtoSdzHukQoRaq
	aFCj6g==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfw169dhf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 17:45:01 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2efe8f2bdc0so11064915ad.0
        for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 09:45:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796924701; cv=none;
        d=google.com; s=arc-20260327;
        b=dfJ+SXj286Hnx6ljMCVGaXHif1YiZ+ovFiY+OVLKCixDffdd9NFtr0r/A4OKx1zobC
         vTlHtGj4XlsB41+WvqJIN0ROHHlX8p5idIRDhWEGCzQmNXnUizS6SlBAx9qKxxdXJVIE
         cUL19zfw8yA3hqCqJn6ZKe76bWhNJ2kxOkoPXejYC2SodkktyBD0nr+K2JhKvGwS3T0I
         /PhBtnzY7Yw9pqys2tFq2Ue4WoiZ8NUyrO2mY1jAI8YWYK7692Ck27KCwUl6CRcvOeSW
         XBLqNZG9MYn3rekO2rXEdnE75xoS4vcICdIAGSr0oHg6j9VuK6dnMLG55P50YHX4f0yb
         5vDg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=KkOJXku2pOmmDCayc+seyuUfWTMrdEd8wYtq6T3KQNg=;
        fh=wREHOBVjsN37KvJ/t9Sl5APMkKj9nChI+vgNfdGNoJ4=;
        b=S3xYN2lKRWfcn/cuKrB8RqIfnKc0p52kBsnzqHz2rGHejmPexVDkljh4mVJn/2uURu
         /TEEfjpkGObw3bOww9KyFO1gg6BOtiC/zu5/CnUSsg68l5eSsa1+4rPlgoE0eMug6VeG
         hvdN8l5QEJNtSG/DOc7PL78HK7HDU7d32N44e2P4zdamvp0cL8xb/vgz73BvdKIsE2xo
         XXMPMB1F5ve206/iNYXNlE0EzaAveOvNrhzWq8w65O0NN6kwQIvSnob8uwgzv72wxxDY
         LLu66A97po+kI+xIu7ELcOHv9190WwmDAc/Q/zNMqR4RM+GeSxvWJD/K6CBiVtI4azLF
         gFVw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796924701; x=1797529501; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KkOJXku2pOmmDCayc+seyuUfWTMrdEd8wYtq6T3KQNg=;
        b=e9OYhBFALlBn0srZxjY0hL+gla8CUQpoWY441o7vqetZsg98For8Noo340IKV7wwdf
         wRaHRPPwyv11dIMsSL5A8RrcrCQicV2xUwaC/n9lSH7pl6LALV7WTYzWAXQ2KXBexBFm
         tzZdt71mO+43BnIQkYiS0wzc28On8ve9ZMRlIP3YL7i/9zp2hFoVYGQAzHk6//iVhNeG
         8xGTqg67gXagXRG7hBF5NruJssN5iwQiVojpGAu+ZxSvHrt0KA0r5ySNcotdrHtJwbqO
         zEVNSRS4BMdRr0Bf/cVAsGPqrEQDAJJ5A1Q4hN5WbDDcyw69IqgKFHLyfL1Xn1avcKzE
         6GyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796924701; x=1797529501;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KkOJXku2pOmmDCayc+seyuUfWTMrdEd8wYtq6T3KQNg=;
        b=emLEf5pYuqCdzNjToP0Eg+hSqMgGwuaXasGFeBQ8EBZ3slR8dEC0UYuhW8U6kwUAZc
         2JboWM3DimjRSRxiENQde7UOa9NoFfqOtapGsTwe/kLZNECN0W1oiuSLh9xej0il/H3D
         V/tnUVo0whJBx9gWWcRqT3EmPIow+qkgxSWTaglWXcbOijfc+hX+1Uh2wzLHKjK+QnyT
         Kag30soztcGvyD97hlglqrFx55dK9H+5U6ab4Mmcn6inTIM2Vqm4DM2uYjLmLhk5Hw5A
         xjH4Tj4IbLnUFGAQC8VeHeZ/Z1s8/trSYZXU6THL2XOkWQTNFD1kX7kQ8WVvpAmzcj1R
         1oEg==
X-Forwarded-Encrypted: i=1; AL+hErHN0usVxS3cD//myym8RRKrjnC5vF2USdZdwErmQbIaV1DYbvDeNKhqbtHZmPA1YsxB1V1AfdKaIg==@vger.kernel.org
X-Gm-Message-State: AB4q+uE71HK7qBB6u38zcqmlGHpSzGRjCoN07EP3sMr3dE+vkD5yjRUW
	umwhMuvTswcIJzzOsIslGMHNjKG2SVMMOHU8dGiGp9toY9yc5Q7gySjQQnvD5AYtdkfMBdstqnM
	ll79UGyQ5P233xOS3aYbCftS5NVylY6+uMsEodNEC4IdZM0hk9EGZtkeXK/GwQ/P8RKkXdsR3iQ
	t3ACNdSKSKe8XI+fD3K76ACeo7EdYQrYCboqje
X-Gm-Gg: AZFdTZdsYa4ynLA3MgZYYqeb5bgipgZaE5AeQhMAcm6cBGo+Sw0fDPjVMXOth5/WC6i
	a6r5qUdtRH1Y6mKJvbzVlydWbF55fwkbUzgr/ayl9ZcBJYky5isMJw1Jlfbfa6dgOE1KcanYLJO
	TTA1t5LHVhAfcYZ50cOEdP9Wgm8SrkWveKRaA+G3eRFt9u47UzOXj8fz44PQ==
X-Received: by 2002:a17:903:2983:b0:2ef:dc24:c726 with SMTP id d9443c01a7336-2f47bb0ff10mr1089505ad.51.1796924701215;
        Thu, 10 Dec 2026 09:45:01 -0800 (PST)
X-Received: by 2002:a17:903:2983:b0:2ef:dc24:c726 with SMTP id
 d9443c01a7336-2f47bb0ff10mr1089195ad.51.1796924700622; Thu, 10 Dec 2026
 09:45:00 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CA+m4KrBkbTK9CrQXQ5Oci0LoSJ+LisLhnRh8qj5dh=zDkOUSLw@mail.gmail.com>
In-Reply-To: <CA+m4KrBkbTK9CrQXQ5Oci0LoSJ+LisLhnRh8qj5dh=zDkOUSLw@mail.gmail.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 18:44:49 +0100
X-Gm-Features: Aa3M54qJ88h7lekT-TbyJCA01EdOiMy7y5A2ukflwTjBqXMyIG8iO4qS2vPyFrM
Message-ID: <CAPx+jO-14ZagX-mjrR26nnxmVT33gk1z_Pq_e8n_QofNWrmPag@mail.gmail.com>
Subject: Re: [PATCH v3] cpuidle: psci: Skip Gaokun3 cluster power-down in s2idle
To: YoungJoon Lee <getfeus@gmail.com>
Cc: ulfh@kernel.org, rafael@kernel.org, daniel.lezcano@linaro.org,
        christian.loehle@arm.com, krzk@kernel.org, linux-pm@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA3MCBTYWx0ZWRfX4dACOPbkSezb
 9m3HH02/muiT78Y4O9FY5SX4uKGk7Th/WnYGUhxvodheTjeIK97ngW+0SV2pr6oqjawPAg5SvkJ
 4nujJH/ppusOYIlv8kA85v2aPad6dAo=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA3MCBTYWx0ZWRfX+Ak/in7xqcZp
 NVjVNhs06hLixEyZl3c++fNeNMZOf0FwTd2XQVV49+4hqRfJn0zTt4veMkemJuAVo4UtgdEQuQy
 g2v3vstMMCz1bVE8WJgOET5lAniZXPXKfEDSpUvRo6fiJhJFo8kdCna9hft3Pa9PGfifX0c4ZKH
 +QXPps0RIBVJ5MYDky9GQacXPLnYrU3ljYqQWMxAljKCGHDmg/Cw1OLYXwDVj1AQ/fqPvbC9XmE
 bdqQVRaLHUaGe9oS5v55DChDNQHCgjy3FthWfU5sqRXC2e41Fy3QADNhDDLrb0qEoxwx1HGXXIC
 Zqfmaoh1QhMXoKfIrfaq7dUjrhhNCDH1+SbcdJqvhmarGJLM50SVjrfyLo2+L7hs6+dhQwCgjzh
 ZN+YZkXnRfKromRrGR+GIlTRZsVxm6qbtRx6N7ym1ZX6HZW2BmVTmai6j5e6jNDhx05pzeaawF3
 UCImx1ngIDnYyYNVimA==
X-Authority-Analysis: v=2.4 cv=bNqDs/+Z c=1 sm=1 tr=0 ts=6b1ae51d cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=Um2Pa8k9VHT-vaBCBUpS:22 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8
 a=WC0wwKVH1BbVo3JKucMA:9 a=QEXdDO2ut3YA:10 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-GUID: PjcVIpVi3WUVmzbzGCtXHQa1fFjS9UX0
X-Proofpoint-ORIG-GUID: PjcVIpVi3WUVmzbzGCtXHQa1fFjS9UX0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 impostorscore=0 malwarescore=0 clxscore=1015
 lowpriorityscore=0 spamscore=0 bulkscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100070

On Sun, Nov 29, 2026 at 1:27=E2=80=AFPM YoungJoon Lee <getfeus@gmail.com> w=
rote:
>
> On a Huawei MateBook E Go (Gaokun3, GK-W7X, firmware 2.18), s2idle
> does not resume successfully when the SC8280XP cluster idle state
> with PSCI suspend parameter 0x4100c344 is used.

More exactly what does this mean? What is the reason it doesn't resume
successfully?

>
> Match the board compatible and the parsed PSCI idle state parameter.
> Let the default system governor select a state first, then reject
> power-down if it selects the affected state during s2idle. Keep the
> DT state and runtime governor so runtime idle and the RPMh
> next-wakeup lookup retain their configuration.
>
> On the same GK-W7X, a power-button test without an RTC alarm
> resumed in the same boot after about 122 seconds. The cluster idle
> counter advanced from 130 to 1014 across the observation window,
> while its s2idle count stayed at zero. This test kernel also
> contained the separate RPMh KTIME_MAX guard.
>
> Link: https://lore.kernel.org/r/CA+m4KrB1p2u_y92phm-xpn3up=3Dkebi1OmiVc3X=
4CCdFzHT9-5Q@mail.gmail.com
> Signed-off-by: Lee Youngjoon <getfeus@gmail.com>

Kind regards
Uffe

> ---
> Changes in v3:
> - Replace the DT node-name check with the parsed PSCI suspend parameter.
> - Check the selected state after the default governor runs.
>
> --- a/drivers/cpuidle/cpuidle-psci-domain.c
> +++ b/drivers/cpuidle/cpuidle-psci-domain.c
> @@ -18,6 +18,7 @@
>  #include <linux/psci.h>
>  #include <linux/slab.h>
>  #include <linux/string.h>
> +#include <linux/suspend.h>
>
>  #include "cpuidle-psci.h"
>  #include "dt_idle_genpd.h"
> @@ -44,6 +45,40 @@
>         return 0;
>  }
>
> +#define GAOKUN3_CLUSTER_SUSPEND_PARAM  0x4100c344
> +
> +static bool gaokun3_cluster_idle_state(const struct genpd_power_state *s=
tate)
> +{
> +       const u32 *param =3D state->data;
> +
> +       return param && *param =3D=3D GAOKUN3_CLUSTER_SUSPEND_PARAM;
> +}
> +
> +static bool gaokun3_has_cluster_idle_state(const struct generic_pm_domai=
n *pd)
> +{
> +       unsigned int i;
> +
> +       for (i =3D 0; i < pd->state_count; i++)
> +               if (gaokun3_cluster_idle_state(&pd->states[i]))
> +                       return true;
> +
> +       return false;
> +}
> +
> +static bool gaokun3_cluster_system_power_down_ok(struct dev_pm_domain *p=
d)
> +{
> +       struct generic_pm_domain *genpd =3D pd_to_genpd(pd);
> +
> +       if (!pm_domain_cpu_gov.system_power_down_ok(pd))
> +               return false;
> +
> +       /* The firmware fails to resume from this state during s2idle. */
> +       return pm_suspend_target_state !=3D PM_SUSPEND_TO_IDLE ||
> +              !gaokun3_cluster_idle_state(&genpd->states[genpd->state_id=
x]);
> +}
> +
> +static struct dev_power_governor gaokun3_cluster_gov;
> +
>  static int psci_pd_init(struct device_node *np, bool use_osi)
>  {
>         struct generic_pm_domain *pd;
> @@ -76,6 +111,13 @@
>
>         /* Use governor for CPU PM domains if it has some states to manag=
e. */
>         pd_gov =3D pd->states ? &pm_domain_cpu_gov : NULL;
> +       if (pd_gov && use_osi && of_machine_is_compatible("huawei,gaokun3=
") &&
> +           gaokun3_has_cluster_idle_state(pd)) {
> +               gaokun3_cluster_gov =3D pm_domain_cpu_gov;
> +               gaokun3_cluster_gov.system_power_down_ok =3D
> +                       gaokun3_cluster_system_power_down_ok;
> +               pd_gov =3D &gaokun3_cluster_gov;
> +       }
>
>         ret =3D pm_genpd_init(pd, pd_gov, use_osi);
>         if (ret)
