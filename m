Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796914714;
	b=PI0wtwu4QfAxHukeQ+u+yDEDazkHYjfUKMfac3R/2a8nCNENSH1eJeKeFb3El+BhGioF
	 cQ2cIfyZ5brLBWfYmjU60eAlzLJHwckPiiZOojyoKqHhMyggKR+PieRHsK5ihJTBmwdSp
	 /trhtTrtJQ/boQYbiiLidlOYH+O2acONIxWIMG/vMt6PeKhB4y8wLM/WgMyDvZScAftxh
	 bnpO2eeLsR68sjpOfdlC5ioiGN/FJzxzr0lF/Fo2PRo2UQAFqOesJi1hM49o/zkFRmB1E
	 9quOu7rM6VFx3OIt83174izp+nNw7tPAMS2OQMz5p92BLouNTHYXON0Ye/lExO1gK7Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914714;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=nBRct1mlc4+fwABGlyZ8cjjJI+Kff3UuApaSGp27BHc=;
	b=da1VgWX7PiIYWMIeP+DfYSxfC1cwpRc5mzlv6ShZ2YMeeq8geFXge3vjFVw9F5DSKBRC
	 p5nFL/qM94L5k1ictdtnk0caAsocdWW8sqh9StSbIBRNG///PVHdFv3hkJ16p4wvqXVba
	 I7RZ55KZ0nunNxTj7FFIU4vwSolvlKFMn92wnWa/0ZEA8aFOw5P1i6jVXxnnHqWdMRArI
	 PArW142IFPJjdP8uSN+3Ca/LTFOF4t2cJLaehVwe+q3kzWxEsOImtQh70joo/V2aTdqLC
	 U6JNdwYQe1R79uJ2W+SMXkKUsXmdD7KkaFocJzRdempv/NLNzVyqkPJ2WDVrIirli8Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ajCPhWEL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EBvJw9Ac;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E9AD60A2611
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 14:58:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E9AD60A2611
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ajCPhWEL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EBvJw9Ac
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAA0G552397033
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 14:58:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	nBRct1mlc4+fwABGlyZ8cjjJI+Kff3UuApaSGp27BHc=; b=ajCPhWELOTQaWJyi
	AIQ+8gsBkn0llzS1H3839pJ/PZNpwG69wyJbhXdeZSGShj/OkpcB/xfC+9QYVyfy
	GqopbgtjQjGroQebPSe2s5v8Ae4XChRI9+piZTYyyGErPgshOaxx0EtET58x6zEB
	0QoDZx99DVQe6qA+/VlaL7BayQr6RE55gWmm3i0F+4cbBQG2nXjaUJyLF8sce+a8
	SG0PVXdVH3qEwWfN1H9Ok+YWRcY9jyhx5XTLOeda6KOz7vkuVbv/ywN0u97GUgen
	Fq7QSn0heXUR5uXhvuqdJtvyekrH7NukUJ/aKy4fiOEhikt8UlucHoFnPcK6U5kL
	wybALw==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfn2na8e2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 14:58:33 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e009724a28so2412498b3a.0
        for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 06:58:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796914713; cv=none;
        d=google.com; s=arc-20260327;
        b=FYOhjxcdJ4mvmvjTmGyuEiSICvXczox4rG5g1aQE3kXWzhs0RSSxPOKc62CUYPI/9x
         c/UfIsw8dagSJ/dLGsJsUBOZuvQrgEoQxl7fgkcBAHZcJ6Y7hA+J/hrA92BUM/ZBUAJE
         UWmUXHQaLjfXg+96LlHNdEIo8GmmVM7W8M5BoOTi4Davk87ZTNr8OFm+sX+YoF13EUpi
         TLjLR1OlwN8GPT1god0ImbxWO22WlJcOsHAxup9lxYye205VCLX112mUv0iQwxjsRQOk
         8KWnNL52ZGeZQwRH2TyNAH5uoFN3h8YOxuW3txyjGf5D2UUyNRaIemndOFEVvQsaitxe
         Hr2A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=nBRct1mlc4+fwABGlyZ8cjjJI+Kff3UuApaSGp27BHc=;
        fh=LZYC1DEyN/36vyCoUhUv7yaXzpl4rx9p68hK0bEdFAY=;
        b=mPFZfFXfTmxIIQw+/RuaCKZONZP2cvjoU0dkBdA0UMzta76wEXb7EZgewiDjpeGDv7
         BM0HLi7IlL59p7e68y7Ha23ZLE8/HjneYec+T7h0yW5BW/73J5NdRLp1PILe68I7K2pu
         lw+9IlyylLuqjojw7gaxs8tx4NcBeAeA2el8VRKYPmj51zl8jXtyinFDVxhW0cFMBCXT
         Op3iAHDZpmCwHZYNicvtiGP3to1IsG+SkZTmyPChxVcuaqLarOiaMMd2iVpjGkVTWaVa
         oxXQ0MVYCBn9IEgmP3XI3juUnyLb1/E4WkkeTBZxcJFLPdhYPW80cWJqWyS+AxCr6DuZ
         NDog==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796914713; x=1797519513; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nBRct1mlc4+fwABGlyZ8cjjJI+Kff3UuApaSGp27BHc=;
        b=EBvJw9Acp6pC7JVV0RuHbIUY7zWxPBKvNQD/eloimYmywY4NZIF7VMYQ9bm6zFJ9F3
         CymjyWXMy+hSzXrK5yuRHvpUmJQ5n3knV5bd3iwF97YBMRunaUs3xvvswM1bdgwTvk2g
         oEsvh856XE+iCofpRqiqlYd7MQ15RpNRCxviMfArjpBNCABxm/1lgW9F0MBs7Kdgnaow
         pf+wdWRxVIHHz+KBcV9V67oLqEXZPcWVP9gS78+KfeVkGQzkEZoFM/utQt9PbUyTCJum
         ex8rC35WoKadR3NRvJmAcVeMYu6sLPaIdILDnfFxdF9vDzehK108qeF38M/Psu44KQaG
         l5rQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796914713; x=1797519513;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nBRct1mlc4+fwABGlyZ8cjjJI+Kff3UuApaSGp27BHc=;
        b=zwaowLY69WxRDKyWY71SUOKdsMO61jcmpC/WAGR8myGUbWNINfhLNHjWkGMM7AaFwB
         KYiga0gYAEUu63gLR/3mEHbuRdLQJ5BKz95Tzm9YiMnlEr/RS6g0ylsCsAbn1j3RLwpJ
         Be4PvviINz3mXnLJh3VNHP9SLk86ip5ZP1vfgIdDj5xrkXbCutzyL4UHf8Kc3y1bkFeU
         +GNbNLShDITOJ7cfeJk3X764ZsksG+e6iawKDwMqkITd26z8hewipo3MtZfiz3ipnA1l
         JvGgkG8Ekrby2k4wi22AySeKNNrdg691nCKRoWZYGEkDAWUd/u8+fVDPaUBRD4GuLPE4
         587Q==
X-Forwarded-Encrypted: i=1; AL+hErHOw7EJtGvTjrtbQ0bfVxor1JKUGf27ZyvneUNQ0Y4Kk6MWPhO1QFt44IqOnKNXURaRoOogmqXMWg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGB0sM/eAASI09wrc0f7Js7ABTrl6vDoYAa7oMr2zuWVHuNpeyr
	BX6spoxhooQ+Ot7JLIqeFG0hzWwaZFagD1N/aF9nkO2vbyYTUUvZsngviBquRBUsLcYiRZQs710
	KCYkqCcB7jyskcTRuQinV4Inom3uAYyBvSHj9VIkb3Y7CvVkUtzoq7zAXHeQWLdthDdXIe2ockJ
	f5KJ/LnXKYPIJSPBQidhV7RPOVaLTptMr/0QQINeiQFi1eUzI=
X-Gm-Gg: AZFdTZdFtRqKaLPXtmMHJeb8OxmRyJ06UPA6yeoDnNjmFZ4KVYH1KVyUoU4iUTBAKN4
	Bur8hHdhnjBjmQSIpQYDIugHDzewAlIiRKc4Fh/k7GOpZTsL8FlIT+BVUrGT4VmptF3yNf/4ZUa
	/jKyLRRyB+9YoNOAjSpCO7SEcBWfe95O1UEkloNUXpuHVlntROFweLX/G1HA==
X-Received: by 2002:a05:6a00:2383:b0:8e1:851a:3c97 with SMTP id d2e1a72fcca58-8e5003a27fdmr6997253b3a.46.1796914712463;
        Thu, 10 Dec 2026 06:58:32 -0800 (PST)
X-Received: by 2002:a05:6a00:2383:b0:8e1:851a:3c97 with SMTP id
 d2e1a72fcca58-8e5003a27fdmr6997211b3a.46.1796914711838; Thu, 10 Dec 2026
 06:58:31 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125000349.3385325-1-briannorris@chromium.org> <20261124160343.v2.3.I42273470eab028b2ae2e128d338783b5bdcb4e55@changeid>
In-Reply-To: <20261124160343.v2.3.I42273470eab028b2ae2e128d338783b5bdcb4e55@changeid>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 15:58:20 +0100
X-Gm-Features: Aa3M54qMXw4shmL32EhtQ8-PBYzSJcYcrtjHE-43a0XAbyAlTssH9950dh2T_JM
Message-ID: <CAPx+jO_Pjjqu3usy1XczyvMOH-Q+tgkZZF5xfTBpxFDJsAAgiA@mail.gmail.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA1OSBTYWx0ZWRfXwqvZoqGVE29j
 Uk+m68BwPB551BMfY0QXT587BI+lMe8VFtDhI25juCso8qhYy8MN7XMVq1po5whL9ESgDRFzztX
 psgCcUqIuotdVG7hz9O9iBt9dvTgvQ2NxXoqW0Ga0Rje8jJjmO2B7lrHjrwGBVklEJl5vHnN/Tv
 ncmSzgFp420jh9da3jy49LCwnmzE2n+0Eib3f8xtVwtCBiohFoEMOD/dEqLC/5ELZQ7j3k2h4Xb
 WJZOmuoRAnXzVv+GIcjziZbGYwyay9kwP1MWidczsu2cAVkqfeMGF61nNUHpmvQw4Q9Tr5atAlF
 GP5aCbSVlcPfUhKWxXQGxRpiTWsmdWvtUs8ZG43nr1CSGYXAWDe4MoWtDWVv98Dy1urjcIxnuoK
 ntktPNzCk9dg4Ewc4XXdJqhmOKGTtE1DUYeJy9AB1RkW1KD47iVL+yFYiy+A6uMX6hsQSqZTe0W
 akrJk7MMzx/444JyxOA==
X-Proofpoint-ORIG-GUID: go8gCm-y8GIGEPcW_KslgZAYN_GDTGOb
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA1OSBTYWx0ZWRfX4M4S41prWOug
 WNRMzfu89Ng/VrXyICceZV704Bpu+9jNLDIertLgHmviSDv7LQSz//riclU0R1bVT1HvzMCg8Sz
 R/Qv7hkC7aCL+zRMGeHfAFs9DvKoBnI=
X-Authority-Analysis: v=2.4 cv=dd4VTnXe c=1 sm=1 tr=0 ts=6b1abe19 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_K5XuSEh1TEqbUxoQ0s3:22 a=cm27Pg_UAAAA:8 a=tD_RTJTfoGpxSQ6_fQ0A:9
 a=QEXdDO2ut3YA:10 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-GUID: go8gCm-y8GIGEPcW_KslgZAYN_GDTGOb
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 adultscore=0 lowpriorityscore=0
 malwarescore=0 impostorscore=0 priorityscore=1501 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100059

On Wed, Nov 25, 2026 at 1:07=E2=80=AFAM Brian Norris <briannorris@chromium.=
org> wrote:
>
> The Central Power Manager (CPM) is a co-processor on the Google Tensor
> SoCs, as used on Pixel phones. Among other features, CPM manages most of
> the power domains on these SoCs. We talk to the CPM over a pair of
> mailboxes, and we hide many of these details beneath a
> cpm_send_message() API.
>
> Tensor SoCs consist of various regions called Subsystem Wrappers
> (SSWRP). SSWRPs and their sub-domains can be powered on and off by
> interfacing with the Local Power and Clock Manager (LPCM) associated
> with each SSWRP. Thus, the power-domain mapping tends to consist of a
> "LPCM ID" (the SSWRP) and a "subdomain ID", although the mappings are
> complicated enough we simply expose a single "power domain ID" in the
> device tree binding, and figure out the rest of the details by per-SoC
> tables.
>
> Most of the complexity in this driver is in the hardware tables, and the
> mappings between domains.
>
> Because it may be useful both for reviewers familiar with the downstream
> Linux support for these devices, or for future developers looking at
> adapting/improving/adding further features later on, it's worth noting
> some major deviations from the downstream drivers:
>
>  * Use auxiliary_bus. The whole CPM-interface structure was reworked for
>    upstream Linux, so rather than a bunch of DT nodes and platform
>    devices, most/all CPM services are simply instantiated as auxiliary
>    devices from the CPM driver, and share the same CPM DT node.
>
>  * As a corollary to the DT restructuring: we eliminate the use of
>    per-domain DT nodes. Downstream DTs would describe each power domain
>    as its own node (with #power-domain-cells =3D <0>), and a variety of
>    custom DT properties ("irq-safe", "always-on"). These are all encoded
>    in the driver's per-SoC tables instead, and devices simply use a
>    single cell (power domain ID) to refer to which domain they use.
>
>  * Use devm more heavily
>
>  * Drop 'no-auto-resume' feature. This was a Pixel optimization to avoid
>    excessive power-on latency during system resume. It required unsound
>    overrides to basic genpd functionality. I assume it should be
>    replaced by more aggressive use of direct-complete eventually.
>
>  * Drop CPM_LGA_LSIO_S_CLI_GPIO_IRQ_SAFE_ID,
>    CPM_LGA_LSIO_N_CLI_GPIO_IRQ_SAFE_ID, and
>    CPM_LGA_LSIO_E_CLI_GPIO_IRQ_SAFE_ID. They were not actually used
>    downstream.
>
>  * Drop debugfs test helpers
>
>  * Replace a downstream "GENPD_FLAG_ALWAYS_ON" (but only during system
>    suspend) feature with simply applying GENPD_FLAG_ACTIVE_WAKEUP to the
>    SSWRP_AOC domain. This domain is for an "Always On Compute" subsystem
>    on the SoC, but it also can be powered off temporarily for reset or
>    similar. Any drivers for this component should simply manage its
>    wakeup status properly, to ensure it stays "on" in the appropriate
>    system suspend states.
>
> Signed-off-by: Brian Norris <briannorris@chromium.org>
> ---
>
> Changes in v2:
>  * Move pmdomain per-SoC info from .h to .c file
>  * Remove custom pmdomain debugfs 'state' (get/set on/off) file
>  * Restructure pmdomain SoC tables for simplicity and readability
>  * adapt to cpm_* interface changes (devm_cpm_register_rx_callback(),
>    ...)
>
>  drivers/pmdomain/Kconfig                  |   1 +
>  drivers/pmdomain/Makefile                 |   1 +
>  drivers/pmdomain/google/Kconfig           |  14 +
>  drivers/pmdomain/google/Makefile          |   3 +
>  drivers/pmdomain/google/cpm-power-lga.c   | 365 +++++++++++++++++
>  drivers/pmdomain/google/cpm-power-trace.h |  80 ++++
>  drivers/pmdomain/google/cpm-power.c       | 458 ++++++++++++++++++++++
>  drivers/pmdomain/google/cpm-power.h       |  42 ++
>  8 files changed, 964 insertions(+)
>  create mode 100644 drivers/pmdomain/google/Kconfig
>  create mode 100644 drivers/pmdomain/google/Makefile
>  create mode 100644 drivers/pmdomain/google/cpm-power-lga.c
>  create mode 100644 drivers/pmdomain/google/cpm-power-trace.h
>  create mode 100644 drivers/pmdomain/google/cpm-power.c
>  create mode 100644 drivers/pmdomain/google/cpm-power.h
>
> diff --git a/drivers/pmdomain/Kconfig b/drivers/pmdomain/Kconfig
> index 5341dff669be..aeda621411df 100644
> --- a/drivers/pmdomain/Kconfig
> +++ b/drivers/pmdomain/Kconfig
> @@ -6,6 +6,7 @@ source "drivers/pmdomain/amlogic/Kconfig"
>  source "drivers/pmdomain/apple/Kconfig"
>  source "drivers/pmdomain/arm/Kconfig"
>  source "drivers/pmdomain/bcm/Kconfig"
> +source "drivers/pmdomain/google/Kconfig"
>  source "drivers/pmdomain/imx/Kconfig"
>  source "drivers/pmdomain/marvell/Kconfig"
>  source "drivers/pmdomain/mediatek/Kconfig"
> diff --git a/drivers/pmdomain/Makefile b/drivers/pmdomain/Makefile
> index d7aee13ae571..608555ba5990 100644
> --- a/drivers/pmdomain/Makefile
> +++ b/drivers/pmdomain/Makefile
> @@ -4,6 +4,7 @@ obj-y                                   +=3D amlogic/
>  obj-y                                  +=3D apple/
>  obj-y                                  +=3D arm/
>  obj-y                                  +=3D bcm/
> +obj-y                                  +=3D google/
>  obj-y                                  +=3D imx/
>  obj-y                                  +=3D marvell/
>  obj-y                                  +=3D mediatek/
> diff --git a/drivers/pmdomain/google/Kconfig b/drivers/pmdomain/google/Kc=
onfig
> new file mode 100644
> index 000000000000..e2a9bf0a7c82
> --- /dev/null
> +++ b/drivers/pmdomain/google/Kconfig
> @@ -0,0 +1,14 @@
> +# SPDX-License-Identifier: GPL-2.0-only
> +
> +config GOOGLE_CPM_POWER
> +       tristate "Google Tensor CPM power controller driver"
> +       depends on ARCH_GOOGLE || COMPILE_TEST
> +       depends on GOOGLE_CPM_MBA
> +       select PM_GENERIC_DOMAINS
> +       default ARCH_GOOGLE
> +       help
> +         This driver allows clients to power on/off power domains on Goo=
gle
> +         Tensor SoCs via the generic power domain framework. It uses SMC=
 or
> +         CPM mailbox array to request toggling the power domains.
> +
> +         Say Y or M here to support CPM power domains.
> diff --git a/drivers/pmdomain/google/Makefile b/drivers/pmdomain/google/M=
akefile
> new file mode 100644
> index 000000000000..5e6a0530122d
> --- /dev/null
> +++ b/drivers/pmdomain/google/Makefile
> @@ -0,0 +1,3 @@
> +# SPDX-License-Identifier: GPL-2.0-only
> +obj-$(CONFIG_GOOGLE_CPM_POWER) +=3D google-cpm-power.o
> +google-cpm-power-y :=3D cpm-power.o cpm-power-lga.o
> diff --git a/drivers/pmdomain/google/cpm-power-lga.c b/drivers/pmdomain/g=
oogle/cpm-power-lga.c
> new file mode 100644

[...]

> +static const struct cpm_power_domain_desc lga_pm_domains[] =3D {
> +       [PD_SSWRP_AOC] =3D {
> +               .name =3D "sswrp-aoc-pd",
> +               .type =3D CPM_PD_LPB,
> +               .lpb_id =3D LPB_ID_AOC,
> +               .flags =3D GENPD_FLAG_ACTIVE_WAKEUP,
> +               .on_at_init =3D true,
> +       },
> +       [PD_AOC_CORE] =3D {
> +               .name =3D "aoc-core-pd",
> +               .type =3D CPM_PD_LPCM,
> +               .lpcm_id =3D LPCM_GENPD_SSWRP_AOC,
> +               .subdomain_id =3D SUB_AOC_CORE,
> +               .on_at_init =3D true,
> +               .parent_id =3D PD_SSWRP_AOC,

I think it's better to model the PM domain hierarchy properly with
separate PM domains/genpds. Moreover, we have generic power domain DT
bindings to use to describe parent/childs domains, I think it would be
better to use them rather than hard coding them here.

Please see the power-domains-child-ids DT property along with the
genpd of helper function of_genpd_add_child_ids().

[...]

> diff --git a/drivers/pmdomain/google/cpm-power.c b/drivers/pmdomain/googl=
e/cpm-power.c
> new file mode 100644
> index 000000000000..e93013188aa2
> --- /dev/null
> +++ b/drivers/pmdomain/google/cpm-power.c
> @@ -0,0 +1,458 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +/*

[...]

Kind regards
Uffe
