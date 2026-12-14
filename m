Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797265084;
	b=maT026s3EEePai+DCdILBmOgrcUzjiN3tUHBzdhuURvguR4CYJg9UsYjsPEpo9Rl3XS8
	 2HqmDPUWbFwx6cgDLEBoDQYIvNXq4lPDb+AYowp4vC/btK9P/qyTPAjN5qmEqRIH/Mxsv
	 mRzrDEyBAXkf15SB1uFvMNT6u/N4LE2DnytLAWgpRobWiW62oh02O52zVCBnm1I1j7X/+
	 nv0V74SRLH/ZmXnumCkVzRb1QeA9Qo3GGpMkzxALygFHIHcuznVnBWFn27XUbaFWAzgi9
	 BkrbypDKZ9NQEU9TUhOQdm/PY1uQqRHCkS4/cWwGiDShDS9EwHiu3P1iUtagTEXsnww==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797265084;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=5VyDI1TtjPNCTJBejdT3lLv0Hvzn/Zw+a+EPHhzHPWY=;
	b=mxv2E793DX59NCN2J/j8pcAPuY+l7AClia+9gUbYfQ6hNJx1N0vgyETrbX7T6Vlksgwg
	 mbaxpPsYNaSmcdwLYMqQR9B9kD+RheAKg4jw60w9MG797SA15UrnzCMhMDKxnjPrU2biw
	 riwQl2fEhqKx2rq6aAMFFu4PxmAXXrWag7yYqNx4KlZjlrbgYUFoA7fWMK71wM8C5KsU9
	 ErY7amae9FNd1pzo9JETXMCcogQC3rwFrLBjW9ISfrW2VCkhmQQIAGQWGFCTpULech5De
	 0K/bL93OqfjK03Gy4dJbma+Vf8+LOv8R6RbSQUgMdTnaF3nh1kYdrqo/xY4BxdrPcpg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nwGlb8SU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YPWBiURB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C24FA606A329
	for <linux-pm@vger.kernel.org>; Mon, 14 Dec 2026 16:18:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C24FA606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nwGlb8SU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YPWBiURB
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEGB4Q82633102
	for <linux-pm@vger.kernel.org>; Mon, 14 Dec 2026 16:18:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	5VyDI1TtjPNCTJBejdT3lLv0Hvzn/Zw+a+EPHhzHPWY=; b=nwGlb8SUCKX1IyXW
	ok9Fp+m2l+wT4bLGeyaWligyBC1ngPBdOSBN9G6dT5FDyWxIw8Y/DgBZSXHKoUcG
	gLxcEO0mQnuxWNNSrioH6p4z5m3HpWCfkZzRWHtGo1OIE/9RNiRTlWtRY35il6JE
	Bk4Q5Y6DLytUUB6utQDV3sD3i6VW5z0jvtLlJOHdjgz1olpU71Ott05bvMsJhP5d
	iT4czhee+45E6qdnQqSr4HPeoqgRmRWncDyT+mqd5zOiZucFQAjNOh3yLdGvnq6O
	S0HoMAiA09s+AT16bSOYUrtCozBwHajLYP4SsA7uZYx9Z3yyeGknIa/6eFsRFs95
	ojOz5w==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjdnu9pj8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Mon, 14 Dec 2026 16:18:02 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f398eed127so44761365ad.1
        for <linux-pm@vger.kernel.org>; Mon, 14 Dec 2026 08:18:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797265082; cv=none;
        d=google.com; s=arc-20260327;
        b=TS/J7jfIsDOeBDm0Mv/BfB2vNmnVKlf9JGSltSxihRwBldtp/QY9Ilc02EopKv4jin
         F5Ua1naiqQJ9rLAkcd+xP0MxWwvhJ40d2psqg85dnHcnV1VNDJYyoYuU5099uQFAGSey
         LGr99thdBVPfvMEaRFmNtZA3FeTAc8kw0DpV7Nj9n2ML7ymhLFGu4n45bbN5WR2HgtQ0
         m5/Z1LKiM5UVKDz3Cbpf7QPukK6UCQyDu8snRH1YG4wUvnGvhtl37dls/yDZyqkDFtOj
         n4jE3pKzXyM6YZjmqERNA6Tp7nGDeoX1+t2hgLYUbdOO7vxbmkNls0ymViLpGUJduGbo
         6LAA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=5VyDI1TtjPNCTJBejdT3lLv0Hvzn/Zw+a+EPHhzHPWY=;
        fh=w97/RWGECDxLaMFDGWCg4x1YiJJyuUuBmW0Q/E7fIPA=;
        b=N+nPuguzVuXR6kaBlNXpSnP4kJi9/CH8JwWqZitY5QwYJYEIbqRfjftg17uDmNA/0f
         XqRr3Isbok3niX/a9Uy9/Dk9gghCe4QhdL3TGqOqcVCndT895mN6c49T2L6nPySC0fb7
         rX0pOjAJ+OzzQQoE720aQfkuOH/+6pjwxizTbQCVbh97dVlkX9nbdMl2V3t8ZlkTupiO
         xPqMii+jGM80Hm4HS7cts9HcP/2xTRxCR/FlnD7G85wqohuu4/KykTF/3WpoA9DVw3Js
         TvWtg6dC8areDrUqPkqtv+bkNKrRmMuLr/XWuN6P5dSCEEguEY2uNbZGLFFMUhx4rvNa
         Uy1Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797265082; x=1797869882; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5VyDI1TtjPNCTJBejdT3lLv0Hvzn/Zw+a+EPHhzHPWY=;
        b=YPWBiURBpuD7lVdtqoAYpFew1fFFdqDvOmYPMeSO+LsybsYqONqgX2g4Pg+8Bp6QOj
         17Q/8A6aBRfMN6cKbizCbi/KDLcLMOAe2Co8UQNATSr1dvi6m1/IFobixemimAwAgtTK
         kIfw+IakNu3OfTYhPDuiJw/p6m+MFZiFk/gEx/GtiC1UslQrExISZrDWAKAroRjxaAp9
         5EIhXnfunAG2NjZGrm8pn2ibMaPuz4/N5sGkEi6pfqJKEgfzpfZzs2/j2jOW+T7oMw1n
         bfqb0kdNeVFvy4vKQqGbKQah2FBP3F6c5KO97wuSO+7uzHmPffocPq3Bwdy4YIE23Ww8
         0UCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797265082; x=1797869882;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5VyDI1TtjPNCTJBejdT3lLv0Hvzn/Zw+a+EPHhzHPWY=;
        b=kGSTb4BPMpaO5GMZBL1854xT4wzd647DOuG4cuI57nvebMdOSyi/eilAamqvC8rEON
         8IVbvLbfO47jJBdk3wyhLB4k371hAjo4YTASDe5fNN7lJBuhn+PS6EmmjvD7lPaJ0Bit
         QUT2rri7vP7ShR9T1HLSQOm9bDCMvqGjeRm0dGQ25WUVJDD3FtRcobxGzxx/0Mfi5VE6
         +3DQTsCntKGeP+dLZU/rCjdv1e/E2TrejOL+kLcXcyvezRLeCaVn6uRPuNop1EDzKHbK
         41h///vW8lyT8R7KdZKbh2q8h2Hw88vBDraH4tJoFCetyd/h1W24qk7g2jerdxdY2PAT
         xgug==
X-Forwarded-Encrypted: i=1; AL+hErEcWPFupE9QAkIkd4Ss6ojlaj0j4nXHxH0dWW5uGhVoRn6KmziibUSGj0XNqqRrYxhwGiiCjxEN9Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uH+5u/6j1AzPt9Xe7Esz/XrqdHh7rm/dN63po1+4uNrjnhFKAlZ
	r6VHYUON0VsjqN5CrLMAEjUCnE144fKbZM3UczphvRw91kAtNjp4AMfmgkkidcYiWwKyr5b8y6f
	a1Y+2n2NRq1nOePzNanMb79j69ixFkS79vAxYu8kML+pZ7lrQua/plB7GKv0plYksGUUiQfzLzf
	LamEKZWD4PENkYPQwi8+EqgujAFJzsBh0q40Mj
X-Gm-Gg: AZFdTZfyttmSiqaSPjEagYj77+WMU4O3eJUW8BkNXkpR/H4Iy+YPwVRowCohSTKLLWU
	LPNXdRGokttBh/EaptZ1e0G9aZmDlVQBTkXsI8Oekjn3Eiy7C13MTJU/1WKXOLBTe6J0Dhb8NJq
	rP33av5kgc7VOcIFIgglV+BOF4UChb0Egr7Ry9HFmkcCnmHL1LNfrpcnHrbWizCxtJeOB+
X-Received: by 2002:a17:903:2a85:b0:2f0:3d60:9165 with SMTP id d9443c01a7336-2f4a9295dc2mr54966745ad.11.1797265081723;
        Mon, 14 Dec 2026 08:18:01 -0800 (PST)
X-Received: by 2002:a17:903:2a85:b0:2f0:3d60:9165 with SMTP id
 d9443c01a7336-2f4a9295dc2mr54966345ad.11.1797265081177; Mon, 14 Dec 2026
 08:18:01 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127064922.13791-1-adrian.hunter@intel.com>
In-Reply-To: <20261127064922.13791-1-adrian.hunter@intel.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 17:17:48 +0100
X-Gm-Features: Aa3M54qc8iQgNDJ4wI9hLgbgqpKFpf1ub-O9fTneRp6auorm6EKj46j0TiSpoq0
Message-ID: <CAPx+jO_3HcGBE3yo-b+v0VEuxhbsjLby+63kec0PP4_u8OG3uQ@mail.gmail.com>
Subject: Re: [PATCH] misc: rtsx: Avoid wakeup events from runtime resume
 during system sleep
To: Adrian Hunter <adrian.hunter@intel.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Arnd Bergmann <arnd@arndb.de>, "Rafael J. Wysocki" <rafael@kernel.org>,
        Ulf Hansson <ulfh@kernel.org>, Ricky Wu <ricky_wu@realtek.com>,
        Tabby Kitten <nyanpasu256@gmail.com>,
        WisdomWebMan <wisdomwebman@proton.me>, linux-pm@vger.kernel.org,
        linux-mmc@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2NCBTYWx0ZWRfX0AL1o+HI3tOy
 /H+EINiMac1KGlB8JYcI/wiwTin+gGyG0uvNuTSrs5KoPSlouCqlAgCtazYljibYkXxEjjZh7zB
 I15JcWiwuyaapqVqFV4jExPgWJJ6ysNVvFEwiai1reYuYLRl2YoMF5F6DySGVuaBd3lsMj7RxB9
 s/SX8GRWxjtUXWfcJoQNTiBRalu9GvGLY/q9p/6Te7fYSy/g5mKCKIHxoT8VeFr3126ZKkwQlr9
 1RHm2WHyQqaFbfhmH8cU465fZ5WNCQFzOAt7w2R94T/JWLOIlHp+FW5TOyo0RwvAdsyrdEsHUK9
 4b7+7DIP0uer0x3M62Ft/6jrDm3rZhkyvwn5QGcfsSgF6l1oYnvoG6+8jnxHmEvmsEQ5cyw56lj
 qKu50MtPi+t0dUn7F/SuglOGxFFlD9sf3BdTD/K4eFjeploZM2/bBtMRB4pK/BUva5YB3mkbilw
 jF9qk5OmX4jHA9YV36Q==
X-Authority-Analysis: v=2.4 cv=KqzYSmWN c=1 sm=1 tr=0 ts=6b2016ba cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_glEPmIy2e8OvE2BGh3C:22 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=QyXUC8HyAAAA:8
 a=TQq2v7nJ3NfRvdH9kG0A:9 a=QEXdDO2ut3YA:10 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-ORIG-GUID: ieYE4SMjqwpi9MpGQln6gFhdLK5t8aQR
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2NCBTYWx0ZWRfXxvn3pW7b+82T
 aEnvYV8qtMnCjzJ7O54PJKJViSKfRrkjQff+WporaVe8UXNKGzQQFBeJy6mFITH5a6p5pjvaiaa
 l5ztTCc5bsV2wbKUq7yicRC1oqVj1H4=
X-Proofpoint-GUID: ieYE4SMjqwpi9MpGQln6gFhdLK5t8aQR
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 phishscore=0 impostorscore=0 priorityscore=1501
 bulkscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140064

On Fri, Nov 27, 2026 at 7:49=E2=80=AFAM Adrian Hunter <adrian.hunter@intel.=
com> wrote:
>
> Userspace such as KDE Plasma writes /sys/power/wakeup_count before
> entering system sleep, so that the kernel aborts the transition if a
> wakeup event is reported.  On machines with a Realtek PCIe card reader,
> suspend then fails:
>
>   PM: Wakeup pending, aborting suspend
>   PM: active wakeup source: mmc0
>
> During a system sleep transition, the card reader gets runtime resumed,
> for example by mmc_claim_host() in mmc_queue_suspend(), or by
> pci_pm_suspend() and pci_pm_freeze().  rtsx_pci_runtime_resume() then
> calls the SD slot card_event() callback, which calls mmc_detect_change(),
> which reports a wakeup event that aborts the transition.  Plasma writes
> wakeup_count before hibernation too, so hibernation is affected as well.
>
> The rescan is not needed then, because the mmc host class .complete()
> callback always triggers a rescan at the end of the transition,
> including when it is aborted.
>
> Skip card_event() while dev->power.is_prepared is set.  The PM core sets
> it after the PCI device is prepared and clears it before the device is
> completed.  The PCI device is prepared before, and completed after, its
> mmc host descendant, so every skipped card_event() is followed by that
> rescan.
>
> Fixes: 5b4258f6721f ("misc: rtsx: rts5249 support runtime PM")
> Reported-by: Tabby Kitten <nyanpasu256@gmail.com>
> Closes: https://lore.kernel.org/linux-mmc/a242799a-d427-48e1-85ef-923f34d=
f843a@gmail.com/
> Reported-by: WisdomWebMan <wisdomwebman@proton.me>
> Closes: https://lore.kernel.org/linux-mmc/MiymQuzpi87stsM7XA5bfyMV6n_W41w=
Nq15OMA_RnicheHtlyXzpdRw6_hg8wwrkFdSclRgrh6ZqKLg1xpBSUA7cBxO6sX0eIPHg3Mx2tw=
0=3D@proton.me/
> Cc: stable@vger.kernel.org
> Signed-off-by: Adrian Hunter <adrian.hunter@intel.com>

Greg, I decided to pick this up my mmc tree, please let me know if you
have any concerns with this.

So, applied for next, thanks!

Adrian, perhaps we should add a common helper function that returns
the value of dev->power.is_prepared, as ideally drivers shouldn't
access these members directly. Anyway, others are already doing it
like this, so we can consider making that change on top.

Kind regards
Uffe



> ---
>
>
>         Note, this patch has not been tested at all, however WisdomWebMan
>         offered to do testing.
>
>
>  drivers/misc/cardreader/rtsx_pcr.c | 8 +++++++-
>  1 file changed, 7 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/misc/cardreader/rtsx_pcr.c b/drivers/misc/cardreader=
/rtsx_pcr.c
> index c6e602523538..4b9585c961df 100644
> --- a/drivers/misc/cardreader/rtsx_pcr.c
> +++ b/drivers/misc/cardreader/rtsx_pcr.c
> @@ -1800,7 +1800,13 @@ static int rtsx_pci_runtime_resume(struct device *=
device)
>
>         rtsx_pci_init_hw(pcr);
>
> -       if (pcr->slots[RTSX_SD_CARD].p_dev !=3D NULL) {
> +       /*
> +        * card_event() triggers a rescan to catch card changes made whil=
e
> +        * runtime suspended, but mmc_detect_change() reports a wakeup ev=
ent
> +        * that can abort a system sleep transition. Skip it then: the mm=
c host
> +        * class .complete() callback rescans anyway.
> +        */
> +       if (pcr->slots[RTSX_SD_CARD].p_dev !=3D NULL && !device->power.is=
_prepared) {
>                 pcr->slots[RTSX_SD_CARD].card_event(
>                                 pcr->slots[RTSX_SD_CARD].p_dev);
>         }
> --
> 2.53.0
>
