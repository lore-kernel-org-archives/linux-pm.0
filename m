Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796751807;
	b=01kpQiq3gUwZVvL9eFY3ZHE1vgMyhzoQxxddxrticbR/GF8usdj2xGBQtkSD/Bfl94Ki
	 r6YAwAslySw9ERJuoRg75d5tMjYbdnh5nvYx9qxkqd39qcQQVe0dxqkQKolBzGNlR9Xuw
	 7jQbAAorHyDQrfg1KjX32yKCVbWHH9lQDrZfJjpnmtNgWlvuRKt1/ic3NIbhKkfWmECnE
	 UeuhW0svhTGuO1Y1MWnjwzU3GFvk8Y6dGNFY4adMDAPA4blWGBCZvVoKBLMTGGYCCzGEr
	 GWT/DwEplbnGPoyzswaue/5mxcl/wRWMVsSnJl/K0OLZLDWTJQUscoF5sDUw+AfSEhA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796751807;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=/BUupk/8+zwa/EiPZeY01pIbbq3++0wj5vJV5Op9fGg=;
	b=B2UQQlDLGfjhWzYEyDdj45IHf4eAseKXGtn9hKfS+y2co3T9ofBFIPqqYp1upTY/7Gq0
	 bzIahZL1Nl9gkpr/GPCEss76HPyJd6t/1l/VnmCYlRrovkNP1xOYqjWsPlq9kKeKEasgS
	 Xq3gjoiYARhU9PXcWUCqBNG/eAeiG2KIy0VxHijGbmCeNhmBQXKsef5mPM2GiVYkNJC7e
	 VcpIVQSmuXLpRUKnGWnDpGwTYYB5s22Xvxry36jawcCb1gWDCYOWKg3aKKukiT4OgcWhS
	 aKx17NeKS67KX9knhuEKwg25362qGgVzD11oc8WRsTds9X2FlVM/i9WPH9y3ZPcSy3Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JIwJJOTq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hOVrRxPI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE6F1606A333
	for <linux-pm@vger.kernel.org>; Tue,  8 Dec 2026 17:43:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE6F1606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JIwJJOTq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hOVrRxPI
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8HLn4j791793
	for <linux-pm@vger.kernel.org>; Tue, 8 Dec 2026 17:43:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/BUupk/8+zwa/EiPZeY01pIbbq3++0wj5vJV5Op9fGg=; b=JIwJJOTqh8F6Zz/V
	kGpiGoW28vyIoYRKEZmd7iAvXOo5esVvWn3nRb12xNTMyqBX30QVmzeqI4skpGoJ
	JmT4SmF9/bg7TS+UghzJtwXd3C5OR1g8EWim0mA0k5tgN5pxq7+3D20tUSdaw3lL
	21vQUFCbswXm6JFLE3xedXibTL6PrqqDBELwEPQ8bi+9qum9T37BG/MLZCbM5NND
	IB3DcBqkrZqhWegrYiHRnxZL3b9Oz1F28uROX0uP/6+J6g5BrfW03q5LZwbdsfAf
	ti2B3XV4PVf8aUsri4CYCzvGZjnnvOz1T4f5Frf8nITtVwq9hQAD/S/8TkAfwSeW
	Md+0tQ==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jekav91ac-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Tue, 08 Dec 2026 17:43:25 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b40b011aa4so97443a91.0
        for <linux-pm@vger.kernel.org>; Tue, 08 Dec 2026 09:43:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796751804; cv=none;
        d=google.com; s=arc-20260327;
        b=Dc8S4A/+WFHTiFegdB5iHXOKicOhHCm7seotW4vuuxFwzGifTNMGZh4P+mc/zRkXkI
         GwLt2rZT2xjMe5XuGTemtwwNixaKGEvqW2v03MnfZLtk3EXohvoVz1J5Brps/B8NAH71
         Z7i5XteNdtoT8EVqpry+gtj30iIaZtI9bfz3+HpW/GwG6OtD3JiEo6GRdjZ69AT75FJL
         ZZ8QXiETGe+JQukgVmKSnKw08NSzcuWuTuF1tYJsLq303CGoHdahp149DgYBQ8MD//yf
         UxkO/swQakn8EKoEuaeGCeDVuAEaqNLBK8Tat2NfFaWQ+pQ+PIbGI60jH/0gNcOfrQqm
         XHVQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=/BUupk/8+zwa/EiPZeY01pIbbq3++0wj5vJV5Op9fGg=;
        fh=jniPl0gyBYITQT99bIa4/VMI3lUiiwHuIfcC0RMbm0A=;
        b=fVn7XF5gf1InvGIf1YmvukeDngeVhb5gFH+SC/psF6pJVlx4Fy3f98+22h/4Mbipbv
         7jPcBxkhKwx6WYedYa9JImMhVZcr6K1a3FGalY/ZVT8PoLYWbjABiAJGtE/kR9fNgTtt
         nUJ6xVt2EHuAMwXQF1hK2zfknKYeO0/U93+dJlmJiqPc0DNMntrM7VHuAtN/6O9aBeBE
         FLc0FVxNY+AHrmRMeToXFb4m0AtT+2AwwpqsyrkhocBj7gaA5VMcjZempALU2rJYIjgl
         EUqghgyHDQz0bM/VVPVRwA4xZYFPuXs3hBJTJFTBBFQvBwEHUmoEQHA3//MKXiQJKvS3
         kyCg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796751804; x=1797356604; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/BUupk/8+zwa/EiPZeY01pIbbq3++0wj5vJV5Op9fGg=;
        b=hOVrRxPISkLjtNAR7bGHXBmV9MklZIRYNZcsu82YPkuND4V+4E2bMJe6OdyWoU5KiD
         6Kfn9qFtMWO59fhHAcz0liKuMEtXqUF+hvBNKRgo+jadyABMPduWyciwNV8x+gFYRxyx
         1O6MPhPgb2HwAPSvXjAFdzmxn7AVeCVohJgkNnMHIyQuco/s/Uxun9moUC+BBFyqZBz3
         oM/FZyOTF7Y4gbkynPE4w/6idNYu3T+KGDQv0lf3XwAne+G1q06DeQ7rjyvoDrWOjIco
         yPHzDQ88lkeFAcQV6KYySFgMHVBZQaLusdrsS74QrGt8piELeEPhlENHwg34ts92Rye2
         J0ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796751804; x=1797356604;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/BUupk/8+zwa/EiPZeY01pIbbq3++0wj5vJV5Op9fGg=;
        b=B42NVKggAevyA/qyJpAP6u8IhWSWknKdUN9cbwtpvwIbkrYLUJSSY5WlZSGmOnMExR
         o0xaE3zZph6Pq8DusFGMaRVWQnLciUMIVSH1YzW7M3n7GctJNMzDar8yhvkYwHl6OXFO
         WB7fZMigWiPWXgri0qnZzVaprRZnwcwqgcg0PfMTbipOL5MsHPl4ZEAB83yNwMT23VjW
         SJ5/+qAIzxdqWGk7WRj7YhZFtJxZ7z0voaI0gpFsuG8LSZoCaCzcvJkwOQ4V5BO6WM52
         p5WKz82aOwh4uku0frK+cC1M5UyRezgSo9kc5NPzJ+F7Ipl1Zl4Kp+qjqYj44NSyXMH4
         vsWw==
X-Forwarded-Encrypted: i=1; AL+hErF2aoUb/p9ugX/CpdiuOBiryQM3JyRUTXUzGslI9QARjLE38oDvp0rRFdBxOLuffB72L0rgJMMu6A==@vger.kernel.org
X-Gm-Message-State: AB4q+uGRGpJ7ZB2Wfdf7E9xJQpbkZOlfP3aOonOZF7HIgdlxIdYfl1a6
	iKzAuqP/mdYSoH+7tG8ms4dwKc1cPzDmoxM3uvwaQrL4dzNeIfXDw5yJlNKcz81es9dNHfspl8a
	qdBEzG3KDJMKYvmhE8OJQlX8vtVPaK3ZcbxF1ht9T2SKA4wDxRw2j10EMYc4zP15vzxn2CfFKnS
	LVmeghBtbcIYME0CpBPC1dJir/3BT1AHCD7DXAvNvSG/DlFFs=
X-Gm-Gg: AZFdTZc+0P/CBX6OKHtkBBLu+aYENCnAqDSV+BUusgB/NTEJmqn/jAmTWmeKrIsk69D
	c2qNppDX84Pe/j9NjzDbBfhQeKeCCm2a2NqhYMfxH/lX5RWgWwHEgnxDxycTVrtbuEiqoauPpuQ
	8TYNoEy82po9IJDGWVqaWh3FBsdZnY8Z7ZtCAdf+vwiIShPfwY95tvFcgZCQ==
X-Received: by 2002:a17:90b:448c:b0:3b1:96fe:f5d2 with SMTP id 98e67ed59e1d1-3b86f527300mr299719a91.65.1796751804064;
        Tue, 08 Dec 2026 09:43:24 -0800 (PST)
X-Received: by 2002:a17:90b:448c:b0:3b1:96fe:f5d2 with SMTP id
 98e67ed59e1d1-3b86f527300mr299695a91.65.1796751803529; Tue, 08 Dec 2026
 09:43:23 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203165132.455351-1-ulf.hansson@oss.qualcomm.com> <CACRMN=dfhsRqcyxgpHNr6ftS_-qRjE2=hWg0LU1AhotAUnktXg@mail.gmail.com>
In-Reply-To: <CACRMN=dfhsRqcyxgpHNr6ftS_-qRjE2=hWg0LU1AhotAUnktXg@mail.gmail.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 18:43:12 +0100
X-Gm-Features: Aa3M54oJ0wMzpA-B0hYC5WgDTxtnTmaHx_-ZNgCr4r6u-TLGS7a7W5dW15LN4eE
Message-ID: <CAPx+jO_ktCEunQsBNjMxEm17Up+upt983Fi-rgn+xQDL4afkag@mail.gmail.com>
Subject: Re: [PATCH v2] driver core: Fix potential use-after-free for devs in
 deferred_sync list
To: Saravana Kannan <saravanak@kernel.org>
Cc: Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
        "Rafael J . Wysocki" <rafael@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        driver-core@lists.linux.dev, linux-pm@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA2MyBTYWx0ZWRfX8lbgCD9jampV
 PTAil3+7kck9fNm3jXV/eSPaCW/LL0N9My0eUhYjZiJ3vu/ktuB/7x0t9qWrj6fRbLTgAF71ebd
 PdEPb2NlJ2oz4ujTclJoOa445w3Brl2d57a7fKIALXMyogZkTRJrnsFIx4Dwbn4T8MAelun2VUD
 NRe3DSYLU73LwBPb2Md/mf3JfNjxVh4pRJz5x13RTZeU6xhtaJoROXwdlz44hvDBwe7v50G4MAD
 AsbBqJhvjlksTwkQBXPZWiKudEHBItZk7EBDV1hYZP8mz2ImqC2wmIJP6zUwCJCd46kYo0QysZz
 +O3Bb5+S8CL5IwIyPBMK9/uNNy8M7I9CRefT+QCOn0M3xt6MNa4w3kEbfB++RaHCPnR7sYWqzvh
 BG5DuI8aobUfZhKw9F0o7hBu5uVjrLY9WAYzKI2gh2t70Ap6qaavnd9mSh0UJ3ZBmrG8EFPE+UP
 W63kk8kQHkHAV16IlHQ==
X-Authority-Analysis: v=2.4 cv=YIMKWhGx c=1 sm=1 tr=0 ts=6b1841bd cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=3WHJM1ZQz_JShphwDgj5:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=fU2uJDA1RCCsL1ONBLcA:9 a=QEXdDO2ut3YA:10 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-GUID: HkC9x0jwzhuWlULMNlwMZpdX87I-YzFV
X-Proofpoint-ORIG-GUID: HkC9x0jwzhuWlULMNlwMZpdX87I-YzFV
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA2MyBTYWx0ZWRfX0KVL/PdIDkTh
 Stq8JsbaROEpM1pfeqb085BwxoLd30R6+MJmqKo9/nw8Z3XWOhfetYmWTbCDXxtgGXZZMm0EtFV
 s9gsX1LuFsYw+MJ5jqKFDKK2AkV0tnQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_02,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 impostorscore=0 phishscore=0 suspectscore=0
 bulkscore=0 adultscore=0 priorityscore=1501 spamscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080063

On Fri, Dec 4, 2026 at 8:46=E2=80=AFAM Saravana Kannan <saravanak@kernel.or=
g> wrote:
>
> On Thu, Dec 3, 2026 at 8:51=E2=80=AFAM Ulf Hansson <ulf.hansson@oss.qualc=
omm.com> wrote:
> >
> > In case sync_state has been temporarily paused, a supplier device may b=
e put
> > on the deferred_sync list to be handled when sync_state is resumed. The
> > device could be removed before that happens, which would lead to a
> > use-after-free.
> >
> > Fix this by holding a reference to the device while it's on deferred_sy=
nc
> > list. Let's drop the reference when it's removed from the list in
> > device_links_supplier_sync_state_resume() or from
> > device_links_driver_cleanup().
> >
> > Now as dev->links.defer_sync is shared between deferred_sync and the
> > transient lists used to call sync_state, the two cases can't easily be
> > distinguished when deciding who owns the reference for the device. Let'=
s
> > therefore add a separate list node, links.sync_list, for the transient
> > lists, so each node and its reference have a single owner.
> >
> > Note that, the put_device() calls are done outside device_links_lock to
> > prevent a potential deadlock, in case it triggers the release path to r=
un
> > for the device.
> >
> > Fixes: fc5a251d0fd7 ("driver core: Add sync_state driver/bus callback")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
> > ---
> >
> > Changes in v2:
> >         - Move the calls to put_device() outside of device_links_lock. =
Sashiko.
>
> Can't we just delete the device from the deferred_sync list in
> device_del()? Wouldn't that be a much simpler change?
>
> -Saravana

Thanks for the suggestion, let me have another closer look in this
regard to see if I can simplify things.

I think there are some related problems with the transient sync_list
as well, but in those cases I am more concerned about leaking device
references instead of use-after-free.

Kind regards
Uffe

>
> >
> > ---
> >  drivers/base/core.c    | 44 ++++++++++++++++++++++++++++--------------
> >  include/linux/device.h |  2 ++
> >  2 files changed, 31 insertions(+), 15 deletions(-)
> >
> > diff --git a/drivers/base/core.c b/drivers/base/core.c
> > index 44f79f427b6b..1c394714d6b1 100644
> > --- a/drivers/base/core.c
> > +++ b/drivers/base/core.c
> > @@ -1219,11 +1219,11 @@ static void __device_links_queue_sync_state(str=
uct device *dev,
> >          */
> >         dev_set_state_synced(dev);
> >
> > -       if (WARN_ON(!list_empty(&dev->links.defer_sync)))
> > +       if (WARN_ON(!list_empty(&dev->links.sync_list)))
> >                 return;
> >
> >         get_device(dev);
> > -       list_add_tail(&dev->links.defer_sync, list);
> > +       list_add_tail(&dev->links.sync_list, list);
> >  }
> >
> >  /**
> > @@ -1241,8 +1241,8 @@ static void device_links_flush_sync_list(struct l=
ist_head *list,
> >  {
> >         struct device *dev, *tmp;
> >
> > -       list_for_each_entry_safe(dev, tmp, list, links.defer_sync) {
> > -               list_del_init(&dev->links.defer_sync);
> > +       list_for_each_entry_safe(dev, tmp, list, links.sync_list) {
> > +               list_del_init(&dev->links.sync_list);
> >
> >                 if (dev !=3D dont_lock_dev)
> >                         device_lock(dev);
> > @@ -1265,7 +1265,7 @@ void device_links_supplier_sync_state_pause(void)
> >
> >  void device_links_supplier_sync_state_resume(void)
> >  {
> > -       struct device *dev, *tmp;
> > +       struct device *dev;
> >         LIST_HEAD(sync_list);
> >
> >         device_links_write_lock();
> > @@ -1274,16 +1274,20 @@ void device_links_supplier_sync_state_resume(vo=
id)
> >                 goto out;
> >         }
> >         defer_sync_state_count--;
> > -       if (defer_sync_state_count)
> > -               goto out;
> >
> > -       list_for_each_entry_safe(dev, tmp, &deferred_sync, links.defer_=
sync) {
> > -               /*
> > -                * Delete from deferred_sync list before queuing it to
> > -                * sync_list because defer_sync is used for both lists.
> > -                */
> > +        /* Stop if sync_state got paused while unlocked. */
> > +       while (!defer_sync_state_count) {
> > +               dev =3D list_first_entry_or_null(&deferred_sync, struct=
 device,
> > +                                              links.defer_sync);
> > +               if (!dev)
> > +                       break;
> > +
> >                 list_del_init(&dev->links.defer_sync);
> >                 __device_links_queue_sync_state(dev, &sync_list);
> > +
> > +               device_links_write_unlock();
> > +               put_device(dev);
> > +               device_links_write_lock();
> >         }
> >  out:
> >         device_links_write_unlock();
> > @@ -1300,8 +1304,10 @@ late_initcall(sync_state_resume_initcall);
> >
> >  static void __device_links_supplier_defer_sync(struct device *sup)
> >  {
> > -       if (list_empty(&sup->links.defer_sync) && dev_has_sync_state(su=
p))
> > +       if (list_empty(&sup->links.defer_sync) && dev_has_sync_state(su=
p)) {
> > +               get_device(sup);
> >                 list_add_tail(&sup->links.defer_sync, &deferred_sync);
> > +       }
> >  }
> >
> >  static void device_link_drop_managed(struct device_link *link)
> > @@ -1565,6 +1571,7 @@ void device_links_no_driver(struct device *dev)
> >  void device_links_driver_cleanup(struct device *dev)
> >  {
> >         struct device_link *link, *ln;
> > +       bool put =3D false;
> >
> >         device_links_write_lock();
> >
> > @@ -1587,10 +1594,16 @@ void device_links_driver_cleanup(struct device =
*dev)
> >                 WRITE_ONCE(link->status, DL_STATE_DORMANT);
> >         }
> >
> > -       list_del_init(&dev->links.defer_sync);
> > +       if (!list_empty(&dev->links.defer_sync)) {
> > +               list_del_init(&dev->links.defer_sync);
> > +               put =3D true;
> > +       }
> >         __device_links_no_driver(dev);
> >
> >         device_links_write_unlock();
> > +
> > +       if (put)
> > +               put_device(dev);
> >  }
> >
> >  /**
> > @@ -1867,7 +1880,7 @@ static int fw_devlink_dev_sync_state(struct devic=
e *dev, void *data)
> >         dev_warn(sup, "Timed out. Forcing sync_state()\n");
> >         dev_set_state_synced(sup);
> >         get_device(sup);
> > -       list_add_tail(&sup->links.defer_sync, data);
> > +       list_add_tail(&sup->links.sync_list, data);
> >
> >         return 0;
> >  }
> > @@ -3249,6 +3262,7 @@ void device_initialize(struct device *dev)
> >         INIT_LIST_HEAD(&dev->links.consumers);
> >         INIT_LIST_HEAD(&dev->links.suppliers);
> >         INIT_LIST_HEAD(&dev->links.defer_sync);
> > +       INIT_LIST_HEAD(&dev->links.sync_list);
> >         dev->links.status =3D DL_DEV_NO_DRIVER;
> >         dev_assign_dma_coherent(dev, dma_default_coherent);
> >         swiotlb_dev_init(dev);
> > diff --git a/include/linux/device.h b/include/linux/device.h
> > index 6b082c638d45..ba6879502b60 100644
> > --- a/include/linux/device.h
> > +++ b/include/linux/device.h
> > @@ -485,12 +485,14 @@ enum device_removable {
> >   * @suppliers: List of links to supplier devices.
> >   * @consumers: List of links to consumer devices.
> >   * @defer_sync: Hook to global list of devices that have deferred sync=
_state.
> > + * @sync_list: Hook to a transient list of devices queued for sync_sta=
te.
> >   * @status: Driver status information.
> >   */
> >  struct dev_links_info {
> >         struct list_head suppliers;
> >         struct list_head consumers;
> >         struct list_head defer_sync;
> > +       struct list_head sync_list;
> >         enum dl_dev_state status;
> >  };
> >
> > --
> > 2.43.0
> >
