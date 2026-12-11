Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797002876;
	b=RqMt2HS3ZZQ/D15yofG6Y5gp36fGZ6pJHNH9mnQoKViKrC+CUBhmaBIPKLoRYmQ5Abe2
	 R9Cfaw4tsaU1GNSr0+hGAmfa1iUkqtgRfZO5ccx6Mo5fWpAtlIzan6fOE9tmXv6vBzmBJ
	 nlhAgNdhSO2D21wMW7/nZ6hF36vdqTpzVfNj+UfspCyf2QNnQKK9IBJv5hnoETwCIfcwC
	 z/tjzgtQUiYsobfeku9urAmj0FRdqWMygTP0MOiQbPFfG2gFsdscfJQ0898O0HjKLsYbm
	 Pa5GaCyeRa/Edhu4RViq2W7zuR/hDYpYt/vw7u7wT9u5PHdNrcqCuGD0SEcXz7VR6/w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797002876;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=yedxNRrEIXM3eLC8VV5xRwgTa2z0ySrly1g1rBsDRzE=;
	b=gt+qwT35c0lcocdSrXQbx5Q7enoEnHwTP5AmdahV8o8tCQz9BdChBbyVZ8OuOBX4esGr
	 bqubptDYF5wQvpWcTxNAXqw7dnEznOT8fYBKpVPO6Uqnm9kC2BtQT7A8Johx63A0qRqCs
	 1CvCg3TP0boEIvSm49CFi7VagsS5wsTLJAX6n+lPIt/1bixe68JALxMLbPLSMN+zgBcEp
	 Zoq2xWandxVm92kEXc4C97Yc85B0PYq7pK/CHE8gd+HIaDaMq//Qw90TKBDTNmlHK7vA8
	 FgwfNOqr3BVLKfA+yga8L/rxF1wCPEtXRi/wHJkzrLZasIj4MVYTjIpyrNSo4pmUoeg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pRqPBwn4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KRtJ3xVo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8C97606A325
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 15:27:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8C97606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pRqPBwn4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KRtJ3xVo
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBEvUKD3775324
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 15:27:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	yedxNRrEIXM3eLC8VV5xRwgTa2z0ySrly1g1rBsDRzE=; b=pRqPBwn41FzROLwc
	Dm39VuZ6cjd2ev5V7ChsVjrXZYFueUMG2saG1WStC10lz1o1kbWgEbJCSoM8ZE7F
	nYx7TpAIIrQTbh4SzhH+0IYqgaGzG4FdV6p4YfLFoH2IbDmN7paErDugpS9iQYXn
	hBJOgtvnVdywoJNFQA0V+ZaXHMrtLg7XfMfkHqMfjZdUBbdmMyMgQXQUkJGCbd95
	77hCwTWco0t/sWCokOjdNTYAPovnOzTOqRSj6ReO/KRWNwHN0fbF++BuDUp7VLsR
	MKLBc2Sae/dmPsYuYLXEsL6yHwnzNaNt/ZenFP9W/gaqyUElxILMTDaDLEley4i8
	x5U/UQ==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg3hw3hr6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 15:27:54 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7db179783f3so971549137.1
        for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 07:27:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797002874; cv=none;
        d=google.com; s=arc-20260327;
        b=LDJz9kEcK+YMsBJnuFH6g++4eKaZon/eiweT4Cy3n2FHMBvw/cDnOgrcLTaTsxHWVg
         zzWyYXmSMq1gPHLRVBJKgx2fhSy41iUPeaxP72+iRxBcMJ43ocSS7Fg2kgGsQGg6ZFlq
         K6RI/y2YvUXrZH4JDUP1MEdYs11rKSg5Rs8L2U63xOD/+nBy1hQLBzScctpb/XS1gr4x
         TXnnM3SAwwX5TEbRrBMNjcszlzfbFR0EjWZXXbmf+CEr/GNLK7+Bkexutfr0yaA88Urb
         BD7PLLNeeHREXAq6HnpDeHf/zhwjz+v+/Ncs0u8LyV+cx0cciQnOrXThvKG+LHa4RCKH
         wjPQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=yedxNRrEIXM3eLC8VV5xRwgTa2z0ySrly1g1rBsDRzE=;
        fh=9d/dHfVFo6dECxDi2dADWxLW1VcHa4Zl7NCA6mFuXs4=;
        b=W0R3iJujR+K1IXqERjDqWgHKg15XZTPEXzrB4b7CvQPYld+3DIB3/nhORi+SGgKW8e
         f11IdeayMTX2Hab/W3elmIakJgsaPFe0fvL7v+54OwYn0p19N1UVo4o8km+YO4sHoHtr
         7H0WfZtmWcSuT+QKs2vjUJjZe41erhUuy5FKHihnqWanF/iyGPmE+GJK6WoUrRCGuVUc
         2cnWmAgMyAhRK1f026uxwP6b9NMMOCoZzz5/sSbfu00YID7JPE/6C3rcrdDEyZNg/iUM
         npGOfhL5Jzx+aTSQSbe0F9a3yzH1MbnXNIFUWXp2WwfUInyN/AIpaRxnnChRlRML2xku
         jTTQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797002874; x=1797607674; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yedxNRrEIXM3eLC8VV5xRwgTa2z0ySrly1g1rBsDRzE=;
        b=KRtJ3xVoDVwnZZY2DMV+JZar/ozeKiMPwkpOdtq1uof8Zfl5W06EeoZdaTOkMb3boY
         mJtHwSFpYgshPfR/oG9LeOveUusQyiDapYHbhyE2XMGsKaKIwBpn/5LEqoXxKpmnSlJC
         64O1UIjrtW2K4RYqmQcCdHQijne3k51xqJPxXnJnVPgNZtco3XZVEEhUQ8OEH4VqLurU
         0gwdf2km36HqobDumhoxnol5vv/3gyw7j9XdkSx14BrfhXQygzdkg+PKj2SP+Sp1H0DX
         f0csdqRU2m/MMpVcWLiYZeYp3WYwF6FVh/LMz31FHXFAAYxlhAe0S6phdXpyaHweUZQC
         eKRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797002874; x=1797607674;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yedxNRrEIXM3eLC8VV5xRwgTa2z0ySrly1g1rBsDRzE=;
        b=Hif6v69vmtfXEz3Sv0IifjQr2iD6oJu+tLLw8+1QlUZ8gpaf/4k5kSLl/2FBBTnFwC
         Mb5lLfcRsHdubvwqL9GNJd5t16Jc9Ny9NHrVfWJEji9xqwXu/LjnjAUVLCLHeXldbSgr
         IhXAlRt6FuBp1SitKINk5yWFqpZgKKJ+3JcFdVyjM1e6KquCZEYfOSo241sXGonrYXo2
         j5H83G863DvQFTrcQQMPyvM+ReCbHGsshatzYnfnCD/Xclpdz5ik1Pfstn8s4TmTFDOM
         KCIFlSr777xhBSDtatldixj89sSuz8P29/MaUrakDG6erhQXVIyeqMye2RgYU2uBoOxy
         yecQ==
X-Forwarded-Encrypted: i=1; AL+hErFKeFc39WkTXkfayaVHrErR2C4K2AxR340HZ2ODLQ1KR7rAGzbhVQK1EzB3l1df/+wMH2wRVEky7Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uHBqFPpkthatezhMg3hWjXlG95TrK72Q4bgxfCvOLr6hVeD7YXa
	I7AhQmKFCQba7hPmRpdk2s+4RHrzlYL0/KYU+j5z1t1OxssKCePDpZXbhAyCWSfi0mMo4Oz9WIM
	N+JNjb9G6QwdP7LEpuIf56hr2mgai2uUtjv5WXywTQG4EiNc4Fd+95TTbpYj9A617M4tVorQY1T
	naTUZfECdHeq4tQ1KqWhLaU7GXn5zxEj/mXEJO
X-Gm-Gg: AZFdTZdlJZK+TwBFi5Jdm8O2B3LdqzOJun4K7i3X4Yhlopp2P6AT8LqI53S04MV6GeB
	GkzySAWfNpzK3+JSbhJect4m3XfOO/8Weep1VteunjruoIbahe9QReqPk7zX9aGlQ5o87Wu7sOd
	Wh0pG5W79l2bOsHiclkPzVZY7MNqxYsyomZyiKEyW8ZznChq5EaKfHJn4x6el6e88OyM1l
X-Received: by 2002:a05:6102:50a3:b0:7d9:19e4:3878 with SMTP id ada2fe7eead31-7db732f461amr2462172137.20.1797002873941;
        Fri, 11 Dec 2026 07:27:53 -0800 (PST)
X-Received: by 2002:a05:6102:50a3:b0:7d9:19e4:3878 with SMTP id
 ada2fe7eead31-7db732f461amr2462128137.20.1797002873420; Fri, 11 Dec 2026
 07:27:53 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1796043912.git.geert+renesas@glider.be> <c4947487-7e17-4ef5-a782-8772b2d090ec@app.fastmail.com>
 <aw_55_fD-XbwhzjA@ninjato> <49bf6352-311b-47ac-bdbe-18785a5e7c8e@app.fastmail.com>
In-Reply-To: <49bf6352-311b-47ac-bdbe-18785a5e7c8e@app.fastmail.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 16:27:41 +0100
X-Gm-Features: Aa3M54owLe59LY_V6JwaEudtqdmzTd_R9QaJ0vhTPTfQXhNrkOBg5wmFAhA0nfE
Message-ID: <CAPx+jO_0PDx1muiCncr_t=kQsLmGWmpkbfNR=x37A1HasKqm+g@mail.gmail.com>
Subject: Re: [PATCH v7 00/14] R-Car X5H Ironhide CPG/MDLC SCMI remapping support
To: Wolfram Sang <wsa+renesas@sang-engineering.com>,
        Geert Uytterhoeven <geert+renesas@glider.be>
Cc: Ulf Hansson <ulfh@kernel.org>, devicetree@vger.kernel.org,
        linux-clk@vger.kernel.org, linux-pm@vger.kernel.org,
        linux-renesas-soc@vger.kernel.org, arm-scmi@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org,
        Sudeep Holla <sudeep.holla@kernel.org>,
        Laurent Pinchart <laurent.pinchart+renesas@ideasonboard.com>,
        Vinod Koul <vkoul@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        "Rafael J . Wysocki" <rafael@kernel.org>,
        Marek Vasut <marek.vasut+renesas@mailbox.org>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Kevin Hilman <khilman@baylibre.com>,
        Philipp Zabel <p.zabel@pengutronix.de>,
        Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
        =?UTF-8?Q?Cl=C3=A9ment_Le_Goffic?= <clegoffic@baylibre.com>,
        Paul Elder <paul.elder+renesas@ideasonboard.com>,
        Cristian Marussi <cristian.marussi@arm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA2MSBTYWx0ZWRfX5jEOuvC53hf2
 yQ5mqxkj7laXZ3Za/t4SXANxySGpWpDBL4iEsMRAOCpKg7vgj4kMhuMCtjjY7QU1/X76XQKPI4z
 v0tfhG0rTkAQXjuaKHJhaLoalXi1e7zCy5URigwY3bcMtWYtCcVOb2D15BipSld51vdyvmfy9iC
 zgL6Cwy2BumayiyL0MoWBw4FOJSbvq0NQvjunASNMQBSmFYuffZxmRBewzhIKRgbBE+zvH9R9SL
 7Ca6cyqvzL9gd0vm6EKn5aqcqSqlRIxFpak3lH11XGDda/8uxcz2l7ae2sXmnRZXa3mq9YIwnUM
 QbLJ3MwozxcdKI7/fCJwWgwFngEk8SE8LLZ3DDa7t8k2VQbCh3F4Gx9dDXLu28qxewlwxDlTzu2
 +WCObeBJnuzBTa7otTuIHx779XnGjFBbwGXwm8ecIeDu4FnZ6RT1FK0MrTQPcfOzqBLq8n6kulr
 4aGsk3fHfhjW0INhZsQ==
X-Authority-Analysis: v=2.4 cv=ecCo7LEH c=1 sm=1 tr=0 ts=6b1c167a cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yx91gb_oNiZeI1HMLzn7:22 a=3tNNdRPdIHCmiYMDWxEA:9 a=QEXdDO2ut3YA:10
 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-ORIG-GUID: T1YgoVkNrj6hZBXZp5pSikggKojKcp3J
X-Proofpoint-GUID: T1YgoVkNrj6hZBXZp5pSikggKojKcp3J
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA2MSBTYWx0ZWRfX/BCA07b+D4DA
 c5cddveuccJo/tzaBRfc3wWeQUOYy5OMjQKtovjAyCZ+0cKz1g94ryP76lU2klTW6YHz2jJyX2U
 qTqgves61ofl2FE5oxRC2ZZf+qqwXjM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 bulkscore=0 clxscore=1015 spamscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110061

On Thu, Dec 3, 2026 at 5:52=E2=80=AFPM Geert Uytterhoeven
<geert+renesas@glider.be> wrote:
>
> On Wed, Dec 2, 2026, at 11:58, Wolfram Sang wrote:
> >> > Dependencies and merge strategy:
> >> >   - A targets the renesas-clk tree,
> >> >   - C depends on B, so both target the pmdomain tree,
> >> >   - D depends on A, B, C, and out-of-tree SCMI quirks, so needs to b=
e
> >> >     postponed.
> >>
> >> Are you happy to take patches 6-13 through the pmdomain tree?
> >> Thanks a lot!
> >
> > Agreed, these patches are good-to-go from my side as well!
>
> FTR, I have queued patches 1-5 in renesas-clk for v7.5 (with a few
> more r8a78000_cpg_-prefixes added where it made sense).
>

Patch 6 -> 13 applied for next, thanks!

Kind regards
Uffe
