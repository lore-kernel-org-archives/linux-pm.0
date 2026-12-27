Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798406027;
	b=aOauMo1WH7am+elKG0gB2mjjMM+AIVdiXuqtvUSCKEnxkwBe9S6nTOnoVljn121tFjQ2
	 hHj3wTx6d/vhT1oAk5tJ0bTEUSVSnp7IGSJoYQlooyeNXR2v0gbtRhy0mxn9r17eBqRd9
	 boNNuyrdYdsRXw2PcNDiq22M17Qmujc153VVxiIYQss60iCtgQU0EPny2BtqkIT8BBCrp
	 yWw/8MqWvL/rc2HOZ8nHFIJ0/q0+rxTy9QEJWn+/d8jIfJZPPcC2FtBTK5KctdQARymAy
	 FwgpZHejTDdld5PR3Z8mYwJI9CQOSveCKhgN3X9J4fWW+JEOFf5vHCY2D4GIxu+0ySw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798406027;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=tegkOSZzlruVE782wYVQzUjbH8h4EeksxDamWobODrA=;
	b=VYk1mk/f70ykAwlg77JG0iHK9CRW9yZd6EC8QyXplMFg9Lxo2+lRXkGYvEvMxgrHfT2Z
	 ksef1yqPHt0Fx2kjZdfXVEUHYfp9Zuso90z4TJSyGrNvXiSVI7ZR63TMVBGZVNAE2NQCM
	 KcINZfBnpj7nV/HtoJehLCZnCtpNwwdqmNhYKfV8W913A44j4ImJbKtxryeCRA7XdQjze
	 Kibw59t5yjGtwIq122ix/o+R4zeXBWsq+ycCd1PBAbb6lDm9MGYpHT3IW4mLigZR84F7q
	 Oox/wNSuPCotpw44bFc9KfubMh7udVPFh7+MGpgk8cXl7qCfog/FY6m2QGC1P2Fl0TQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Dtc9XlHv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DmFHmuZJ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E749606A32A
	for <linux-pm@vger.kernel.org>; Sun, 27 Dec 2026 21:13:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E749606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Dtc9XlHv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DmFHmuZJ
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BRK13kB596965
	for <linux-pm@vger.kernel.org>; Sun, 27 Dec 2026 21:13:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=tegkOSZzlruVE782wYVQzUjb
	H8h4EeksxDamWobODrA=; b=Dtc9XlHvJO+PTThWxFbCDUB5HQUimcdsZgxppTkN
	oaMN69+GVv4I7wSsgc4h2UsJivPyNJzcYz0G3lMHeL99QfVZ2OJf+hOxTnFNzbF3
	C+iwRHk8Uxe2sY+UM9/wDD9IPffkErZsqAqbCGb+JRnY0txvq687ghg2MD50wARq
	DmmdcfJxIt+zE31MkyU9qarPsskLWbZBxCModDXA/C0XPOIeGRtGz+qzxcBA1fiB
	0Dd3NWEQiTYe0s0AROgK5X3FMoaye5wKA5gHleUYAYTHFN9B+/Q2yK2K+/qSF/Bk
	mkqAp07KodrTJ92LMc2/f9DqGejjsXQ/igPcbFZmSiDZ4Q==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt5y7k508-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Sun, 27 Dec 2026 21:13:45 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94e09c4d687so667276185a.0
        for <linux-pm@vger.kernel.org>; Sun, 27 Dec 2026 13:13:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798406025; x=1799010825; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tegkOSZzlruVE782wYVQzUjbH8h4EeksxDamWobODrA=;
        b=DmFHmuZJlu/lrYqnTF1JUSdX03NKVWvVjxW0ZerSj5WP5bvoDPBIdzzD5mgUC4NfzV
         sPxKzDuwbNQZsDFsPCZtSuIYelcBwbcdpYbSzGkaSbyXQ8A7iYulAtV6VBVkCOZFgvLK
         p0iNfjxQ4/dHtQIV+iUdGqJE4dQ8fa51OJ88nNYOHwRMnA22OhS5NhCY9xK/Bu/Cox97
         sULVL5TFv4fkzIZtMGFoXPUq0u1HDhHLKY2bCZBnNeQ8X0VCHaE8RjucsEwQFczONMrK
         ZOXhMWky1v0V/jRNvpR4z9sg/gqHtPJ6Wby7egvSj0nljrAoQ8zeq3h2ajwV3isSmsP7
         Hg0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798406025; x=1799010825;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tegkOSZzlruVE782wYVQzUjbH8h4EeksxDamWobODrA=;
        b=Fd0haFpFrDmsXCtfdMIg8PXwQOjJIX6+a0t5zgL6hxo2NR4gaZaZ7ycSPKlM1BHaPt
         uZzGmGz3jHoT7vOjPbuEaTZmkb27rZIkxoa/F8SxAJR5wLppmdHMJTB97vnFpJ1iLAga
         /QT6RrOGBQlf3//Imdfa8FjTCChAF+diemy3o5msu8msz3eYpTAxDGeSSdb3C2iCIdSQ
         uFZhaYrOvJi9+I9jXhSIS/LtpQyGqqG05cwbkIEMomI4ALWEFDOajytVPXBt6jB4l8FU
         ExWmJ0+zyb+E+sIhp+220gLvFX89JLpCKTIfJIEIGAqVFE1792vLEeNYRCtAK4tiGe/0
         OZ1g==
X-Forwarded-Encrypted: i=1; AL+hErF5cpMU8fyEFe01/B3lwvDQ9RjBY6uJj8FoFiOI/Kk/lHTycJwkudUVzFyPoyYG2+K332VFJ+SW6Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uEq1C6nyTnMEtHdoNbTnpqc36t5bCUiCXwKh9Cgi/oxUmb98O7/
	nmndMHHEl2mesJir7TViCOrRxZlKbD9q5+VJhoC7GmqQsMpukhccefs/wbhYiLa5H3cxDAD1wXL
	z+02gcSmoYVF5PaFzC/MdsjJ+KGHYyyd+qet8HH1DcaCdrY5+7GMDDMhjWsOp62n4HRthgeA/
X-Gm-Gg: AZFdTZciMNS+x/p8HjvFBYfymdYi0gpsdKnbQpJbry9LA0UGWM5yTNbTVJXXauRyrH6
	X2xx023l+PBFWRyniX2tIIvjuvg2JYrgTnjQqgETZ3LQbbOg8EgGyS8wF907lcS0ljZaAu+jU/7
	Dh9lII4LRq05HKaA7ZEjk7S5e4QEyfVg3zAxrrzEQ6NLFohTQ2Hep51DatnECUro6Msig28Lo8M
	7/ulfEZKnMgcn2dvjE4SQjlpUOHCpeimW8J3XFNGpDa3bLMrT3YuQkvcwfslAEbUd9FqttvGTbq
	QURFAV8S50t7SZaZtbb5fDNR9gTB+70OwYK0VVcqofVFJbb1nzp7ImBjS2d736jYXT7kE7ymWyB
	1qIjsrJkJNLie6gQfOgq2XwXEkcM6HbTtcWb1Gya8sKevXKFewd1WXCRzyGot9kOrtm0Am366XL
	3b9uw5uZMgikE88EiJoRxO2zkU54kR0tPoqETlPdjHmy+GfL+ja2aJ8r1Umt7wNP7sVsy9bsV/
X-Received: by 2002:a05:620a:2a05:b0:964:8e23:9a9c with SMTP id af79cd13be357-9648e239fc3mr176550585a.39.1798406024668;
        Sun, 27 Dec 2026 13:13:44 -0800 (PST)
X-Received: by 2002:a05:620a:2a05:b0:964:8e23:9a9c with SMTP id af79cd13be357-9648e239fc3mr176546985a.39.1798406024178;
        Sun, 27 Dec 2026 13:13:44 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5c67080e2sm2740666e87.1.2026.12.27.13.13.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 13:13:42 -0800 (PST)
Date: Sun, 27 Dec 2026 23:13:41 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Xilin Wu <sophon@radxa.com>
Cc: Georgi Djakov <djakov@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
        Bjorn Helgaas <bhelgaas@google.com>,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Manivannan Sadhasivam <mani@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-pm@vger.kernel.org, dragon@radxa.com
Subject: Re: [PATCH] interconnect: qcom: sc8280xp: Keep CN1 and PCI0 alive in
 the wake set
Message-ID: <fiqub2dh4eliqdl65z2rf5rgyfp6hfd3xa7npuoof325r4mje5@n7j6hene644l>
References: <20261205-sc8280xp-icc-d3cold-v1-1-931b141891f5@radxa.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261205-sc8280xp-icc-d3cold-v1-1-931b141891f5@radxa.com>
X-Proofpoint-GUID: gKpxOdqdt806QbEsUOQHpspOSWiB_fRW
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDA4NCBTYWx0ZWRfX4UXI/L00hWMz
 6AZKKfIeC0VXiykZWp568mqNDrnMrTMRbX7MRN/6ubfVQ7Htm70vxBkVXD1WtFf9ltlTuRx9vAr
 wVMe/6Z8MfdeD3o+vdTTBbZvnauV543BFEGlnYMEhgogYX8YIA4ZjZIdAYQozNLc6oxF8kIk4yM
 rz12JOmcHCnb4uPkjRkpTeviirfilUDpuKykhFLwlnILmBOXdB6E3Hh1wZB6cr77ZqctPX8yeIP
 NucGOXWyHT5hPKNudfllos2zzYs8KEcdiz0BZ8ZOXdhC8rnQ9NMUyiwFOKgbsNMupbaXnIysZ+F
 mhc5bCPuLgUyFXPSzAapvGhgs2zPul5zE77ziXJNB8AfvEKChJtte/n/NDGBJpSzmVB5SHs93Mk
 lk5tFMVAneid66EqI+3K3nISDaL/bg/FJd4QKaCvFkI3bhsTuLAASM6SrCGJrVHAc8jgYX8kK9v
 pwkTSLfzOTYy5kreB+A==
X-Authority-Analysis: v=2.4 cv=M77YuCws c=1 sm=1 tr=0 ts=6b317f89 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=ksxQWNrZAAAA:8
 a=EUspDBNiAAAA:8 a=uC3DvZ5CLso0GXyetRgA:9 a=CjuIK1q_8ugA:10
 a=NFOGd7dJGGMPyQGDc5-O:22 a=l7WU34MJF0Z5EO9KEJC3:22
X-Proofpoint-ORIG-GUID: gKpxOdqdt806QbEsUOQHpspOSWiB_fRW
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDA4NCBTYWx0ZWRfX7ZQwQsODpWPj
 cvmXDaNmWhhxsuoqs7DI+F/RMALWq+Ux/0OTXnwgWHV1Sn4Sck2lQZcL3UrBkIl/QrLkoQ/ZPRw
 BMQYFj4TVK1ShdB8MyOZyWAlOvEJLxo=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-27_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 lowpriorityscore=0 bulkscore=0 adultscore=0
 impostorscore=0 spamscore=0 suspectscore=0 malwarescore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612270084

On Sat, Dec 05, 2026 at 11:39:58PM +0800, Xilin Wu wrote:
> When the SoC leaves its deepest system low power state (CX collapse and
> AOSS sleep), the secure firmware (icbuarb_target_d4_exit()) restores the
> QoS and safety registers of the aggregate NoC, including those of the
> PCIe master ports, e.g. the XM_PCIE3_0 QoS generator at 0x1712000. If
> every PCIe controller is in D3cold, Linux holds no vote on the PCIe NoC
> (PCI0) and its configuration path (CN1), so these writes hit an
> unclocked NoC: a fatal NoC error, the secure watchdog expires and the
> board is reset by PS_HOLD during s2idle.
> 
> Mark both BCMs keepalive. They then get a minimal vote in the active and
> wake sets but none in the sleep set, so the NoCs are clocked again when
> the firmware runs on wakeup, without keeping the SoC out of CX collapse.
> 
> Fixes: f29dabda7917 ("interconnect: qcom: Add SC8280XP interconnect provider")
> Fixes: 2cc0e7454c78 ("PCI: qcom: Add D3cold support")
> Signed-off-by: Xilin Wu <sophon@radxa.com>
> ---
>  drivers/interconnect/qcom/sc8280xp.c | 2 ++
>  1 file changed, 2 insertions(+)
> 

Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>


Tested-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>


-- 
With best wishes
Dmitry
