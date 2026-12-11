Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797002882;
	b=4GbdYunUUJ2RQ/rML98uivOvTWLKn7K/kEbsoxAT7eiXyM4JU1s0JT8rrsTL2+j6nRhG
	 Sjdq6sv1xUlA8wmVdgNoHfATeAF1KVTGljd0XOauUrmLJhfS76Zpdeoc758NSPPDtgGzz
	 mNQR66JbVsq6Rb/Lvvrsbis4RigHOVbv8RVG+B+MvQ7eyAGeTxWBoFjW3vICIqJMfMat3
	 pwmDiRAhntx818/BPyyt2Ni6KJ7W0CbGGvGszdutW7l0tl5/QEFG/T6/Q4X59ejMxjfiS
	 kuw1iAyZT76UfgKgjnM19Nk/tGnPRkQhqZ4M+lpq16JAvneWMRismMSUnwGP+2yhjUw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797002882;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=WbUHUdnlPn0IonrOD51naphoAQNWippNVkpYG8BD0wo=;
	b=mo5icr30kFu2ZMHdebg4EqEh2HCWbEMilKq3Ekt1t1Q+DgKblaCUHVU4nybWz/sziYcN
	 cNt4kWqVhNIsyxmcqnaxfQfdPULMSGXJAQoWWjptgN8P0jxPHSwssznBPMXg1xaFscQx1
	 51iprFW/MUsUs3IjaEqYLcIS52jlewbjIEQBTQbdSJnDljD8hgMf8+17et9nZDkDSGA1s
	 loKxaifggD3jyxb5bLaywvtvLnSO9b3fLik+smXpVOE93GYNAwBs2Sroup1kCYmO+QtZN
	 deM4949x9pl84qkhghCPo+CtzxlwEJ/nhSCvEld0zBOBhMWannZTDL8nxregir7VvjA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aKLO8gb3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fhjX+6y6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A263606A32E
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 15:28:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A263606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aKLO8gb3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fhjX+6y6
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBEvPOu511262
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 15:28:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	WbUHUdnlPn0IonrOD51naphoAQNWippNVkpYG8BD0wo=; b=aKLO8gb3w7bvZ2VU
	kM+5PI+PieeG5mIFXweTxB8zKbo5UDQWcyaA6XCnf/WZWkL82/GasJ/2Uf4cFmMJ
	D64Q/W8xTAOeakpOHCIZyj32NVIbP+aPdFcs4lYahtmgaLaNWc2aq64i+bb/eQDh
	QDnygunavWQSn0VYL2c9oLyKtG5jFg5MCtouP0QxAUAsGglBAEsbMwoWr3PlwrdM
	xGooqIlcJUxBYhr0lFmyeNQ5a5GdpaC52YBSzyjjr7PhOOc2eBHUOgj5+P3TRNrW
	BhSy3nCWpSoycdYAWVU267XdhIiVpyXPrluQa+4VE5D9sbEIz/YYtb12bsC39MDh
	oLY26Q==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbsv1w19-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 15:28:01 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-99c47fe8cacso768596241.1
        for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 07:28:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797002880; cv=none;
        d=google.com; s=arc-20260327;
        b=sYzD3iCyPibervuFhlZTA853nwRciE+0LUO/Lz84fc4ed/fz2N+c33kEjbfbahdzqh
         I/dti6bWboySaCcBja4zguwXNNPnDlXUghXsP6bDug4drowEkrEUnFYsZI18Tv9vftOP
         xR+wqB6+LIW3ttji5ndTnzJMugSL1nisYe92pfXqqzMMr6tAJCo3S7Lagputf/gtnMhg
         cmU3Tiv7GdJMJKL86W/giJvpJEGOIJyL2SidsWzKTXxrnqnMX+x8GrUqCmBLjuexRBmE
         ZctYEqgRRiHt8VxS72SXxHdmerSuvn52rVa9+bT398h0B3r514RgnuE6Ntf3L4eJlzuT
         Pq2w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=WbUHUdnlPn0IonrOD51naphoAQNWippNVkpYG8BD0wo=;
        fh=V+HXXghGhAUwLlYD4kDAI4FDnd/qGIzWIRdfKE++tKE=;
        b=d1Q1V22kJlTxr13JwQbKj8gIPuRbzHgH2zJIzTnA2vck4hS6HGW5vVw/0Da0yLJTl0
         H6lEdYv6N2qYBcP/AMyVlpGVbOTT6ZJoitMsH83hrKz/4N+0RSgusgG354NyBCyRIo3Z
         OmX67lmOuP4vQAfODZgcqp4DeIwORhZyLYUn+5PT0oRqdN0C5xAY79RiEbia8zCTSTQJ
         P/0v/TVeEz5ldrQZI8r/dKz0hOjyMb9z9JQIaRCx9cJl0UlIqs4Edxv9djBz1TS74yMZ
         QjCHGz+0nNnTD324Ll0vdhicY6h+R9Ktgx51e5BeLBZ7TrnB8mg3gf5i+uuNh9A+u3KN
         m3QQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797002880; x=1797607680; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WbUHUdnlPn0IonrOD51naphoAQNWippNVkpYG8BD0wo=;
        b=fhjX+6y65SBFhR2UuCzPOFoZBtyTTdwyACB758fs7sdjzNFhYQGVxaCeQhhBxgJ0f8
         19yJ8OP46g4hkMGu7DZdpPDqZ9YFHe0iKQ0uRw1ZB9pR0H+dqStM/axSKd6vf27KHRdy
         Zzlkv6DkjqCkDuFWCMFeR83TKMTxTfgWn+fiER78JGdmxMr5P/888wFhAF3d3+kM2N4v
         A7G583PEzf/Bjl0gviemU+uufEDHcux9DOZHYH9dugepKSh3UbJUWQyf2sx5IblMytUP
         WcZCQcFhVSdLQ/mFUk6ABm3zlYqxooZmf1lvvQhNcSYnwTd9BtnfTcGdZpQ3slI5P6kQ
         nXzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797002880; x=1797607680;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WbUHUdnlPn0IonrOD51naphoAQNWippNVkpYG8BD0wo=;
        b=GwgLHK1jj6FGeaUs36At+iTPJq3AWnwYp11K9gG3Wb9Yxft3jfRM/fTIKyW0E6SHm+
         c24mUK0XPBrLy7RiYqwo3NghI+t4qDXFaj2qtK4jxjeXbhw14hBrDIn0evw4cIqIuRJ1
         /HT9ZO5G9Frx+3KiPSQvlDL758xXKT8i0dXcCCP1GdhWq2ErIjRi01qV8cnhgXQLzgfz
         F1yqRGdV0hyzgGcufrGLG2ZD4Kz3zkrKHTkGGTbyDxFWWDNhLQ/ybIa2Uu2tS0faBpKy
         a9NzipVUoSeVrggSdZs1j5T0MLmfYRg0uHw5gjiqvjV+vaYWGwtdJA4jrHrgqCMkii7D
         6GAg==
X-Forwarded-Encrypted: i=1; AL+hErHqxy539MbbaoqXliZXtNGsJgdM0d8Y5klK5Gbnj1gpaVYWc71ZV1sTVVs50/mZZcHbpr5vvc66gw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHxp3FLeIkXAOW6Apv0GH4lY5DL0icCginaVaXIVMHaoo93kees
	nVQPcu79AGgr3OePWeEN0b/QEKv8/w7j5d4iDdwSlBLcBIvqRXXj3Vd7YQ32MSLUMG9TfVomek5
	hFLD+0enCfe8+LyBTWTHWXQepvLqYl0fTn6PDD93+F4jJEjOjLejXMdyPmcgNFngNbsukwJBrPl
	kaBFNA9ZFOpBL+kbFlZr1kqwjReEhqGP4iXX8u
X-Gm-Gg: AZFdTZcm9p/N+5G2fgHRyRNaZSa58PXBrK0Idqj9F2GDj7d2MO/oXnQMgVg1OHYeDQh
	GwHuQcYMfVhhzGFPvuH44k22gkrgxOv8amrlQxYYRju485/wbrrvdJsgbtWZLj90JVymw7pJT1N
	0uS+G1T4RLUtt/dpaE8hx4wXzDQ694WemsY4mFtCzdZGh16AMeO6aLmn+waz5wpe2wP37m
X-Received: by 2002:a05:6102:91d:b0:7db:f6c:c550 with SMTP id ada2fe7eead31-7db732f4650mr2369807137.30.1797002880349;
        Fri, 11 Dec 2026 07:28:00 -0800 (PST)
X-Received: by 2002:a05:6102:91d:b0:7db:f6c:c550 with SMTP id
 ada2fe7eead31-7db732f4650mr2369776137.30.1797002879850; Fri, 11 Dec 2026
 07:27:59 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202-04-k3-pm-unlink-v1-1-44e1be19fff9@kernel.org>
In-Reply-To: <20261202-04-k3-pm-unlink-v1-1-44e1be19fff9@kernel.org>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 16:27:45 +0100
X-Gm-Features: Aa3M54po9aABrh4-OFEOcf2jgB1SAqqrrORnqnfJMz_dlb--KWMkYPCuyvwNfEo
Message-ID: <CAPx+jO8rW_9nTO=Xf6+UdUhsyQic3TtQesPiMw6N9QbjuQmE1A@mail.gmail.com>
Subject: Re: [PATCH] pmdomain: spacemit: Suppress driver bind interface
To: Yixun Lan <dlan@kernel.org>
Cc: Ulf Hansson <ulfh@kernel.org>,
        Troy Mitchell <troy.mitchell@linux.spacemit.com>,
        linux-pm@vger.kernel.org, linux-riscv@lists.infradead.org,
        spacemit@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: 7WvvVzjK1jkbRUGBdPYCfP0fCBf8_OwJ
X-Authority-Analysis: v=2.4 cv=EttHPicA c=1 sm=1 tr=0 ts=6b1c1681 cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=Um2Pa8k9VHT-vaBCBUpS:22 a=bC-a23v3AAAA:8 a=VwQbUJbxAAAA:8
 a=6GS0Gx379cQHF4yyJ1wA:9 a=QEXdDO2ut3YA:10 a=TOPH6uDL9cOC6tEoww4z:22
 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA2MSBTYWx0ZWRfX8TT93y9+AE4X
 6RNCrpUoQukVk4oFe8EAwTjmHLxsF8peCCFhRftie8QHX/mFD2K7E9IGhFtqBlcq5IPqFVd21+k
 8hbCC3E17UhONal9+dHc6S2g3LThZrUR66WPgo40SPn5PXyUyTXjkeWGdo5aE2q40vOU79zgfFW
 KR71cRFnKTrBAyzPMmu/ticn2J6Pnkr+pe93eu/3whyirFssXK+YIcXa5uQK0yAw9BobHTHKgeh
 8M7i0TS+SZLYOCKlnchFOxroY3WDa1OWVX2SqoCRW10xnbHBw82NZKnQj2jXklM6Av+clxMEgOM
 WscUH8KO+kMp2qn44l4VAW/XHUsQLP2fi2FZbWRGZyXOHocUV0EDmDff9Yv5Xl9ZACESZFLE8lS
 QUBG15UPTQqeF/Q+WFVNMUb6TdD+xLjd8o0iQlQJw79PgTU5ysKBj1RPx7Tr9PCbg+BuuAaMFVZ
 rHjajMkU9aMy89ZrxNg==
X-Proofpoint-ORIG-GUID: 7WvvVzjK1jkbRUGBdPYCfP0fCBf8_OwJ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA2MSBTYWx0ZWRfX5pmf7YaZO3ar
 fFIOukpBii4iBo+O8lKPHCxw0aSYnPcQ5ZGYouiPSv7m7ra65KTdBUC75kXhbhaobsiNh1DPpMz
 9vkiOGgYzR1FeTIavQiAUw0nQGKdJ/I=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 adultscore=0 impostorscore=0 suspectscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 priorityscore=1501
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110061

On Wed, Dec 2, 2026 at 10:25=E2=80=AFAM Yixun Lan <dlan@kernel.org> wrote:
>
> Disable the unbind/bind interface for SpacemiT pmdomain driver, so
> the sysfs interface of
>  /sys/bus/auxiliary/drivers/spacemit_pm_domains/{bind,unbind}
> will not be exposed to user space. It will avoid a kernel oops when
> access pm_genpd_summary later if device detached.
>
> Signed-off-by: Yixun Lan <dlan@kernel.org>

Applied for next, thanks!

Kind regards
Uffe


> ---
> Per discussion in this thread[1], Suggested by maintainer to
> disable the bind interface.
>
> Link: https://patch.msgid.link/20261112-01-pm-device-link-v1-1-8932e08623=
78@kernel.org [1]
> ---
>  drivers/pmdomain/spacemit/spacemit-pm-domains.c | 3 +++
>  1 file changed, 3 insertions(+)
>
> diff --git a/drivers/pmdomain/spacemit/spacemit-pm-domains.c b/drivers/pm=
domain/spacemit/spacemit-pm-domains.c
> index 9d77d3f4c182..8f3f9027b0df 100644
> --- a/drivers/pmdomain/spacemit/spacemit-pm-domains.c
> +++ b/drivers/pmdomain/spacemit/spacemit-pm-domains.c
> @@ -415,6 +415,9 @@ static struct auxiliary_driver spacemit_pm_domain_dri=
ver =3D {
>         .probe          =3D spacemit_pm_domain_probe,
>         .remove         =3D spacemit_pm_domain_remove,
>         .id_table       =3D spacemit_pm_domain_ids,
> +       .driver         =3D {
> +               .suppress_bind_attrs =3D true,
> +       }
>  };
>  module_auxiliary_driver(spacemit_pm_domain_driver);
>
>
> ---
> base-commit: 6d18e4c50cb03b45cd36e7dd837a503088a102d4
> change-id: 20261130-04-k3-pm-unlink-44399ed21004
>
> Best regards,
> --
> Yixun Lan <dlan@kernel.org>
>
