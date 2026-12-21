Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797844516;
	b=QdrLM6vAtaPxaqJ+mT74YDy6QEHTfJ+XuqU6dDOlNd7XFcyrhbqNH6MhVE450tkC6SXx
	 2be9J1RORRqzT2AZgNMzeL02aCoFxuR07X3G3HC84QWpbDJrcPXn1pGl+WLWMwb+wM8r0
	 nsgVOeUK2/MplZ0BE6JRnxtWhxKSepsGqYMqYGeIjn6IUw6VYZ79Vbco2mRjrV9Ee+LIc
	 dskXlmRHah+UnI181a1bv4r05VlTtm37Cmax71MOQF2wkxc8cJXC4chXqLOdp67TeaQyj
	 Sqn/KidYG/zohX8ORV2ghWHDwHcQcOb8MItang6fx7W6k67hDN/+NMP6KRN4WKReIGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797844516;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=6akUJ5bGNZa5fbrIffI+QB85sjS0738eFDX4SLXW/mc=;
	b=i4R88BC3uRB2fOdGfsUo4lIn8mjKdALF/UQkT937v7k51X60mo7q/u85YGxMK095X1VT
	 g0GvBvDJsODnzbjYnysmUXwSKhdR/55nP7BYaEa3YiTWhATvFZrvFgUY+7LEZZjh5TTJ6
	 1xg7hf/tjdN7oINj1EZ/Vu6HM9CtxxgLFTTw1DxqnQ0/dOK6GXYQ+19A4dhC8QLS67y00
	 +4PVA7pk6LQMb4u/36BSh66LvoeQpDyFf+p/JjxC18OrfWcTn4t9bvhgV2co5/bCNmv81
	 GGnOF9Je5luQ9+kbsTRoBZwko3AErK2dQ1svjv2wjnNGLC3GxE0WiFTjZas0v0asotw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="eLY9UU/X";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EmCZQjIa;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DAB5606A332
	for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 09:15:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DAB5606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eLY9UU/X;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EmCZQjIa
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL97EAo1559419
	for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 09:15:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	6akUJ5bGNZa5fbrIffI+QB85sjS0738eFDX4SLXW/mc=; b=eLY9UU/XxcCharKn
	NJJCwLUZFNg+zcc0kt6YZukjW7FRklZZFr6E0055By3zGMNFTB+mvH1vxmGJDzox
	53JBBiJdSFmY3LbuaMTH3RqQlwpTie0nsCDdF1QxdegGlOJXQxz+bt4dZa3sE205
	snWe1c13LH4Ymd25wJsNycuvgtJ3LqMSeVDNFWbiJHiqmeVQRw5Ecg2kjwnw6HRU
	MPCy7pbmcHSDC+SEre5W6TBexJvpz0QSCrwHEzBvCzmJ/HQUHGwsir6xMrLZAyEc
	8oHotLqN1JGkrpH+iW+mq5OzZxtZiRDX8n0YbpL+pUZGXYdgmRwutXcN09yzyspB
	to4WMA==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq16xg0xs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 09:15:14 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-9247b0594e6so1163346d6.0
        for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 01:15:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797844513; x=1798449313; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6akUJ5bGNZa5fbrIffI+QB85sjS0738eFDX4SLXW/mc=;
        b=EmCZQjIa99nBA7z03/SGLxboFTLKvZSvTI7YPxakGr9JwqNUmNt6SFr0D01kV9+PF7
         WMe+iKhcT3RI4QrCY1LxSmWvZjDXTe0jiLL0saEnwOU3riSqlGAecnLBrBoGG9ZuDVyJ
         c6JZ/sD0gn5C/HR29jmoqm6AiTG0GmsdNk9nUOCc2X3QxtSJ1H4sYaYRvO82Xr3EjzYw
         QYOL7U1+fTvZVwm516E5dLsOG2Tw5fT6ZmB7xVJagu5Jg6X608bR9EaU9LSYMQJU8yZV
         8HVEBz7h9z7V7GHOQjGZpPP4H9DXTYMpeWSmJbE0RtkN4GJG2m7xYDP5NfWCyeieSnED
         34Hw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797844513; x=1798449313;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6akUJ5bGNZa5fbrIffI+QB85sjS0738eFDX4SLXW/mc=;
        b=NtYZkFuqqG0z/yp0D6EaSKMCPR8hoOxmeWVaqoXL8NBFar5713swfGjUfBhC/VzwoI
         cOoDwr/hu8MSEeTVtek0qIKuskZeh2K/bb633gnoJubMy9V63KmqS8qk7jV4IY+uUKP6
         ee0pnZmo2CU/mI2+lmvNd3LrwOGA5XnvTpBZuwopJScwBH06HbkeTRZrbSfja5432DoH
         TJ31b0uJdFnE5vhQWxB1NgqNCIrlKuV0iKJ6bwMsmx/mglu0oX3FO+ZrGqaG/pQ1mUOh
         5Jeo18MKhesqQBwciKBPyWRW5zyH85csfJxxzac8sm9TvMLF8wpvdiKAH5CyMo3Wu4L4
         s3xw==
X-Forwarded-Encrypted: i=1; AL+hErFyEiKl+O815q42p84MTy9I3zPmSO5nD+Zod5c9z4oOy2JKkmqxfbzilwMGifIS6/8nAYYdLKgKRw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGnQ5JdHeCBUjwlSa+ddQ+i2muwzbnThAyKmE12l1f9Jgqm+eOK
	nof8J0VKRt0vhV8pKnC8J+AOXb2hyjVZYqtAtx7YE1YT5au6v9j2yEvyaOpIFoiwpk4RWch742b
	hAU/mQaTghkvpq2DQbE3xkjG2GGSnQPeH7zl15igtnIam4L6hwGgRxdBlZxWbDw==
X-Gm-Gg: AZFdTZd8PV6qSluh1m5CCgRxd5grnhq/b18XfRg3Bba+VzZSlKHlGaf4gmecD8NLJ8g
	cwjwGgNcHMGFAUZQn2/k0RISlqBvtgsPbr/YRyBoGq7km9y26dTNo+0e2vmEUtLXgu1jUPYV1aZ
	pxGiL+Q9jj6A0oR6vYYFr2C99Rh4Knd+S61m6QReFoRwDP830hzKhB8Ll+CRyRQVSpPTaUTaxXs
	INdBOUl2D63qtaLwXfmdVxa2QOrEGKdLYFICOG7pLD4/Rw0B0EMzyu3rbC/EjuRJU0gqS/quBz6
	PHwU9/ZyyEF5ADJdNzTlbsUnWl6GBsTaRnGD+xzLyaGQlOgno0ASPSGrAuvY1WL/BXZYAELzKEc
	SseZemiQIKsaoAU+kr0mHwp9AGITzihSiJz7R63nhD7mm9prGJnGPKS2WXpiB+FPaoI4PqDSgS1
	WWHpcHoA==
X-Received: by 2002:ad4:5f89:0:b0:924:9470:5929 with SMTP id 6a1803df08f44-92494705a5emr35479996d6.0.1797844513442;
        Mon, 21 Dec 2026 01:15:13 -0800 (PST)
X-Received: by 2002:ad4:5f89:0:b0:924:9470:5929 with SMTP id 6a1803df08f44-92494705a5emr35479026d6.0.1797844512725;
        Mon, 21 Dec 2026 01:15:12 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d05609ad59sm764591a12.16.2026.12.21.01.15.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 01:15:10 -0800 (PST)
Message-ID: <85434ac2-1f64-4539-a7ba-a1ffee82d2d1@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 10:15:04 +0100
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v16 57/70] arm64: dts: qcom: sdm660: use the SDM660 GPU
 bandwidth
To: dmitry.baryshkov@oss.qualcomm.com,
        Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar
 <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Oleksij Rempel <o.rempel@pengutronix.de>,
        Jon Hunter <jonathanh@nvidia.com>,
        Romain Gantois <romain.gantois@bootlin.com>,
        Robert Marko <robimarko@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>, Lee Jones <lee@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Ulf Hansson <ulfh@kernel.org>, Viresh Kumar <viresh.kumar@linaro.org>,
        "Rafael J. Wysocki"
 <rafael@kernel.org>,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
        Ilia Lin <ilia.lin@kernel.org>, Harry Austen <hpausten@protonmail.com>,
        Yassine Oudjana <y.oudjana@protonmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        mfd@lists.linux.dev, linux-clk@vger.kernel.org,
        Krzysztof Kozlowski <krzk@kernel.org>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
 <20261219-cpr3-gfx-v16-57-34de6f321794@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261219-cpr3-gfx-v16-57-34de6f321794@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=NZ5zRGD4 c=1 sm=1 tr=0 ts=6b28ee22 cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=MOXV3xAwKPKYcOz0CJwA:9 a=QEXdDO2ut3YA:10
 a=OIgjcC2v60KrkQgK7BGD:22
X-Proofpoint-ORIG-GUID: CFFZMztYt0wbpNhMmyA3Ze1-y9cqsvrk
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNSBTYWx0ZWRfX0k/S+ozZ6RRA
 Dp/zF8JXdcQs7T2O17iRpOuJ+K/Cf9IvaItEBdLuMbZHK880t6hW+PTEbtYxZD2pwjnofFb2Vcb
 B2tQCtahdUMMHMKshhQxWOwg3tuI7G0WI+NFY40TUzUHgEhtf1XW4Twc2Zc8jzv3qlWkJ6bkuRT
 CFz2T5FBhV8glCmxfKXuiYs9jNGjG7TZYsH6aFLyHwyUhDklHjlXROTZ/Z7nZgOy6HT2Jf/rfbQ
 SSGoutEFnBL8+PTOK4eUjqLuUQJf49BgMv8nQSispzLP2twySIq+V1ADnvEJXSRZ5nlU0FxCkNi
 KfjBYLERqAiW08reooKodEOtaKWXF2EaSyeE4d+2Mew63LiBHdDKekLnPS10ynAPpkxl8BRWFFs
 PQMu33dnLtyWuTES3M8NZ44ZYvVJR8vZkbtByD4XVAZ48ocD8itSC7eS5W5dHw7d2kqD3MnhKuv
 X2KAKBz0lIdc8UgZigQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNSBTYWx0ZWRfXwH386ajNcGcQ
 Vz+R408yJ4l4581969JRaZu+l86kFFv5vRUCij7fs/VTIfQwiSUau6ZRy/X/Z4c2Og8PJWe+36A
 KPXE8SJcr0e7HlKPutOLCao1E3YeBrc=
X-Proofpoint-GUID: CFFZMztYt0wbpNhMmyA3Ze1-y9cqsvrk
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 suspectscore=0 bulkscore=0
 clxscore=1015 malwarescore=0 phishscore=0 adultscore=0 spamscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210025

On 12/19/26 12:12 AM, Dmitry Baryshkov via B4 Relay wrote:
> From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> 
> The SDM660 GPU OPP table carries the DDR bandwidth of the SDM630 GPU,
> which sits on a slower bus table: at 266 and 160 MHz the vendor kernel
> votes 2.2 and 1.6 GB/s, but the table asks for 1.6 and 1.2 GB/s. The
> commented-out levels above them carry the SDM630 values too, up to
> 5.4 GB/s where the vendor top level votes 7.2 GB/s.
> 
> Use the bus-max of each level from the vendor SDM660 table, for the
> commented-out levels too.
> 
> Fixes: 05aa0eb325c9 ("arm64: dts: qcom: sdm660: Make the DTS an overlay on top of 630")
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
