Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798606669;
	b=5jcFA2SYmFLOPGyno0As+7U0nls5qVtXatO2+gJVFowQ6V3SW5C0wrWDHr1AUXni4Nc2
	 kdqrisg8uXBFEm1Pgl4IKpg0tp+LkSD5qn/DAk95qSZp+U5lYtnYapX1rAT/ELP6sOFLq
	 wM8oN76qBXVVXOboWyP242ZxADLCyvDaiGO7OD91vJejACkNbgVs1kiS6xHBBjsad1W2s
	 0o2du2LPga93JSjljyKUir2hRbOhoff/mqHoCIKyahHdkov9sXTHovL7gfU9YxZ8O4OGy
	 s8Y5ubrC+b0S0SayKhc7HV6wv4M5+QSu/yJvhuQvDHZ5BI2+sp7SA0mbYkfT+3XQtaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798606669;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=LInYKQHsRwry4lu6YlZfFbK66VzafyEEFuXxxi0EgN4=;
	b=YaA7MKDVw66mhxr3ZdkIQOszJpqGjyfDEuOBJ8tfGbDUg2rUiWudCYptvwCOeq7DEYfC
	 haMlLakiHVVcbVvS5qvrQ3s2I4ZJITgxDx98HfrtWWuKLnJhs4LK7DxqAytElYTfSopN5
	 Lb0vUAlYPMpO8cYYe6USZqdKD4HZGjI/65BFZ7Qv6G51dvis1IdYwAQ7/jSRJ2QDKcS51
	 8A7NfItTByob0dW6J8tmOOeTmTp4eGBZRp8SvrxVyuuve6RH1i90jMDNLWN5C+sKk+UzO
	 ue1oHNCgfxt85wNwHgW551HgjWB5aaHg4fxFB0378VyPC/y16JYPZX5ZpnmwioSsqTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b2GnUXfX;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LeGoyBK+;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 628A6606A335
	for <linux-pm@vger.kernel.org>; Wed, 30 Dec 2026 04:57:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 628A6606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b2GnUXfX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LeGoyBK+
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTNbtKj1367832
	for <linux-pm@vger.kernel.org>; Wed, 30 Dec 2026 04:57:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=LInYKQHsRwry4lu6YlZfFbK6
	6VzafyEEFuXxxi0EgN4=; b=b2GnUXfXeecu5QId8Es6MILMgjvF1HMQ+JZQ1Ll9
	Fdf7uOkRN1KuTPoSues4YoybqeRsPHLbIJVv4Ou6GSOBA/7rQlUaTokkRDnsVLmt
	bb4CrZO4AhruZg7dDsFJUOMBqRxNO+meWa8p1frf/OapT9O+6RWg8Xi/44DM1Mjk
	jyruxjoCPOUr5TUN1ckhnjhviPFWbMbCih5vQyBexDDwb54kqEbqVA2gJBQ6Xf8p
	0es3N1jYXRqyg2xYVra7AuQEfdU0VNlPuep5B++qsLz3IArn22twZS7mTLcdgMLA
	vPHM4as25+0KXoeL9WF32nLnhlDHCFEroKW1unuB8iBX7w==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvf89j1j3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Wed, 30 Dec 2026 04:57:47 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3bc6bf3c93bso2494135a91.2
        for <linux-pm@vger.kernel.org>; Tue, 29 Dec 2026 20:57:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798606666; x=1799211466; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LInYKQHsRwry4lu6YlZfFbK66VzafyEEFuXxxi0EgN4=;
        b=LeGoyBK+wwiROX+gVj7IK92PSPB1GuUoe6m+rrTEaBPwvSWHdY8HVzAV8/So+aePws
         aHscKm2rDFR2ZEssQH6WfzrXGl1iA69+1FFJoZeOleZms2k7bIdZB2Zwr5jMnt0wTSR6
         jm91xCpcq/sIEG3zenKdO1jnfeIok3OIVMcGMzYJoQntg5DiyHiSU/ZlATltWhKR6vj0
         fiNtoXnCFehFAD/M8Jq/WsH7mlm/b4eVCHzi5OxZzsCsdZX1WiocTeq6VAjokFms1dlm
         XofNwl0HgetV/1O2NbOIpBlspQL/3Bv/+lzURrhaJ7LetrrkOJGgEDukMbWjP7QDB3yJ
         RsTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798606666; x=1799211466;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LInYKQHsRwry4lu6YlZfFbK66VzafyEEFuXxxi0EgN4=;
        b=cRHYDTuOJaKmfaXYimpHuInBP4QUFLf+NHVUzFvf2x1yfjESOok/WgMFQI13Uf6H3c
         rlZV09BblvEXOBMLO2ixVJ0Mo06HjjetN8RKkEdoR4qeYUhgqXcXu6ue3zcBXxz5LaE8
         Rjwh+HRr4HBzszVPpx0/PTDCJUjRNGCNFn5+BTNBMduF6oTQ13b/87N4smS5MJT7FyGV
         rmCtD2LuxRJ3mlCAYRsFXTwn33RQQFooopz6cdgs/gtu6DhAdoOWFEYuADpjV/c2f5XI
         0Tu9InZl27nsLJxGl8XWI2uJpxXWp6sLFLm2OFs0tUGVkJk17AkVh7+YGlmdB3SbaHWK
         WdAg==
X-Forwarded-Encrypted: i=1; AL+hErFggrJqOhQ31NIQWlUcZWWlbiNRUWvXKHiMcX6Qk9ExaeNWXeTtn05kfdBTlRus9adBceZnjtK7hA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHc5HysL8Ycu5iCcY/Sx4QBUO5fd1lNvLgjmqvwbCIZaFXp4TG7
	0zmPd1B3loVMzNvc6gS0baY7fg0OnQuQ01m7JGluj51b8iP44ZLq6kWb+2aMPgBun774w518a24
	wS1qgx8CIYytnJveJSDOp+FG6lDcHr9fk09xcGmn75yiDUb9ewTVQXeijWhzZcw==
X-Gm-Gg: AZFdTZereu4HaOYPv5nTs71Njr95SmucYdOBDH1nCPpckPcKOoyusDoi9ts7U3FCFQL
	CbYtbFMTw1cluRczOwAKT9hBrsMYvJS+Ej7qs4E1e4au4cd5LjRl+Z3FjJXb05TpNkxfL82OS4+
	fj4TO/NxhPlfQ96/xHNNokNlwN4Aj/bIcfzPnU+U+fIpB6J6nJyDEmZ5OnH+N4knwaE+bWYxzNM
	llS4a+kcDqNTkQlM/bondKQlqNOwDvakfRp7+NdeG1u5N2o+iGHeXlAOE7LpzSolqVEVL4ukIkU
	cutKoy5hfAseimqzoSow6/dbAfx4u1sbPrJuwqzmXJOTnuuWIvaChkJzUrwykF1YDIJoeXHNcOu
	uTIK8GT+2VLnvep/eLgOXuAN21wxAwC03W7+rIRTqY2AInWnQCLvz7uBNAmGpOE8KEctHzLiV1b
	N5Iner5EqXDA==
X-Received: by 2002:a17:90b:2ecd:b0:3bc:6eb0:b97d with SMTP id 98e67ed59e1d1-3bc6eb0ba7emr8069624a91.59.1798606666183;
        Tue, 29 Dec 2026 20:57:46 -0800 (PST)
X-Received: by 2002:a17:90b:2ecd:b0:3bc:6eb0:b97d with SMTP id 98e67ed59e1d1-3bc6eb0ba7emr8069615a91.59.1798606665726;
        Tue, 29 Dec 2026 20:57:45 -0800 (PST)
Received: from hu-raryan-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcdd41d7d7sm3543032a91.16.2026.12.29.20.57.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 20:57:45 -0800 (PST)
Date: Wed, 30 Dec 2026 10:27:38 +0530
From: Raj Aryan <raj.aryan@oss.qualcomm.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Sebastian Reichel <sre@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Casey Connolly <casey.connolly@linaro.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Lee Jones <lee@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        linux-pm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        mfd@lists.linux.dev, Rakesh Kota <rakesh.kota@oss.qualcomm.com>
Subject: Re: [PATCH v2 1/2] dt-bindings: power: supply: Add
 qcom,pm4125-charger
Message-ID: <azSPQhl1lX2tBQSo@hu-raryan-hyd.qualcomm.com>
References: <20261126-smblite-charger-for-pm4125-v2-0-20656509518b@oss.qualcomm.com>
 <20261126-smblite-charger-for-pm4125-v2-1-20656509518b@oss.qualcomm.com>
 <82fd01b4-af5f-4ef4-9448-ece058522bf4@oss.qualcomm.com>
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
In-Reply-To: <82fd01b4-af5f-4ef4-9448-ece058522bf4@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAxOSBTYWx0ZWRfX5gpZUkHcwmuk
 AK/WaLSC4oGUTI099Asr+L6TxYnoL+jbgeRsKo5AxhY9R/VgDsUh9X8z9uC8l/ZsdNJTfiFbU4v
 ORDiYeYuQ0aKVhAOOtIFbmw11Rgpk0kzROcuau2HEwN/Nw7oT6agiOfmSFEhZn3fyXpzMn1uj1J
 Pyk7u/S/fYcBH8eV1/wm0B2FaOjEoMkLMUR1IDGT6GyRk51Req9FtuzSdf1peVF1+VyN13r4LdT
 vG0GOP7zwmklK30pyo2ongDVMEmZG1uTWNEVofaBtgsyLqWRKxtSpe5AnQv30ocliILZuZ/HKU3
 HWdGlNFzLP2p5dhIs7g/SeQm0MB4bT2yvofe3KpQNKxzQzd2cc/DD6EoiU7eh+IrIUeov7DycSo
 urkljddU/49umq7bUzmc4+cZ42ZDNypCFHW+R+AIUmGxKr8MDrWPWnE0jgsMFpsXTUBS0kXo7ZH
 fJgR6QgcYZZjMuWjWhQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAxOSBTYWx0ZWRfX5hH+tqsomP7V
 r5YwutPTvdBUOFT3LW+lDwhJrmYaCOaVe7fTLDM3Af5mq43xVhwnl2sCAan1a32+X548lZ3d+67
 nzNRpVr6v6rkOaJ6ToLIW6L8JOQsklc=
X-Proofpoint-GUID: gIS1W3n76VCkwWrCu8hXMCqY84ap6suu
X-Proofpoint-ORIG-GUID: gIS1W3n76VCkwWrCu8hXMCqY84ap6suu
X-Authority-Analysis: v=2.4 cv=LPzz05W9 c=1 sm=1 tr=0 ts=6b348f4b cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=9oSqxT1CEJnnbRxnmFsA:9 a=CjuIK1q_8ugA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_06,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 phishscore=0 bulkscore=0 adultscore=0
 malwarescore=0 lowpriorityscore=0 spamscore=0 impostorscore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612300019

On Wed, Dec 09, 2026 at 05:23:33PM +0100, Konrad Dybcio wrote:
> On 11/26/26 12:00 PM, Raj Aryan wrote:
> > PM4125 integrates the SMBLite switch-mode battery charger IP, which
> > differs enough from the SMB2 IP already supported on PMI8998/PM660
> > (separate SPMI peripheral bases per block, a different interrupt
> > set, raw ADC-based JEITA thresholds) that it has no existing binding
> > to reuse. Add one to describe it.
> > 
> > Signed-off-by: Raj Aryan <raj.aryan@oss.qualcomm.com>
> > Signed-off-by: Rakesh Kota <rakesh.kota@oss.qualcomm.com>
> > ---
> 
> [...]
> 
> > +  interrupt-names:
> > +    items:
> > +      - const: usb-plugin
> > +      - const: bat-ov
> > +      - const: wdog-bark
> > +      - const: usbin-icl-change
> 
> Downstream lists a whole bunch more interrupts, plus the USB ones
> belong to a subdevice @1300, please describe the hardware
> completely
>

ACK. I will correct this in v3.

> [...]
> 
> > +            interrupts = <0x0 0x13 0x0 IRQ_TYPE_EDGE_BOTH>,
> > +                         <0x0 0x12 0x3 IRQ_TYPE_EDGE_BOTH>,
> > +                         <0x0 0x16 0x1 IRQ_TYPE_EDGE_RISING>,
> > +                         <0x0 0x13 0x6 IRQ_TYPE_EDGE_RISING>;
> 
> The second cell spanning multiple IDs is a red flag
> 
> Konrad

ACK. I will correct this in v3.

Thanks & Regards
Raj Aryan
