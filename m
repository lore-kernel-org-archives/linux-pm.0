Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797507450;
	b=irvQccMT57KFcU7StOoOo0pS3PiuloP/dxG0XDEwFymcHpT35qa3QDMTvO1ar8/qeoAx
	 c6G9L8YrF5W4qj7ukKKg/4suoqBpCI/A13TRVYstCwUrf9TFB2Eq6WYUbvdw+1sbecG+K
	 eC3og1HnpDmYGBWqgQorHZfyzXaVhhfF2HPkNYvwfGn51Tgz+ydf7eSAhwD0meI1n+huS
	 4fALvrFrI7xnsVhdJfpRgAOSLbpHMlTRYLfuW/mjvnjoeoiMb6pONpFFfph7yRxwsQlwV
	 piGUeNnkvnEW0vT8P7ZlLsn4D1I7Nft2JjAWjfhuOvDaWclayBvX46YzzXNTM56U2WQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797507450;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=em6bds8MXhfkpu86fpTHmdR4DSM95pzubpp6Qpt/BY4=;
	b=hZT3aGN7K/S5GXn0NXscfb9sqzDX8MXwW7DPUl4Gyvmr4qh11hqzY6bT2Wi2X7PVg9sB
	 SJWoPdq4T9MsZOYZYUhS9t5eielq2zhIkbDNz+rEWwkfAU6yoUwF9Gv6XkdmOdDXIWY7Y
	 zLXQJss0jQTo+oRGXaEgAHlMmpFpJULi36BXC4hfl3qRLv1jB4mD7EPo1w2JkVOLtqSR/
	 Yvm9Wa7jm5OBicHz8kRc5Gq4Jl+K89cc74HUlKdD5j4AHsBEVcEDdIqrGtitfL7jcrGx6
	 pbfB0ifePXzXcik5h/2NfJJRd/yD6l+/+h5Dh+6fL/BEHGpi4YAsWrSuXhRCUbvcBFA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MJrrcJvH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bCHGa6JX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC3CE606A68B
	for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 11:37:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC3CE606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MJrrcJvH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bCHGa6JX
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQXJ33295426
	for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 11:37:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	em6bds8MXhfkpu86fpTHmdR4DSM95pzubpp6Qpt/BY4=; b=MJrrcJvHjxYuvvrD
	vjz85jsRmXamNmsvIpdfTlAPas7Lip9bKGqlVqAyl/hGyenvBFdizjW7Xdlms9CM
	4JCpK+9wrdjYKEyz8chk4VCNyTBoBKrZsd7hpJEaxIgPAqE6Oymm1rmoa7bMvbs1
	u618/Hj30kf6byq5eNwOvhf493A8fvMOXCGA3A8qvPXlU5h5FsWmDCLDURCdcB6i
	/aQiB16FAfs2HiXZUoCbdMXXwr2cDGd5ix83/DcOTCxqAcClvvszWPmPjOpqh1kj
	eRLQh4WGDXHzDXihlKbQyy+GFoGEfMepXAtIfRNpv6gfY500ieT7V5Ag+CWWY9OW
	zqRCIA==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm01e3q33-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 11:37:28 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f20fbb4420so8266355ad.1
        for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 03:37:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797507447; cv=none;
        d=google.com; s=arc-20260327;
        b=dy+jlgEctG6yluFFPN8Mn2BqE0NCtXfncCp0kl2o+HGUPIR0blGeDDH0nD7EbxyMde
         6+Vtx/rnyi+1ANfE3TyOwknAArrhRHT2NBmyBhQgMqOJk46nJ0VIkwIhGgcpz0Du2plQ
         O97nmdFo6myItOrvA8LnmZrvUex+7iem2adAPINs4ZHElLYc0l4rR62Edu7TNd86T2oi
         LZqClZ9I+NCfIPkRsG/l7YOAK95eyh4SzsT6jgHgJb0f3ph3RjyDDnHtqg2paoW4tLm9
         eluQqLWP44yWS95T5nYVr9BOBzHpkkd+kXTFPAF7Yvd4g+Z+Xjc7/nY3Ell3nuzWaMlH
         HI5Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=em6bds8MXhfkpu86fpTHmdR4DSM95pzubpp6Qpt/BY4=;
        fh=i4C/HIhQR2BbX4CoJUImmSWi2EyrBLz6GY/Sier6xzQ=;
        b=mBvqfKloXm/TBK10jdAtqVIu4fMcGCD/nwq2m1HeVkSfj9GFVXb29f9uNJ2VhQ+u6y
         wO3dNNDeWt1HGOxpU7OON95Ufpfgg5C5brUq5/XR0QzMEcG9O9flQoRuqMagnMX7g5J3
         /PnRVAj0ylze1avma5lAPAoIvNCLBF7VIBkr4XqWjyEcXJ9EOgUJCosWkIl4rqQfeZBD
         qyqVul2JUmADYzVBX44souuBub5rXGAK6oMcK6wtgKc78O2+CNgbQck60smXuIvWqn1u
         H2dKq5nOiPj2tzqEFB6syQA6EGMhco8nPHkZiaaT3y89QSLppCdJrJF4VWvfqYQP2W73
         lZXg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797507447; x=1798112247; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=em6bds8MXhfkpu86fpTHmdR4DSM95pzubpp6Qpt/BY4=;
        b=bCHGa6JXhOXHSV4SxjvNikRVVoBwQ6N0vHFss64qkMwACa8Cl3gIvvWS2Nf9gi/5R0
         t7iMgctqGSLrlT0sIP477NZQgWodmYkt4F2CG2k4erFVSmoJHLxaDdSOVlCz4Ipc9w0H
         PHMOtGXLLBzb/gE5QI7EPGsiugnAHzxxZJui4OB9y9kny/NupNrA2DgoE5URLaG+NmfK
         pfBrIIqC9vg+TtmjUxWUrf4Tj3ytvixWgaBkDPSPnLbkuhXps0cpKWWzg3EHLEZpjW0X
         P1VYhR067+RyyeXGZFvOKu1H0p760cFUJ3mBxVGmcJN/6+R2if5RxVGSy0lRQOQ7WKAE
         mIFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797507447; x=1798112247;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=em6bds8MXhfkpu86fpTHmdR4DSM95pzubpp6Qpt/BY4=;
        b=ATiUS8ZDVIUI5+D0MYfdGr7x7vrghnJJDmJFRiYplKrhLlTkeOL2eR+941lEGvR5Kr
         5TI9HTx/5GgJtFvIR5cTZcB4wsMZhvYyspDz+eKNqst3Rnutjo2qwpcdejlIBQ68JzgQ
         lS4kUp8gi2E3JJapxofbBnUCZ0Cr1yHH2OFoX4Pz/3hZMDvMS9gCaoGdM5/OLkPtKriS
         I8DaWkYlRzLT5SJxDuOuobowu9+m3+xVpU+NoUG9cVncoRkxPTxq1aSlCHxitb+HjiIV
         Ntu8cIW3A0xfHViTq8Eamw1gMj23RhNxQ+k8oWsjfUPM29iJP1dNRD0DISEyjlT1we1W
         +UNg==
X-Forwarded-Encrypted: i=1; AL+hErExnwTQpmNxqfHrkfqjd20A0nl5NXvJbwQV+lepZHH0Xe/hxBDG0XcsorbTZSfw8Ip7bLK68Tvv4Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uETTASxJGRYxqs7xAwhHF1SerhSxwfnf44vY6shcTJTwBA9C93h
	lYxkZWaWy3FxN9A0LWbcSgLp8IwwWENCULTzSscnNQrB1UK2wFGWsaDON2Yc+Mr9KLbrUCh4N99
	2z9zHPrFf41Nhcoxd5GUcAVDLPKMTzZDoav5qJ6RziM9aCfXjhbcSD5eG18gNNIoA4nS9d8h4da
	5WHxo8kRvUEEn8WL3BPPZ2ZMcSiVMSyTFZUMVv
X-Gm-Gg: AZFdTZfYNZ7LR4Bd5x6kwASxBwbNiGmHvuZS9VYFRQYpfCnRBJiceDDu7dQt1PJgefI
	5MpACOQHTij4YkbJBAdOLz1Bj+1YS9tXc7e7kAa2Sf7+uPbWtAcwK3ZPHq+HJiLx4q5VKuuwDz7
	BVxBk9Mq5qa06+rJ6HCWan0szDvo1T/xT5GfGjkjzzGaEq2CJRHhfWf9L7bEX5/6vwGYP9
X-Received: by 2002:a17:903:3246:b0:2e9:6645:e9a9 with SMTP id d9443c01a7336-2f548eb5a82mr11744585ad.32.1797507447165;
        Thu, 17 Dec 2026 03:37:27 -0800 (PST)
X-Received: by 2002:a17:903:3246:b0:2e9:6645:e9a9 with SMTP id
 d9443c01a7336-2f548eb5a82mr11744415ad.32.1797507446566; Thu, 17 Dec 2026
 03:37:26 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <6087d7ec492688f796a8797f51bf6958d188a9a3.1797369734.git.geert+renesas@glider.be>
In-Reply-To: <6087d7ec492688f796a8797f51bf6958d188a9a3.1797369734.git.geert+renesas@glider.be>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 12:37:15 +0100
X-Gm-Features: Aa3M54p5QwU8LsOoE-wzuLdHjLV3Eh_4uaLk6P3TFXqCidXWwzTGxOU1341sgrk
Message-ID: <CAPx+jO-9QF1NFbb5W4NDs74fGr+46CohLcP92yHpbM7YsSvZ7g@mail.gmail.com>
Subject: Re: [PATCH treewide v2] pmdomain: Pass genpdspec to .attach_dev() callback
To: Geert Uytterhoeven <geert@kernel.org>
Cc: Ulf Hansson <ulfh@kernel.org>, David Lechner <david@lechnology.com>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Sudeep Holla <sudeep.holla@kernel.org>,
        Cristian Marussi <cristian.marussi@arm.com>,
        Matthias Brugger <matthias.bgg@gmail.com>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Heiko Stuebner <heiko@sntech.de>, Nishanth Menon <nm@ti.com>,
        Santosh Shilimkar <ssantosh@kernel.org>,
        Michal Simek <michal.simek@amd.com>,
        "Rafael J . Wysocki" <rafael@kernel.org>,
        Dong Aisheng <aisheng.dong@nxp.com>,
        Marek Vasut <marek.vasut+renesas@mailbox.org>,
        Yoshihiro Shimoda <yoshihiro.shimoda.uh@renesas.com>,
        Wolfram Sang <wsa+renesas@sang-engineering.com>,
        Laurent Pinchart <laurent.pinchart+renesas@ideasonboard.com>,
        linux-pm@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-renesas-soc@vger.kernel.org, arm-scmi@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org,
        linux-mediatek@lists.infradead.org, linux-arm-msm@vger.kernel.org,
        linux-rockchip@lists.infradead.org,
        Geert Uytterhoeven <geert+renesas@glider.be>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=NbFzRGD4 c=1 sm=1 tr=0 ts=6b23c978 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_glEPmIy2e8OvE2BGh3C:22 a=VwQbUJbxAAAA:8 a=N64HQ3zn1_DqcqbSE8wA:9
 a=QEXdDO2ut3YA:10 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-GUID: MQrpIylhtQxNGegw7JsbiAJSaxS9ylVu
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0NiBTYWx0ZWRfXyD0EIf7M3pHZ
 G3LRbqXpY8kNQfYKfqSoOWlkhjyQcAxqtvyTjme4xDP4O6YhozKBXBBYgMcRnMD5YQwSCJFszsd
 QJNZydTV/1a/rUFFaSpmADpja/dbvII=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0NiBTYWx0ZWRfX9L++pJOcqveS
 xPJlEvgIrql1nZeuuKvdo+yf/CPcSDCaiXQTDCar0CF69/NFzUgrrB3iDJYU7G5rC4DUw1jNSKz
 FJRcsOE6Ce/kwdlZgyKBTI646vxsD+h9UudDEocae8EKNtim/jYSU8w6tdWMUR0hu0kn4LzpQlO
 ZpeBol6xqCRfv40yQkV9P17Pv97mwpZ97x4q7nUYM3RKVOfpyJSPZcBSTO/u8r9MkHdDwjjFQfF
 trrKphqlmT0HhKKY9fXdWvsvZo/fW9vqwiiRqpt7iEwNDzr21qk1Gz5nerAb51CV/8MHZ7EGIxI
 RemxqgbDVrFq84iqbfcZhK0CkMOnHv81JIJgUD6Dn/3L8FDeVMBoEEVEp1LZhSI0Pn1zc7QAQS9
 Cly1ushhfy+Keh22KJ/OCpRmPefxgCpWFbcyIjQkFG30mX0DIwpmC2IAnOPqsbKfV3jzv7wNLuq
 SMHapjYVZEovkueqqQw==
X-Proofpoint-ORIG-GUID: MQrpIylhtQxNGegw7JsbiAJSaxS9ylVu
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0 phishscore=0
 suspectscore=0 clxscore=1015 spamscore=0 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170046

On Tue, Dec 15, 2026 at 10:31=E2=80=AFPM Geert Uytterhoeven <geert@kernel.o=
rg> wrote:
>
> From: Geert Uytterhoeven <geert+renesas@glider.be>
>
> R-Car X5H Module Controller (MDLC) power domain specifiers contain both
> domain/provider-specific and module/consumer-specific parts.  The latter
> cause issues when a device is part of multiple power domains:
>   - The genpd_xlate_t callback to look up a PM Domain is passed an
>     of_phandle_args structure, so the translation function has access to
>     the full power domain specifier.
>   - The optional callback to attach a device to a PM Domain is passed
>     only the domain and device, so it has no direct access to the power
>     domain specifier.
>     r8a78000_mdlc_attach_dev() works around this by parsing the
>     "power-domains" property of the device, but that works only when it
>     contains a single item.  When the property contains multiple items,
>     there is no reliable way to find out the relevant one.
>
> Fix this by passing the full power domain specifier to the
> generic_pm_domain.attach_dev() callback, too, and to the intermediate
> genpd_add_device() function.  Adjust its lifetime in
> __genpd_dev_pm_attach() accordingly.
>
> Update all .attach() callbacks to take the new parameter.
> Simplify omap_prm_domain_attach_dev() and r8a78000_mdlc_attach_dev() by
> using the passed genpdspec instead of reparsing "power-domains".
>
> Signed-off-by: Geert Uytterhoeven <geert+renesas@glider.be>

Applied for next, thanks!

Not sure if this can cause conflicts - and if so, I will simply drop this.

Kind regards
Uffe


> ---
> v2:
>   - Update zynqmp_gpd_power_off() kerneldoc,
>   - Rebase on top of commit 672021266a14e1a9 ("pmdomain: renesas:
>     r8a78000: Add SCMI remapping support") in pmdomain/next.
>
> This also seems to match the problem description in the comments at the
> top of drivers/pmdomain/imx/scu-pd.c, mentioning both the need for
> device-specific "resource ids" and supporting multiple domains.
>
> Tested on R-Car X5H Ironhide and BeagleBone Black.
> Changes to other drivers were compile-tested.
> ---
>  drivers/clk/davinci/psc.c                    |  3 ++-
>  drivers/clk/renesas/clk-mstp.c               |  3 ++-
>  drivers/clk/renesas/r9a06g032-clocks.c       |  3 ++-
>  drivers/clk/renesas/renesas-cpg-mssr.c       |  3 ++-
>  drivers/clk/renesas/rzg2l-cpg.c              |  4 +++-
>  drivers/clk/renesas/rzv2h-cpg.c              |  4 +++-
>  drivers/pmdomain/arm/scmi_perf_domain.c      |  3 ++-
>  drivers/pmdomain/core.c                      | 14 +++++++-----
>  drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c |  3 ++-
>  drivers/pmdomain/qcom/cpr.c                  |  3 ++-
>  drivers/pmdomain/renesas/r8a78000-mdlc.c     | 22 ++++++++----------
>  drivers/pmdomain/rockchip/pm-domains.c       |  3 ++-
>  drivers/pmdomain/ti/omap_prm.c               | 24 +++++++-------------
>  drivers/pmdomain/xilinx/zynqmp-pm-domains.c  |  4 +++-
>  include/linux/clk/renesas.h                  |  7 ++++--
>  include/linux/pm_domain.h                    |  3 ++-
>  16 files changed, 57 insertions(+), 49 deletions(-)
>
> diff --git a/drivers/clk/davinci/psc.c b/drivers/clk/davinci/psc.c
> index 73dce7ce2be6cc88..58fc22e69c633c06 100644
> --- a/drivers/clk/davinci/psc.c
> +++ b/drivers/clk/davinci/psc.c
> @@ -174,7 +174,8 @@ static const struct clk_ops davinci_lpsc_clk_ops =3D =
{
>  };
>
>  static int davinci_psc_genpd_attach_dev(struct generic_pm_domain *pm_dom=
ain,
> -                                       struct device *dev)
> +                                       struct device *dev,
> +                                       const struct of_phandle_args *gen=
pdspec)
>  {
>         struct davinci_lpsc_clk *lpsc =3D to_davinci_lpsc_clk(pm_domain);
>         struct clk *clk;
> diff --git a/drivers/clk/renesas/clk-mstp.c b/drivers/clk/renesas/clk-mst=
p.c
> index 0ab3b290aa631111..3a27c57a9efe5aec 100644
> --- a/drivers/clk/renesas/clk-mstp.c
> +++ b/drivers/clk/renesas/clk-mstp.c
> @@ -249,7 +249,8 @@ static void __init cpg_mstp_clocks_init(struct device=
_node *np)
>  }
>  CLK_OF_DECLARE(cpg_mstp_clks, "renesas,cpg-mstp-clocks", cpg_mstp_clocks=
_init);
>
> -int cpg_mstp_attach_dev(struct generic_pm_domain *unused, struct device =
*dev)
> +int cpg_mstp_attach_dev(struct generic_pm_domain *unused, struct device =
*dev,
> +                       const struct of_phandle_args *genpdspec)
>  {
>         struct device_node *np =3D dev->of_node;
>         struct of_phandle_args clkspec;
> diff --git a/drivers/clk/renesas/r9a06g032-clocks.c b/drivers/clk/renesas=
/r9a06g032-clocks.c
> index 77c6ac903bbfb8c2..1a130fa874cc4554 100644
> --- a/drivers/clk/renesas/r9a06g032-clocks.c
> +++ b/drivers/clk/renesas/r9a06g032-clocks.c
> @@ -768,7 +768,8 @@ static int create_add_module_clock(struct of_phandle_=
args *clkspec,
>  }
>
>  static int r9a06g032_attach_dev(struct generic_pm_domain *pd,
> -                               struct device *dev)
> +                               struct device *dev,
> +                               const struct of_phandle_args *genpdspec)
>  {
>         struct device_node *np =3D dev->of_node;
>         struct of_phandle_args clkspec;
> diff --git a/drivers/clk/renesas/renesas-cpg-mssr.c b/drivers/clk/renesas=
/renesas-cpg-mssr.c
> index 42236917a830ecce..847e2b586f57aa21 100644
> --- a/drivers/clk/renesas/renesas-cpg-mssr.c
> +++ b/drivers/clk/renesas/renesas-cpg-mssr.c
> @@ -615,7 +615,8 @@ static bool cpg_mssr_is_pm_clk(const struct of_phandl=
e_args *clkspec,
>         }
>  }
>
> -int cpg_mssr_attach_dev(struct generic_pm_domain *unused, struct device =
*dev)
> +int cpg_mssr_attach_dev(struct generic_pm_domain *unused, struct device =
*dev,
> +                       const struct of_phandle_args *genpdspec)
>  {
>         struct cpg_mssr_clk_domain *pd =3D cpg_mssr_clk_domain;
>         struct device_node *np =3D dev->of_node;
> diff --git a/drivers/clk/renesas/rzg2l-cpg.c b/drivers/clk/renesas/rzg2l-=
cpg.c
> index a69e5433d0c74fd8..7b7f96e127a75b00 100644
> --- a/drivers/clk/renesas/rzg2l-cpg.c
> +++ b/drivers/clk/renesas/rzg2l-cpg.c
> @@ -2533,7 +2533,9 @@ static bool rzg2l_cpg_is_pm_clk(struct rzg2l_cpg_pr=
iv *priv,
>         }
>  }
>
> -static int rzg2l_cpg_attach_dev(struct generic_pm_domain *domain, struct=
 device *dev)
> +static int rzg2l_cpg_attach_dev(struct generic_pm_domain *domain,
> +                               struct device *dev,
> +                               const struct of_phandle_args *genpdspec)
>  {
>         struct rzg2l_cpg_priv *priv =3D container_of(domain, struct rzg2l=
_cpg_priv, genpd);
>         struct device_node *np =3D dev->of_node;
> diff --git a/drivers/clk/renesas/rzv2h-cpg.c b/drivers/clk/renesas/rzv2h-=
cpg.c
> index 589c4d56ded06de2..c9067341279bad4a 100644
> --- a/drivers/clk/renesas/rzv2h-cpg.c
> +++ b/drivers/clk/renesas/rzv2h-cpg.c
> @@ -1459,7 +1459,9 @@ static bool rzv2h_cpg_is_pm_clk(struct rzv2h_cpg_pd=
 *pd,
>         }
>  }
>
> -static int rzv2h_cpg_attach_dev(struct generic_pm_domain *domain, struct=
 device *dev)
> +static int rzv2h_cpg_attach_dev(struct generic_pm_domain *domain,
> +                               struct device *dev,
> +                               const struct of_phandle_args *genpdspec)
>  {
>         struct rzv2h_cpg_pd *pd =3D container_of(domain, struct rzv2h_cpg=
_pd, genpd);
>         struct device_node *np =3D dev->of_node;
> diff --git a/drivers/pmdomain/arm/scmi_perf_domain.c b/drivers/pmdomain/a=
rm/scmi_perf_domain.c
> index b1d20fecaf3e43fa..fcd9b896bb0c0f44 100644
> --- a/drivers/pmdomain/arm/scmi_perf_domain.c
> +++ b/drivers/pmdomain/arm/scmi_perf_domain.c
> @@ -44,7 +44,8 @@ scmi_pd_set_perf_state(struct generic_pm_domain *genpd,=
 unsigned int state)
>  }
>
>  static int
> -scmi_pd_attach_dev(struct generic_pm_domain *genpd, struct device *dev)
> +scmi_pd_attach_dev(struct generic_pm_domain *genpd, struct device *dev,
> +                  const struct of_phandle_args *genpdspec)
>  {
>         struct scmi_perf_domain *pd =3D to_scmi_pd(genpd);
>         int ret;
> diff --git a/drivers/pmdomain/core.c b/drivers/pmdomain/core.c
> index 467d6e6e34dc21f8..9c362b4faa430fe3 100644
> --- a/drivers/pmdomain/core.c
> +++ b/drivers/pmdomain/core.c
> @@ -2046,7 +2046,8 @@ static int genpd_get_cpu(struct generic_pm_domain *=
genpd, struct device *dev)
>  }
>
>  static int genpd_add_device(struct generic_pm_domain *genpd, struct devi=
ce *dev,
> -                           struct device *base_dev)
> +                           struct device *base_dev,
> +                           const struct of_phandle_args *genpdspec)
>  {
>         struct genpd_governor_data *gd =3D genpd->gd;
>         struct generic_pm_domain_data *gpd_data;
> @@ -2062,7 +2063,7 @@ static int genpd_add_device(struct generic_pm_domai=
n *genpd, struct device *dev,
>
>         gpd_data->hw_mode =3D genpd->get_hwmode_dev ? genpd->get_hwmode_d=
ev(genpd, dev) : false;
>
> -       ret =3D genpd->attach_dev ? genpd->attach_dev(genpd, dev) : 0;
> +       ret =3D genpd->attach_dev ? genpd->attach_dev(genpd, dev, genpdsp=
ec) : 0;
>         if (ret)
>                 goto out;
>
> @@ -2101,7 +2102,7 @@ int pm_genpd_add_device(struct generic_pm_domain *g=
enpd, struct device *dev)
>                 return -EINVAL;
>
>         mutex_lock(&gpd_list_lock);
> -       ret =3D genpd_add_device(genpd, dev, dev);
> +       ret =3D genpd_add_device(genpd, dev, dev, NULL);
>         mutex_unlock(&gpd_list_lock);
>
>         return ret;
> @@ -3249,7 +3250,7 @@ int of_genpd_add_device(const struct of_phandle_arg=
s *genpdspec, struct device *
>                 goto out;
>         }
>
> -       ret =3D genpd_add_device(genpd, dev, dev);
> +       ret =3D genpd_add_device(genpd, dev, dev, genpdspec);
>
>  out:
>         mutex_unlock(&gpd_list_lock);
> @@ -3508,8 +3509,8 @@ static int __genpd_dev_pm_attach(struct device *dev=
, struct device *base_dev,
>
>         mutex_lock(&gpd_list_lock);
>         pd =3D of_genpd_get_from_provider(&pd_args);
> -       of_node_put(pd_args.np);
>         if (IS_ERR(pd)) {
> +               of_node_put(pd_args.np);
>                 mutex_unlock(&gpd_list_lock);
>                 dev_dbg(dev, "%s() failed to find PM domain: %ld\n",
>                         __func__, PTR_ERR(pd));
> @@ -3518,7 +3519,8 @@ static int __genpd_dev_pm_attach(struct device *dev=
, struct device *base_dev,
>
>         dev_dbg(dev, "adding to PM domain %s\n", pd->name);
>
> -       ret =3D genpd_add_device(pd, dev, base_dev);
> +       ret =3D genpd_add_device(pd, dev, base_dev, &pd_args);
> +       of_node_put(pd_args.np);
>         mutex_unlock(&gpd_list_lock);
>
>         if (ret < 0)
> diff --git a/drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c b/drivers/pmdom=
ain/mediatek/mtk-mfg-pmdomain.c
> index a52e71b3912afe00..d2c9a95564d6dcea 100644
> --- a/drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c
> +++ b/drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c
> @@ -636,7 +636,8 @@ static void mtk_mfg_mbox_rx_callback(struct mbox_clie=
nt *cl, void *mssg)
>         complete(&mb->rx_done);
>  }
>
> -static int mtk_mfg_attach_dev(struct generic_pm_domain *pd, struct devic=
e *dev)
> +static int mtk_mfg_attach_dev(struct generic_pm_domain *pd, struct devic=
e *dev,
> +                             const struct of_phandle_args *genpdspec)
>  {
>         struct mtk_mfg *mfg =3D mtk_mfg_from_genpd(pd);
>         struct dev_pm_opp_data *so =3D mfg->stack_opps;
> diff --git a/drivers/pmdomain/qcom/cpr.c b/drivers/pmdomain/qcom/cpr.c
> index 4e86ffc85a5b390d..cf0d5bcde7c84f78 100644
> --- a/drivers/pmdomain/qcom/cpr.c
> +++ b/drivers/pmdomain/qcom/cpr.c
> @@ -1428,7 +1428,8 @@ static int cpr_power_on(struct generic_pm_domain *d=
omain)
>  }
>
>  static int cpr_pd_attach_dev(struct generic_pm_domain *domain,
> -                            struct device *dev)
> +                            struct device *dev,
> +                            const struct of_phandle_args *genpdspec)
>  {
>         struct cpr_drv *drv =3D container_of(domain, struct cpr_drv, pd);
>         const struct acc_desc *acc_desc =3D drv->acc_desc;
> diff --git a/drivers/pmdomain/renesas/r8a78000-mdlc.c b/drivers/pmdomain/=
renesas/r8a78000-mdlc.c
> index e32d44bf2526da4b..424d3f401582eed2 100644
> --- a/drivers/pmdomain/renesas/r8a78000-mdlc.c
> +++ b/drivers/pmdomain/renesas/r8a78000-mdlc.c
> @@ -242,38 +242,34 @@ static struct clk *scmi_get_clk(struct device *dev,=
 struct device_node *np,
>  }
>
>  static int r8a78000_mdlc_attach_dev(struct generic_pm_domain *domain,
> -                                   struct device *dev)
> +                                   struct device *dev,
> +                                   const struct of_phandle_args *genpdsp=
ec)
>  {
> -       struct device_node *np =3D dev->of_node;
>         const struct mod_id_map_entry *entry;
>         struct r8a78000_mdlc_priv *priv;
> -       struct of_phandle_args pd_spec;
>         struct clk *clk, *parent;
>         int ret, idx;
>         u32 id;
>
> -       ret =3D of_parse_phandle_with_args(np, "power-domains",
> -                                        "#power-domain-cells", 0, &pd_sp=
ec);
> -       if (ret < 0)
> -               return ret;
> +       if (!genpdspec) {
> +               dev_warn(dev, "No genpdspec for domain %s\n", domain->nam=
e);
> +               return 0;
> +       }
>
>         scoped_guard(mutex, &r8a78000_mdlc_lock) {
>                 hlist_for_each_entry(priv, &r8a78000_mdlc_list, link) {
> -                       if (priv->np =3D=3D pd_spec.np)
> +                       if (priv->np =3D=3D genpdspec->np)
>                                 break;
>                 }
>         }
>
>         if (!priv) {
>                 dev_warn(dev, "%s: Ignoring non-MDLC %pOF\n", __func__,
> -                        pd_spec.np);
> -               of_node_put(pd_spec.np);
> +                        genpdspec->np);
>                 return 0;
>         }
>
> -       id =3D pd_spec.args[1];
> -       of_node_put(pd_spec.np);
> -
> +       id =3D genpdspec->args[1];
>         idx =3D mod_id_map_find(priv->mod_map, id);
>         if (idx < 0) {
>                 dev_err(dev, "Unknown module 0x%x\n", id);
> diff --git a/drivers/pmdomain/rockchip/pm-domains.c b/drivers/pmdomain/ro=
ckchip/pm-domains.c
> index e56651de84a3f767..44ad85baba05c6b9 100644
> --- a/drivers/pmdomain/rockchip/pm-domains.c
> +++ b/drivers/pmdomain/rockchip/pm-domains.c
> @@ -781,7 +781,8 @@ static int rockchip_pd_power_off(struct generic_pm_do=
main *domain)
>  }
>
>  static int rockchip_pd_attach_dev(struct generic_pm_domain *genpd,
> -                                 struct device *dev)
> +                                 struct device *dev,
> +                                 const struct of_phandle_args *genpdspec=
)
>  {
>         struct clk *clk;
>         int i;
> diff --git a/drivers/pmdomain/ti/omap_prm.c b/drivers/pmdomain/ti/omap_pr=
m.c
> index eb4ce7cf9c176936..ca329525af5f701c 100644
> --- a/drivers/pmdomain/ti/omap_prm.c
> +++ b/drivers/pmdomain/ti/omap_prm.c
> @@ -633,25 +633,17 @@ static int omap_prm_domain_attach_clock(struct devi=
ce *dev,
>  }
>
>  static int omap_prm_domain_attach_dev(struct generic_pm_domain *domain,
> -                                     struct device *dev)
> +                                     struct device *dev,
> +                                     const struct of_phandle_args *genpd=
spec)
>  {
> -       struct of_phandle_args pd_args;
> -       struct omap_prm_domain *prmd;
> -       struct device_node *np;
> +       struct omap_prm_domain *prmd =3D genpd_to_prm_domain(domain);
>         int ret;
>
> -       prmd =3D genpd_to_prm_domain(domain);
> -       np =3D dev->of_node;
> -
> -       ret =3D of_parse_phandle_with_args(np, "power-domains",
> -                                        "#power-domain-cells", 0, &pd_ar=
gs);
> -       if (ret < 0)
> -               return ret;
> -
> -       if (pd_args.args_count !=3D 0)
> -               dev_warn(dev, "%s: unusupported #power-domain-cells: %i\n=
",
> -                        prmd->pd.name, pd_args.args_count);
> -       of_node_put(pd_args.np);
> +       if (!genpdspec)
> +               dev_warn(dev, "%s: no genpdspec\n", prmd->pd.name);
> +       else if (genpdspec->args_count !=3D 0)
> +               dev_warn(dev, "%s: unsupported #power-domain-cells: %i\n"=
,
> +                        prmd->pd.name, genpdspec->args_count);
>
>         ret =3D omap_prm_domain_attach_clock(dev, prmd);
>         if (ret)
> diff --git a/drivers/pmdomain/xilinx/zynqmp-pm-domains.c b/drivers/pmdoma=
in/xilinx/zynqmp-pm-domains.c
> index 892c0709334094a9..fad22f775ef3fa38 100644
> --- a/drivers/pmdomain/xilinx/zynqmp-pm-domains.c
> +++ b/drivers/pmdomain/xilinx/zynqmp-pm-domains.c
> @@ -146,11 +146,13 @@ static int zynqmp_gpd_power_off(struct generic_pm_d=
omain *domain)
>   * zynqmp_gpd_attach_dev() - Attach device to the PM domain
>   * @domain:    Generic PM domain
>   * @dev:       Device to attach
> + * @genpdspec: Power domain specifier used for looking up the PM domain
>   *
>   * Return: 0 on success, error code otherwise
>   */
>  static int zynqmp_gpd_attach_dev(struct generic_pm_domain *domain,
> -                                struct device *dev)
> +                                struct device *dev,
> +                                const struct of_phandle_args *genpdspec)
>  {
>         struct zynqmp_pm_domain *pd =3D to_zynqmp_pm_domain(domain);
>         int ret;
> diff --git a/include/linux/clk/renesas.h b/include/linux/clk/renesas.h
> index c9495558cd5c0b3e..e4f805c77b2fb154 100644
> --- a/include/linux/clk/renesas.h
> +++ b/include/linux/clk/renesas.h
> @@ -17,10 +17,12 @@
>  struct device;
>  struct device_node;
>  struct generic_pm_domain;
> +struct of_phandle_args;
>
>  void cpg_mstp_add_clk_domain(struct device_node *np);
>  #ifdef CONFIG_CLK_RENESAS_CPG_MSTP
> -int cpg_mstp_attach_dev(struct generic_pm_domain *unused, struct device =
*dev);
> +int cpg_mstp_attach_dev(struct generic_pm_domain *unused, struct device =
*dev,
> +                       const struct of_phandle_args *genpdspec);
>  void cpg_mstp_detach_dev(struct generic_pm_domain *unused, struct device=
 *dev);
>  #else
>  #define cpg_mstp_attach_dev    NULL
> @@ -28,7 +30,8 @@ void cpg_mstp_detach_dev(struct generic_pm_domain *unus=
ed, struct device *dev);
>  #endif
>
>  #ifdef CONFIG_CLK_RENESAS_CPG_MSSR
> -int cpg_mssr_attach_dev(struct generic_pm_domain *unused, struct device =
*dev);
> +int cpg_mssr_attach_dev(struct generic_pm_domain *unused, struct device =
*dev,
> +                       const struct of_phandle_args *genpdspec);
>  void cpg_mssr_detach_dev(struct generic_pm_domain *unused, struct device=
 *dev);
>  #else
>  #define cpg_mssr_attach_dev    NULL
> diff --git a/include/linux/pm_domain.h b/include/linux/pm_domain.h
> index 0f2a9bf48c3e388d..a58550490781370e 100644
> --- a/include/linux/pm_domain.h
> +++ b/include/linux/pm_domain.h
> @@ -237,7 +237,8 @@ struct generic_pm_domain {
>         bool (*get_hwmode_dev)(struct generic_pm_domain *domain,
>                               struct device *dev);
>         int (*attach_dev)(struct generic_pm_domain *domain,
> -                         struct device *dev);
> +                         struct device *dev,
> +                         const struct of_phandle_args *genpdspec);
>         void (*detach_dev)(struct generic_pm_domain *domain,
>                            struct device *dev);
>         unsigned int flags;             /* Bit field of configs for genpd=
 */
> --
> 2.43.0
>
