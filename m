Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797075031;
	b=iv1mZKGTCqYMb+PwkzQ5dT9yt6O2vueCoruBT4ARhSx76417r3ys5FkManDG3w/hH9a1
	 8AZRivMmlAVxQB0bmX7043t+7qqk82DeiP1IGNrg/uSO5wip0/gHzjkx0QmQgAU+7VOdW
	 hck27QEt4RB0Zv6q8xk/jq+TlQto8plpE9mo919uiz5I+eBDAk4PobGnXoLNXOwhnrGIm
	 x0DfveCqdrZJk4C1DrX2oy2Lrk098K+DDzNrWqPIOieRy+HVPqvsesXc8RUzYcPlMUutK
	 uDWv4jhu3xlJNRrVoMgQsYlJXQ1ub08HN1ulI+2pFogrsb7NbWrTfV9bA3VmtEO1cmA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797075031;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=PWHyBmdKQ2pmxBw8E04jJ3/XrdBB53Fp3ahCrHDE6xs=;
	b=LSdpA7RKdHWUSnUdICA3CJwaH+ivCbzQ7f4Ek07S7lSgW5vL0unVoXER59J48y7Vdlkm
	 cUXtn3PNhNThFuWtOC7AdWAOEMwkPmkd5KPu69e7eiDx7ws8to5qxkrfmjVKCI1FXPTwa
	 odGV/J4xwep/uCL9lp86ZLKzVk6/p5+9AO8y1D4YLe4N9ckqLs8QQ23DbqHjV2Rmofi8J
	 tO7mZ7AeZEy6jII51LyRNofrztTjG9CV69tto94+9RSZXV2hjzZ1cNTgJmaGl8mwt7BFn
	 dOA5eX8uns8n6ai+ll87y0d+ojk9XC6ZZYvCZVlrYci53MZZhZzlA2q8NSvUwfopcoA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bu2FKMp3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Z2QnyKKv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEEBA606A329
	for <linux-pm@vger.kernel.org>; Sat, 12 Dec 2026 11:30:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEEBA606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bu2FKMp3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Z2QnyKKv
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BC58dUP3806726
	for <linux-pm@vger.kernel.org>; Sat, 12 Dec 2026 11:30:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	PWHyBmdKQ2pmxBw8E04jJ3/XrdBB53Fp3ahCrHDE6xs=; b=bu2FKMp3tqAW6WMf
	uZPmrllBw4lr+XW7vSTjRn/0ruFZ2CtOmpA6EDHmiUJCityfeQgApXaYgZVR04HF
	Srr+dtQ+GO/J/V4glKQWiit21GLQpIp8ruWMKnOtmAnhsFqXTnFPb/lAs98qOZeH
	qksxgxWTs1aPNMYvDueqODmg/3KrwvckwbVNtaJ/UEKWIO9brZikyjv8WcqKmLgB
	AqKpR12uSGIsMXka6utfTx+MXZOT7HFg3LxonEmQr1GSFT5BQBuSDWXRa0yErSbz
	PbdtFj/h3S9rfUjI+zCrEYgUUGMMfuTOJ3Krw09AWh7Luty73AJFRjpcq3WiwZW3
	73/bEg==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyk60k49-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Sat, 12 Dec 2026 11:30:29 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cd652c0385bso1288247a12.2
        for <linux-pm@vger.kernel.org>; Sat, 12 Dec 2026 03:30:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797075028; cv=none;
        d=google.com; s=arc-20260327;
        b=TBhkPbf6dAXy1AXVnSx6OI0zGG6Cly0FeTaPFKv8PIz1cd9a5baANasqOl4fQUcPiQ
         ZHSoOBn7PXWHb8uAbYEiiuo8Qp93kpAma8q6kC9/2alLQOptVUaq4KIfYaEXAS2WfUDC
         b6uBcwhR/1tHsF4V+GRhpE3y1FEkOxfTJRTOV1eoSK/fIZrrtxLwCHPXs+CB3s6s3UIM
         TeKqQt8MetXcdcRcsfu9gYsAxX7Txll5M399OZSbsJjn39PBNCRY8TpQ5tbNdL6re6bg
         xoOxoxRir6MiWtTRiBBHR0jRcEi24yS6CG1pSIvRQ6C9JCb9+wrL7pAoW28kZb0MysKf
         bFmA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=PWHyBmdKQ2pmxBw8E04jJ3/XrdBB53Fp3ahCrHDE6xs=;
        fh=i5I0+k7/PPj80NatYLQBIr9hzsdhHYd5Qbd0HqsBnmo=;
        b=krLSb1AzENfFPur0thvkCNJPxtYX+f5x84VA/Dls4TjPI3x+9jSx5GCCHKowzJ9zNY
         fmBynSZcwBZ8DdjTJioqV40KDqxX6OxOwZ3hPNP84oqjURRvJS43YkTzgnhFbFT1x35f
         dXEzypqC973Jbj/gj9McVoYim8C5yw5Wn+5frqVqHP+z/YJ9r0wx9VD9P0c3ZzDhVZcL
         YJcu1LGMSpG+KOMExh4fi7gd9q+HfkhTg4SWiueGyvOJCm7gqvOVBnnlCk9EIR1k7LAv
         hWVvWTBVUzlfo7bbHbBfLY60eUqRt3qtusE9vY4WoV85rWYIiikxihLiCc4ls5dwuZzq
         yjkg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797075028; x=1797679828; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PWHyBmdKQ2pmxBw8E04jJ3/XrdBB53Fp3ahCrHDE6xs=;
        b=Z2QnyKKvfvYDsLlxJ3sW2CLUtrKT3FCD4z1q2Ath8qQA5yobmfn5FOVydU7BnaHyam
         OW3NSiKB0eBBNpdtJfjsW9JRwBuXXYi45UYBttWLqMYOaVl98H0Egb3jmQ31G+eTVllt
         cF1cWq0b2XSsedU/hYinB2PV7wlWziRMMuc/5E9/TCRV4l9pUXDooQUGwGsvK87p8AqE
         9pVeYFZderZoNAtXTixmeI8PlhFf00XEPq1D9DxXfsDQZarrJprZqnWjghcLjrPvYg2s
         BP4hikcPYT0wtFRZXyNarPWj4dgrc2n4VG9BdCEdoQSrOh0yyyHh0MDo/F11F3vKpNmF
         tiuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797075028; x=1797679828;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PWHyBmdKQ2pmxBw8E04jJ3/XrdBB53Fp3ahCrHDE6xs=;
        b=dEBoICBneJkPL7N0zSl1SWWbtkwhQ6uo3a1GViMmxFqJc3BzSYAKU3ia5WlgcwfX0m
         Sp5S4DTbAqYMkcdI3q4iufks6NTo1JJ1H+b3MQ8wPRDhwVsV4bk66Clw1RUtpoMh+czq
         5QO2g6S2Qs9FmZdLFOXJ4QvXT3G1vX03BP4h9yzus/zn/md5yN+ZcbpYhuYJ+V0cJ3UN
         tA0sL+2soMC+/vXN+leyx9bv/ypyF2swW0VENClZQQyuBbM8q2vZDWp0u4LNzRVeMhUk
         eFkm+i6zodqyjfH2zJfRL/sYPxReujDQje95iISSiUhLIXCm0gLn4qcPTzNVOKWFu2Cu
         FLkw==
X-Forwarded-Encrypted: i=1; AL+hErHaJbI/DArUsg6WyJi29wQDfMBff32xjGbCNnRivs9sc+s3lxShuHzMYcVEsLQXKvyG8KSDWKMkdQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z9CORHQv6z1dwPyvUCPrFnGnQHkRwGuqJr+jMOAiupdvLjQ+yqr
	pKhwMxr0KaBrHeK5GQ08CalSmdIj3MDp3UvEU0lQAk4wlaPOXT2HVQXipI0CZrsY8HbB5dV7AGO
	vDj9kv60SaNlBNmtPOH/2KN+E79qMNlEce95+2RqpjrrisguChEVgJ0eu23elyBAAZpSm4o6ahh
	dZ9HaZ1M12plXax4B4z3OrrTiqcLXOkpRp2mQB
X-Gm-Gg: AZFdTZc+S7+SaQG62lKBLZzC0EjXxgDDHIDCzfIhi7RrdlWvl3l8yhTN4p+IZE1/Gex
	xM2I+WQPW2HQ2Z9AF4SR6TXHNA9/bttBS85yD79fzSiUQIE8V7dX5Ve/mHw89HvQV2N1MEQHr9D
	6U/Jmoo/d4PHnQ5ToqSyoKicBpuOXyQEQ18iBu9+fLc8fgdS6IBxqA2GYu24rznN5SNo7v
X-Received: by 2002:a05:6a20:7d8a:b0:41d:f389:7744 with SMTP id adf61e73a8af0-42341619447mr515702637.36.1797075028120;
        Sat, 12 Dec 2026 03:30:28 -0800 (PST)
X-Received: by 2002:a05:6a20:7d8a:b0:41d:f389:7744 with SMTP id
 adf61e73a8af0-42341619447mr515683637.36.1797075027564; Sat, 12 Dec 2026
 03:30:27 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125000349.3385325-1-briannorris@chromium.org>
 <20261124160343.v2.3.I42273470eab028b2ae2e128d338783b5bdcb4e55@changeid>
 <CAPx+jO_Pjjqu3usy1XczyvMOH-Q+tgkZZF5xfTBpxFDJsAAgiA@mail.gmail.com>
 <axsFEJe0WMpfkRtH@google.com> <CAPx+jO_n4JfHynP982fyUNq32m=HFnzo-6biweDZtCnkPWqc8w@mail.gmail.com>
 <axyS6z5thLT99u0h@google.com>
In-Reply-To: <axyS6z5thLT99u0h@google.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Sat, 12 Dec 2026 12:30:15 +0100
X-Gm-Features: Aa3M54oG8i_G_t202fbp2ZVgb7pCgv2AfgroYTzt_23V0brLy58n1p-8Ok2o-Zg
Message-ID: <CAPx+jO8NzXegYghn5EB2_HKYDANHBBxDDj7qpVAGRqcgg-irZw@mail.gmail.com>
Subject: Re: [PATCH v2 3/9] pmdomain: google: Add CPM power-domain driver
To: Brian Norris <briannorris@chromium.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Thomas Gleixner <tglx@kernel.org>, Ulf Hansson <ulfh@kernel.org>,
        Philipp Zabel <p.zabel@pengutronix.de>,
        Peter Griffin <peter.griffin@linaro.org>,
        Tudor Ambarus <tudor.ambarus@linaro.org>,
        =?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
        Radu Rendec <radu@rendec.net>,
        =?UTF-8?Q?Jakub_G=C5=82owacki?= <jglow@google.com>,
        linux-clk@vger.kernel.org, Douglas Anderson <dianders@chromium.org>,
        devicetree@vger.kernel.org, linux-pm@vger.kernel.org,
        Mariano Marciello <mmarciello@google.com>, google-soc@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA0NSBTYWx0ZWRfXyY4uzRvnZ0eX
 f//3lWDiuwjFXQeuYJXP8h4v662QXUtdcqaZcjlDvibvpZFOVcTuNlMBQ038uIwXzXl7504w/WU
 Vt3O4DKuEsxnzCanvtoEDR3wl8rI8rp/iaVV46LCKQgzBi7qo9cObPs/Kx/BO74ezAyx67dO5Rj
 h/eMG8nL4QjjtfzQ1XVMqL6rdKkBiYQOFpZ3PajSYjN870rct/5xq4rsdKCbx6ePIFecSCOwuTS
 IXrFnpzJsznXmsH9XxuPfauTg6SfBoUR4L54xHmPjVzTaYkPax5AbOJqdaX5Hwu4g7XG9TTcD3J
 gwscqk/EH+OxmFWszP64HnM2cHulZwH0cq8tQ8YxkzqtNHkd8OvLPkdD2jTZQPfH7OUeKvgbjma
 2vADfCvN/YsIRq4xmk+YpNCPr1t+lsObgsD21DiImsCkgVTxVkT/ep4LnFLNez0tA+xJDrqgsmT
 WyuE5rAwBbk25p6DREQ==
X-Proofpoint-GUID: QHzd63LfJqUs6yrttIpuguWS-fNjKBGi
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA0NSBTYWx0ZWRfX+9rp5Ya+CBUH
 ZbLvC9yG7FywzLcu+jMd6/a/P2A/6fJ8ojlz8OAge+JJCJ2XVvFSNypOelxlQ64qggedyJXBme3
 5smgVuuVCeGYwQInVZ/ai+FIZONtWYM=
X-Proofpoint-ORIG-GUID: QHzd63LfJqUs6yrttIpuguWS-fNjKBGi
X-Authority-Analysis: v=2.4 cv=A+P5rKWG c=1 sm=1 tr=0 ts=6b1d3055 cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=3WHJM1ZQz_JShphwDgj5:22 a=cm27Pg_UAAAA:8 a=LUV0FBgvgUD8V-vLLwYA:9
 a=QEXdDO2ut3YA:10 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 adultscore=0 phishscore=0 spamscore=0
 bulkscore=0 lowpriorityscore=0 priorityscore=1501 suspectscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612120045

On Sat, Dec 12, 2026 at 1:18=E2=80=AFAM Brian Norris <briannorris@chromium.=
org> wrote:
>
> Hi Ulf,
>
> On Fri, Dec 11, 2026 at 11:55:19AM +0100, Ulf Hansson wrote:
> > On Thu, Dec 10, 2026 at 9:01=E2=80=AFPM Brian Norris <briannorris@chrom=
ium.org> wrote:
> > >
> > > Hi Ulf,
> > >
> > > On Thu, Dec 10, 2026 at 03:58:20PM +0100, Ulf Hansson wrote:
> > > > On Wed, Nov 25, 2026 at 1:07=E2=80=AFAM Brian Norris <briannorris@c=
hromium.org> wrote:
> > > > >
> > > > > The Central Power Manager (CPM) is a co-processor on the Google T=
ensor
> > > > > SoCs, as used on Pixel phones. Among other features, CPM manages =
most of
> > > > > the power domains on these SoCs. We talk to the CPM over a pair o=
f
> > > > > mailboxes, and we hide many of these details beneath a
> > > > > cpm_send_message() API.
> > > > >
> > > > > Tensor SoCs consist of various regions called Subsystem Wrappers
> > > > > (SSWRP). SSWRPs and their sub-domains can be powered on and off b=
y
> > > > > interfacing with the Local Power and Clock Manager (LPCM) associa=
ted
> > > > > with each SSWRP. Thus, the power-domain mapping tends to consist =
of a
> > > > > "LPCM ID" (the SSWRP) and a "subdomain ID", although the mappings=
 are
> > > > > complicated enough we simply expose a single "power domain ID" in=
 the
> > > > > device tree binding, and figure out the rest of the details by pe=
r-SoC
> > > > > tables.
> > > > >
> > > > > Most of the complexity in this driver is in the hardware tables, =
and the
> > > > > mappings between domains.
> > > > >
> > > > > Because it may be useful both for reviewers familiar with the dow=
nstream
> > > > > Linux support for these devices, or for future developers looking=
 at
> > > > > adapting/improving/adding further features later on, it's worth n=
oting
> > > > > some major deviations from the downstream drivers:
> > > > >
> > > > >  * Use auxiliary_bus. The whole CPM-interface structure was rewor=
ked for
> > > > >    upstream Linux, so rather than a bunch of DT nodes and platfor=
m
> > > > >    devices, most/all CPM services are simply instantiated as auxi=
liary
> > > > >    devices from the CPM driver, and share the same CPM DT node.
> > > > >
> > > > >  * As a corollary to the DT restructuring: we eliminate the use o=
f
> > > > >    per-domain DT nodes. Downstream DTs would describe each power =
domain
> > > > >    as its own node (with #power-domain-cells =3D <0>), and a vari=
ety of
> > > > >    custom DT properties ("irq-safe", "always-on"). These are all =
encoded
> > > > >    in the driver's per-SoC tables instead, and devices simply use=
 a
> > > > >    single cell (power domain ID) to refer to which domain they us=
e.
> > > > >
> > > > >  * Use devm more heavily
> > > > >
> > > > >  * Drop 'no-auto-resume' feature. This was a Pixel optimization t=
o avoid
> > > > >    excessive power-on latency during system resume. It required u=
nsound
> > > > >    overrides to basic genpd functionality. I assume it should be
> > > > >    replaced by more aggressive use of direct-complete eventually.
> > > > >
> > > > >  * Drop CPM_LGA_LSIO_S_CLI_GPIO_IRQ_SAFE_ID,
> > > > >    CPM_LGA_LSIO_N_CLI_GPIO_IRQ_SAFE_ID, and
> > > > >    CPM_LGA_LSIO_E_CLI_GPIO_IRQ_SAFE_ID. They were not actually us=
ed
> > > > >    downstream.
> > > > >
> > > > >  * Drop debugfs test helpers
> > > > >
> > > > >  * Replace a downstream "GENPD_FLAG_ALWAYS_ON" (but only during s=
ystem
> > > > >    suspend) feature with simply applying GENPD_FLAG_ACTIVE_WAKEUP=
 to the
> > > > >    SSWRP_AOC domain. This domain is for an "Always On Compute" su=
bsystem
> > > > >    on the SoC, but it also can be powered off temporarily for res=
et or
> > > > >    similar. Any drivers for this component should simply manage i=
ts
> > > > >    wakeup status properly, to ensure it stays "on" in the appropr=
iate
> > > > >    system suspend states.
> > > > >
> > > > > Signed-off-by: Brian Norris <briannorris@chromium.org>
> > > > > ---
> > > > >
> > > > > Changes in v2:
> > > > >  * Move pmdomain per-SoC info from .h to .c file
> > > > >  * Remove custom pmdomain debugfs 'state' (get/set on/off) file
> > > > >  * Restructure pmdomain SoC tables for simplicity and readability
> > > > >  * adapt to cpm_* interface changes (devm_cpm_register_rx_callbac=
k(),
> > > > >    ...)
> > >
> > >
> > > > > diff --git a/drivers/pmdomain/google/cpm-power-lga.c b/drivers/pm=
domain/google/cpm-power-lga.c
> > > > > new file mode 100644
> > > >
> > > > [...]
> > > >
> > > > > +static const struct cpm_power_domain_desc lga_pm_domains[] =3D {
> > > > > +       [PD_SSWRP_AOC] =3D {
> > > > > +               .name =3D "sswrp-aoc-pd",
> > > > > +               .type =3D CPM_PD_LPB,
> > > > > +               .lpb_id =3D LPB_ID_AOC,
> > > > > +               .flags =3D GENPD_FLAG_ACTIVE_WAKEUP,
> > > > > +               .on_at_init =3D true,
> > > > > +       },
> > > > > +       [PD_AOC_CORE] =3D {
> > > > > +               .name =3D "aoc-core-pd",
> > > > > +               .type =3D CPM_PD_LPCM,
> > > > > +               .lpcm_id =3D LPCM_GENPD_SSWRP_AOC,
> > > > > +               .subdomain_id =3D SUB_AOC_CORE,
> > > > > +               .on_at_init =3D true,
> > > > > +               .parent_id =3D PD_SSWRP_AOC,
> > > >
> > > > I think it's better to model the PM domain hierarchy properly with
> > > > separate PM domains/genpds.
> > >
> > > To be clear, I think I'm already doing this? See how cpm-power.c
> > > registers all domains (pm_genpd_init()) and then for those with
> > > .parent_id, locates the proper parent and calls
> > > pm_genpd_add_subdomain().
> > >
> > > > Moreover, we have generic power domain DT
> > > > bindings to use to describe parent/childs domains, I think it would=
 be
> > > > better to use them rather than hard coding them here.
> > >
> > > May I ask: why? It feels like this complicates things (see below), an=
d
> > > I'm not sure where it really reduces hard coding or makes things more
> > > flexible -- we need fairly large tables of fixed per-SoC details in
> > > either case, but now we need to split them across DT and driver, and
> > > avoid any mismatches.
> > >
> > > Is the main advantage in utilizing shared registration code (at the
> > > expense of a more complex DT binding)?
> >
> > By describing them in DT, we can allow fw_devlink to see them and all
> > that comes with it.
>
> What are those benefits? Notably, I think you're not actually suggesting
> a new 'struct device' in here, and fw_devlink only operates at that
> level. So I don't think there are any new devlinks here that didn't
> already exist.

Genpd creates them for child nodes, but doesn't pay attention to
power-domains-child-ids, yet.

I was mostly thinking from a consumer point of view. I guess there
must be some consumers of these child power domains, right?

>
> > > > Please see the power-domains-child-ids DT property along with the
> > > > genpd of helper function of_genpd_add_child_ids().
> > >
> > > I'm not sure if I understand your full suggestion, so I'd like to map
> > > out what I'm interpreting, and see whether the implications make sens=
e.
> > >
> > > For the DT: it currently looks like:
> > >
> > >         cpm: power-controller {
> > >                 compatible =3D "google,lga-cpm";
> > >                 #power-domain-cells =3D <1>;
> > >                 #clock-cells =3D <1>;
> > >                 ...
> > >                 // potentially future additions, where CPM may contro=
l
> > >                 // an external PMIC or other components:
> > >                 pmic {
> > >                         ...
> > >                         regulators { ... };
> > >                         ...
> > >                 };
> > >         };
> > >
> > > I think you're essentially requesting:
> > >
> > >         cpm: system-controller {
> > >                 compatible =3D "google,lga-cpm";
> > >                 #clock-cells =3D <1>;
> > >                 ...
> > >                 cpm_pd: power-controller {
> > >                         // does this need its own 'compatible' ?
> > >
> > >                         #power-domain-cells =3D <1>;
> > >                         power-domains =3D <&cpm_pd PD_SSWRP_AOC>, /* =
~21 more entries */ ...;
> > >                         power-domains-child-ids =3D <PD_AOC_CORE>, /*=
 ~21 more entries */ ...;
> > >                 };
> >
> > No, this looks awkward. The node has a cyclic dependency to itself.
>
> Notably, the only current DTS user (commit d6ee7c681427 ("ARM: dts:
> ux500: Add power domains"), in linux-next) also has cyclic
> dependencies...

Oh, I will need to look at that, that's not how it supposed to be done.

>
> > Instead, the "cpm: system-controller" is probably the correct place to
> > specify the parent domain with a #power-domain-cells =3D <1>.
> >
> > Then for the child power domains, a child node in DT should be used.
> > Along the lines of:
> >
> > cpm_pd_child: power-controller {
> >       #power-domain-cells =3D <1>;
> >       power-domains =3D <&cpm PD_SSWRP_AOC>, /* ~21 more entries */ ...=
;
> >       power-domains-child-ids =3D <PD_AOC_CORE>, /* ~21 more entries */=
 ...;
> > };
>
> Hmm, I'm still not sure how that one will turn out. The hierarchy here
> is up to 4 levels deep, so that's a lot of new artificial
> power-controller nodes. And it means my genpd driver now has to
> dynamically walk its descendants to create a bunch of providers.

I see your concern. The part I am missing to better understand is the
consumer part. Don't we have consumers for any of these child power
domains?

>
> And it again makes it even harder for the clock driver to find the
> correct power controller node. (Or, perhaps I'm doing it all wrong in
> patch 4?)

I will have a look.

>
> All in all, it feels like power-domains-child-ids is most relevant for a
> cross-provider hierarchy, and not necessarily for an intra-provider
> hierarchy.
>
> > >
> > >                 // potentially future additions, where CPM may contro=
l
> > >                 // an external PMIC or other components:
> > >                 pmic {
> > >                         ...
> > >                 };
> > >         };
> > >
> > > Notably, this requires a new node because I do not want 'cpm' to have
> > > its own 'power-domains' property -- doing so would create ambiguity f=
or
> > > the other functions within this multi-device (i.e., it would appear t=
o
> > > be describing domains that should also attach to the clock controller=
,
> > > reset controller, irqchip, ...).
> >
> > Not sure what the problem is with that. We have plenty of cases where
> > a device node represents a provider of multiple types (clks,
> > power-domain, reset, etc).
>
> I was specifically talking about the 'power-domains' property, as placed
> on the same node as the clock controller.
>
> In such a case auxiliary_bus_probe() -> dev_pm_domain_attach() would
> (try to) attach those domains to all of the above devices, which is
> semantically wrong (even though it will fail, as there is likely more
> than 1 domain entry).
>
> But I see you were suggesting inventing new DT nodes for these
> sub-power-controllers. So that concern is not relevant.
>
> > In many of those case, it also make sense to spin of an auxiliary
> > device/driver per provider type from the parent platform driver.
> > Except that it makes sense from high level point of view, it also
> > allows us to put the clock driver in the clock subsystem and the
> > power-domain driver in pmdomain subsystem, for example. You should
> > probably do that here as well, if it makes sense of course.
>
> To be clear, this series already uses auxiliary devices for its genpd
> provider, clock, irqchip, and reset drivers.

That's great!

>
> > > Is this structure what you're looking for?
> > >
> > > If so:
> > >
> > > This adds a little complication to clock handling. CPM clocks have a
> > > dependency on power domains. This is easily expressed today, where
> > > clocks come from the same 'cpm' node and can simply look up their kno=
wn
> > > firmware-ID -> PD-ID mapping directly on the same node. Now, they nee=
d
> > > to find the 'cpm_pd' subnode for this. Doable, but would require
> > > teaching multiple drivers to memorize the 'power-controller' subnode
> > > name or some similar scheme. Is this what you'd like to see?
>
> I don't think you addressed this point. Specifically, see
> cpm_clk_attach_pd() in patch 4. This is much more difficult to do with
> your suggested DT structure.

I will have look and get back to you.

[...]

Kind regards
Uffe
