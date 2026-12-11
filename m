Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797002559;
	b=XznR6kPJGe24G5rf1UP1SKTe5pBwK7XhvjceaQafGhOSQaZCQ9dqZdtYz097yXKELRAb
	 +l97/WSQgYNtzYP+TKFlC3wXCLBCo2nlCfYSfvKcfV34dRUCOVB8ImM1YZMdMeQUNtIxQ
	 KarxjMOzcEzY28VJsqHR+Id0wRsBTF8vI27/uhk2sgRQhFg3yKaqkoDuRjEEyNw/MltSF
	 QXlupq9nUkbdvNgiJf6nDqP56G0WUd7chQnouO8diQy25dsw1IfZT5R7qge01RJe7U27k
	 yGk1KEVV/Z9okJbDyx+IN4ziZbUGAbfsSMXkp+pkKFrOQ03zhnZaQQpLLDJrsmCIxPQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797002559;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=jIw8jku0pzB2Ubu6WJnBNKB6cLx/EBCJyhEI5h+LrrE=;
	b=Ic/FqNylGePy0QhZnWzmDBoMDwNcgtIk9tu7Qj2efGul2SGuvPyaLmapRmDAB5Ob0mF/
	 AX2Jr5e85o6Dm706bU/Gs3/59qgknGAY8igXdlRssmR/Oz91DTKCmURZ1yARa+7oqUSJe
	 6JieGO1HAc3oia9u7m77mkG5X7FswEu/SKWctWeWOn0Le/VK5DSxPv5+Wcah/gnpWp7Rt
	 e9hyrBEe4KupHYsfKw9WBD+a/H8obo2+6xvY4md5XZu4fDE54gKHsyddjrJJFuSgBYdPU
	 A5GV+tPXxRvrz6DnHV3oiU9NWwcXBRyPHBqUO0o9qAexZPb8FvCZ7FDCOtaD6MI4MzA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lrnf6MNZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=krp9YNQj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74DCF606A31A
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 15:22:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74DCF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lrnf6MNZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=krp9YNQj
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBEvand2282559
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 15:22:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	jIw8jku0pzB2Ubu6WJnBNKB6cLx/EBCJyhEI5h+LrrE=; b=lrnf6MNZ/gzFPFEn
	15YAXLD+jE5DasOZia08r7PSm9+RUP9pVHnkLdFkGeeGIqjfZvmFqq36ENCwJhpW
	+ynmStJfBK34WotGuhrouxRxEolS6eOW9fCPpUKoTOSaExqU6EgfOfOAlP2IJoJR
	poiTQDehEpNO0ln/aiOhvMNpPy/Akz0pOgvMPF6qf/e5umoUhcRoyUx93IXAvmm7
	viV+W4uxZlrbzVz0KDDnfNKzAWpY9nxawgkyUdC2JMnRf8jcn9kJy7y758qM3yUv
	X59Ivfw+rOSHu/ksFyWL5bjkPo51F+cPUUjBpbH6R1LVYECVd8p68LesHWSjVK9+
	+pbl5A==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com [209.85.221.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbtf1tb6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 15:22:37 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5f02370d352so85848e0c.2
        for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 07:22:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797002556; cv=none;
        d=google.com; s=arc-20260327;
        b=WCXhhnkYOvvFR+cA4ZCZMGKxOik9rr/Nku8ZGnu1NJcQw1EtLTvujtbTKO/72r/KVc
         oCW7x1FvxQTCNbrJ0FC72wv4bm5GET71AkMNuKsKVgTOcxRM8PRhthUpaU6RE4NGZ6zo
         NgIy2Z1Lv+ME3EIVq5xoAwkEJk57n++uTeuC17MsAp/iPHqRB/8gJmfqw5FdLgtJ68Fi
         OxVC3ACqqWKjEOupMxqD51CMOv6yy6ag8oBZdjYcxMZN+Zul+NYLcmgvto1QJ0YOmkPZ
         xdAFatyo7zMLtbh1uP01414U6ZEYm2sH6YpTvTpmuER2+6Yge4hunVQB5taF5c/OXebi
         KIhQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=jIw8jku0pzB2Ubu6WJnBNKB6cLx/EBCJyhEI5h+LrrE=;
        fh=hWFlDbqyXdTMiTMg15cmSowUR/kt9/qOnBZ8C5rrtGo=;
        b=NlG1TuvEMgCATAd0BzlwwISFLFo9xMGcbLJ7vrJ3cgwYYGh+4hIADZ2fyo4uoXCf2V
         VU7IsDuIVkO1EAg8PXdooL0B79vIbuRiSKGntc02ahakLJ0Jd2+xMuSY25JT0ZpFURiz
         Iet9YPELpM7E5xWhUiKjFRShvAPnjd1HyNX9xtGzyxNTWQWD4iVxakOLz8Kc1QbOx1O5
         nJD2Rqav/mvvhFknV0J9xc+P4g2eTlg1KuKVvLjOYRMBNvnPQAUIQ3fj4UkXA0kh+YLx
         icSLuGiX2+hMfef2zhNOpNs/LtDSwtlAPBgswSfjgNAx9B2bBPCL347NvT2I9daTF/OO
         MW3A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797002556; x=1797607356; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jIw8jku0pzB2Ubu6WJnBNKB6cLx/EBCJyhEI5h+LrrE=;
        b=krp9YNQjfiveg4tR4GdFa/D/rNHYhXXxW4pOI58qXeYpE6aSzHxhMM1wGR4aWWdoHG
         1ffO8LzIwHBGcroxdyI1O9gb3OzqqlGKCYe0ilB1NB43KoWrZ8g9woPSuGRk4dLc49k9
         vpf5fVpxtMZXBbaWM6KujadhJ/N0WA7B63nfqYk/3Sl3cpCSo168OpCgNMqkOtB96MXg
         /5oTHIp/F4LuBQ9ILMEtd2ngAhmnw/kpHw05Ork3gQGq6FqSqYEToxsaiBhhGU5gXODA
         3foN+53LCC582ld+rqTi3qaduJTJKvZFM43kvy/1M+ACer5d7ZoBw4IEVKWvs+VQaQ4f
         6ymg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797002556; x=1797607356;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jIw8jku0pzB2Ubu6WJnBNKB6cLx/EBCJyhEI5h+LrrE=;
        b=JDBOmeJVO8MDVrNznQbWuhq/1tyssDL0+C1MNAiW3hD3TWsSdgOs6TO2Jy6y7hS71Q
         CBf5DdqW0SGP/21HvStICq5WhuhwS5lWtD3RdaRBCstfwVa/DZG//9AFe5om8Q9m6NKR
         DGsNiI277/Y3PK0GwV69pG78GI7YkpXSPG9Khdqk5p+0PVMa9NJZTs8FFZayWhlIQmmR
         2Q+kTvPc67Pgod4ykHvGSyQYUseZElIpLw+R85FjhM1+aNdPKbij6xuuMPnIG6cjdiwg
         JEYOHkYQVRVCj3jEBTACy5CejlqxGYy7Eh4SsIf+wn4ixTttO/3bem6TOOcC1GjPIaRU
         JKjQ==
X-Forwarded-Encrypted: i=1; AL+hErEDwMUjUypAdoz7Zk6dxasp39YT3E9uZym2yqyfGrAuqjCAhCwjMYETz4kxzgQS0PEZKA/6HOfm2w==@vger.kernel.org
X-Gm-Message-State: AB4q+uEiuOQi/oYC0LFqTH/9URzclb14yvuh1CgLBiwJpGFu1jfLc///
	wiXyhAyzqhFaDY7ytG5Wl6d3ap1ACmSi4YWcK02u4z46+be78BQpbUwD2mL/NJ0/6ZH8DvtTSib
	9sKU7rcWlwxmsyi8nbOuTam2DMWC2rEp1SVJpoWILYWk1rOJh7hiH9HK9y3QYiY3/LvpwnDCGGn
	3KZOI3OqaUCmYUHhDEJjwq10KzkmY/bRaFOKCa
X-Gm-Gg: AZFdTZcV/VeMHxIfcKyrYQLmQYJ80Ns5vQH2E/u/HeBobTF8UYJvfk4ljKmmldhq4ZJ
	OQDUB+gE78uIZhtN251yLN1Wn/yohWGFIzHuau20qiviclgEKr7vkRy8lUw1SKpyylC/g5aYDyn
	JANU6sX5Ai6vqO7/78GVQGzV8uFAVuXmiJaatRr0ohmMQQjlvstaR1I/8SmhjDce7il2Vx
X-Received: by 2002:a05:6122:8707:b0:5f1:7a1e:4ea0 with SMTP id 71dfb90a1353d-5f17a1e51bdmr339191e0c.20.1797002556391;
        Fri, 11 Dec 2026 07:22:36 -0800 (PST)
X-Received: by 2002:a05:6122:8707:b0:5f1:7a1e:4ea0 with SMTP id
 71dfb90a1353d-5f17a1e51bdmr339168e0c.20.1797002555876; Fri, 11 Dec 2026
 07:22:35 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203-fix-genpd-resume-power-on-v1-1-0ef791a73783@qq.com>
In-Reply-To: <20261203-fix-genpd-resume-power-on-v1-1-0ef791a73783@qq.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 16:22:23 +0100
X-Gm-Features: Aa3M54ocDX5uMiuK3SKZyYCE52bJg1trRh3GfbGcMRQsmo6TSwvyybhV8neqqMQ
Message-ID: <CAPx+jO-WFZtz1q670ub6X-RkSVyrdcn64qgtLcFhbLOnPSeMWw@mail.gmail.com>
Subject: Re: [PATCH] pmdomain: core: Propagate power-on errors during system resume
To: 1579567540@qq.com
Cc: Ulf Hansson <ulfh@kernel.org>, "Rafael J. Wysocki" <rjw@rjwysocki.net>,
        linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA2MSBTYWx0ZWRfX2NFlKZNiWHJq
 Fub1d0ts/RwG0R5OU/Bo2CfJ/eseEra+GlIeRX4Rn22CcinLuDT3BxsFQwW6peq3f75e7vmw6O8
 ZcEV5kkRet5vELjL0+BONjtfoRZq9A8=
X-Proofpoint-ORIG-GUID: qwvf07U8ZyKV7sbrPBPM6W99ezttsnPy
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA2MSBTYWx0ZWRfX4q3OXqk5SQAu
 XO6ZwGagrwzdCf47pIrc7fWkA2JS25YhvjMZi5mSsGHyzp2M5Gtt+QnH+EV8rvxZRvrnwEKOHgN
 XCMWEpXitncL80YONDCtC7E/HJnbDV4nuFImQfHcDqJtATwPZoO25WAjlNkF8JnJS7GgRIpMMA8
 RBQ4ZTZIV+2MyePcrLTyW59FQIbg8ItiRJc1YkWUwITPSeEfPKTuvdKeKXQrcqIKCcV8Mu104HB
 LU+6F2CO2OTXKA39EnziDTa+FUYg6//EBzS8XT1aLR0zpcfEKr8e8kgnjhdU6BRQgfl5QM3qTLv
 bw6HcfQJmynYXp6DLsLow50S8p9dq8krS+ni4/IW8wc9Yyp36EDRBQK6u1CDoERJYxoxuStFS7y
 8jvOSsnNJELCcIyi3c4bAnm5SwDqKwzBDuBs6UgafLbX0yuwwQFcw7PqFpQytliZERBie5zMk3l
 qAuEJAy9BgAF52+wRNg==
X-Proofpoint-GUID: qwvf07U8ZyKV7sbrPBPM6W99ezttsnPy
X-Authority-Analysis: v=2.4 cv=AOscPQt4 c=1 sm=1 tr=0 ts=6b1c153d cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=DJpcGTmdVt4CTyJn9g5Z:22 a=VwQbUJbxAAAA:8 a=dZbOZ2KzAAAA:8
 a=TGO0fDnR1mFVfxpfzlIA:9 a=QEXdDO2ut3YA:10 a=XD7yVLdPMpWraOa8Un9W:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 lowpriorityscore=0 malwarescore=0 adultscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110061

On Thu, Dec 3, 2026 at 11:09=E2=80=AFAM Cunhao Lu via B4 Relay
<devnull+1579567540.qq.com@kernel.org> wrote:
>
> From: Cunhao Lu <1579567540@qq.com>
>
> genpd_sync_power_on() ignores power-on errors and marks the domain on.
> Genpd can then attempt to power on a child after its parent fails and
> run device start and noirq resume callbacks with the domain off.
>
> Mark each domain on only after power-on succeeds and return the first
> error before either callback runs. On failure, drop the parent
> subdomain references acquired by the attempt and try to power off the
> parents already processed, in reverse order.
>
> Balance suspended_count even on failure so the next suspend waits for
> all devices to stop before powering off a shared domain. The void
> dev_pm_genpd_resume() path logs the domain name and errno.
>
> Fixes: 802d8b49a770 ("PM / Domains: Introduce simplified power on routine=
 for system resume")
> Cc: stable@vger.kernel.org
> Signed-off-by: Cunhao Lu <1579567540@qq.com>

No, I am not sure this is really worth it.

Skipping to call a driver's ->resume_noirq() callback() when the PM
domain didn't get powered on correctly at system resume, sounds like
it is prone to cause other problems.

Kind regards
Uffe

> ---
> I found this issue while testing RK3572 power domain support.
>
> genpd_sync_power_on() discards power-on errors and marks domains as
> on. Device start and noirq resume can then run with the domain off.
>
> This patch returns the power-on error to the PM core before either
> callback runs for the affected device, unwinds parent references and
> balances the suspend count. dev_pm_genpd_resume() logs the error.
>
> Validation:
>
> - Tested in QEMU with injected power-on errors. Before the fix, device
>   start and noirq resume ran after the errors. With the fix, the PM
>   core received the original errors and genpd skipped both callbacks
>   for the affected device. In a two-device test with a power-on failure,
>   the shared domain's suspend count returned to zero after resume. On
>   the next suspend, the domain powered off only after both devices
>   stopped.
>
> - Tested on OK3572-C by injecting NPU parent and child power-on
>   failures and a shift-ready timeout. Genpd returned the original
>   errors and skipped the NPU consumer's noirq resume callback.
> ---
>  drivers/pmdomain/core.c | 56 ++++++++++++++++++++++++++++++++++++++++---=
------
>  1 file changed, 46 insertions(+), 10 deletions(-)
>
> diff --git a/drivers/pmdomain/core.c b/drivers/pmdomain/core.c
> index 4e0a76f1f08f..00211ed76d4a 100644
> --- a/drivers/pmdomain/core.c
> +++ b/drivers/pmdomain/core.c
> @@ -1586,17 +1586,19 @@ static void genpd_sync_power_off(struct generic_p=
m_domain *genpd, bool use_lock,
>   * @use_lock: use the lock.
>   * @depth: nesting count for lockdep.
>   *
> - * This function is only called in "noirq" and "syscore" stages of syste=
m power
> - * transitions. The "noirq" callbacks may be executed asynchronously, th=
us in
> - * these cases the lock must be held.
> + * Noirq callers must hold the domain lock as callbacks may run asynchro=
nously.
> + * Also used in syscore, cpuidle and CPU hotplug paths.
> + *
> + * Return: 0 on success or the power-on error.
>   */
> -static void genpd_sync_power_on(struct generic_pm_domain *genpd, bool us=
e_lock,
> -                               unsigned int depth)
> +static int genpd_sync_power_on(struct generic_pm_domain *genpd,
> +                              bool use_lock, unsigned int depth)
>  {
>         struct gpd_link *link;
> +       int ret;
>
>         if (genpd_status_on_unlocked(genpd))
> -               return;
> +               return 0;
>
>         list_for_each_entry(link, &genpd->child_links, child_node) {
>                 genpd_sd_counter_inc(link->parent);
> @@ -1604,14 +1606,40 @@ static void genpd_sync_power_on(struct generic_pm=
_domain *genpd, bool use_lock,
>                 if (use_lock)
>                         genpd_lock_nested(link->parent, depth + 1);
>
> -               genpd_sync_power_on(link->parent, use_lock, depth + 1);
> +               ret =3D genpd_sync_power_on(link->parent, use_lock, depth=
 + 1);
>
>                 if (use_lock)
>                         genpd_unlock(link->parent);
> +
> +               if (ret) {
> +                       genpd_sd_counter_dec(link->parent);
> +                       goto err;
> +               }
>         }
>
> -       _genpd_power_on(genpd, false);
> +       ret =3D _genpd_power_on(genpd, false);
> +       if (ret)
> +               goto err;
> +
>         genpd->status =3D GENPD_STATE_ON;
> +
> +       return 0;
> +
> + err:
> +       list_for_each_entry_continue_reverse(link,
> +                                            &genpd->child_links,
> +                                            child_node) {
> +               genpd_sd_counter_dec(link->parent);
> +
> +               if (use_lock)
> +                       genpd_lock_nested(link->parent, depth + 1);
> +
> +               genpd_sync_power_off(link->parent, use_lock, depth + 1);
> +               if (use_lock)
> +                       genpd_unlock(link->parent);
> +       }
> +
> +       return ret;
>  }
>
>  /**
> @@ -1737,10 +1765,13 @@ static int genpd_finish_resume(struct device *dev=
,
>                 return resume_noirq(dev);
>
>         genpd_lock(genpd);
> -       genpd_sync_power_on(genpd, true, 0);
> +       ret =3D genpd_sync_power_on(genpd, true, 0);
>         genpd->suspended_count--;
>         genpd_unlock(genpd);
>
> +       if (ret)
> +               return ret;
> +
>         if (genpd->dev_ops.stop && genpd->dev_ops.start &&
>             !pm_runtime_status_suspended(dev)) {
>                 ret =3D genpd_start_dev(genpd, dev);
> @@ -1861,6 +1892,7 @@ static void genpd_switch_state(struct device *dev, =
bool suspend)
>  {
>         struct generic_pm_domain *genpd;
>         bool use_lock;
> +       int ret;
>
>         genpd =3D dev_to_genpd_safe(dev);
>         if (!genpd)
> @@ -1875,7 +1907,11 @@ static void genpd_switch_state(struct device *dev,=
 bool suspend)
>                 genpd->suspended_count++;
>                 genpd_sync_power_off(genpd, use_lock, 0);
>         } else {
> -               genpd_sync_power_on(genpd, use_lock, 0);
> +               ret =3D genpd_sync_power_on(genpd, use_lock, 0);
> +               if (ret)
> +                       pr_err("Failed to resume PM domain %s: %d\n",
> +                              genpd->name, ret);
> +
>                 genpd->suspended_count--;
>         }
>
>
> ---
> base-commit: f38b782ce0702cd07438e982ee42e1f9427d8946
> change-id: 20261203-fix-genpd-resume-power-on-c78e4b4044df
>
> Best regards,
> --
> Cunhao Lu <1579567540@qq.com>
>
>
