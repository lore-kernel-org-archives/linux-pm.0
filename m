Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797002894;
	b=cmQFaDGAPLn13KBuyiMGoO9PJseMhLD/R8rqCPl3dzGDEvfCm3pLamHfyaom7vYBII85
	 RWZmW/mXYvJlLYM8EQKcWYDF6FIuzd/Zt5JxRuUJA06LzvETV9jHjw0wCIPNwNtU7DL1W
	 8kMAD32sYMrEQHB5WdVCkWjVNM9YfqwesmXRT7IlHGJb06E/19gJwkYhtlQBOwWjKPdQN
	 3GVTg35YjgmG4qnE37DW2CR4wxk5v3S7ibk+E4woX2bwVBYzRkidKlRGj4fLiXOElbTPM
	 9dHD8zXT5FIIYBuAlnNvcW3IyYDfG2GLIJ/IFuEuzqLmmwdCy4jDIQqBRwTlNKDXXTQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797002894;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=zjn2recrM7QjqJjS96XqV7tYKbIE59OrfG6NqzUGZMI=;
	b=HHdxTTWXGI6hGzq23Cw4fUaZh2VOKhL+WWrBaQ6czjJhwnvnfpLV4QBek2SQw9giUGzK
	 hr9ly4pQOXAaFzXciS2X5rrDxOSE4Mp/T6LFbzvQdcXCgUhJiQ7MzgVwHlxt49Snb5LnX
	 n53zt9F2OqO1evz1SxyrpPirPwnArD25Z2wPyUWUIsY9+HAx7Jj+b1cyzKetJWhk5qQjA
	 FwBkYeNOErkz70RmONQ30u9sJD+dco6hynQYweWr5zP8+8e6zr5Rd7aoUaJUY/M7wBr+z
	 Dt+dRx4OfRl1NxIlrEubcGU0tEH375jqDHgUAkoOVkEotJjU7lxJ2ven/0PgH5d8EOA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NhaYkisf;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FCoNT9S1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CC2F606A31D
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 15:28:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CC2F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NhaYkisf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FCoNT9S1
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBEvMn52303928
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 15:28:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	zjn2recrM7QjqJjS96XqV7tYKbIE59OrfG6NqzUGZMI=; b=NhaYkisfzeozA8Hu
	SN3unmoJxicj2orAGU1IYH4FZhvl5oWSXMgGq4/nbpv7SGIieamsTslGBgQApfIa
	ZAlMH7NzZkJBptW7gYuP5Y9MugfeXuNqBb5MkGFz8gxT5T4+yjKfuYTcS3gnP1bC
	niolimUpYsSz9zw6kkCZEYxsxo+yQBdSMmfluNYj2i3JEO1Tm3HzdFMfBixG8ixQ
	cpbNPWhBW3qA/7So1qFxsHVErE1Q+tM9dCQYzkF7poGuVYO4h3DAM+YJkfpHfHj3
	DcBfAXwk6M0NoJNY7dpCpiK87kCWFFTYI734x3HoNGjocxVI/9t2C+Y9Bdhg2cvl
	84f9kA==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbukhupm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 15:28:12 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7cc01d48a1bso492572137.1
        for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 07:28:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797002892; cv=none;
        d=google.com; s=arc-20260327;
        b=L8M0WR+GzwaYKJ1bkdW2xmnTwtVrydzf4oyTEob+pdK3jrN7uSJ3XPJTTV5dj4ndfG
         P6IyxYOM9TTdniEAnc4AHMh8u0ee8SDQmnwsxDqSzAuG+/ugoFS6YYT+OKyqGGkCIun4
         ly+NES65R7GyHcBhcsRYIPqNn2TPlFgWgxvb0WdeuRPtfI/qfQAVyqyedeBuNmbGT1xh
         a40TRnc6/qp1XEew6V12Aj0cALE4m70Z1OloD1mFss2gW2Kk1XqrW07Cu/jg5Y0vY41x
         /iQPisyhWof6BV/mkAvu85YWvHvaSlin0UVHvTrS56Jd9y5siHco+SRdncwm9tCMUbVI
         6VTg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=zjn2recrM7QjqJjS96XqV7tYKbIE59OrfG6NqzUGZMI=;
        fh=2FkEy0D0f3OzPfCER8uEKV9Hc/Nc7k1+kgpxCeaWsU8=;
        b=lp755zdZobX3yf8wmNYmW6NauOVV6L37SRPn9b7EkQ/O9jB4DuBMKmGXyXjh8LAtaT
         8Dh256IulwVAjUBEVQqeNTwSWDItgHZT8agSBC0St+rSJfrgq9gIDfglQ3Zs6gyCtcTK
         LGQwTp8ysAURxo4WKKqOc1xLE8i8WzIE6gJhYiceaCcQBiU2kqQ4+WomDACZOy8VAlni
         zddTfrhH7BSe/Cp9ulcQZ8ZRwCkQnlJYERk3B/zD1vY3iMjRW99Hy92dmuAJkNyj8cJZ
         1MALMfGJvPn8E3DwNddURwhL88UMIZ571etBcA1ttC1B4ND6JDWQCQDQ5U7QAVRKOP2G
         sc8A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797002892; x=1797607692; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zjn2recrM7QjqJjS96XqV7tYKbIE59OrfG6NqzUGZMI=;
        b=FCoNT9S1mt24NWsxHP9dboVR8FbraDs6f0AoC99kxyIarx791IzN+JYmVwV33GWqvQ
         uFKCc4OWiCHXFc67CQjI0IBx6NT2hOFIbT0qlk48qIYiT6qvbi9OE4/pJYkfhMReVtXU
         Zm+e7stkNRs5viPVQtjNiBKQQtol+6xqFplbdyGOJJZIelr+CW4/4PgOO8qhkT6TjN31
         E+Fe5x8FzjnaoCPMs4PD5EWIIuwxaa9ksmv2n+Nudaw+nZAhqQSMhQdHj9Qh/hfJNgsb
         QCW9V9NqSZH2p37K1ywa8XOwzgUJVY9PavoygTGHOGJqMpgKwdZjRc4ckl8cQYhYW+Sm
         NJKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797002892; x=1797607692;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zjn2recrM7QjqJjS96XqV7tYKbIE59OrfG6NqzUGZMI=;
        b=x6m0FnH1c4HlMYMGi52mRG0emcB6r5m4QdwDC2W7OsoQfrg15/23luiRBMrIYYpOQA
         Ep/b5ZAbaXsdelJiDvPFxPTPBGiv8ttxkiv08Det8Q0/Akl5dBPnibyr2jIU4O3RFzP3
         IGCwBC/6T2GRgT61ZYakgFPsnCt+EYCQC/17Ip9MJN/SKb/J0invqmJmEZHLhjeW1xR6
         lnz5iFEmKKOzUdXReno/dWbJEvsqk3d0eiH1t/Lx71S8qOtZthlWdXqTikenSFN8EhXw
         A6gxlGo9R6MAZ4YuLg9mVLwxX7d0wKpfN0Mo+3S9Sq5ej+YLQc+h/qyEgDLmziiyuJKp
         xtRg==
X-Forwarded-Encrypted: i=1; AL+hErGB17+AxA7QdMgJitBoo3cYF9kLlC54K09krmkXs835hFjzqHDztuNxN7Hy9HM48ry0jWKRVL3C3Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uHco1zn4zjS3fa4I2i9dKPk60kX4stXfLWLH0D2ik78xUa/Z6UC
	NaU7TUG8LDT809jA1PEL9WkmHZVelX+uqSy0fKQg0Q/M2IAXmR+PbxPwcWvIz3pG0bb1Ul3TIMU
	RywSyGmq3RUWRmHOp6afC1fa2ewmONg8ywGCw8zOVuj/iF8PcNzOufdXcaa6WHOE7zGNE/WGhc7
	K3xsHRCdQQFDeoncPCgkrJ13WiwBG+VujzEjGG
X-Gm-Gg: AZFdTZf09rOSJqi3q9t+0q+iMxN1ZrJgvCVVSnlyQQ+sKilRfww5e6GPBfAMKNv0h2f
	6i8m875Ws8HsdCDpWBIdD4n6+wwPJLDEYUt3v+dWRhAl15lOpELeu0hibiAQNSGUn7/w+zYVTPM
	8q7fZfpnkbzYhDmUTipDc91O6fWiv7vjMxcbLjxM1H23O2/11uDHtfktaKxKOE/ZxdoBX0
X-Received: by 2002:a05:6102:943:b0:7db:14ec:f6f3 with SMTP id ada2fe7eead31-7db77cd686fmr1311175137.19.1797002892263;
        Fri, 11 Dec 2026 07:28:12 -0800 (PST)
X-Received: by 2002:a05:6102:943:b0:7db:14ec:f6f3 with SMTP id
 ada2fe7eead31-7db77cd686fmr1311150137.19.1797002891747; Fri, 11 Dec 2026
 07:28:11 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203-mt8196-net-pmdomain-v1-0-5a2afa7a2486@collabora.com>
In-Reply-To: <20261203-mt8196-net-pmdomain-v1-0-5a2afa7a2486@collabora.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 16:27:56 +0100
X-Gm-Features: Aa3M54rU9voWVRueHWhllGub2vdE7fzGEoxUUy7POY8KH9oJ-Smfcnna0RI7ye8
Message-ID: <CAPx+jO8=DHkrvJ=k=7K3tGYHkZdBye8p4u8ENs530Rzp7KuD9w@mail.gmail.com>
Subject: Re: [PATCH 0/2] pmdomain: mediatek: Add support for MT8196 Ethernet domains
To: Arnaud Ferraris <arnaud.ferraris@collabora.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Matthias Brugger <matthias.bgg@gmail.com>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
        Ulf Hansson <ulfh@kernel.org>, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-mediatek@lists.infradead.org, linux-pm@vger.kernel.org,
        kernel@collabora.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: Ew7xmbknb7MsgVQ3FkIaGqXciQhYzbZG
X-Proofpoint-ORIG-GUID: Ew7xmbknb7MsgVQ3FkIaGqXciQhYzbZG
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA2MSBTYWx0ZWRfXz3lwPRvYSyBQ
 In43ehSu/oVITxUsVRwDK5JjX9JmrN8A05PCkrsDXkytUGx0UyyQr+PXg97+BbQrc+dqsWlEIuK
 105oZC3ytpKxOt3HqcO9QUntCiUnSINAN+YSDn7MUnwEn7haRMVChBuzwgqTwAKBc5d5fHQpado
 ey3Ng2G0mlM8GtxS8mumo4QZ09EnjQNtSPTEDazOIprp2OIfmdvqIQuDP9yN5FWMDIXJdslV9kl
 zU/7mQ74UCjZkXlNd3YiUghlWx7V8kVi/miR2f4NlH+g5evY7sbPQ0I2pVVyegGM/XzbNtMj2ME
 PL8ZCa6MqprFTh4AM17Uol1oo8/fFGqUEqjpjzdEiUBvQpAjfVns+jtMDXaGw5mc3JtDA37ijeG
 EGKWxdZxeKNy1UQInK7BIbh5z7EHb1cpaBmbEGiKthZ0w1WptKZHWIhEISKmhNJ/vuMn6XMqR/H
 vzhMLrH9IHVC1K4xJJw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA2MSBTYWx0ZWRfXwfPcYlJ3ulxb
 Sxu1W2nSZT5wts5YcuIL4WjfnyiRHTWHg2AAkDpPZNNUPf2iCX/LhnbLJGEMLN+QA5MeI4WZoYe
 Ep3eGGWLVYvnlg/8XpYUSSEr53aqjOA=
X-Authority-Analysis: v=2.4 cv=BNgmP1QG c=1 sm=1 tr=0 ts=6b1c168d cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=rJkE3RaqiGZ5pbrm-msn:22 a=QX4gbG5DAAAA:8 a=eerWtSv1X-ZjWBu8iXQA:9
 a=QEXdDO2ut3YA:10 a=gYDTvv6II1OnSo0itH1n:22 a=AbAUZ8qAyYyZVLSsDulk:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 priorityscore=1501 adultscore=0 spamscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110061

On Thu, Dec 3, 2026 at 3:37=E2=80=AFPM Arnaud Ferraris
<arnaud.ferraris@collabora.com> wrote:
>
> Add support for the Ethernet-related power domains of the MT8196 SoC.
> Those control the Ethernet MAC and both HSGMII PHY IPs.
>
> Signed-off-by: Arnaud Ferraris <arnaud.ferraris@collabora.com>
> ---
> Arnaud Ferraris (2):
>       dt-bindings: power: Add IDs for MediaTek MT8196 Ethernet domains
>       pmdomain: mediatek: Add support for MT8196 Ethernet domains
>
>  drivers/pmdomain/mediatek/mt8196-pm-domains.h     | 58 +++++++++++++++++=
++++++
>  include/dt-bindings/power/mediatek,mt8196-power.h |  3 ++
>  2 files changed, 61 insertions(+)
> ---
> base-commit: d06ce6f1eb5eeffd4ebcfde345dc34a98131d106
> change-id: 20261203-mt8196-net-pmdomain-acd08dabce15
>
> Best regards,
> --
> Arnaud Ferraris <arnaud.ferraris@collabora.com>
>

Applied for next, thanks!

Kind regards
Uffe
