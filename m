Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797811589;
	b=vh9BVedkgG2EOA8QjIhqDPIrfEjNZKAERmT+1BCnUy3CRRIGAL2xBMslxVdu5XFoZe4h
	 QVQWJ5p49KJpdJ/wpy9//A4YSwgMrSzSJnKpoIE8beT6sU31WS1CrjA2hHlbiCk6rBzsJ
	 QdyxmPTLmwDnd1/7MINw6k8Qw8AFQagWJkQ0AkSijAz76qUEcrx6XvK+97vrQw8arFms3
	 iaUtDgBtKCRAG/baHFw5nzUERJjwdadX9HYtsqXgryaGz8TUcT9V/3yRSsSKy2GKiYcCs
	 XmbQsyhCtU04UCoYXhOI4If3NruI++obE3oVgxEdfUEvcUmAPMrksK8K7ELvEQWHC8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797811589;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=a2BJaPYRT2s9TEr7hMywJXm1kr+W/Y4VjCKpa/guzQg=;
	b=obptiQ1MKJNr/6GWJIzDlMYBUyyU+2M2GIho7rSVpDoVc2o/aeZtfKrjtey5FZdiHAMA
	 OLGcTjGVGQ61Bw4deJ4CEeTWB6Bfa/XW2IlB/gY9Yx8kKtuC+VK44KYVOF7gD4TtQx+GU
	 0o8jId1etOBkpvnlIHnpsm+zAksPsyMjJwnzWMete8IDoq2H9pAY2n7+NKJcekeqE5yH/
	 SyFdBMIocesxd0qn8FGfiIpc9oKxatupBKJtWAMIx+7zwW+XFT23FZGL21Z9bXXHvS/Bq
	 mF8GL4xY7N1ZtALuYJ1McAj1h6L6edU894qmNbWmg8JqsEumijvff3MavXzBZtP8noQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UKyYxW4N;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dsB2aogI;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CEE2606A31A
	for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 00:06:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CEE2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UKyYxW4N;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dsB2aogI
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BKLBb312659641
	for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 00:06:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=a2BJaPYRT2s9TEr7hMywJXm1
	kr+W/Y4VjCKpa/guzQg=; b=UKyYxW4N5btyL/nlOso23LC450djxjvPnLNWFrTm
	wUB9bhsimEhrCLN6/Hm6zrzkAZhlmk3VW/rGp9eL6l4WAIgOPFk0bxfLELY12bgo
	cBZQjsCWzY+Ssq9fAbIEqU9tbo3Nrc9dfATnMO8hIihSQwwg85rYYjDY2Hyn114a
	4X9ckJQRyyk/HApqIEEgAq6FSMI+nkMypWAQIKiImvXPLoHNZzGkU5inx26dTmSR
	PflYuJ1u2nzmboY67kHmiFPUFQoNTlQuCdXM7zZEFCopDAKF9Ngw0fRI9ImHYkNU
	jUNuXERLrfVX9Vpj1peG93VoGMUPq3LyRvPrYpWkt/DJFw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnk3k3wuj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 00:06:23 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94b075c37beso1007929385a.1
        for <linux-pm@vger.kernel.org>; Sun, 20 Dec 2026 16:06:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797811582; x=1798416382; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=a2BJaPYRT2s9TEr7hMywJXm1kr+W/Y4VjCKpa/guzQg=;
        b=dsB2aogIl26TQWuZ4Pwj9ckhrAys0+oSnaKFNQPgGZoLgQF+DCgtzHESE4NRncOB42
         CRsIdSqE7CwnS3x3tRupYtGUdxJtsRTGXdO80y4+F/+Ej8rlpGGLqDCOqmK8l8nub1PX
         5MHRbVOiW6POqCzKdJDtkvFmT1FoZfSiGbIeR9/B+EFxQGssOYZternDfez+M83At2Ul
         NwVSXfqbJT2hQyBJrvZJ39UugH0zCQB1wsy2ySbtPQQLDPWOx9imcLV7BwXNzLHU0N4X
         1dC9nzQKx2+ge9n0urM0qeyg7GeLwuDy+M4swA+cI6lWEkSvS9dtwNT/iyCnkUbwrdnT
         bFmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797811582; x=1798416382;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=a2BJaPYRT2s9TEr7hMywJXm1kr+W/Y4VjCKpa/guzQg=;
        b=diMrMHYQqdvCiDJx+ce/8teEI/CU2mo4w8ehJ4L3ekRXVDmtPql/jU6R3ZLdmEBF+B
         soobe/8MXDeusiJHQMukG8XqLld+Yno6tJ1T6xlirseM+tMz3n8/YboP/z6i5hjEDwHl
         WLTY/tVg3ridlP5owZi5QzEx+zNNh2yjHS1yigOYd9MV4uLilQ//cOTkUSJzQrozTjKH
         BvI8upDt9tGEse30TYvuSi6vy4nAK1D24WLEhkopIQDiuhnM/0bLooZN5ZjtHgYeDTmg
         E5yKuteEFTaoyouX6C+QP4wonF7LW5pqa0kgeM3B3Au9xXNXSlgnR57vSj9lmZEQWKZC
         ueFw==
X-Forwarded-Encrypted: i=1; AL+hErEgYiE+PVOEWL/2ZtdgEd4lHS7emh5pXkWXZ2NznfwKY5csQEBnHfbCVmZ+4qN6moCIpUEgl3inPg==@vger.kernel.org
X-Gm-Message-State: AB4q+uE/hN5+CMBqVCr8bBgJzIXoNW6OC0gnC7a4tT9YVHQtUAe7zA1/
	uXvvHi1Tnyrq+AZRBmGN5fKQJDvVyUBVjtv5xrAwyfGkRVa35tm3Ejku+bG1gH/I1NtlxcmQ/Bn
	kUEtJun0bO3HxAR98wsKWMPysJodSZCWHhYpiv+s3eawvuW++xDZwghkF1SeROA==
X-Gm-Gg: AZFdTZeWBGFHRTLlmpxOdNoYI3KVL9q5vCYopsUgzIL+IIRhjZo2xLjaS9AcBFNYYda
	bnGx9Lb4kRKagFiGgTeHhJkkfxhIrV179mf7qYz2viBod4CiAdJ5oenbdLPtznt1/DjiZPWFvXi
	VirAwWWSKtcXSS0HZ/0Hl2Yvgm+aoFmGjS1DdxkFt5eLZfqO1U3MF+dQ1KpYxbp8ZiEajLGbmAI
	tQXDug+0DpjhOEGzMoUf16gA9myco5dmNdqTf1i3ncdFDW716d+boRvlFJcyq+PkH2ErGEPWanM
	tvZ4glusqjC84DBwi9NoWHI3y8XrJW/8G6kV/HIMb6EdecGAmAPCcWOu9jI5zmr84so3xxxq23B
	Av8iUn7QACOckKwU6ezJdi8tRVpu8+9rgVGMAbS4Sk24qJOk5bjp8yOA7aHA9AXCJGVXj8P1d49
	/+g6RjskF5sP9cjK55sQiCBG60ysI+44W1lxKP1y/JTYrShbXokV2LmnjlZFo0eT1U6DiFPJir
X-Received: by 2002:a05:620a:4002:b0:93f:3120:6c82 with SMTP id af79cd13be357-951de57ebd9mr917165985a.78.1797811582280;
        Sun, 20 Dec 2026 16:06:22 -0800 (PST)
X-Received: by 2002:a05:620a:4002:b0:93f:3120:6c82 with SMTP id af79cd13be357-951de57ebd9mr917162385a.78.1797811581692;
        Sun, 20 Dec 2026 16:06:21 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b65e941sm15398261fa.23.2026.12.20.16.06.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 16:06:20 -0800 (PST)
Date: Mon, 21 Dec 2026 02:06:18 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Mark Brown <broonie@kernel.org>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>,
        Oleksij Rempel <o.rempel@pengutronix.de>,
        Jon Hunter <jonathanh@nvidia.com>,
        Romain Gantois <romain.gantois@bootlin.com>,
        Robert Marko <robimarko@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>, Lee Jones <lee@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Ulf Hansson <ulfh@kernel.org>, Viresh Kumar <viresh.kumar@linaro.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
        Ilia Lin <ilia.lin@kernel.org>, Harry Austen <hpausten@protonmail.com>,
        Yassine Oudjana <y.oudjana@protonmail.com>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        mfd@lists.linux.dev, linux-clk@vger.kernel.org,
        Krzysztof Kozlowski <krzk@kernel.org>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Subject: Re: [PATCH v16 00/70] Qualcomm CPR3/CPR4/CPRh support for MSM8996,
 MSM8998 and SDM630/660
Message-ID: <4nopnh44tqeb4s54vmlfsghm5omzldxc24snswqdywqvq6bnop@66rvxpm6u7ho>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
 <414f2a1d-e443-4b10-bee6-24e6305eb17c@sirena.org.uk>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <414f2a1d-e443-4b10-bee6-24e6305eb17c@sirena.org.uk>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAwMCBTYWx0ZWRfX/xAfjpEQffsY
 u37/8ZnEJ6aIe+W947bKSxpZCHL1TWQRd4MA44u0CIb+Pc+m7O6WzRw+PUh7J5j1nQNvbjw/A2Z
 as/RtVDgzhfw2LAquPWhkDEIQcfnFLU=
X-Authority-Analysis: v=2.4 cv=c7Q+0h9l c=1 sm=1 tr=0 ts=6b286d7f cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=_9tNHBskTWTUD-rCyrkA:9
 a=CjuIK1q_8ugA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: xTAGxQJBwTov2gAW3MNf2SMfFvhpDtDZ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAwMCBTYWx0ZWRfXxbHzA9QiU+hC
 Xjud4TtuibFXfsRwgTcBYmIxaM73HWlNe6UXZ+UBttRZPbihrdnzkcYhygsj8FABmy7xiiS+8JN
 hBphW1MhOzVAPbSvO9VO8ZpEP1LPKHHPTczn6SRs5r4gShuVDnZZ2JVKHe9nrfA79wA50Itp2uT
 ye8sHSO8h9gjEZgqtDYOw3QwauyzxbxuZR1WKhUU+IvEgRAgYQG/ZGKlmw1bGA7nZHKaLhmm8P8
 F9lKPgF+tTPZsBlDk8Gi24+alb1KHQfvCI47qAQHFJEFiLgNCnz5uZT0dFfAGCtkzwN9zJcDhQh
 M95p0LQKx3VzDuABTF44LXJTYbe0afrWTJyaBAeB0PkBanIeG43RIf+VIW4bCsNhPI0YbNmqHk3
 8IStjnf48tbKLgLtAkM2JRPpIGPC7LBmAqG/pMBvFqoltEULOScWloWWUhYelUEiUuYmIeHT30/
 1n13akcXdHAxikuL1Ww==
X-Proofpoint-GUID: xTAGxQJBwTov2gAW3MNf2SMfFvhpDtDZ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-20_06,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 clxscore=1015 suspectscore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210000

On Sun, Dec 20, 2026 at 12:42:56PM +0000, Mark Brown wrote:
> On Sat, Dec 19, 2026 at 01:11:26AM +0200, Dmitry Baryshkov via B4 Relay wrote:
> > The CPU and GPU rails of MSM8996, MSM8998 and SDM630/660 are factory
> > characterised, but upstream ignores those fuses. The rails run at
> > board-fixed voltages chosen to be safe for the worst part, or, on
> > MSM8998 and SDM630/660, the CPUs never leave the frequency the
> > bootloader left, because nothing programs the OSM and the CPRh it
> 
> You sent another v16 about 10 minutes before this one?

My machine crashed while sending and I didn't notice that the first part
went to the list. SOrry for the double-spamming.

-- 
With best wishes
Dmitry
