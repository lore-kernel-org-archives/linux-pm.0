Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797507442;
	b=Zgg3hTVBk48uqRbBJHgVOPBBa1O9fZWdyo11Tbm3uuPIm1tdTw0XmHWmhlXZVFyGnoBO
	 OpmWcWTEOCdBYwHBUaC+3xRSSyOAktWhyU+dfqWOxuwYs2Vi8wyOvuFaeJ9z5/YQmZ63+
	 9THYDuvIUyh7e4E4jWiVKWYguS5xYbwcn+b+7ZwHA7kA9NHgggMNLsOzCumXGMnr4jRTi
	 XeaHeBgXkOSZnZk2y0GK6GdX35EKqwPA9xCYozXx//DCRPAM5fhzJFMZoHDWhUqc3W6+A
	 r1qqnvAhzJRqMsBnKZFOQjjyrprsHYz2mJnrRX0mnKc63d8+1DuHkS9I0c5fe8CKl9A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797507442;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=YwATPNuT+2+Xo6y/mkraIy6Hj44dukuFD8MIcxJSD4I=;
	b=RAZ1mxWByp3ucvDb/3f7dGez+6MwUcvZxiHV0GT67ORejci5aveJzFMzX2ycCLZpxx6S
	 PPEBLt7OeVzRZHP5/EO32buZCanqR9jrKyEUU8UcbZgRPeoSEM0++9IH/nGQnoVrLg8FN
	 1qUd3i/hwoM+BwlJE0A1jlGhETryCLQc9t36Um+FGMz1AvM21rH12Opp+6jRndEDXOY3h
	 ig2zcADCwlNwRyTZicxi7VIgtT4iBA8xQVSHlCKeNTZHC/Qj++djlC+ku3dNm6gaVuZj1
	 y/e+ShVrzrpPMW6vTBul3ZqOqhaqvDCVd0orEmQxNv9FTNvpFwlA57Y7KWS7WSOWJ5Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y3jqNitd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FCNI3Z1p;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4ABF1606A338
	for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 11:37:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4ABF1606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y3jqNitd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FCNI3Z1p
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQTUF2375885
	for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 11:37:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	YwATPNuT+2+Xo6y/mkraIy6Hj44dukuFD8MIcxJSD4I=; b=Y3jqNitdh3hk+VTr
	VjTJOZEydzPtY8l6fv75pJxL3G7+NHY6fg/NDK2ajnsWoOFwxPuNyRR6kDr7/L22
	6ZZ8fbvf49WMzNOh6JfAoL+swGZtPblPlDxKbbQ6z4xJsjeaf+lEVhcbeajfPgAX
	mqnvW9i0/srcOThWlRpueR23hRoVPjlLTeyVJ9q/qYzKPcvyuu7Z7J8PEEOpb3dJ
	gYnmdhiYz3gQRgIjgXnzZ6ho6B5kFg3Z3cGKfCzktPYGVmSMxpK8gJURX+uYBIYb
	Rcs9incW1wVp7TVgND5MPteGjHsE0jH4bChR8mhIffrj+dOewtSI7K3NK+kyqo3m
	+5VkrQ==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm51cjdgn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 11:37:20 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f1e7e3d078so6328735ad.1
        for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 03:37:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797507440; cv=none;
        d=google.com; s=arc-20260327;
        b=hRkZBnle1kbksH3MJxR/giZHMNKuzj8SZFd2lYW6fZ3km2aXV3XkGVGJ+JSHoUMRz3
         GQSi8EfCj5AyWkls6I1gbPT0H8vhgWoSQyN239a0jj7ZPJ5JPYM/YTOx+jlOQz95Si9c
         nIGPd+PwMbz1E4UlgsuHWmoKIArje9RiAyujgPWXQmS8tLGd/KkMy1I8WYV06jMbg7UT
         Fw5eR3Ag6tnLikemFbWaVZZiDMb4A8iJRmMeWQmGLre2uvq7KdXCfeTZeZJ3XAHeDUuI
         Y33bNGA3W5fX9wZGFVSzNIOqr1uE4giNjo95U8hAczSYfHEHOv9mQmVdAkUvH/nbKoCi
         Va+g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=YwATPNuT+2+Xo6y/mkraIy6Hj44dukuFD8MIcxJSD4I=;
        fh=ehRLdSldr5Qe0r8DZjE0p4UMQG8j7mrc3pWgH5DY5tQ=;
        b=eWWxyKzL7cQfnpMi0Bvs6QMDbldy6fvCaOw2B3fHtsbBiLvgQoHiIMcQy9eA7K/hbY
         Wway0z/JzjqVaNOl+HFiu6mRzXrSWq9Z3itULmtcF3jbC2nFG9kIu9uXkWKdR5QHncQl
         jJ6LJQBRw+JAI2rk/uy0oMsHoyj/Hu6YRXwhUW6nmaYdwBJoJ97RoniXShSCvpC1DtK2
         Av4zJckxjtJgnw02qQWEv4ejQ3+OhTb7ldOvDuCLBiM73GvgsU/bY6fQwmTd20Tn6Aah
         O+BGI9EWOpiJRa1ruckz8DEdIiam1JMCIibKZ5AE5Sxn+u1o4MWnoGmBx+gE1GiVAkbI
         +cpQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797507440; x=1798112240; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YwATPNuT+2+Xo6y/mkraIy6Hj44dukuFD8MIcxJSD4I=;
        b=FCNI3Z1pBRsSldfZs/XG7EO09Z/CU5sScHImTWUz2EWZpuEOxMcCBRqLjXEhOYmUux
         5ZBaD+UrjM8kiuQV0O2H9bAOAlXFaWDe5fWYd+mok7dUD91mqr5CffJbkmw/V76ykfxi
         4iozDP7cGoHxghqJCZyPmq1Pykh0Tzkf9iiPY7CzpuINmc+80/Ma3NWYLQAC6F97r7FA
         O2Do0NuAN6uDdF9KwMg+v2DG7L45JUvfs8XGfoT6LuDheM46Cn09JRJi3UGblBpvo3yw
         fK+lamJOarKh8t/eT99VtR1EN7UlZ1hFYXF1IwCuBJUCFdXX9XwgRXWFGsxmwfHB+RzV
         VxHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797507440; x=1798112240;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YwATPNuT+2+Xo6y/mkraIy6Hj44dukuFD8MIcxJSD4I=;
        b=LbA1KhbRzNr/aeOPWpGLBZ6EI3uTlH5vLhlG0Gqxv3cEcdDmAfQws1pQBSscjcWtgR
         /rk1Fx1bCgfJv6rbHIpjjg1OBnWWy7+P4LlSX/YxDJJpoAH5wbCbxWDHndrGLGGRgGfk
         vGmi28gQtixwoXPo9D/iJZgSDV5Hz6w5OEad9SbtBYdYZ11Z3DyQicXnsuWL+SE0cZiu
         ngxj610EybjgMHHc2N2SgcQJbOrJllACwDN7FEspZjXzy32B2ltVCNVZ5z/URn1lbVk4
         ARVceDAZHovv5VC41IrbQSkB141TSNBWaVjIUDa6j37LEv5mMtzmGFHBGurntHLXN97d
         CdfA==
X-Forwarded-Encrypted: i=1; AL+hErGjh7SWiaKUFvdLZFJxPwMxJxeCCUYY7PIypUjkA78RhMsT/0+2DDKyGrz756bvIU3Py0aRjEomVg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGcDKNz3JjaLeYHfx6O/m5MnJ0LCbJk2ge47xcdIP4I3sDmZIeX
	S3EwX7U/5a00hycgAUuDefcP90Ix+FBX2egHaSOBexjjxeAaR4y1B2S9B/yzTNCiwEfBJiK1riw
	h6S5EJ3HVkLuKNXkC3mewW5+lE91rT2LIEZyd/UF7T1sNhXJZ1jUSEoVM93vesxmSzfI0A6uV6E
	EjEl6ZBSuPlKzF9MWmoK2mdimotZzI5b+PQRa+
X-Gm-Gg: AZFdTZeMd+r+9sz3Yn99hISQ3vFyqrewiwUdJwJVpNwr6+771kl2vkL8Y9eSo15AInj
	nSxAhRHOKOGHEjl7ewUK23HfBArDdh4XL0STp29LPKCZoJAKLjXl02uw8f8YgDQM1uB/UV5u7us
	40rTf+Oci049vJZt9NChrT4vmFRmC+2l+lkBv+FQF15xQSuqyz3KtKqWuBj+eBMgqHEHkY
X-Received: by 2002:a17:903:41c5:b0:2f0:3a37:c12b with SMTP id d9443c01a7336-2f548feb48fmr15333885ad.25.1797507439611;
        Thu, 17 Dec 2026 03:37:19 -0800 (PST)
X-Received: by 2002:a17:903:41c5:b0:2f0:3a37:c12b with SMTP id
 d9443c01a7336-2f548feb48fmr15333655ad.25.1797507439093; Thu, 17 Dec 2026
 03:37:19 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213143151.99447-1-shengchao.guo@oss.qualcomm.com>
In-Reply-To: <20261213143151.99447-1-shengchao.guo@oss.qualcomm.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 12:37:07 +0100
X-Gm-Features: Aa3M54rdo39x-EK-D0evNpdOkMTEZsk6Raw93ztI1OWqQ_PTANJ4DsfMMXqEMbk
Message-ID: <CAPx+jO-ru5t+zS4f5cWkXXNXznC9m2BEUfCVGLg_zAqht=4ASQ@mail.gmail.com>
Subject: Re: [PATCH] pmdomain: qcom: rpmhpd: Don't clamp nsp before sync_state
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Ulf Hansson <ulfh@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>, Oleg Keri <okerixx@gmail.com>,
        =?UTF-8?B?TG/Dr2MgTWluaWVy?= <loic.minier@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0NiBTYWx0ZWRfX9M811wjr5jJr
 4FL+ir/aoBBJ9MPKG8xMMzluXygIGX55RT/CNmqxEE4nJ/g2pAC0Ls1Lr9dnbyGGBN8MWFbTrLj
 2eyeNNIxvGm72j200KyyJn+4k2bp8HI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0NiBTYWx0ZWRfXzpv4/Bh0xXFO
 Ns4gkBOkqZPbF7PjV4qCNs+GP+K4QfPF3FoGbGayE3Lntnm60sP28hsyDyMMgw9L0OwGT5caSMB
 f+Fg3N2NFS0VPagRAs0nGke1HrE4eRbxzxDTH11/r6WyQW7lf9fH+NyW7ZdINRwRQGA2o1lw0Oo
 VIslFIKqTzSqW/sXRB38gx2NNcSQejBLQmKWXuT/yJrrxjv2RzehvK5onvRmyQ8pok2G6cCOA3s
 0E93YDw09z0ROMrXZP+GNHJwIBoHHzPLqo2rFhyVoTJqOilV32Go+f2lxqJpyBW+34uYxgTLYzh
 XD+//kh8nXo98Sz8+Yb39VYnlFSTb3m6kVBR36x2Nm/nChwPkS11/bnLmxwUZckAC4cUdOi0y8X
 ieYwBNNSyFdGdS11hijUx1+j/V4y0gIKFYMh0Mc/SJ8/tV/UGcatp2o6tPrsQw/Cj41v6PP4RmE
 1p9IHD/ZczHqTnHiz0A==
X-Proofpoint-ORIG-GUID: y0-m5DE3PF7Si_vJ2G0-4hWyacpNr148
X-Authority-Analysis: v=2.4 cv=IOCXmQvG c=1 sm=1 tr=0 ts=6b23c970 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yOCtJkima9RkubShWh1s:22 a=NEAV23lmAAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8
 a=V-pzKxNpYlKBWnnTWEcA:9 a=QEXdDO2ut3YA:10 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-GUID: y0-m5DE3PF7Si_vJ2G0-4hWyacpNr148
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 suspectscore=0 clxscore=1015 bulkscore=0
 adultscore=0 impostorscore=0 priorityscore=1501 malwarescore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170046

On Sun, Dec 13, 2026 at 3:32=E2=80=AFPM Shawn Guo
<shengchao.guo@oss.qualcomm.com> wrote:
>
> Until rpmhpd's sync_state every vote is clamped to the highest corner,
> for both the active and the sleep set, so that hardware the bootloader
> left running keeps the rail level it needs until its driver takes over.
> Nothing the bootloader leaves behind runs on the NSP rail. Its only
> consumer is the CDSP, which Linux boots itself, so the clamp protects
> nothing there. Yet once the CDSP's proxy vote touches the rail, nsp.lvl
> is pinned at its top corner until sync_state.
>
> On X1E80100 that breaks the CDSP whenever it is booted before sync_state.
> This happens either because a consumer of rpmhpd has no driver and
> sync_state never happens (e.g. CONFIG_VIDEO_QCOM_IRIS disabled, so
> aa00000.video-codec never probes), or because the CDSP is booted early
> from the initramfs. The CDSP reaches "running" and announces its glink
> channels, then stops servicing the apps side without raising a fatal or
> watchdog interrupt:
>
>   qcom_q6v5_pas 32300000.remoteproc: timeout waiting for subsystem event =
response
>   qcom,fastrpc 32300000.remoteproc:glink-edge.fastrpcglink-apps-dsp.-1.-1=
: failed to create endpoint
>   qcom,fastrpc 32300000.remoteproc:glink-edge.fastrpcglink-apps-dsp.-1.-1=
: probe with driver qcom,fastrpc failed with error -12
>
> The CDSP votes NSP through its own RSC, the same way the GMU votes the
> GPU rails. Commit 89625a08484d ("pmdomain: qcom: rpmhpd: don't clamp gfx
> and gmxc before sync_state") excluded those rails from the clamp for the
> same reason. Exclude nsp as well.
>
> Tested on a Lenovo Yoga Slim 7x (X1E80100) running v7.4-rc6 with
> CONFIG_VIDEO_QCOM_IRIS disabled and the CDSP firmware in the initramfs.
> Without this change the CDSP wedges on every boot and /dev/fastrpc-cdsp
> never appears.
>
> Fixes: 3a39049f88e4 ("soc: qcom: rpmhpd: Use highest corner until sync_st=
ate")
> Cc: stable@vger.kernel.org
> Reported-by: Lo=C3=AFc Minier <loic.minier@oss.qualcomm.com>
> Link: https://github.com/qualcomm/fastrpc/issues/434
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>

Applied for next, thanks!

Kind regards
Uffe


> ---
>  drivers/pmdomain/qcom/rpmhpd.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/drivers/pmdomain/qcom/rpmhpd.c b/drivers/pmdomain/qcom/rpmhp=
d.c
> index 3f50e7d5dd10..ab0565bd1220 100644
> --- a/drivers/pmdomain/qcom/rpmhpd.c
> +++ b/drivers/pmdomain/qcom/rpmhpd.c
> @@ -1006,7 +1006,7 @@ static int rpmhpd_aggregate_corner(struct rpmhpd *p=
d, unsigned int corner)
>         unsigned int peer_active_corner =3D 0, peer_sleep_corner =3D 0;
>         unsigned int peer_enabled_corner;
>
> -       if (pd->state_synced || pd =3D=3D &gfx || pd =3D=3D &gmxc) {
> +       if (pd->state_synced || pd =3D=3D &gfx || pd =3D=3D &gmxc || pd =
=3D=3D &nsp) {
>                 to_active_sleep(pd, corner, &this_active_corner, &this_sl=
eep_corner);
>         } else {
>                 /* Clamp to highest corner if sync_state hasn't happened =
*/
> --
> 2.47.3
>
