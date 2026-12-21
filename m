Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797844879;
	b=u1JlS9NX8vaxF94fcLWR7KHlBRy0o4rj6Ta46C3GG8hLsAlmyH1OBow0lLXX6mYma/Uq
	 Axncr4kf0/c1Xp/EJOQkHuoFe23JIJDHmwffKnZK/LWH3+kzwRtF67RN6JLfrSsekSSKr
	 2WSOwji8FqsqPxVGSPumjWM/23lgRCwBjV5t7DVIsrsmHM140UgPNcKJaGTIFZY2mwYRr
	 9T/lMaqjyibp9eOBo6gNW9zYlf3ow7Vt71v/KLu+ntuZOwwdavZhRJlqs2kj8MejxpId1
	 6nK4J11EPGf2nqj2Aj/2ENII9YgzXXWGEpOcggcpORjy4hgepSDHe7eE/Fmxjtt6Ekg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797844879;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=8U4WgWp2SXGJY0FNPpwUBPyOF1Yf6wrmB5ikiQskReE=;
	b=I4bP+2sqapAh34sBHn6PShghQr6ZBQCbCMWTPKQOQoU0/pASrBJbnJF+WNwrv4/82toL
	 20UifiPibYPsK5YbZf3wsLVYWnYRdCmimmu2oA4tbuilIWcW4O10Lz2yodC43n5LebAiu
	 xBaxmLnHM5eiG+lSFIO04LQL8sGRp1/4qCr7FSKJn6+8AwOKTO/3/Hdp4s5Vjq3QEazoX
	 vHyDAAxydCymhj+eTaxsxDkHpcgL1aGi/dN1lgvkzcizRvMo0YKJMmsQATB7W81jxW+Ko
	 L7dYds+Ti4oWQJIhoLTOGoEx43w6KAGUBvF+3UfI4arSGwUVYQy+18XlZqqGGkRMojw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IC3qfmLs;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BUwPbjM9;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D1FB606A33D
	for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 09:21:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D1FB606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IC3qfmLs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BUwPbjM9
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL7pivS530508
	for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 09:21:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	8U4WgWp2SXGJY0FNPpwUBPyOF1Yf6wrmB5ikiQskReE=; b=IC3qfmLsEzJ9thK2
	4Zg6m4AmAYihYx/ddHc9NJW1yVKx41Wi9vjWZ8uCY4jzJrZ8ItX04F5CdOwNnPMi
	d1zx8Hx/ctKszBvvCwwcNVgLjPbNOS2qQdi6ncCqt/eldngY6K/n424UCHSvzRih
	xoIwoevTurb1N32s3Dk64VJtYwHxvqWuoXqG7FbBo25f8z+3QYqB52DVinQuzIoN
	uCDfby3uZUgM3oIrOkLCaZrRuCz+ZkxV6KdoiRvOC7zIhBh8qFI4OAf46vM9+YgR
	TrdrhSo2+I7zCcjADQrDgw7Ypg4E2cjgR/cOrB7BW1xIbl2NCXFtUl7ACmHWW8Ku
	nObXYg==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy3rghnj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 09:21:18 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-56075ab7cdbso4130581cf.3
        for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 01:21:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797844878; x=1798449678; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8U4WgWp2SXGJY0FNPpwUBPyOF1Yf6wrmB5ikiQskReE=;
        b=BUwPbjM9myyonm/aLSVlqfW8G6kLT268XbqOa+Z42NuNe3yeuv0BdaGMukg1ZxeT/o
         o9j/27mMGUo+1SnUAJY85BHD4FhKuyoGNv2sNIJXDQKPPMQwhY5Km4Jg3iYM/Ur/qyVp
         GlG1G8PilXB52EL3xhyDN3wRKz0WXHafJbBc4bvm9Z/GXB9v3y0mZi83yq0qh6mg0MzU
         dnZgDag9ngnFYvZi3DxD/Izdkfoz6lY5Fdh46YjUq1bo6r6/qViSbslXaeUDbd1krIMy
         CC/TfMcmrGonCqTeOUkVzDg9pYQaWnXmNVPgnCj7loHVWt8eDrdJJgvTP8JYnijD+HXf
         LQPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797844878; x=1798449678;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8U4WgWp2SXGJY0FNPpwUBPyOF1Yf6wrmB5ikiQskReE=;
        b=odJw0xiPL5NieZTZ6BkeH2V7HszKsoO00KlTPH+oSkDoD2OCc9M/UJnBZPE0t+IAQc
         Eva1rfdT7bONOz2NEIOPxGBJi69vTD6OvBDDAy9nYARShCUBglatEUxsM+f4eybRvnHb
         EuZvb3ms3oWdlvofh0WMt8PDC7fDtFEirl0GDg3EUEejsgRS2totT8gt+VkzMMmZSa9x
         K+EQHgos8G1NmFYK4dlNWPsWfOpx0HSig20sc/eem0GXwgvzZYprFZd5yG6h86A3QqCK
         oaP8CLrggiK6BgkKFfL/xKuDacxACq0vtil18GR9nX5CRTXIrBe11xzJVJlor18jS5J+
         /kaA==
X-Forwarded-Encrypted: i=1; AL+hErFI7OKeyfvQEUCauRFqbeiX/b84E5oBWG4mrqQiOYrvV57rUP6fQFJJpF8BV84rSIAkHoytmO1C7w==@vger.kernel.org
X-Gm-Message-State: AB4q+uFqWzEjZRHKDX3g7S0hwQY04RpJxZ4ib+2Lqaiu/njnU91Ke6c4
	fCFSaS+AslFsp9xSL/gjbD8+dgYJTsEi8ILppqDhivTsCbYP0kf6sN7iJddhw08IqDiDDRJltDO
	O3qWlHBh9q7ffVCS1hCb3lCvPFtGETaBAahWT2JSs4HkiSQUea7OjiaKHVH4uiA==
X-Gm-Gg: AZFdTZd2fSAlK8Y7s1AhWyKK+YeUhwAiPDHrKSMdOeYZCVzz5lSXB/capBhEK8tT4Vr
	BF940qboYxdg+7b6CeRhlDYDthqNnGD5ElRXSTO2GxHKuLW53nlMuyCm1fI3IPQllgyKnhHTVGO
	WH2B3DrEIWPfSyh8LYZROaH/waRlAiCxbfVsa7pbvmreRUSJukg7LqPtkdIyolv/3qB37rsZvls
	Q1Dg7x7co9bwjvOCGDbvB8TxrwDJVyxE51AyG+ebL44UxoAl2TV08tE14YUVgBltlF2zbxqx4BQ
	zPerALwYcPovI45YlW9yN6VIjCbvjy10vE0nx9ZZCruWg4ot/d6qf4l/qcdyr6/EJAwlwipvh+N
	jxCrWyl4+u3BnsVmHBD9cHnpYjh96nufMIm8hkOdezadtOM5x499iOB9DAQ6VEuAMDO1LykcGJQ
	S2RFtDcw==
X-Received: by 2002:a05:622a:7549:b0:54b:18a5:ce08 with SMTP id d75a77b69052e-5606a42b106mr123769451cf.0.1797844877596;
        Mon, 21 Dec 2026 01:21:17 -0800 (PST)
X-Received: by 2002:a05:622a:7549:b0:54b:18a5:ce08 with SMTP id d75a77b69052e-5606a42b106mr123768581cf.0.1797844876679;
        Mon, 21 Dec 2026 01:21:16 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d02e5279d1sm820365a12.25.2026.12.21.01.21.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 01:21:14 -0800 (PST)
Message-ID: <fdd3ef68-18ec-474c-a907-0040c42f054a@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 10:21:07 +0100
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
Subject: Re: [PATCH v16 58/70] arm64: dts: qcom: apq8096sg-db820c: raise the
 GPU rail limit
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
 <20261219-cpr3-gfx-v16-58-34de6f321794@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261219-cpr3-gfx-v16-58-34de6f321794@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNiBTYWx0ZWRfX3q5D9SYov9S3
 cLnew1CYG0Q/JZBL3VWQflFOqPYD6mbJdfxUu3EicE87sP2zaQ3eVM7mq7XOaUiD0D0urMdKvpM
 c0wMSMCIMkANpexuldJIY3hRxP3eZSAFXJb0zVB0IeAMzyLV41n81LgR7kFY23fT3hZ3XC5Dr4y
 mOIVoEdHcHdXuTzWgnqX1XIfjmgUBlC9dtVU/wW/YNjvfQUeOgMFwhAl9xZZR4+XVruftWIk5NI
 +8+hfr1gP6TxEhgvecz+KdPbGh2jN1jmSFzXGr4nFiw8ruI1JnCOLNW0Rfjn0RRWUpB7Iau12jz
 lMpz+InE6PJesSSZjev4fb2x4tCRVVIM4m3bTF17nYA/CIO8nmazLifOX30eP2HCiUbgjNVHrE/
 9FWRskPh1yDiyeDbH1lcz7fkRxdU6L6ICwwENSXHqIhkONkFpJbUIMHTAD2AW1fbm9RbH1yzFEN
 XtwHQL8cwaHci7kHDlQ==
X-Proofpoint-GUID: 27u49fv2oj805uuYZ6tIUR-IMDN0-SNp
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNiBTYWx0ZWRfX9iOjRcYnREMo
 p4Am2ASO7o9qv3eQe4OZ0FMYMCK2Ygu0tQKvmriYZ/mtxW7TxDJ+FLN78fSrzFZrgYxwNB8HNoz
 t+xKkKrZQJ/G1Y6Jaov/6wijDZH3l9M=
X-Authority-Analysis: v=2.4 cv=GYSCDgXL c=1 sm=1 tr=0 ts=6b28ef8e cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=WDuCb9DdE7Rc0gkkoWoA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-ORIG-GUID: 27u49fv2oj805uuYZ6tIUR-IMDN0-SNp
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 adultscore=0 suspectscore=0 phishscore=0
 malwarescore=0 impostorscore=0 priorityscore=1501 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210026

On 12/19/26 12:12 AM, Dmitry Baryshkov via B4 Relay wrote:
> From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> 
> The SG variant inherits the 1015 mV VDD_GFX limit of the APQ8096 board,
> but the MSM8996 Pro GPU is characterized up to 1065 mV for its 652.8 MHz
> corner, the limit the vendor DT uses for that SoC. Once the GFX CPR
> scales the rail, the top corner can ask for more than the regulator
> allows.
> 
> Raise the limit to 1065 mV, as the Xiaomi MSM8996 Pro boards already do.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

This belongs in pro.dtsi instead

Konrad
