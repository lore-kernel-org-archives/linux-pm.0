Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797001336;
	b=MrK33/76juiyYWjS3fhAQt6fnFb9PBw4Xn0TE/3p27YqOTMSKzvGkO5/WvlMH1YaCi6k
	 U9QdfTxaRNBu2/xeALJF0REtLSxCnPMfTLOWbLEFZlgNz8zf6jvGQlrAyH6AFrl/tlmjn
	 6pMxmdLK5O4PRAMISTUuAHblDf6lYpbnt6o2H8Vk4RsIh8RK/moBf5qGofR2blnqMrJ7Y
	 T1S2rEoiDi9TbbGZZ6TgxUcRjmJEAaTRKtiJKmcAClcWySL9AqctCivsgtlNjCBfSrf6a
	 vWn+eKAuyKTZhtaxtG9JWiDNCPO8PXHj9BV5oaHbqeuYpZHb+fA1d+xOyNqZUdL6sDw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797001336;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=T1xRquBuSMa9AhvNCUAOic6xKZuimdvG2Emdq4Dpess=;
	b=KpDi7fB1jiCTuM+EoS7lx/y9l1lRQB1DBz7/V3+lccmCp47Rgi+j0Cw1fnZ6IZBzkc7L
	 W5M+RENvVMeRyuUu+IDtoZpmOCzvsrmr7FF+xoCF6eY4hjFLKtBeKFYW3NzkpPzeQnm/V
	 /ME8J+KGZDZC+OBfZ0pa6SnF7eqoj918Ctx59mSdv86hu3UoBpl5lbhrH3lqDm/dQxGv2
	 SIfatD/WqMFAxop19FXwSGCz+6DyrnKctXOSfgfNyAC0aUdz4VXquiJnuBNghzMooIjwa
	 L2a9ivT3zf8Mp4PoGpXSpfmXLBSLAF/xCCOo32ssEGzNI1Kav8BB2YzdC3IPPsrLQWg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=S4s06WEi;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DhIVA3xK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8339606A327
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 15:02:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8339606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=S4s06WEi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DhIVA3xK
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBEvSxN946584
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 15:02:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	T1xRquBuSMa9AhvNCUAOic6xKZuimdvG2Emdq4Dpess=; b=S4s06WEibEd7sT9N
	PS0bOjq1gNx5fj7KWR5FUsaDzDd8lDzsXuObGNjLW6eOZOUOSe/q7u/+/igiKqZ0
	Gy8ADhVrQ/aoA3PKs9ai5K94ER/IqM9couZcjaWIDG7Ecf2qCaVrA0w439YCCDUK
	Q1xL2aeXDZGklj1Wds1w26CBGPm6t/qDTU7oy1XW4ti9REcTI9qX2O8t3E9ETZ7l
	ZGPTMxDVrU/UDrofPLt3m+7kupCbCCUxYzeNAqiFC7MKX2jECEglOmoo7zoV6uMh
	GmCw+zx5ysfBUWuOlkvBnR8VtsiLAYUzCerLlo1GCJxYnx2tL6Cc6Os8iONUi3fF
	ioQrIg==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com [209.85.221.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt8hrmm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 15:02:14 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5f045c61671so540885e0c.0
        for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 07:02:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797001334; cv=none;
        d=google.com; s=arc-20260327;
        b=jsBJ2I3oGC6xmRWZvPLxq+IfEwtKdXP3OcAPQN6aNiRRNgFedUWt2Ag8NapJuukWNl
         LIxfDjTVuN4EztP5g6aqFyA92PrAxYXZgvZdt05IvIrdtqMb4pKRx69LOqpdIhlXuHYf
         DDwKmyB1XBkSbBd4z7DCtvvmjoTxbArskNrlq8E2QKRS77GmMB8O488g0ZpjZgCl4C0O
         NJHGhZwPpdpvQw96KqWCL5aR3r5/Ke6oBble5TPe4JsA3O/uaUVwum/xsqh2D1OTlwyF
         cZWnSZVzjiiQaeT0kaGvjdJTCDniq2nbz2U85tXmxjFqVjuidWTBMjaQTGpnBAyeZKvX
         eTLQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=T1xRquBuSMa9AhvNCUAOic6xKZuimdvG2Emdq4Dpess=;
        fh=fswqzYMb0wuatSldrk8F7cKnKkNBm1WjWr1ALDy+sr8=;
        b=N52nGVu5TUZLJaKjL4zh13e7L8IipHcL8CPo1TsTMTMow36Z8ozIfwyeIgKNbpC3JZ
         dJCjsKfgZV+8ybWdb9SIxiwShx7uqSwiuKMWoSZc/oNTLZufe6CHamQhjBH8vdCMebbj
         Sxr6kQldgLwS92uulCzO3TALk8SarHaRYpUgx5OV/st8qov/hW5Bjxdd3luRhBosRUrZ
         J+Ji1vSS9TK8BqeQmJsIBXdkm2vCfwc3tOVjmH0hbziSs7S7byF2N8JgrM1paQ0GkdMB
         M+JME+zGTq/cv7jNj107XvoDYis6JxcK4U0ZrKKpvOC6K9EXrpP/cakvb/kZUQm57Zmt
         owWg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797001334; x=1797606134; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=T1xRquBuSMa9AhvNCUAOic6xKZuimdvG2Emdq4Dpess=;
        b=DhIVA3xKI2fQ5xutNQ7UD8VblOLWJOTIBKnmSn68dhw7ZTF4u5GiNXdjFnYi+tOUoX
         wXYd8k9+ZkTt0QLJf0N/3b0re2XDGOT26EL+dvckI2RRKILS+Ne+RaF4NS5t0+OIdGrL
         h8Z9r8sq0aZ8seUfcXE7fnstnl3vKPAywTl06uNwrqVtXKfiPICGICPpfVTLPRXr27OV
         Rgb0dt9hOTgP+rEjEqAIBK6KUEWXWGr5TVnk1DfeG90fKOSlbdCuHB4PPC5lGF2WLnFI
         IEAVmbyo0vUNeKUwrvvDjis3Dp4Wx+8Whf4h3MopGxfQlJGsk56dv264kjoLlyE3Sss/
         SBvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797001334; x=1797606134;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T1xRquBuSMa9AhvNCUAOic6xKZuimdvG2Emdq4Dpess=;
        b=m12uV1NafbnwHFAmvtlJLxTj54xWi8/aANPEESCecYGiX7XeADB2ZLQVih12yXfzbU
         9JpP6uEKyLhKJZzC31J44HbenegmmuwFXzlT1MOMGXB8IW7Vp41G3Tn38x+MGAaLU0F+
         ZGeAbWQ5RxmvJtG9Z+u7fftx5Zi0BbdJdYOq7ReZIHdb3I023N1VchvHw0VLep5tVHux
         IpYLjav3fWWObbS/0qibXB/w5bu+PgDag3McSm/TPbuCgdfsrRRI8BMo47n6Siz+W76n
         /1l0PuSZ4Ki0VqOcmy9FKUOhihONDTcILuANQGCfds9OHQPJyRqkFvATk1mgbPZKF/5S
         MxYw==
X-Forwarded-Encrypted: i=1; AL+hErGksEwsWIJWBon6JritAIWlebdNYrWOKe2WgDbIGEv8nbLsSzRxjMxpD0FdnGj4s1h4DqWMnRScig==@vger.kernel.org
X-Gm-Message-State: AB4q+uH/qDPi4kfUlckCikutlGZNXieaeoJxWuo6TLWGOlnZ0yd1m4DO
	lYqA8Er0jvLoV6JKRR6/Thdzv4mnqnWMlMe9nfB01gGpI3R61Nkf5bLnEEHMFGDiXubUDdm/qt5
	6XnZw9dYmX6dgV780/UHz3sGhtfLGp/WripK80FfC2cPruUDQUX2CRDHQc5+b2cnZmnUjuDCKOU
	gqpfmLMHcHLosD3shE/Hu2+qeynyD7UJtiCPHX
X-Gm-Gg: AZFdTZfzd227HmS1xEYIIGAWf89Q7AVPl3UebvOZyFKoAta6O8lC8myh8pTxLjPI39x
	vdRlOzbO2teKrbKDzKPeAgR2CwCufN8l8YRg8JuJvFNmKGUKMUAuOsy5U3XJG4HHjBK5HmzvsfD
	S9Xa4LJwDA2LGiu25i6vfWPEZdN5vWgmblXnXKAKP4ObIQF+RcFd0TA/nssllRh2sTKRVy
X-Received: by 2002:a05:6122:e230:b0:5f0:460c:c48b with SMTP id 71dfb90a1353d-5f067651e7cmr2709256e0c.18.1797001333888;
        Fri, 11 Dec 2026 07:02:13 -0800 (PST)
X-Received: by 2002:a05:6122:e230:b0:5f0:460c:c48b with SMTP id
 71dfb90a1353d-5f067651e7cmr2709209e0c.18.1797001333359; Fri, 11 Dec 2026
 07:02:13 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261112-01-pm-device-link-v1-1-8932e0862378@kernel.org>
 <CAPx+jO9+5r-1Qes+euXM+vJY8MhT0dMhw-vYj=Z59KONjj0f2Q@mail.gmail.com> <DNBPPXJ9EX1J.KI844SAGT596@linux.spacemit.com>
In-Reply-To: <DNBPPXJ9EX1J.KI844SAGT596@linux.spacemit.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 16:02:01 +0100
X-Gm-Features: Aa3M54p01Z849h-Vzoahq541dwTWykfSGFe1rc23onjixj8qM-AUuhwnGTOzbWA
Message-ID: <CAPx+jO_i0HARuuEkR==9knoNNFYB0A56pVhJZ9PFwQWnbPxB2w@mail.gmail.com>
Subject: Re: [PATCH] pmdomain: core: connect consumer with supplier via device link
To: Troy Mitchell <troy.mitchell@linux.spacemit.com>
Cc: Yixun Lan <dlan@kernel.org>, Ulf Hansson <ulfh@kernel.org>,
        Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
        Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
        Icenowy Zheng <uwu@icenowy.me>, linux-pm@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org,
        spacemit@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1OSBTYWx0ZWRfX12XkvHJym0V/
 UVWY0CAjYlAvxmzcxSFlSMJccMfL+whjUgw7CfL7nGWSji20UELYbyshGYO+as03WExa2GVFMJd
 XFNdQtuTOFFlW8ECbOfnAf3LKzHN5Xr6A+DytXvLV9T0vqu5kkQEGMm9IpnvEkHHWFwCffCdJxh
 lT9N0lo0v2hWD2s99NzWp9LTKOcrPl9u8kS2kedpttiwIV9cH10B5MY8lnLg5tyVryah4Dat0dv
 655ebYhKo3pSGSHDApYp7CLnuwhGTEKmWy2dZDTkTVwyco/KhDSE4JXbei+RHXDUHrdIUNQooZC
 qynoPZ9Aii3BYKp2GLGVhFOgwBN/cBvSVsE3m64+Livo2ehhilqh3pjIoeyGzU7h5Fyh+GcGnNM
 knA9jp1uIzUVxYvB5gCRYtbpHrgY3f337UTAjo8ivjwpOz9GpV3JfMTJhgfvyaiRyXfUIXRLgkQ
 44Xh6pQulPwnkvBNavA==
X-Proofpoint-ORIG-GUID: ymGA4pWHXIO9Nr8r0M8jxyxow73Q6_4o
X-Proofpoint-GUID: ymGA4pWHXIO9Nr8r0M8jxyxow73Q6_4o
X-Authority-Analysis: v=2.4 cv=LfOpeTfi c=1 sm=1 tr=0 ts=6b1c1077 cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=eoimf2acIAo5FJnRuUoq:22 a=lv0vYI88AAAA:8 a=_9tSoPPKc3-H4tdDRPEA:9
 a=QEXdDO2ut3YA:10 a=XD7yVLdPMpWraOa8Un9W:22 a=9qqun4PRrEabIEPCFt1_:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1OSBTYWx0ZWRfX2t+NLzB/prRk
 3qaJ2oRLkx2tsEg3MBQYT6BNVeCkBp1hmDhR8H4dhUb3AOERiw/WPWXpPprCMZgUzK4MUS8yoLP
 Yalq681QxtlNrF7q9qOOE78ns+biusQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 priorityscore=1501 malwarescore=0 bulkscore=0 spamscore=0 impostorscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110059

On Fri, Dec 4, 2026 at 6:52=E2=80=AFAM Troy Mitchell
<troy.mitchell@linux.spacemit.com> wrote:
>
> Hi Ulf,
>
> On Wed, 2 Dec 2026 17:09:44 +0100, Ulf Hansson wrote:
> > > +       device_link_add(dev, &pd->dev, DL_FLAG_AUTOREMOVE_CONSUMER);
> >
> > To properly track the consumer, we need to use base_dev instead of
> > dev, as dev may be the virtual device that is created when attaching
> > by genpd_dev_pm_attach_by_id().
>
> base_dev makes sense, but the consumer is then unbound from
> device_del(&pd->dev) in of_genpd_del_provider(), under gpd_list_lock.
> A consumer that is itself a genpd provider takes that lock again in its
> remove, e.g. imx8m_blk_ctrl_remove() (disp_blk_ctrl consumes
> pgc_dispmix on imx8mm), so unbinding imx-pgc deadlocks.

Okay, so it seems like this was not that easy to fix after all.

In principle we need to distinguish between regular consumers and
consumers being a power-domain (child). Or even better, if we can
figure out a way to avoid holding the lock(s) in genpd when we call
device_del() in of_genpd_del_provider().

Kind regards
Uffe
