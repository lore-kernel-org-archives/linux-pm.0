Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797074413;
	b=sJqLUUlgFTRbuFjv2VlkdVeDf7vQHMTKpAjPPqdWlfQ7T025npS78845TpE0YG0OKFGm
	 IncfobymtQpu1rU10HiioF40mKJUgeg+84h62HGgbTYSMzvYhyAcEkASApqWcxxDjOK/l
	 D/qyDgM6BxnZ71ZPpDVOXmn2tj/QkcE6u6ns9iQCWRygEbmWD2f+gpeQ7AhZ3S2V7dzUx
	 VWfCj46L3fhGrjJMOkWhiSZSHzCoiy2XxQXCbqdbKLB9Lm8fdMkmsNPurDnA07Thc3uof
	 hnJHOVh2sLxQPsL2IuLk5PhrqiE0acg31RJbuVLfW8v4c2xHcaKWg22afswt1y7mD1w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797074413;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=nLCSSNl6OyknEHnSptiqpAoGq7DiuD+ZgeGGI1NIyNA=;
	b=wq37azHIMxMQMG4a6C/7yGg/fWDEmCxEVvnVoszoFHec8fttWZEF8b947txZhOcb9yov
	 xDeEGowukD+wxwwDbOTGba5WwPkDKyzYDPPvt6JozkVIcR6w4rWyZkqY8Jo1iOQJJ31pe
	 H4+9LoH/Rc/HUujE8fGsceHXRYUmm2sSQpyaaIQ0EHK3yDibUQhfP6oax1Gi3tCBkDd3N
	 8Vlr1yF0sUTMIMzA8Yev+IwXNoO6JOKXTgtMK2304qrXbRyXPiK0CNFdBBU9+G/2QWzje
	 IfgTpN9szY1exjPdtW3OVjriluw+44ifb10kG1mNebqaEh2dGaiPyvDhfNtLIDawCbw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=V1OGtote;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EHMWJq0P;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95E69606A336
	for <linux-pm@vger.kernel.org>; Sat, 12 Dec 2026 11:20:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95E69606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=V1OGtote;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EHMWJq0P
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BC58ejG191299
	for <linux-pm@vger.kernel.org>; Sat, 12 Dec 2026 11:20:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	nLCSSNl6OyknEHnSptiqpAoGq7DiuD+ZgeGGI1NIyNA=; b=V1OGtotekOiL9rvs
	Ck75aNL/DQsoBjfGjF3rUC2R3Tlk1juFMM/Mhl8gVtNjbRMtFq0vs2lY/ARPiN1l
	JYsc0yZdOrPA42+yGk1i9o4v53lnBLX0WHjDLUXW6gkQaWuyKoWZ3FmyNGHfiJp6
	9pUaXYED91aN0pBgyvnGCExrhgyLXZkku3kFVnqTcK8opTrkgH45DMq2Q6eXzk3d
	IbKpa70ZUua+/qACGPrv8fusA0984J7rs5PqKFFHFUu28u9/ZvAqxX6z742E94L8
	a5gLYiK8c3G4YjFE2u3iXbBvAIND6B2gA3tMaURiqevzVqXTYPpFK0Cu7VzcSi5G
	79kedw==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyfrgk4y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Sat, 12 Dec 2026 11:20:11 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e2273d58baso1146551b3a.1
        for <linux-pm@vger.kernel.org>; Sat, 12 Dec 2026 03:20:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797074410; cv=none;
        d=google.com; s=arc-20260327;
        b=GqmfXNteUJTvsuNrGJv+4WsE4KvC2zGdNmtQfQnB4WW3RsYAh1T+KefqI9qGNxPA4+
         vB/EzgldXdNONYEp3OXE+np4e8oZ4g6i1qDYmhhRktxXA4VYoV+z5k5luNKYKUkHyfLd
         9YytB/6454xCD+PBLJo3ETY3coy63msCJ60VqtLRQia6zdf2ZI6SRhGoJwLUQqRhNEzW
         K9f4WWLijgZiy5Elz2RbOI5T0UKc1i1x+PWsVJZr46IJ8gxbit1U73aFeOmUgcSMVaM+
         2tNjfWLbpTX9hjYRLq09pDrxFl7z2rUBB+R7wwXWaHn6/iJIOSGXA+lw7i25TYe7BA+Y
         gKvg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=nLCSSNl6OyknEHnSptiqpAoGq7DiuD+ZgeGGI1NIyNA=;
        fh=JAjSRUUgnhwzBPoYH3u0loMDKRzFkxL9ilPiMbygucg=;
        b=izf6ALncBXzYQpaFGoE+z5ef1rn8g/qxHzdVhbe53J9XpnuZMlWMP0N103JXeycNn3
         6WWgGik2rLX8Wu6aIfNZYjOcBccDSY7NWF6wmnSnDlSYcUTMmIFzgox2yaSuuP5rz1QP
         dvp6TMAQIBRB579lTT1SbBDzp3j52liEVok/gcGljrI3BkXMXWXsLW09bko8hT52eaR/
         D9ouZK9pgUjGgwuTvy/s0bI9RlkqCBOn0l+KegGmo54Cmh3JRtezZaXH0IxCEsGksBSL
         oQegAgXMEhc5kjATESK0GOO7+2pNgJETNRzMqfuoE1O3eiDtar7C87ygepnuazyTpe5R
         FdGg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797074410; x=1797679210; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nLCSSNl6OyknEHnSptiqpAoGq7DiuD+ZgeGGI1NIyNA=;
        b=EHMWJq0Px/7N5dqOiTNKgxSDGHV5M/AV0+WQ5J8+pbbkvjqbJcSGrVCFE/3OCPWPe3
         jinNEhHAVa/5B8NyrKDKrvAZyAQCAjfLJo8q9atu/9E6N9tognzK0anZti2P+O3q2zFw
         GEG6bYw0ig6lhufpB5Z4RWLaIYaXOgMxPI2qYGdqvq9cb+e5WlRxjNm1qsNt9B55QPJB
         32vj478WUKiT/0R7wE9iyt1Wi/uMN58KtefILNzZx1e07eypp4xg1M98DeRPvnatBBN4
         nYPIbVM71qsyDhLCxVxYPws3+arzCSgPah/Wxgm49QSmb6deHB0txI4hxGqvvYDbOwZ/
         iv9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797074410; x=1797679210;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nLCSSNl6OyknEHnSptiqpAoGq7DiuD+ZgeGGI1NIyNA=;
        b=wLGwUZ6pTFKNfoSRSv05pZDiiwiyFH69/7WYK+G66S0l4ztV8E2NR2lLhL1GfEXmCR
         H2fKatbeh3Lwf4xzyJQ1NTQN2jGcdxypBN82kh1Qt7CsvBpcGkxjtCF5FhqMGwyqeGZ3
         0Mv4aCHlvpumR6mZMbafzQPU1z+sX8466cOgUHINfVStt+w0X3vLZEudoiwjXR7GnRM/
         P7s2IDurDsGjvk0thgyOVIy+6rTRARdzEhGXr6u4s0RQFg2UYWBwhvlEn4lnUBYtI9O7
         19Qq0isSgImMWJvqOpcOsitZJVyL5rhogAgxiqfAC4xlri6aDwtzsqh6jig4B+VEJ8jX
         yb+A==
X-Forwarded-Encrypted: i=1; AL+hErFXjDWhmMnGIPps/vW3WPikf98a8zHI+sTImbtbWcbJm9NZ4OedTmaJhhfgOX8Hnyrzd48asUp9ZQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGMi9gHSC+mk3U5TCGOXA13pxw7hrAKLpQTHvM4HDcFPsAU1Qbs
	F3y0hMFF7rD+UVNogqZdqbhTjUB5l7aAbDybPVfD1Pr3Qp2ZzDU9n/srhQ40M72pZk5SBwUciHZ
	DZGQ2hVRwRix5fSMD119j4qWdsYpS2GOuPaOSEn3fNbOFKtzF0/FKLmy+8VSUvy8s3scXUVc5Xo
	GD3hUErPSEXk5i9RZwa2Ljx3Je4L4D66GQOvA0
X-Gm-Gg: AZFdTZdIpWd5iFdhuv6yr4R8n6w94kC9iY9a6jQfBNzINfmKH8mGAxV/k9JCr+Uci6A
	Lu4b/YYijB7wPxym/fK4FXwXrM91MGVk30gxovhLHSs1/XHUK7qPCisy5h6rmFiDZ5h5BnbFDHT
	bRzPsoAzSbPaAFOqnt6g2mObxsRBlQ5fezTH6QqOV3Br2UZLfxp/qqhlNC7DgbEzFxPjg3
X-Received: by 2002:a05:6a00:94c1:b0:8e0:3ea0:803b with SMTP id d2e1a72fcca58-8e97e69e27cmr1268881b3a.0.1797074410342;
        Sat, 12 Dec 2026 03:20:10 -0800 (PST)
X-Received: by 2002:a05:6a00:94c1:b0:8e0:3ea0:803b with SMTP id
 d2e1a72fcca58-8e97e69e27cmr1268847b3a.0.1797074409742; Sat, 12 Dec 2026
 03:20:09 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211215751.510915-2-ivitro@gmail.com>
In-Reply-To: <20261211215751.510915-2-ivitro@gmail.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Sat, 12 Dec 2026 12:19:55 +0100
X-Gm-Features: Aa3M54qxcv6ILIVKowXFLkbLSxFY_mwe_CF7mjmC2rSk5RpqX5jm0UZ2ydrVUeY
Message-ID: <CAPx+jO_NES6uYiH=Y83fHbBBXyHqd1XEkokQMO0WNiQT9YkWMg@mail.gmail.com>
Subject: Re: [PATCH v3] pmdomain: imx8m-blk-ctrl: fix suspend/resume order
To: Vitor Soares <ivitro@gmail.com>
Cc: Ulf Hansson <ulfh@kernel.org>, Frank Li <Frank.Li@nxp.com>,
        Sascha Hauer <s.hauer@pengutronix.de>,
        Pengutronix Kernel Team <kernel@pengutronix.de>,
        Fabio Estevam <festevam@gmail.com>,
        Vitor Soares <vitor.soares@toradex.com>, linux-pm@vger.kernel.org,
        imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
        Marek Vasut <marex@nabladev.com>, Adam Ford <aford173@gmail.com>,
        Dario Binacchi <dario.binacchi@amarulasolutions.com>,
        stable@vger.kernel.org, Advait Dhamorikar <advaitd@mechasystems.com>,
        Lucas Stach <l.stach@pengutronix.de>,
        Francesco Dolcini <francesco.dolcini@toradex.com>,
        Peng Fan <peng.fan@nxp.com>,
        Alexander Stein <alexander.stein@ew.tq-group.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA0NCBTYWx0ZWRfX3TrDqeODd9JM
 +dzmpG/0R3cmY5S8YyQVm4Ubb8X1DShe0s60iNXKbZ9/Dup6sE9aqZWbTDSmuS6JDH/P6mhthyf
 f4d/AX9fWjCbvPzC/4CUGyed0x8gtrermC3ZlbZ2mC0DuKr+m0C4AKKKjkYL6VW8q5BEDu8lOh5
 TqdomjvHwDYJ/5/JzqCzyU3SO6q5+kINFhPku7aIWZJ1UGcb0ZPIMJM5R51yCdUS/3NKjEkwFQs
 50XOfij8op6OSuLJwaJ/w05Ei2RY1H/qgDbUWOT9jLq78ORrjMfjiKY+0XOLBfGCH9lHe/EENyO
 qXmCGp9fjqv05TJQYKkQ8O+YuiZX+xLYEJrfBZBBUbysn5O7XRV20D6ft7cioFX1YYjOki8+HiX
 PBIDGybN6MI4upaRnw09FmuMixgh9o9y5h7zaH8rJN4/UseGm1eQqOnc1pDi3JYeR15taLYBgmf
 bg5e6LVONTPuVlCowyg==
X-Authority-Analysis: v=2.4 cv=AMzCycPh c=1 sm=1 tr=0 ts=6b1d2deb cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=rJkE3RaqiGZ5pbrm-msn:22 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=m8ToADvmAAAA:8
 a=1sDxc9piAAAA:8 a=8AirrxEcAAAA:8 a=8f9FM25-AAAA:8 a=cHuTVevf-bZDx-Y_8jAA:9
 a=QEXdDO2ut3YA:10 a=2VI0MkxyNR6bbpdq8BZq:22 a=kCrBFHLFDAq2jDEeoMj9:22
 a=SbZ2-jNbB10f3ECG57Fo:22 a=ST-jHhOKWsTCqRlWije3:22 a=uSNRK0Bqq4PXrUp6LDpb:22
X-Proofpoint-GUID: 3-uLZ35bFljs1wYUw8S2LhfYAn2Y5B_L
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA0NCBTYWx0ZWRfXwvrZw47mm5aH
 xgNtE1BBXtZQK75BRV+IoBh8Qwwlfv6ncCKJrEKPaCGG2JnKf+NCYCPjky37tx9swFoFeUlN4Dq
 crbIVbg8QTPwj5jmGCdgLAY4wdjJHDU=
X-Proofpoint-ORIG-GUID: 3-uLZ35bFljs1wYUw8S2LhfYAn2Y5B_L
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 priorityscore=1501 impostorscore=0 bulkscore=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 phishscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120044

On Fri, Dec 11, 2026 at 10:58=E2=80=AFPM Vitor Soares <ivitro@gmail.com> wr=
ote:
>
> From: Vitor Soares <vitor.soares@toradex.com>
>
> The GPC domains behind a blk-ctrl are driven with runtime PM on the
> virtual devices from dev_pm_domain_attach_by_name(). Runtime PM is
> disabled in the noirq phase, this is why the ->suspend callback exists:
> it keeps the virtual devices runtime active, so the runtime PM calls in
> imx8m_blk_ctrl_power_on() and imx8m_blk_ctrl_power_off() do not fail in
> the noirq phase, while the genpd core powers the GPC domains off and on
> through the virtual devices. This requires the virtual devices to resume
> before the consumers of the blk-ctrl domains: genpd_resume_noirq() of a
> consumer calls imx8m_blk_ctrl_power_on(), which accesses the blk-ctrl
> registers expecting the bus domain to be on.
>
> Nothing orders the virtual devices in dpm_list: they have no parent and
> no device link to the blk-ctrl or its consumers. On i.MX8MM the VPU
> codecs resume before the virtual devices and the CPU hangs in
> genpd_resume_noirq() of 38310000.video-codec. The system never resumes
> from suspend to mem; with a watchdog running, the board is eventually
> reset. The same happens on i.MX8MP with the media blk-ctrl, where the
> CPU hangs in genpd_resume_noirq() of the MIPI CSI-2 receiver, and with
> the VPU blk-ctrl when the hantro-vpu module is loaded after the blk-ctrl
> has probed.
>
> Add a stateless device link from the blk-ctrl to each virtual device,
> bus domain included, so they are suspended after and resumed before the
> blk-ctrl and its consumers.
>
> Fixes: 2684ac05a8c4 ("soc: imx: add i.MX8M blk-ctrl driver")
> Cc: stable@vger.kernel.org
> Reported-by: Advait Dhamorikar <advaitd@mechasystems.com>
> Closes: https://lore.kernel.org/all/CAAPs2HTo=3D4+AEw1+vcU6c9vt_O2BfF+gv3=
FFvx9G3KLLzCOsHw@mail.gmail.com/
> Closes: https://lore.kernel.org/all/fccbb040330a706a4f7b34875db1d896a0bf8=
1c8.camel@gmail.com/
> Suggested-by: Lucas Stach <l.stach@pengutronix.de>
> Co-developed-by: Francesco Dolcini <francesco.dolcini@toradex.com>
> Signed-off-by: Francesco Dolcini <francesco.dolcini@toradex.com>
> Reviewed-by: Peng Fan <peng.fan@nxp.com>
> Tested-by: Advait Dhamorikar <advaitd@mechasystems.com>
> Tested-by: Alexander Stein <alexander.stein@ew.tq-group.com> # TQMa8MPxL/=
MBa8MPxL
> Signed-off-by: Vitor Soares <vitor.soares@toradex.com>

Applied for next, thanks!

Kind regards
Uffe


> ---
> Changes in v3:
> - Rebase on ulfh/linux-pm next, on top of the boot-on series from Dario
> - Patch 2/2 of v2 was applied for fixes; this is the remaining patch
> - Collect Reviewed-by and Tested-by tags
>
> Changes in v2:
> - Link the bus domain virtual device too (Francesco)
> - Add the per-domain links right after attaching, before pm_genpd_init(),
>   so the error paths stay symmetric (Francesco)
> - Rewrite the commit message: v1 described the ordering as a
>   parent/child effect, but the virtual devices have no parent; their
>   dpm_list position relative to the consumers depends on probe order
> - Explain why the ->suspend callback is needed, as asked by Ulf on v1
> - Add the i.MX8MP media blk-ctrl report from Advait
> - Drop Lucas' Reviewed-by, the diff changed
> - Update the ->suspend comment, the order now comes from the device
>   links
> - Rebase on ulfh/linux-pm fixes
>
> v2: https://lore.kernel.org/all/20261126164058.2373605-5-ivitro@gmail.com=
/
> v1: https://lore.kernel.org/all/20240418155151.355133-1-ivitro@gmail.com/
> ---
>  drivers/pmdomain/imx/imx8m-blk-ctrl.c | 31 ++++++++++++++++++++++++---
>  1 file changed, 28 insertions(+), 3 deletions(-)
>
> diff --git a/drivers/pmdomain/imx/imx8m-blk-ctrl.c b/drivers/pmdomain/imx=
/imx8m-blk-ctrl.c
> index 680a76b49ac4..0b70797e758a 100644
> --- a/drivers/pmdomain/imx/imx8m-blk-ctrl.c
> +++ b/drivers/pmdomain/imx/imx8m-blk-ctrl.c
> @@ -341,11 +341,21 @@ static int imx8m_blk_ctrl_probe(struct platform_dev=
ice *pdev)
>                                              "failed to attach power doma=
in \"bus\"\n");
>         }
>
> +       /*
> +        * Make the genpd virtual devices suppliers of the blk-ctrl so th=
at
> +        * they are suspended after and resumed before the blk-ctrl and a=
ll
> +        * its consumers.
> +        */
> +       if (!device_link_add(dev, bc->bus_power_dev, DL_FLAG_STATELESS)) =
{
> +               ret =3D dev_err_probe(dev, -EINVAL, "failed to link to \"=
bus\"\n");
> +               goto cleanup_bus;
> +       }
> +
>         bc->power_nb.notifier_call =3D bc_data->power_notifier_fn;
>         ret =3D dev_pm_genpd_add_notifier(bc->bus_power_dev, &bc->power_n=
b);
>         if (ret) {
>                 dev_err_probe(dev, ret, "failed to add power notifier\n")=
;
> -               goto cleanup_bus;
> +               goto cleanup_bus_link;
>         }
>
>         if (bc_data->boot_state_readable) {
> @@ -406,6 +416,15 @@ static int imx8m_blk_ctrl_probe(struct platform_devi=
ce *pdev)
>                         goto cleanup_pds;
>                 }
>
> +               if (!device_link_add(dev, domain->power_dev, DL_FLAG_STAT=
ELESS)) {
> +                       ret =3D -EINVAL;
> +                       dev_err_probe(dev, ret,
> +                                     "failed to link to \"%s\"\n",
> +                                     data->gpc_name);
> +                       dev_pm_domain_detach(domain->power_dev, true);
> +                       goto cleanup_pds;
> +               }
> +
>                 domain->genpd.name =3D data->name;
>                 domain->genpd.power_on =3D imx8m_blk_ctrl_power_on;
>                 domain->genpd.power_off =3D imx8m_blk_ctrl_power_off;
> @@ -417,6 +436,7 @@ static int imx8m_blk_ctrl_probe(struct platform_devic=
e *pdev)
>                         dev_err_probe(dev, ret,
>                                       "failed to init power domain \"%s\"=
\n",
>                                       data->gpc_name);
> +                       device_link_remove(dev, domain->power_dev);
>                         dev_pm_domain_detach(domain->power_dev, true);
>                         goto cleanup_pds;
>                 }
> @@ -473,6 +493,7 @@ static int imx8m_blk_ctrl_probe(struct platform_devic=
e *pdev)
>         for (i--; i >=3D 0; i--) {
>                 pm_genpd_remove(&bc->domains[i].genpd);
>                 imx8m_blk_ctrl_put_boot_on(&bc->domains[i]);
> +               device_link_remove(dev, bc->domains[i].power_dev);
>                 dev_pm_domain_detach(bc->domains[i].power_dev, true);
>         }
>
> @@ -481,6 +502,8 @@ static int imx8m_blk_ctrl_probe(struct platform_devic=
e *pdev)
>
>  cleanup_notifier:
>         dev_pm_genpd_remove_notifier(bc->bus_power_dev);
> +cleanup_bus_link:
> +       device_link_remove(dev, bc->bus_power_dev);
>  cleanup_bus:
>         dev_pm_domain_detach(bc->bus_power_dev, true);
>
> @@ -499,11 +522,13 @@ static void imx8m_blk_ctrl_remove(struct platform_d=
evice *pdev)
>
>                 pm_genpd_remove(&domain->genpd);
>                 imx8m_blk_ctrl_put_boot_on(domain);
> +               device_link_remove(&pdev->dev, domain->power_dev);
>                 dev_pm_domain_detach(domain->power_dev, true);
>         }
>
>         dev_pm_genpd_remove_notifier(bc->bus_power_dev);
>
> +       device_link_remove(&pdev->dev, bc->bus_power_dev);
>         dev_pm_domain_detach(bc->bus_power_dev, true);
>  }
>
> @@ -518,8 +543,8 @@ static int imx8m_blk_ctrl_suspend(struct device *dev)
>          * can power down our domains and more importantly power them up =
again
>          * after resume, without tripping over our usage of runtime PM to
>          * control the upstream GPC domains. Things happen in the right o=
rder
> -        * in the system suspend/resume paths due to the device parent/ch=
ild
> -        * hierarchy.
> +        * in the system suspend/resume paths due to the device links to =
the
> +        * genpd virtual devices added in probe.
>          */
>         ret =3D pm_runtime_resume_and_get(bc->bus_power_dev);
>         if (ret < 0)
>
> base-commit: 054c7e3b45d84e3f710471756775a3fe0740cd17
> --
> 2.53.0
>
