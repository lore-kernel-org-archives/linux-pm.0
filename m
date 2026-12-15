Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797327656;
	b=1q1Ro6NbZv1R4TiBbsTNzdAp+l9OW8znbV/0mv3paa4mZaGxCc1wJH5vzr/h3/TD3OQP
	 iJ1YyIKsznMJKoU2+7eWuvydGBUMoyaVhLuZVqoQloEgifPVnSZ1L1IZiDRc6+Me97K9I
	 CYEhf52UnQTmRInIJDqiK/CY8YEVM9p80ife/zIS1qNIauZDnLqlTbu5J92eybmQRkelr
	 mnbNIilshSbpJwaBKwqSPzmPCCqkUG6aOug46Z5myOA+Y17zRxlaiIBggpsj4PISru2Iu
	 t5qd1a4Sm/eQZphNYxvPxQahQ2jOIUzTYtLibFgNG4uWosU4oHimetmsVfl+lb+nLEw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797327656;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=M0GEfiixeB1xhTSHVFq33ozAAIrOWiGMfP8x1nBZD/0=;
	b=04MZub2cSCzKbRh/Nq4iDgPJVarszPsrm9iNIM+BjJnwjaZJN6yKfcGSe1Ymu72eeHGb
	 Vs7lhxGZoduAQbO/Dos//2X+AKLOx+4OCO+DSKrPaFgi0DHgONo/+mDHAxW3zZlguk4xq
	 vPkmhugEe555wactTLBUhSCZ/dqDV7EJP1zRqYiXQ9yloL31FUH+hKT3JJmshFeY3KPqc
	 d3zyS/ALEdBn45wqdvG/uIf94ZuB9frH4jm4taC6U8c/NQZjkpIxd0jP9MPMXm7WAIibs
	 eYTXVB5KI8pw7f/5GVFyPZsA4DsQbB75VPEuoGcBNXWiLlv7Xo2oEhsqy7ho6xa3jkg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QHayfZFn;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LzEPHA1i;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC39C606A31D
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 09:40:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC39C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QHayfZFn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LzEPHA1i
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF5Xw5D4029526
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 09:40:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	M0GEfiixeB1xhTSHVFq33ozAAIrOWiGMfP8x1nBZD/0=; b=QHayfZFnOBUxcqgo
	5xprwOl4aw35Ss34TuCj8+P2nHFBjtYcihvuNvlXMdHMkEcg+15b+EtUrHBREPSW
	aKqwyiW0UVaaYSR8vabwanJusqAesDh6IuZzYDuGD3i1ZvrytOEmoAr1Z/p4TGWY
	vDPWqYbdmi3Rxcg6X8SXyT3PYSadCKUpPMbPBtRsgbDfkwUqGYISBaJzSWGFyjqQ
	gc3ybRiXppdAoCTwVnHoKVGUHyE2RjUZlYmKoVQ2QQc9Z1C3W7+4Kn7dDYWMS27r
	gOuJLar+8AiVYjVujBY8z+YanJoAW0Hw2GReiKUzjWSFIZLxDnkAy1MilZPWrYWZ
	YRgsEA==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjyh09059-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 09:40:54 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-944138ed63fso97336285a.3
        for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 01:40:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797327654; cv=none;
        d=google.com; s=arc-20260327;
        b=lBufwDOXkOuSpNV7s+46miQ75fDwlj1ItFeAuB0V0vnv6tLI2rXkUsERbdxsaPC+Rp
         Qm+dlDElipquHS/t8MXUG+8qGAAgmH+O/s51+Bnqbk8sKB1S+kRE6Ok4PUNKl+0gMLHL
         MZCqXuD1hXxUETSqoCGMMcWzto0PnA21Z68Ei2z6234HFyWUwbR5tTO6IgmHXkai/d/7
         BRgOPc87g1WZ1TJ0YSpjnPk357vARoKAnsKPvgvNQu+2qHi8mS7QcZ0TGALID6bB8qRb
         pW5VKhGYihENx6olZA/g+TmEJOq6JuGIsE3Bn9bqMl11RCLA+38WkA3SZv5tn6xhWWOY
         Pbow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=M0GEfiixeB1xhTSHVFq33ozAAIrOWiGMfP8x1nBZD/0=;
        fh=vhjfFSN7AaBXjHFMM8J3LuCwoVVe6oKf7kBd+D4PFr0=;
        b=IhITFvbGL3kJUKhtvzJigewXE9odKHV3C0VxicWYQ0yeGAmcsk0BWi59r0TsO70fNM
         RWNUzGUOLbgZs6DwtU2dkBbBElYJ+Vi3sLx5909OMfAckOy5wj4um6vKaAUCc+xQvIyp
         27oGeUGwKh/9WnK1xOAuI+4IX79GHAtFT6G8kXJm9ddlDNH7IQF/r2hL/tY4UOX3Qn39
         /KRO8Lc/qw/AwS8ghdSuGtDupRVOj5oEcHG8hvzdw/H5epLhHRDjb42zgy6SU3nNK7ZG
         t3JcSVj9BBgY6Lpp43oFd0PldF2t54/LyfFZbd6lMuZvOMlzSUTVdlrkr5Z1aP2GXHss
         bMyg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797327654; x=1797932454; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=M0GEfiixeB1xhTSHVFq33ozAAIrOWiGMfP8x1nBZD/0=;
        b=LzEPHA1iP3Pp7ZBS/36U05RVCUkfqf2tqilHbYRVSY6XAKfRMPWiHM8SD90Yd+o8Aj
         TlV1NolI8vH/92cKtpBmaEhamtoeDyQKvVYGpdjz0ie8VlFRMA7VUGLUlj2Go2N5Vpv0
         +zPleb8DEARf9Pdfw0hltTa7cwTjxY2LqdALjkfEJL0tXiO9+QBH4Mxxvfs0o8aKN0A/
         PmkALr/tkN1fjxFdXkRdF2mgQXxCQuHg9r/0XeI+C9f9CkfmArpsRwgOBBx9mLr9D8Y8
         +/YGSekT/6pW/JP1rp1ixCFpWPYjbx4E13vU1cGplFDbe12nbzX5sJHRqDav0XnVsKwf
         1foQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797327654; x=1797932454;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=M0GEfiixeB1xhTSHVFq33ozAAIrOWiGMfP8x1nBZD/0=;
        b=HmK+L+lqyAOtH1riP6UgOzXUl1J0DtCaQgdZr+vy/855IzYYyEjX4Sp4azJeI/7NKN
         Lb44BomFTUDTF48luzdk12glKordFd9aLbhwUANoIBD3n3vFH+FTccOyNmUnr5qs3uAt
         6sN4xeyPMSS+L18bzU2qAa56/xtq/gfACDHDxmoB/UjG4dawSMO3lfzuICzYt2xdqzxc
         ail68hSBo1t7YvfGMC7hvcKdgmcha3fV49pAZRZ260LZYG3/yZC1IpYuS0ykyZfBxrhE
         z9+bBphtTm9FVbQVbkmTWHhl/QiluWes5glH5kilXCrKfPkOPvVnJgPshteJWAvgm1ux
         g+sg==
X-Forwarded-Encrypted: i=1; AL+hErGyGTay4XK4vqWUa69OUTO7FsChNCDZH0iz7St2YjCLGQ6+4zdc3Cr0uzlA0KyhAY/Z/b9fAqjLnw==@vger.kernel.org
X-Gm-Message-State: APuU4Z8sXssaGoNsTsv8aQwYktyODMWdjcLGjaex9cc0y2PxO7zpbYKQ
	S5dAI+597gne6dc+4urDOcvqbKu+SmIQwiaE0CMGS4DW3lJiGbSh2rPQExgJfmSFbb5LQq80rqj
	zWaPwj1x6/ZcX18UYW7UBoo+nsH0Mt3zX0udNDsTE3d/HCbSHEfLjlZigwqHUHmh88+O6RDoIFk
	FKrC9B0xb4/kVKVzH5EOSncwfy4f5OIlok83P0
X-Gm-Gg: AZFdTZdPStPpZateQBW5Ny6DDjWuum2vrLUQWFcTLCeqIjsPUz+V0BOaUVNEtw2NZrz
	t380SFp5qGlf1i4WCD34+PU49D70XlUGwvW/eV7JjToeHv+pw+w0uv67mEyfxFzuN0xoQNmIbjT
	RZXQnUmN432xZ7VVJQdIhX33UMenuiCz0stwAIrBdpnh7qkCASOBxT1ucI1WLAn9whVpQwfP3K6
	GQBF5O5IIUN2MG07agsmK4OrYyvuplwP4joAOV78MW0pZGfJaE6uzajYPK/yR3BwnBr6Ds4ArJc
	7kTIuoqMBBv/DZcKkidnns4s5tZr//1HiKZUmEI=
X-Received: by 2002:a05:620a:700d:b0:94c:9f1b:829e with SMTP id af79cd13be357-94c9f1b89a9mr680685485a.4.1797327654035;
        Tue, 15 Dec 2026 01:40:54 -0800 (PST)
X-Received: by 2002:a05:620a:700d:b0:94c:9f1b:829e with SMTP id
 af79cd13be357-94c9f1b89a9mr680683785a.4.1797327653623; Tue, 15 Dec 2026
 01:40:53 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261110-clk-leak-v2-0-d044cf0c3f1d@oss.qualcomm.com> <20261214192356.3931825-1-gollusciolorenzo@gmail.com>
In-Reply-To: <20261214192356.3931825-1-gollusciolorenzo@gmail.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 10:40:42 +0100
X-Gm-Features: Aa3M54qZyZZH6IMSYmMgpuQOsUidae8ESDpx6HC2Bw02kIvHFZ40nVhnnHipaDk
Message-ID: <CAFEp6-09MMQYG3EY=8mhDv4Z1uFwNRQ_Bvpp7==XqoShUHHyfg@mail.gmail.com>
Subject: Re: [PATCH v2 0/2] PM: clk: Release clocks across runtime suspend
To: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
Cc: rafael@kernel.org, pavel@kernel.org, lenb@kernel.org,
        gregkh@linuxfoundation.org, dakr@kernel.org, johan@kernel.org,
        linux-pm@vger.kernel.org, driver-core@lists.linux.dev,
        linux-kernel@vger.kernel.org, nihal.gupta@oss.qualcomm.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzOCBTYWx0ZWRfX9bDL9HD9VQ+R
 6SUwCQuKpEjjTnkDFkVCKk34PEEhbLPAp0xzHm/AILDgFPAiMGX7PP52Fc6ySekFKBvVwEvu5Bu
 Lln47wOrmEXvY9PC7vMqDb4S3y96K2sD2zdcdDKSXlPSbylmeX7cZMKR6p+ODtNis86LEMa3GBn
 Gv2GbFVcagRWwfKUyKc7vUoKdMNRVzUB4wdCdS7z97oGKpVa6gSwHlntdPXxWkxNHKjBGi+cDdl
 kXfPI6DWRlUE05he5ejy3dYgFHOXCEzNA1VKNTbF8hHHhh3WBLRUfjP0K0yO6MNG56USSyi32XL
 gXNyKMgj4icKckxfZqpZg5+DvZwZ3l/JRKZKhVODBdVc/EP6QnQW68f3v9yXqlTpGRFiQfKT9zo
 V92N2Oh9tsCc7jRXWOpR5YF5+fW4h2vXxOtC2zjfTk8M95c1u3hSIulZqC799WbBgcZkJo+vJtH
 y810Q2uxvVVyNSDo9Rg==
X-Authority-Analysis: v=2.4 cv=TdwDJhQh c=1 sm=1 tr=0 ts=6b210b27 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=Um2Pa8k9VHT-vaBCBUpS:22 a=pGLkceISAAAA:8 a=_Tc5YG0JWsqvjDyoAAgA:9
 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzOCBTYWx0ZWRfX1UV/SlU6xley
 hnNlSGMxzy91PfmXXlCq8W4jEyLCpJbSvZmT4c4z7WbVEllcvg6YjEyyZd89GuyBpl9ClEpZML0
 TALbXCwwPpxIlH/gikj+l/AuCQEMMu4=
X-Proofpoint-ORIG-GUID: GehIUwlFdXunAalhKkoGYku_tnfZ7PO_
X-Proofpoint-GUID: GehIUwlFdXunAalhKkoGYku_tnfZ7PO_
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 impostorscore=0 clxscore=1015 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150038

On Mon, Dec 14, 2026 at 8:25=E2=80=AFPM Lorenzo Golluscio
<gollusciolorenzo@gmail.com> wrote:
>
> Hi Loic,
>
> I tested both patches on a OnePlus Pad 3 (SM8750) with CAMSS using
> pm_clk.
>
> I toggled power/control between on and auto eight times. The prepare
> and enable counts for cpas_fast_ahb, cpas_ahb and gcc_axi_hf went
> to 1 on resume and back to 0 on suspend each time.
>
> I also ran three s2idle cycles with RTC wakeups. I sampled those
> three clocks and bi_tcxo at CPU idle entry and exit during each cycle.
> All four were unprepared at every sample.
>
> Tested-by: Lorenzo Golluscio <gollusciolorenzo@gmail.com>

Thanks for testing this Lorenzo!

Regards,
Loic
