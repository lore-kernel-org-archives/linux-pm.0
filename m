Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797347938;
	b=q8jXeP7lcFOrJwfy6v08baCHMteRDQslACqfcSR2YI6/d0zk7uJKYl7q1Mqkej2Qe+O2
	 B21uumyAbz4LKDk19LeagLmlrYR+619FXh/Uf27k2Zndd18lTq/qZfswhejaK/ZSmQRzJ
	 fP6xXEAjGYDrOhKthzSDKtEVWdkvzSdkEoCE9YEbTW/dEo3Oe6BRY1g+mknT0ixdkNNOU
	 roMEHnBP6ftYw+SBj8hiq6eegMs/fTrbJXFv7dTXzlqBPDIiiTp+gWe+mpsTMshWL2LFs
	 bjS09TuHMrEuAIMm1/nJWAFXzDnvQFXxm2o681apaMNmYP2OMzqnYRZqWyR9CFEK9OA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347938;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=qnwp5272WThgzLAE9futLf1yxhWPvm7mrTI+ju9mLzc=;
	b=nscptH77kCvo9D0YWCHnCevYcDTpOQdSaPDvbrnKBZ+tA5Db4goruVyJSCV22spa1cIR
	 9wMUEP9FTf2lc4zwmFK/GyXsJ5zia7e8zAE8M5KMdgboFCDJtwLO2tePnYpkxO0I770V7
	 /mSDDvLtxPfBqSjV9dye1mFeafyj+lMnirNzfgu8YJHmQZvxy/KDo7ia+q2ka8tS43ymo
	 6aJ8BxfYe2g1U+GjaQDpG9IAHpYJ9OYHtL/+cCNrAdYCjR+hN4yTUgiAASEVaeTaR+Omw
	 6Trm7T7nSzASc3vIWBZnx3oH4QZB/Al7iFNxi9CDDk2Upx8ooYC5t7FAck/ixRvKkRg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hKgfaLoo;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fY5AdwLx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80B52606A326
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 15:18:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80B52606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hKgfaLoo;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fY5AdwLx
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD15623191589
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 15:18:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	qnwp5272WThgzLAE9futLf1yxhWPvm7mrTI+ju9mLzc=; b=hKgfaLoo5IVdyRLq
	TxmQie1b/kSWLj+SNgvLFVUNl90QnxEyRG5dGBSh8dMhbbXhBIsERWrS07lgXpRc
	jBNl8Mc6lzLuvLLl429RjI13zSZHxl2tRLrKkGqWUt3tROWp4fENGMRhAMU3GIaw
	2uCs1Op4Ksepf6G0Mnm2bSycqHe3ksWF/vE99EZdLS3qMlNgUVcUdZkM8NQ7VHvI
	MzbD1EQYvIJsdOaUEkif06ZvtB35L15Z1gZoPwlcT2nfCqb5P2rXpP/zOevldYaK
	f8vdvEz4s6vH7s87e6+u9ALijomewlP5ouT7RgpdcSpWOtwhoZvmDxIdtkGEJFi2
	dRqb0g==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk17e22b3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 15:18:56 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f040056fd0so8298605ad.1
        for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 07:18:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797347936; cv=none;
        d=google.com; s=arc-20260327;
        b=ozVrwY+viylzQVcPgrUpWd3GyZjY9PY2x3rwJ8WyGPCL0leqYch7O7Z0PwCK8eh3nQ
         pBDNoXS3zpoqHtYVuRekXr+XXzp9l/3cIBqszE+FDHhN5wTS/caUILYChdwf6hi1dfF7
         j1oD+BGU1d6iy7c8LPL47LjQBQJPgVmMRtA2CeWKKHyriFw54ovWxQeIRkUv4rezTnsy
         h5CaLX9Mbdxy3ZMaH1bL4LLmJZkwWkr4ET+S3KDouC6VkecjyfhZZmNt1Lnce0u1Sh3r
         kzz5091V2VA3+FDqmhu3FuaJmpUjqwK1037MQ5rz8dQY392sfYHuCQZ3d6+JWWjA2q5V
         d0/A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=qnwp5272WThgzLAE9futLf1yxhWPvm7mrTI+ju9mLzc=;
        fh=rBh/hnkupWyiUyGiDk7ZXrxGPiebW4Mk+2N6GVHBez4=;
        b=Vgngq1qcuVBSIQL5PHBF81ygvjBbXfeL0dN1SgsxpO22eSsziB40LhIbDJoEcjp0DE
         oPAHgV/DWu2r7AaWO0C++YS/SkvF6rsM1b5IK+BK6bvacHPY2wy0Ttab+2TZ7VMk/H//
         ZGlEbEKZIKhR7oNIt98Ebxhjxkt90HWM27Jvqjeb4N1n7FyiEtXgTLkZQFEbcFjOIQR/
         gOfHeheo4Su1L3mlKJoSEj8dy2dXUa+o//xQ2QOFaRYYrqyZEKVu6WjFBJAccnGVCDIN
         MlbVFRjnv00mua04Q7iIDN6fMXJnh9G1+W2ks9DX+UNnd5sf5/+U7JeYRd2Et+G6MrjW
         LZWQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797347936; x=1797952736; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qnwp5272WThgzLAE9futLf1yxhWPvm7mrTI+ju9mLzc=;
        b=fY5AdwLxf1DgBPjSbwV9PgIx41qVf2exu/aVQhIWGot8TFkSlBd4HkCnAeikTYkHn3
         bUo93yl4+sls7czEt6ojzP2Yzs7uDxmEzWda8pxFP93Km5I0vijoJ4hs4lhdX1S8vOWX
         5ycZ97IfMJ6v5L7X3ieYP8dmDZat/TGXSjiKgCmzVHf8klJILTuchzif+Si8og4/RhJD
         8HC9GGrdjyehP9BPUGoUuZSA3hqHyOphC+Y2ZzGvfULUjhA8FGZLnEM9M0ydcrTKoAug
         6zli3eCmV6B+M9TaefWm1yurCrPcNK3KtMm47h4gOR0CGh27eZSUrhOOjXn9zBO12Eun
         iHLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797347936; x=1797952736;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qnwp5272WThgzLAE9futLf1yxhWPvm7mrTI+ju9mLzc=;
        b=eRhsgh8jJnqTqoyX7sEeA4nu8Fki4gotrckLyQusj9ok1chnSuluXQqPsoviPLKBPu
         Lnl2K4bDcgeQTZbzLU8UfYNXTCu7J2J8rhS/2eEOpv254cfkxqBMUMLrzr7JkjBayqct
         Xog3TvdyZWTZMAvptWpeKF+n4ljMwB/anEwQ9QbLOQGjRUWjlPvLMh0rcjr6iWNRtRjT
         dwIwG+NLuOXS7v0kGOxpcRAGOw4aYnt1URSDBmli/JhSOIyLGlMIjspvXKI6aGt3GNfL
         UJ85j6riL1mZKebxzswAtTyazQZW5obRsfUDhd6VB45zBJOgnWbI05lpwBcqkzmW6Qe7
         4hAQ==
X-Forwarded-Encrypted: i=1; AL+hErEvSudxuR8t0WaLhyS98aPT9Ku3mtqsaW12SG1UbCtUgk/Dmi++UUwYXIAmaHoLvCWoevW2BsKKSQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHQNZXNp/nu+rxogaE8U7Ry3wq+WoDN6kQ65usU7CwodlKgEklK
	tC8aqrx3qne0odG/To4U/ydARbzF0UmoZvPXGxK3Gs1s5At/SgYq5nKfbZcDhYdPgBnDvYP7EFz
	ZxvFncfZttgAUg1Z1SqzqdXqUnW406g/cd000Upub6DIim8h7nwXOFpReJcPqjKhQHtUq8urbWv
	3G9Y5Oo3/2jwQnAELQqhz229mZdjFExVZVCq/O
X-Gm-Gg: AZFdTZdZWosTcd3mMep45gLVj9AgDSWrMA0FfvJYDqfcvekS046rvRmqtYOXZOeOz+I
	PYr4cf65J90Pg5gXo21s/Tlm6SurRYxw+DhQH500cZDztwmwbVmHWBGBgifLWMMLzdBAXVYFgfZ
	ZKYbditSkfO4Fc5AvNAMxhi2Ziww2Ip3cWAKfPuZKrfzAF5qBWc2cPl5v3bDe2Zs3UB2GP
X-Received: by 2002:a17:902:f70a:b0:2ef:da1e:46fe with SMTP id d9443c01a7336-2f504185612mr18568225ad.39.1797347936006;
        Tue, 15 Dec 2026 07:18:56 -0800 (PST)
X-Received: by 2002:a17:902:f70a:b0:2ef:da1e:46fe with SMTP id
 d9443c01a7336-2f504185612mr18567805ad.39.1797347935477; Tue, 15 Dec 2026
 07:18:55 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260508123910.114273-1-ulf.hansson@linaro.org> <CAMuHMdU4mrUrsw2MhtpRspgroUD0+5QmYAwPBivWyz0pVXEN6Q@mail.gmail.com>
In-Reply-To: <CAMuHMdU4mrUrsw2MhtpRspgroUD0+5QmYAwPBivWyz0pVXEN6Q@mail.gmail.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 16:18:44 +0100
X-Gm-Features: Aa3M54rpLlEwjuD0ejdHQZevmy2g12ZnSRqdr2uIbw83f9tq67K8lr2garSFHLs
Message-ID: <CAPx+jO_7smv3KDsSR4GmpgJYC6cOsWdekasTc7WyCfphWTaDyw@mail.gmail.com>
Subject: Re: [PATCH v3 00/13] driver core / pmdomain: Add support for fined
 grained sync_state
To: Geert Uytterhoeven <geert@linux-m68k.org>
Cc: Ulf Hansson <ulf.hansson@linaro.org>, Danilo Krummrich <dakr@kernel.org>,
        Saravana Kannan <saravanak@kernel.org>,
        "Rafael J . Wysocki" <rafael@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        driver-core@lists.linux.dev, linux-pm@vger.kernel.org,
        Sudeep Holla <sudeep.holla@kernel.org>,
        Cristian Marussi <cristian.marussi@arm.com>,
        Kevin Hilman <khilman@baylibre.com>, Stephen Boyd <sboyd@kernel.org>,
        Marek Szyprowski <m.szyprowski@samsung.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Peng Fan <peng.fan@oss.nxp.com>,
        Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>,
        Maulik Shah <maulik.shah@oss.qualcomm.com>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Thierry Reding <thierry.reding@gmail.com>,
        Jonathan Hunter <jonathanh@nvidia.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfX0SGO5zNONZYl
 iblPCMBSDkRDS/w9aZRIgTCQU7OBaogPX92sARTBR6tziUVZBqTxx1lyJW93mxeYe0zBPV5D0Pm
 3SS0UA750TGktb65v+/VOHwt8hfd9jY=
X-Authority-Analysis: v=2.4 cv=W8atxhWk c=1 sm=1 tr=0 ts=6b215a60 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_K5XuSEh1TEqbUxoQ0s3:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=tBb2bbeoAAAA:8
 a=KKAkSRfTAAAA:8 a=Snfm8Cy19WiAfHaAaqgA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22 a=Oj-tNtZlA1e06AYgeCfH:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-ORIG-GUID: m0L8nlxhY9EmWghkwkpDQQapCxY6lzKW
X-Proofpoint-GUID: m0L8nlxhY9EmWghkwkpDQQapCxY6lzKW
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfXw27EblkbLicf
 bf4ISDEu/acSFRsyxTqJ+bddjP7o64IhUZRWJPNxPZZag/kO/HUH3iszaGS/K7wwLh2j/nm2HsP
 MIJkmxxPEO29eVnSx+CWi0RQuyLO3LIkdXtRZhG2/U7TyGqtlP23VgpDERSd5Ctd+pISsYxLXT/
 BV2AwrphV4bT/0IZv+JhcR2gFh4OE1xRfxyBoHacJnpJHn7KiQ0WMMFPP34EQ+PDfhH8wlElayq
 V6Sbxe+yPx1C28oDFYoQ6kct2ey62zeyFJDgJADIBpf6Z7VF6pBIo8g5I0Gz7mcOCsYR8LRbFL6
 O337PlT0LQ0lznpSS7NPWK8SDmXloENJAswWHLkZ+VVT2H+6Va8TWVmdQ6WkyA+ZJgTIEr8+0wp
 4/mLixIdfxUb9BMm2JMHESY74Jnq2aiUZ9J84calx6S4EL48QXivqA1dNLUQ+/zflF+WyRpOc8c
 ofI+S6Bo310pwyxzZjQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150060

On Mon, Dec 14, 2026 at 3:59=E2=80=AFPM Geert Uytterhoeven <geert@linux-m68=
k.org> wrote:
>
> Hi Ulf,
>
> On Fri, 8 May 2026 at 14:39, Ulf Hansson <ulf.hansson@linaro.org> wrote:
> > Changes in v3:
> >         - Dropped tested-by tags from Geert, due to changes in patch2.
>
> FTR, I had this series in my local tree for the last half year, so
> Tested-by: Geert Uytterhoeven <geert+renesas@glider.be>
>
> Unforunuately I have to drop it, as it conflicts with
> "[PATCH 1/2] driver core: Fix race between sync_list flush and driver cle=
anup"
> https://lore.kernel.org/20261209132530.168320-2-ulf.hansson@oss.qualcomm.=
com

Np, I am planning to submit a new version when we get 7.5-rc1. I will
keep you posted!

[...]

Kind regards
Uffe
