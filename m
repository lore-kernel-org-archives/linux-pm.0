Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796831145;
	b=UzPARZwl9FUWKAFGY7PIMjmu+q/KzD0Jv8yct9uE7Ik0dPEYiM8nPBaT4y9xAyvBkpU6
	 C8ywNegjUKKBHMu6Ef8EjUdnOb8+ygTGRGhASzslfmKHHPGcgnNG5ILn1A6aqHOoVlaHi
	 5ghxRnLpXtwBOShQee3DyvUILVw/0zObD/z8xFqxwD81H7uPwSdBbTd54M0tecXYbCbJq
	 GsUBUndh+plfoD/VOBkcnzR+Jy2z6l+czXOSld98p6GGsyQwc3yr2zXLvGuwpP2AJmdyk
	 ccaVwDAmJXjnXij5pk0XmxbO7VFkP4PpbRvRBe3wJdHCI34JtLpiw5vRZ8VGX1P9qPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796831145;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=sxTGXALZJ7JENmVnMdzvft1KsGl7ybtEKAf6b74A10o=;
	b=gP7K+Fp74qIm5lnRl9GuvgwhWQ8xdf7HvtpkUPUkarjxKrx9eN08N9FXy/fEATx99R2E
	 UJwq8qrIylqz+JTVbuUlzOmpSo3Uypw6lcOzhK/hvY0ZlQVl6mv3KhZrogsNH3Ddwt89r
	 oMaa68sTi9aRlc+y4qh7nT8TCPYb9JUwHtTKKolYmgKPO0mXuogkEe4f33O6mmt+0drel
	 SUfffsA1SGL68G4t79nMbarSwW0j5jBIenEaUz36wqRMHy2hfnCV1QY0Uk8aesr7qmrpn
	 jJHq2hRCvUUMZLz4qwE+5gB7o2hFamxz31Y+wRIBLk4T6NtuwRlgeFLfrVrusEiGpGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XymdgO54;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MT38cNjd;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AD45606A335
	for <linux-pm@vger.kernel.org>; Wed,  9 Dec 2026 15:45:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AD45606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XymdgO54;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MT38cNjd
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASTXh3665855
	for <linux-pm@vger.kernel.org>; Wed, 9 Dec 2026 15:45:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=sxTGXALZJ7JENmVnMdzvft1K
	sGl7ybtEKAf6b74A10o=; b=XymdgO54A2+aPhbf6f90dxTk4IREm5Rs+uEjKdBV
	uUDgyzx+FBjcQ/ReTCIu1JutkB6onyiYTvJgUf0rfQyMZ82t3q9MUfSz8C/2fcOF
	8b52XlamnutyPWFuPDFLUDjlIoj+jduKz9hE44RqflW2pFOUdJTEsoYupoPdfcpY
	hlQqft0S68MsXO/NB/lt3fj4dJ1Km97Umb0H20oOfOHPbOujbWL8pPMhipO756s+
	LaoO326TgrDGuk1KSGYw4WEpmR4KvA7698tzLW4AQvYWlfBtpHYITUujYAkdUnPN
	Ymv80L6Qh5KPRg+z6hUowHVoyQmsEDfQlbefPlhDbua8Eg==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jev9abg4p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Wed, 09 Dec 2026 15:45:43 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55db3f05536so21547041cf.3
        for <linux-pm@vger.kernel.org>; Wed, 09 Dec 2026 07:45:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796831143; x=1797435943; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sxTGXALZJ7JENmVnMdzvft1KsGl7ybtEKAf6b74A10o=;
        b=MT38cNjdvT6hSISAwCcRv6knB3zfd3zh6OzQ8e2dbZSGPMhFwMuxPE6Q9s7xiiBDyT
         2yclPeoPArM/6V4HdgbdocHfSuKwvfDhcw2tVU5HO8gXr3N2w+Gl0JfRTstYoVJZqvg0
         qr4P5LnPGst570oSm/lcrMKI7YKoLhC0jXVLYy7AWHH8jnDU9jbVV8pxweybIyOXZ1jS
         lSQud1xCM1yHayw7HSr5wT4DY85atMfx2Tpsqqskp/tMGwquuuQVhzxgxThDJQcaDBr2
         qaZ+A65LbG1gBOjoYbqOvTqkJSBhsw+LPIePWREix6KX52eukdzMMG/jdSFEZeDnGLc3
         mfpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796831143; x=1797435943;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sxTGXALZJ7JENmVnMdzvft1KsGl7ybtEKAf6b74A10o=;
        b=bOa9mBgldHc/R0w/2qG0D4NGrW8il5fXPPdBvWcG16QaFaDZJRNbVPypbDKfEFj+jp
         flS0MaRpSpI7bkGbcLft/AVDnQAQP5VOyq4agy1hkFUEqbhKe92tyuvRDGM5F3hiN0YG
         wsUbxF1DMZr9jaU1KcJt6RX5Eyuit5DLmam68i7E0qeLSsq17QKqq2JpYkeJNlEnxM4M
         US8JqjK/FhkuKFECkJMJSh5pf3tUouKfbH5Pg5kTqdVF+sniVX1nlDkv139lRRwpqL2f
         6A+ivMVhXCLNLnvKBxklTJNgmLv0JJXc6kzBvlbz+tEzU+8bTJEpNuaWp84qYZW+DJxc
         vU/Q==
X-Forwarded-Encrypted: i=1; AL+hErHU5nS7mcOg7yV+mK+YWBqhrub52DI8wuFbdBVZgjXr5/F00eHA8A/qWVgUKVmSEgom9/fuQKsEVg==@vger.kernel.org
X-Gm-Message-State: AB4q+uE9gq3BUewiiGKdqPpHOHWjEyUnX7zEu16HAD1FIA2XsyCdAdsq
	mty21X2GZ9JPBAx/TS5ZVscIjeZ5qG+DIwBqPUj3QqQB8AQp6UEgbi6dlj3LVXUciOxxHPiwsnV
	3kn5QeI05tH74q7JA4EOnBt9VJTcG5df5TQqvCg+ax51lMUczmSzYm076nnUPjg==
X-Gm-Gg: AZFdTZdDyED6K2s4Dspi6b18bLbOnBA2yjBPtHgCw7P4vDe1ZLniez5q123L2K+ORhK
	kGBY+7845chfbUrWk8MM6ueLllMdBw034TFcdqLslWaGEuYeSoA6GrIpjDIQIgyfCYTdHX/1TQ/
	B7R79IUnTlQpq5N4tfKFljERdMt3UCIlERMyj3WYH6XfXanOIC/cOO43eJsqKPsFL6SF4YswkOT
	CxCrfaVrixNPkvG5p81I0JKYryaHrjloXEG6CnyW7WpQ2FUSZn5J3cs/G+R9D8ZC1xYTMWBN5Nd
	lVrNwm5rMiYglRd9nVl/kfvoI6spzHN476ch0OzPhiwDpOmCU1JbJ1LGKqV/g8b0d+J6GdswVhB
	Yg7GvGzl0Z+FnBAhM9xROFhfsG2TzO4JZurFvYZnpOenu1+beckDt0LUdFnIRH6T1tQh5
X-Received: by 2002:a05:622a:408b:b0:536:c00a:b7a2 with SMTP id d75a77b69052e-55e7da50926mr41900341cf.46.1796831142510;
        Wed, 09 Dec 2026 07:45:42 -0800 (PST)
X-Received: by 2002:a05:622a:408b:b0:536:c00a:b7a2 with SMTP id d75a77b69052e-55e7da50926mr41899291cf.46.1796831141874;
        Wed, 09 Dec 2026 07:45:41 -0800 (PST)
Received: from mai.linaro.org ([2a05:6e02:1041:c10:2e9d:5648:516b:2d75])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0ed0bfd8sm51769655e9.0.2026.12.09.07.45.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:45:41 -0800 (PST)
Date: Wed, 9 Dec 2026 16:45:38 +0100
From: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
To: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Robert Marko <robimarko@gmail.com>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Wesley Cheng <wesley.cheng@oss.qualcomm.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Alim Akhtar <alim.akhtar@samsung.com>,
        Bart Van Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>,
        Stanley Jhu <stanleyjhu@google.com>,
        Herbert Xu <herbert@gondor.apana.org.au>,
        "David S. Miller" <davem@davemloft.net>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Viresh Kumar <viresh.kumar@linaro.org>,
        Amit Kucheria <amitk@kernel.org>,
        Thara Gopinath <thara.gopinath@gmail.com>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Georgi Djakov <djakov@kernel.org>,
        Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
        Ulf Hansson <ulfh@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        linux-usb@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-scsi@vger.kernel.org, linux-crypto@vger.kernel.org,
        linux-pm@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH v4 07/12] dt-bindings: thermal: qcom-tsens: Document the
 Halliday Temperature Sensor
Message-ID: <axl3oiFRf6zPAylk@mai.linaro.org>
References: <20261130-halliday-dts-v4-0-8bd36ef89b74@gmail.com>
 <20261130-halliday-dts-v4-7-8bd36ef89b74@gmail.com>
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
In-Reply-To: <20261130-halliday-dts-v4-7-8bd36ef89b74@gmail.com>
X-Authority-Analysis: v=2.4 cv=aLVlOr9m c=1 sm=1 tr=0 ts=6b1977a7 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=pGLkceISAAAA:8 a=FpJZ3zaJYtZe58H0xY4A:9 a=CjuIK1q_8ugA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-ORIG-GUID: snZfV5PsYwougKAx9CHDlpXSka-EHYvF
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1OCBTYWx0ZWRfX6NPugzXK0jgL
 XwOxy4WMVaJQok+5Hhnx37tns8i5gdI3YW9FwZXy/6+naRnPgEMzUjHrQ2U7IhvIXnp6wPEvVeu
 07dwLnucDwwJQ9AwH1oTxs6/8N8oSzlPa1UvunlZsYvaGN2sgV9XiIJRNsyaJsFRTiZtrIXR382
 hCNu2AAxGk/cs1v2N/jlm/NT73ZtET3BdDsJXQcbrmRr6aegNLDmnNwJPy4FD8ePkHPUDLGpuzV
 s/0Ymwt1GvaTZpfveI6Q7/kvcHpH9ta3cC4arVOaihsKtg8VEvuZprsEYamn+utaiXPm+DxwVpf
 sLCJW4xjhh7+lbogEBAu5oLW/UhU792iXQ3TNtzuqdDFy4a+cUX/d/JP9fAreuk4SFW12aUgwpu
 UWBSvoFpZlgbwFyzH/pUABOOhG+tBDk8jd4wx8SdugrliuI2OPb6gmBqdLoF4FyxhnEdSif6EJK
 c5/gIf0nkgPwTuwxU/g==
X-Proofpoint-GUID: snZfV5PsYwougKAx9CHDlpXSka-EHYvF
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1OCBTYWx0ZWRfX8I75dpnR8Tim
 93oy6lYi4HRLGyrxy0Hup4V28IaxIVemQ67uid8tOEJROAyBeEka51J8keJIDHahyk2b1Cx7C4F
 5XoIrNvVVpePNY4Gw/VmVAPfpzOwe1w=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 clxscore=1015 impostorscore=0 phishscore=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090058

On Mon, Nov 30, 2026 at 01:46:21PM +0000, Stanislav Aleksandrov wrote:
> Document the Temperature Sensor (TSENS) on the Qualcomm Halliday SoC.
> 
> Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
> ---

Applied, thanks
