Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798257531;
	b=TZhyPmVbtsIvi8QmKq84oTRFlSPV9ozaPgy+zzUuZH5DP8CngX4ZyNzoaMOORxU8PRDX
	 Div3hCCGJ+IIG2f/MbpeGOgGXNuTKdPdUK+6zjNxvh3ng+sYRP7mfK5esD4xbee28vi9r
	 5bIhpq+z+3+x4tDWJYYDNh2OQB8ln93gFzwhSeRFmweDDHDfZOgmy6MKR+EY9VSdFNjGQ
	 DODLz4a2K5sOt9NPZK+meLxXMoGSQ2+vfIBWsandA3B+3aJiEjjDdeU+wC8wdzDFlo8Ax
	 rZVX6jvp1mEzdl9c375mZfxyKKlcyksUqK5+38VsljTIIpUy1I5sAm5BVdfmnzuodyg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798257531;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=foijLQHEkSIy8nDc1UZatcr0/xTgavCcHy99sxZsT0A=;
	b=cWtmPiMrOcD6FBJQytoVMIdFmd136tH9kKdApTF+yoV2fKs21CI8SftKoHV4iQJyh1fZ
	 AELeTBpCYGt1+RhzhdMqY0th9CnPtFooOXWaFvzDhAwPzFpmKuawjYwoRfrdkU83RNHXH
	 gSZFzw3uqqcpdjxDFn/uUrt9PpsoLvjx8wbiQJ61MiUE3ymc5xzMgE130uu/dHn1+iKOy
	 ZlDAPiN0dbdbmEoRQrlH+FEzYpL2KOl8PTIi90SXBIi3juMUyz52Qb790XnHPacLnpi6N
	 /CaKwRvQH2CFpRUaswNJ6/PPW4vlcfAVzhAaAC814lSNehmLVSlENqlPKuYd4PyO1YA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LR+WSzhN;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TcGQvZqg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 199C4606A31F
	for <linux-pm@vger.kernel.org>; Sat, 26 Dec 2026 03:58:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 199C4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LR+WSzhN;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TcGQvZqg
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BQ3c9N7271397
	for <linux-pm@vger.kernel.org>; Sat, 26 Dec 2026 03:58:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	foijLQHEkSIy8nDc1UZatcr0/xTgavCcHy99sxZsT0A=; b=LR+WSzhNzaozk3c8
	pCuNUsG46OQH5Zus6n2NZMsvvrAT19ApWXS5fHEAWCqqVElGdJTQg/wMF41lj+Sw
	enSkpNG1iJ8Y5gzUT9dUnNQOzJ/y21N8mav3uQKv01L5LLyMUUnaToFRe8wdXLfl
	uT518jVEqikQctlrIaiVD1NP8fp45U7ooRLqkdvXs5YdIyDp8GvNOVP+NDoR5m/s
	Uhj8EmGWlbfT5glMJRkg2NjtMHOlibYlOs8FRz62sv2ksuLvcLOSeVYg0r8I9FJr
	jbxx4tvXiYaj+lpg3j5W+C4seWGt4vE2WAljfFddjp0oB+tuc5pm0Pbp5YNSQZFB
	Udbh9Q==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt5t0r0u1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Sat, 26 Dec 2026 03:58:43 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-30bcb065bfdso5233679eec.0
        for <linux-pm@vger.kernel.org>; Fri, 25 Dec 2026 19:58:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798257523; cv=none;
        d=google.com; s=arc-20260327;
        b=bmC2Zweaw9vd613Umx2YQFugDhERDc+v6HHfmuHOdAgBHn7jQV/8u7nQONkrxhBvyg
         JLWgDvb8ahtgwg93dfbqQNggYzjY2TCA9sJ9IoFhkBDoR52mgXlzd2aYZSRjn7S6y6hh
         vgK9tfb9thONHIq2kwdav28zBZfTnVetx1BWlSB6Eba21f77mbJL36EOlKo2Fdmb+Ptj
         Xat9Tdfx2dlQLNLxw3rV8YLN3qZ9oqF34cqoP25H2ob97UTeDbQDx5inFzFQe5V7+31A
         7poqwWW0lnz/aJ/PVIkXtcfPiDxFNnuwYiJuE/UDvL6yyP8T9mmKY5SaghSKOReoFm/9
         aLEg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=foijLQHEkSIy8nDc1UZatcr0/xTgavCcHy99sxZsT0A=;
        fh=G8hkJpNjxyy1fz6VKbuGL73+tcKJUaKGL7kR2L4Rjpk=;
        b=CW5oZf7tcN2k6/9dtIOb0yuyyu3L8Px+ohDJTUbcyvGqtWr4QtKz83dCYAxaOSdHCw
         qbFUNRm2PwF2TuhC7p0pZlbM1OzHGqnIcF0CxPPLbxDpBZi6XGINIyU+lw2QL74nCwwY
         W9639JIORd9oKStCZ/+/qaxoRZTXqo/OMvhUQNmGkzzPP800xYWTNOgCP+TGOCKl5D8f
         icLJSwLzWg99g0tbna5nt20eWeAhf7F2MH1Yy3Mz10SeeWYCvQlf6HKtBwMpuyRjodbb
         LSratSyzD2UcXeh5onEW3zSWgn1eXOWZp1u+cZacyHpX9eHaJ/Hyzq3NhtxepUEd3cuY
         p+Cg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798257523; x=1798862323; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=foijLQHEkSIy8nDc1UZatcr0/xTgavCcHy99sxZsT0A=;
        b=TcGQvZqgrsxoMMzo44pjCaJd/Dip7mvi7t4yiJNa8Pc4srdk4HSWlU2jvBweVNnEzu
         kpFDq7zA7Y38rAwwU778tIwW7qjv9LA7zKqc2JINBIUz2LmLk4ZLtcr/Z2VUW7VyiarM
         m3PlrtR1OJNG5B9zs/nOIm6MCbOcqkZDxHHE5/Amn0h4GTrZC795g21o1gFcMVhdJ71r
         5bYsQQmjZcP18k6DUM17v4lOA/XPcGT5A++tAwiRfhcBF9+0PaL5h9QvdYh/GwyShH+T
         UQyLlUuM77ItUhZ5I2ruVwwBctlcAL4D9RqCWPzUd332yjyD2w0mu0XHT6U+Cz1hrISY
         d/eQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798257523; x=1798862323;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=foijLQHEkSIy8nDc1UZatcr0/xTgavCcHy99sxZsT0A=;
        b=w5v+baUoo7X9IfUMuhrZYFT0aSy/Clmu8rgQScjPyfMOObbfxixhR7gT5rlRw/TB42
         RKIdwvOpMWVl4/rUtV3lYix9/3rUwS4nwjaxk2yfXhuvhNV7xYCp7rD7IMm81VaQ8Ebh
         SdnDuJWBqlnTPuucHd7mSBEzRWesjLrbm5jV50wz7qSbA0e8oRzEU3bandEqIXx8W2GJ
         hLhNxX1RPuMjZZkP9SLc1/Yfg1gTp74OCWsX787bwV802DIpP8w0rJ/Mwi3eRGGhNrMT
         rtVlMiPb2Q0+ZcAexZPhlKOSdzlbHWbMe8Q89Io0fBgE1XRTiaBlUbagP0SDf96g2bVi
         6LlQ==
X-Forwarded-Encrypted: i=1; AL+hErGZXrXqSXD9mrbPCZcZ5hYHYUrLIJR4+p9idKzccvOtsSgft7pgxQuHGK/jPpTuJvWqzg9QTiJmaA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGRfCrvYxNSwx3R0f3MK4LRtFUvihmEJkj/bYKuqE0ujPIMaUUx
	Gm+772TjE9+Cxh4kyVqZGut6uLLsWaV5A0FRrRGd2wi6LTk6cQagi6fZ+c1OHvuos9m8cDihjT6
	L2PKB/OneJpRcGU+mRh+K4fyDqxOKvYyN3wH9LnXilJjHyS9dVPCsxTpB2DXbnYQCeUKVtzfP3a
	X13DuefYUDM6HnArbkuksMtBW/mWCPRg1dDhiL
X-Gm-Gg: AZFdTZf2WL9ygZSiOfIDuVnvYNeAs+JPUS60peINbvvj224m9L2VgeKisNZT/kYnJBo
	HL8Hpb4DB3lkI+jpAL3BSbil0JnkgJ/1ICF3+rElLjMrHONRtesdEkNHcLeble7UltZ21JSs9gN
	In42ktlEHaTJ96OgnoAb6a9oN18tmOg1a9WYU3Bi+nQsl9L/i+Mq5KYHWq7HHj9x3Riw==
X-Received: by 2002:a05:7300:6902:b0:38a:4b1b:1b3 with SMTP id 5a478bee46e88-38b278334a5mr20044304eec.20.1798257522750;
        Fri, 25 Dec 2026 19:58:42 -0800 (PST)
X-Received: by 2002:a05:7300:6902:b0:38a:4b1b:1b3 with SMTP id
 5a478bee46e88-38b278334a5mr20044269eec.20.1798257522213; Fri, 25 Dec 2026
 19:58:42 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261224-qca6595-pwrseq-v1-1-b22d16c4fe78@oss.qualcomm.com>
 <sashiko-outbox-286952@kernel.org> <CABEgwVPGGnPW6AEaX2XaDZc7uFOA4HuANYg=wF7OxR050hbhJA@mail.gmail.com>
In-Reply-To: <CABEgwVPGGnPW6AEaX2XaDZc7uFOA4HuANYg=wF7OxR050hbhJA@mail.gmail.com>
From: Junlin Zhang <junlin.zhang@oss.qualcomm.com>
Date: Sat, 26 Dec 2026 11:58:30 +0800
X-Gm-Features: Aa3M54orsV8A6sHUVw8aVZ2Jc6BJLLuJDw15ZhVtLEHIKoRP74P6NYISK4bSNr0
Message-ID: <CABEgwVPtw_zP-KPMCnXxo6m7QCxEewnyhaQZMfzk+qk48-QhiA@mail.gmail.com>
Subject: Re: [PATCH] pwrseq: pcie-m2: add QCA6595 support
To: Manivannan Sadhasivam <mani@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>
Cc: linux-pci@vger.kernel.org, linux-pm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Junlin Zhang <junlin.zhang@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=T/8Z3PKQ c=1 sm=1 tr=0 ts=6b2f3b73 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yOCtJkima9RkubShWh1s:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=c92rfblmAAAA:8
 a=yvfvfArHe2Dfeo_Y_7wA:9 a=QEXdDO2ut3YA:10 a=PxkB5W3o20Ba91AHUih5:22
 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI2MDAxNSBTYWx0ZWRfX4vUGlIrTIHNi
 xEcT/PN/oVRsNp08d1RnJU2EZ9MBXG8Wm6IddNZUJqyK7b8DIVvZ4PURqMUPXc6na1cmyIEL2dd
 q0ZzYxOQlV7WgNAFVHtsv1/V347xD8RhFC2e/2iBOzuQrIDJ5mDDAkqt1Nu7uTww+n0hJO5DgWZ
 xXX/sOX0PMAqDre0VBH6ZhJn60BFfpisN3VsqvHvz92qsiFRehoNk7gkMgd5hMeTKH67YoJhEoP
 HZf+yiJ+6I10J0Z3XYV4YwdmNdwA8mtruWtxdBCEZxhF6KlwDUAT3e9VcXd0C0l1/uv0uQVmehS
 pTcDOKcK5UIVG8HhGqJvUyG/HBIKzJNefWIHLQc7nz82X4sJMeW0ROsbD0VUj+AW9HVt8aCD378
 41rX5QUdXMwctp6wEEnipkQ2JLPVYDQ3eaLhN7yAA2enxKdt7sRYoRU/zi3WvMLIvDhj8WEZVLE
 TqUIMT4K0wb8KYdAbqg==
X-Proofpoint-GUID: B0rZ_ntgLxeuWAieXkTuCQOV6H51EA9K
X-Proofpoint-ORIG-GUID: B0rZ_ntgLxeuWAieXkTuCQOV6H51EA9K
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI2MDAxNSBTYWx0ZWRfX5M3FgjqmN+4k
 Qi9NYs/76f3TKeN/zg0z9F4REGblpEBXX1nBGUKDUHkD1pPTeHZO5KF10CotXVk2VVSMAAFmX1w
 4vPGGUn/5w84kl3L5Qr6uVd9smQ+jls=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-26_01,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 adultscore=0 priorityscore=1501 impostorscore=0
 clxscore=1015 malwarescore=0 phishscore=0 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612260015

- [High] pwrseq: pcie-m2: qcom,qca6595-bt has no hci_qca match or DT
  binding
=3D> comment:
"qcom,qca6595-bt" is defined in a companion bt-series submitted
separately to bluetooth-next:

    - patch 1/2 Bluetooth: dt-bindings: add qcom,qca6595-bt
    - patch 2/2 Bluetooth: qca: add QCA6595 support

    https://lore.kernel.org/r/20261225-qca6595-bt-support-v6-0-873611105267=
@oss.qualcomm.com

This pwrseq patch targets brgl/linux.git; the bt-series targets
bluetooth-next. Both will be merged via linux-next.


- [Medium] pwrseq: pcie-m2: wildcard PCI_DEVICE() match for Qualcomm
  0x1102
=3D> comment:
A search of in-tree drivers confirms that 17cb:1102 is not used by any
Wi-Fi, MHI, or other driver.
PCI_DEVICE() without subsystem matching follows the same pattern
already used for Marvell 0x2b43 and Philips 0x3003 entries in this
table, where the device ID uniquely identifies the chip.
No change needed.

On Thu, Dec 24, 2026 at 6:19=E2=80=AFPM Junlin Zhang
<junlin.zhang@oss.qualcomm.com> wrote:
>
> - [High] pwrseq: pcie-m2: qcom,qca6595-bt has no hci_qca match or DT
>   binding
> =3D> comment:
> "qcom,qca6595-bt" is defined in a companion bt-series submitted
> separately to bluetooth-next:
>
>     - patch 1/2 adds
> Documentation/devicetree/bindings/net/bluetooth/qcom,qca6595-bt.yaml
>     - patch 2/2 adds "qcom,qca6595-bt" to qca_bluetooth_of_match[] in hci=
_qca.c
>
>     https://lore.kernel.org/r/20261224-qca6595-bt-support-v4-0-a83e866203=
7d@oss.qualcomm.com
>
>   This pwrseq patch targets brgl/linux.git; the bt-series targets
> bluetooth-next. Both will be merged via linux-next.
>
>
> - [Medium] pwrseq: pcie-m2: wildcard PCI_DEVICE() match for Qualcomm
>   0x1102
> =3D> comment:
> A search of in-tree drivers confirms that 17cb:1102 is not used by any
> Wi-Fi, MHI, or other driver.
> PCI_DEVICE() without subsystem matching follows the same pattern
> already used for Marvell 0x2b43 and Philips 0x3003 entries in this
> table, where the device ID uniquely identifies the chip.
> No change needed.
>
> On Thu, Dec 24, 2026 at 2:53=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
> >
> > Thank you for your contribution! Sashiko AI review found 2 potential
> > issues to consider:
> > - [High] pwrseq: pcie-m2: qcom,qca6595-bt has no hci_qca match or DT
> >   binding
> > - [Medium] pwrseq: pcie-m2: wildcard PCI_DEVICE() match for Qualcomm
> >   0x1102
> > --
> >
> > commit 454a8f80e6cc244501e9bdafa25fb3b3854e65fa
> > Author: Junlin Zhang <junlin.zhang@oss.qualcomm.com>
> >
> > pwrseq: pcie-m2: add QCA6595 support
> >
> > This commit adds PCI device ID 0x17cb:0x1102 to pwrseq_m2_pci_ids[] so
> > pwrseq-pcie-m2 creates a dynamic bluetooth serdev node with compatible
> > "qcom,qca6595-bt" when the device enumerates.
> >
> > > diff --git a/drivers/power/sequencing/pwrseq-pcie-m2.c b/drivers/powe=
r/sequencing/pwrseq-pcie-m2.c
> > > index 56c5d51293c10..48f437c867950 100644
> > > --- a/drivers/power/sequencing/pwrseq-pcie-m2.c
> > > +++ b/drivers/power/sequencing/pwrseq-pcie-m2.c
> > > @@ -215,6 +215,8 @@ static const struct pci_device_id pwrseq_m2_pci_i=
ds[] =3D {
> > >         .driver_data =3D (kernel_ulong_t)"nxp,88w8987-bt" },
> > >       { PCI_DEVICE(PCI_VENDOR_ID_PHILIPS, 0x3003),
> > >         .driver_data =3D (kernel_ulong_t)"nxp,88w8987-bt" },
> > > +     { PCI_DEVICE(PCI_VENDOR_ID_QCOM, 0x1102),
> > > +       .driver_data =3D (kernel_ulong_t)"qcom,qca6595-bt" },
> >
> > [Severity: High]
> > Can hci_qca bind to "qcom,qca6595-bt"?
> >
> > qca_bluetooth_of_match[] in drivers/bluetooth/hci_qca.c has no entry fo=
r
> > "qcom,qca6595-bt", and no binding under
> > Documentation/devicetree/bindings/net/bluetooth/ documents it.
> >
> > Because pwrseq_pcie_m2_create_bt_node() uses id->driver_data as the OF
> > compatible string, hci_qca never probes when 0x17cb:0x1102 enumerates.
> > serdev_device_add() still succeeds and leaves an unbound serdev device
> > occupying the UART controller.
> >
> > [Severity: Medium]
> > Should this entry use PCI_DEVICE_SUB() instead of PCI_DEVICE()?
> >
> > Commit a39ac4651e3b ("power: sequencing: pcie-m2: Match WCN6855 and
> > WCN7851 UART BT variants by subdevice ID") switched the other Qualcomm
> > entries in pwrseq_m2_pci_ids[] to PCI_DEVICE_SUB() because Qualcomm M.2
> > combo cards share PCI device IDs across UART-BT and USB-BT variants.
> >
> > With wildcard PCI_ANY_ID matching, any 0x17cb:0x1102 card with USB
> > Bluetooth or a different SKU will still get a UART serdev node and hit
> > a failing or mismatched probe.  PCI ID 0x17cb:0x1102 is also absent
> > from in-tree Wi-Fi and MHI drivers.
> >
> > --
> > Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-qca659=
5-pwrseq-v1-1-b22d16c4fe78@oss.qualcomm.com?part=3D1
