Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798558524;
	b=OqUQXTUt9Igay4Is6D5grSHV0sT/xB/BJKPM74BpsmKOp6vFQTw7XfbjXib2beVrD77q
	 OvjKQIW2cGQxr8bJGMdNmIjnVdK4MeOuqtsHjdE1SRywxiVPrCt1Y3gMb7sXvbJx9LZ7x
	 lMW4ygXdrY49Cj2WsVIWcBJZfLOd0QVo8xOKTYe58baJbw4Kl/SwRw5XMEYsSkMPL9B2p
	 XzNqJDpVIeYgcT6VHtms6iqjrbOlXJAhXI9qrvrN9B234uKdI1heXAYtsFSXqd5Vbrxfe
	 gHxbZFBib8TcXNM17C0pZ0f4ME3RBspbgTzjbTIfi10WzE9uuDKxTEMDhxGQOpItsKQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798558524;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9pXX2Tk0+W5D8OI0B55HEBGjmSX6RHy9dmOT1o1xC3s=;
	b=TqImzM0F59ySF/oZz01JmqQQeD7Q+Eg5Ds373sEKUt8NSvRAEY9qfO5xWlZhCwF745D6
	 /+Z8R/KqtoedgPInTz2H81eA4cefAcXcbqt7Tv+m9GsEEgxdnwVZX7U+Vs5Epr1J+8H8O
	 EUD98AWTLQo8oHXJ9eMO+WYEQKrkNWcU22BDh06smAl5Jw47HHcTv4bM6JQFVXLWIYyCr
	 E/TKmt1UDXPumhpO1tufo/yRn208/19drDKfwqOsqVtB4lh4S1epshg7IMIGXFLgXG5ry
	 hJr2Xz+4SMvXOrhZxksiJ+l+1L8kogRWsYqVb+d8UByT0/U1FL3Hv/XAn4XcwGhDbZg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NDEtWHr3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aNdRlXcd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CD7D606A686
	for <linux-pm@vger.kernel.org>; Tue, 29 Dec 2026 15:35:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CD7D606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NDEtWHr3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aNdRlXcd
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTFV4Zf3427666
	for <linux-pm@vger.kernel.org>; Tue, 29 Dec 2026 15:35:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9pXX2Tk0+W5D8OI0B55HEBGjmSX6RHy9dmOT1o1xC3s=; b=NDEtWHr3ZwdZ6cTa
	8n+aq7IfDb8NTb1KPYUQaNXRe3ICyuxLtp44WJi4jGf0KhdhKIzWmlDg+pew5Kmo
	g2/mTb3Fwu4u+I6YwP2QmGXdHukvkGuolz8xa3KusoOkHTqL/WP1gcD6X+zc+3JW
	n0zLPq2iE304T58VvICSgadEvbsf7IWvqd/YA1ChtVQDcCXCPp0HsfaNCJo/Ay8V
	DhhqJc5TYZdJKqL6/l7LIBvPVcawqfxx5fxZiQ/FQisLM9yVN6WMIWfdhQ2MQGsw
	5Fe1XHifxvNK0MTeU0YwUh46smiqzI8+Pa+obQs/7r7QEreIKoh0AnLTRRFTgw5k
	nKBBkg==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juy4qjxxr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Tue, 29 Dec 2026 15:35:22 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b9c4f48a79so6864158a91.2
        for <linux-pm@vger.kernel.org>; Tue, 29 Dec 2026 07:35:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798558521; cv=none;
        d=google.com; s=arc-20260327;
        b=jA2Z3jPl+DcwbQwczP7rtjwrh0ZlOJWClHSLthdFzCQKgdazRhDxLuJfBTIYWhTLyz
         iEkADFKnalVSsjLS9wyM3WrGycoWkzPxmdhF9enRGXaW5JIV1odHBsSpyjSfk98TejI6
         2E2hNZpdgRCKFDmdTcyEz/ditCgXDc6HVDMuO3gTGqHgTO2CUZpSPdT6Pw6PB+0oFwO2
         bc4zaz19ONn8KtPy/LhuA4yxN2zqu2DfIsdTuswSJ0WTsusdQwZyb9ykvk3U4ztPzaG7
         z9+Wlfgi0/Wk4AM9+xJlcIOnM8hA88h7enN3nf82R8nb9p3g/bYadtACjlEnllVJF1Dr
         PLHw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9pXX2Tk0+W5D8OI0B55HEBGjmSX6RHy9dmOT1o1xC3s=;
        fh=PCesmJtZlzB0wYtSejgp9BplpbUKdgCK/MyZqVnUh9g=;
        b=TgEgCDybtrB4JMYVyEPudTmSVUt+zqmQ6cSDX9bC5qTn6rqLke7LecPrkRR8mF+E+/
         qbT2YqZu6xsrnvwDitt0UWEVjGITz+gdSNiNQtgPD/SjHgQqI2BkvX/phBDR6cJAC6xk
         2lt14URUaNgGKAPEPHBWiSOHJjzTkrjgO5e5503bWYt4kr/MeZ1QZeaggE44QXc09Tz5
         Sgwd/giHbyQ1YdvfT/HwIuo0qxQwXnhtkAYnLUIgl/NolGn1adlBHwgBGx8N82jrzNNf
         Zuuk9h+I5pFwQZoxZ5wgPUResxCcdwnsKqyr2Zum8dh9JsPB2rXHTynAM/WXNDBsUy6Z
         N5jA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798558521; x=1799163321; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9pXX2Tk0+W5D8OI0B55HEBGjmSX6RHy9dmOT1o1xC3s=;
        b=aNdRlXcdSmPhL+R31n2gFOdIXVp0MOAaj9+uWSU5zoybuADIYW1/WydoFyFC5W1909
         ZuFw4B6fZ4S0hDvAPX4Pf+4ct7cRqmzxTdkkINTmoYBI9QnPggdIbFISZPBxxTo1D9Qv
         lPJYXPwPsmblgovlikSn/OCBGeJ0+l04tBXw5nzahHEyu2EJJwTiZzu5d6MXBJlp64ji
         jDsCe8sz2ks045sEuJjvSTBQfqov/SKDUBBE2OhwvzWky9q4GyhbY9XB0tQ2ErU8iYFe
         5kdCeSX5eSiJAD+p3FnnTQ5N0IJm4Z5+kGrT9cbZrDbal3VslOZPrEDqonN24I/oz+qv
         j+Rw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798558521; x=1799163321;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9pXX2Tk0+W5D8OI0B55HEBGjmSX6RHy9dmOT1o1xC3s=;
        b=TDIFDtDVh5tyIyxgWUULZMWz7wLNSQoMvo/Dy3bsVoLEJFwpBUY/ptuhjUMkFcZh/0
         QLH0gKXKnm7lI42V9MswLHrgcVLM8q5IdzB5znGG7VUraEdnKIylGo+ZdphQlybUDsrJ
         t0hGrLNyOKNXWTA2V2923+9Cr7dXc6H9u5LBmx/rGynW9c64ckS5/Af3YC1/Ym/gRIwK
         KRxDBkJg4CAgwS/MmAyJlVEysP0rwJf/7kpz8W9dX4THjBNUtAPt3M4JjThKH5jdxFQG
         UnSQvtpdMNlbsxO9atQlYKa5sPQ0Rrh3kvNVQOzl+SZhaT3il9wknNR5wNqRDEw570jv
         4Iog==
X-Forwarded-Encrypted: i=1; AL+hErFvwTbsvDSOSo04ty8gOyzE80kOk1KaMNbUQ+/WQuB57sXp4qfmtPDnuVQpgT8pn0sXNp7JVZGpAw==@vger.kernel.org
X-Gm-Message-State: AB4q+uEU9vZX0FjKKSJ6XMDhjnV8txpoJUSHh2XLTnpglpnqes/f0bO4
	/roSIqHtrf3CMqBA8PXOrvI6r+YrAHPaFiDza0xQEBPeGcsVWa2O/5/+LLmwyRIfeq5Un//WWOC
	qEHGCckqAX1q0rvIL3yrB/W8fj9dNMRP7QS+zbkI6CgtyRpQ/e5eUe3ttXu4S+n62Dvb+lF/AYG
	TSyRbw6adg6RjXo68fuZNLQSJzsA3TdskEEa7c
X-Gm-Gg: AZFdTZfsTQ2dQdDJ2hpeLF9A7IWllP3OtqOhz+RKueW17j1SvC4cS+nOnllsyKM2Y7j
	GTDm3m2E+tmTW824quxwX5CFBkNn8lgbHjYWaSkK3AjerpG8AwW3t4DpueDoJ7lw+815wXObA67
	3kOzMnY7523OZeAON4qmq3LX+9kBuPhRPS7mKPNwIJN27BY+Z7Oq6Zy96jTarJruMIqZvp
X-Received: by 2002:a17:90b:564d:b0:3bb:8e76:56c3 with SMTP id 98e67ed59e1d1-3bbbb7b6ffdmr19132155a91.43.1798558521489;
        Tue, 29 Dec 2026 07:35:21 -0800 (PST)
X-Received: by 2002:a17:90b:564d:b0:3bb:8e76:56c3 with SMTP id
 98e67ed59e1d1-3bbbb7b6ffdmr19132106a91.43.1798558520925; Tue, 29 Dec 2026
 07:35:20 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206-clk-sync-state-v4-0-5990a685ecc6@redhat.com>
 <20261206-clk-sync-state-v4-4-5990a685ecc6@redhat.com> <CAPx+jO_F2QmryCDdxO=yvgjgt8TdODFD+ABJBnmDT-57i0r=+Q@mail.gmail.com>
In-Reply-To: <CAPx+jO_F2QmryCDdxO=yvgjgt8TdODFD+ABJBnmDT-57i0r=+Q@mail.gmail.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 16:35:07 +0100
X-Gm-Features: Aa3M54okDkDl-ZEX1SCyCBsQNKqPcCfh-BmU7Q5WgaDVOTNgtRlErihrtMPtliE
Message-ID: <CAPx+jO-G6qvHwVrmVpG59sUbQzPHd_94n-fG2EJCNwUXEa=HnA@mail.gmail.com>
Subject: Re: [PATCH v4 4/9] driver: core: add dev_shared_sync_state()
To: Brian Masney <bmasney@redhat.com>
Cc: Ulf Hansson <ulfh@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>,
        Georgi Djakov <djakov@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Russell King <linux@armlinux.org.uk>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Frank Li <Frank.Li@nxp.com>,
        Sascha Hauer <s.hauer@pengutronix.de>,
        Pengutronix Kernel Team <kernel@pengutronix.de>,
        Fabio Estevam <festevam@gmail.com>,
        Matthias Brugger <matthias.bgg@gmail.com>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
        Sylwester Nawrocki <s.nawrocki@samsung.com>,
        =?UTF-8?B?QXJ0dXIgxZp3aWdvxYQ=?= <a.swigon@samsung.com>,
        Krzysztof Kozlowski <krzk@kernel.org>,
        Peter Griffin <peter.griffin@linaro.org>,
        Alim Akhtar <alim.akhtar@samsung.com>,
        Hans de Goede <johannes.goede@oss.qualcomm.com>,
        Maxime Ripard <mripard@kernel.org>,
        Saravana Kannan <saravanak@kernel.org>, linux-pm@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-clk@vger.kernel.org,
        driver-core@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
        linux-mediatek@lists.infradead.org, linux-samsung-soc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=Sq8Fe/O0 c=1 sm=1 tr=0 ts=6b33d33a cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=eoimf2acIAo5FJnRuUoq:22 a=OGjWj8McAAAA:8 a=EUspDBNiAAAA:8 a=20KFwNOVAAAA:8
 a=OXugWyjw8jQUkc8W5_0A:9 a=QEXdDO2ut3YA:10 a=uKXjsCUrEbL0IQVhDsJ9:22
 a=UYjydHh6ynBBc6_pBLvz:22
X-Proofpoint-ORIG-GUID: mZY6WbijkMCxLy46go-gTqJryVUP1AXR
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA2MSBTYWx0ZWRfXxsJqilXCz5fJ
 9nJkHjiy801OqPilC9pmewzrKXN1JcYEtSc6VgAqSRcKkeA8YAXoBWDktI0xJOM5ojY1g7g1XWD
 xGOLvliUM8EChpwaE5lqDwE2Rq0LV+Zzex+Q1QIFEr6kJ2fV25X6oen24ju4Sk/ZqGJbESkoc9s
 5P1DLpTMh0sSqZvVdF02OU8LyoixfQZ0acXprp3HHOaBiKVjNm/g4a5FhAk6azmOzI0bTr4P/qg
 dcguMUUi6jPacpfjvawT/yh7w629DtGgu5NZOe5+pzYZqlYZmKBK9dnlN50A2l99Pei6THL0Ds3
 IcTWb9SG/YE6h4OSL7WEWiQGJJQi+ypUBG03+cb2RiT5d911wGjQlcvTCb/KdbK02o9hRz/IQJZ
 DYr92GbHNJdhPre7Y+nJoAOLf+dSlo/7xQpXWc42+y44csgpS4NbUSpD8ru4sXnFmEscCohibLk
 1hEA8cfLPIowU+yumYQ==
X-Proofpoint-GUID: mZY6WbijkMCxLy46go-gTqJryVUP1AXR
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA2MSBTYWx0ZWRfX4PI4cCfsXJtU
 yHrdNsLPGoecJ8sTI43Td/U6FIDYT8mCusvVho/mLKyzZU0CkGSnd7mPu40qcL7g0f3X06EcPv9
 KGbXrfe8o2pwiuHAwsFopsbiiS63QIE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_03,2026-12-29_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 priorityscore=1501 bulkscore=0 suspectscore=0
 adultscore=0 clxscore=1015 phishscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290061

On Tue, Dec 29, 2026 at 4:29=E2=80=AFPM Ulf Hansson
<ulf.hansson@oss.qualcomm.com> wrote:
>
> On Mon, Dec 7, 2026 at 2:50=E2=80=AFAM Brian Masney <bmasney@redhat.com> =
wrote:
> >
> > A single device node can be a provider for several kinds of resources a=
t
> > once (clocks, interconnects, power domains, ...), but the driver core
> > only allows a single sync_state callback per device. At the 2026 Linux
> > Plumbers Conference in Prague, the discussion settled on rather than
> > having each framework install its own (mutually exclusive) callback,
> > the clk, icc and genpd subsystems all install this one shared callback.
> > Because they install the same function pointer, there is no collision,
> > and every relevant framework gets a chance to run its sync_state
> > handling once all consumers of dev have probed.
> >
> > Link: https://lpc.events/event/20/contributions/2504/
> > Signed-off-by: Brian Masney <bmasney@redhat.com>
> > ---
> >  drivers/base/core.c    | 30 ++++++++++++++++++++++++++++++
> >  include/linux/device.h |  2 ++
> >  2 files changed, 32 insertions(+)
> >
> > diff --git a/drivers/base/core.c b/drivers/base/core.c
> > index cbe05197d4a0..3d35becbc076 100644
> > --- a/drivers/base/core.c
> > +++ b/drivers/base/core.c
> > @@ -11,12 +11,14 @@
> >  #include <linux/acpi.h>
> >  #include <linux/blkdev.h>
> >  #include <linux/cleanup.h>
> > +#include <linux/clk.h>
> >  #include <linux/cpufreq.h>
> >  #include <linux/device.h>
> >  #include <linux/dma-map-ops.h> /* for dma_default_coherent */
> >  #include <linux/err.h>
> >  #include <linux/fwnode.h>
> >  #include <linux/init.h>
> > +#include <linux/interconnect-provider.h>
> >  #include <linux/kdev_t.h>
> >  #include <linux/kstrtox.h>
> >  #include <linux/module.h>
> > @@ -25,6 +27,7 @@
> >  #include <linux/notifier.h>
> >  #include <linux/of.h>
> >  #include <linux/of_device.h>
> > +#include <linux/pm_domain.h>
> >  #include <linux/pm_runtime.h>
> >  #include <linux/sched/mm.h>
> >  #include <linux/sched/signal.h>
> > @@ -3251,6 +3254,33 @@ void device_initialize(struct device *dev)
> >  }
> >  EXPORT_SYMBOL_GPL(device_initialize);
> >
> > +/**
> > + * dev_shared_sync_state - shared sync_state callback for multi-resour=
ce devices
> > + * @dev: device whose consumers have all probed
> > + *
> > + * A single device node can be a provider for several kinds of resourc=
es at
> > + * once (clocks, interconnects, power domains, ...), but the driver co=
re only
> > + * allows a single sync_state callback per device.  Rather than have e=
ach
> > + * framework install its own (mutually exclusive) callback, the clk, i=
cc and
> > + * genpd subsystems all install this one shared callback via
> > + * dev_set_drv_sync_state().  Because they install the same function p=
ointer,
> > + * there is no collision, and every relevant framework gets a chance t=
o run its
> > + * sync_state handling once all consumers of @dev have probed.
> > + */
> > +void dev_shared_sync_state(struct device *dev)
> > +{
> > +#if IS_ENABLED(CONFIG_COMMON_CLK)
> > +       clk_sync_state(dev);
> > +#endif
> > +#if IS_ENABLED(CONFIG_INTERCONNECT)
> > +       icc_sync_state(dev);
> > +#endif
> > +#if IS_ENABLED(CONFIG_PM_GENERIC_DOMAINS)
>
> This should not be needed. We have stubs and
> CONFIG_PM_GENERIC_DOMAINS* are not tristate.
>
> > +       genpd_sync_state(dev);
> > +#endif
> > +}
> > +EXPORT_SYMBOL_GPL(dev_shared_sync_state);
> > +

Nitpick:

I am not that fond of the function name, but I have no strong opinions.

Would perhaps dev_generic_sync_state be a better description?

[...]

Kind regards
Uffe
