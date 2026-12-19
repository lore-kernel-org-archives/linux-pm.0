Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797679789;
	b=nMchW1TD22L/VKy9QaLrAhVY05izDmGkDqVbvVMeoAEgNhC3+Mt7UHXDmIjR+OfRQ9Ds
	 2tQbdnddoU4bjFvvEIUrJ0E4wHDUQh3mzyFRQvzMOwsmiC0r4uM86rtDrcsX4xPkQHugb
	 RTqQGadLk/l78OBP+1FQ9pDxrDaagOW3WIM1EhKqsCLkmDH3uaGac8cetydz4WS5MWHgG
	 RJfUswGSFko6DNg/Zs5dzNVBybb4vwtCD9QMvqkaZQC8M6luLZ3w1Psyp13ghSqB7NE2D
	 MHVHD+61ITvmpwlMFPaaDViUpZoBq5lXo8y0t9ixwlPFFPWwRX1ChThmfApMW3UodBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797679789;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=7zopSfeV5Qhi7W36D7JcUAmCtR+dhGP3HWniH6NwadU=;
	b=gBO09v5kUKcwZ3OoxmTgpsXr8yANRDDH6gWn/+HP2jGXeLp8QV2ZZdSSMCfEsLSpq0r2
	 No3GGiXGxctoIZOk4H9+2eRbkBPM/DGdDjyYJxsxMiuwWkgtmQCH/5A9Zouop+ogaj0Z2
	 rrlM3rVBtvd0huKUIlns9L7xnp1Wrtn8SNrFgd8HGMNaWkp0K53Xs+MZqW7NSq1s5hRD+
	 5vsUUsdzXfWFMHCa54TjOrfx+AiY3fEjvbUm6RmM1lYLSvz5eF6BzA+fbv9oUEO6i/PdW
	 WxVmOvKih9n7/xOOcfOsXI7P3IM2cMbsngxeHce2gmQi8awduLfCnu28edUxyr0952A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=d6K7xRwL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="XM/jVtYD";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54F52606A334
	for <linux-pm@vger.kernel.org>; Sat, 19 Dec 2026 11:29:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54F52606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=d6K7xRwL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XM/jVtYD
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6uAJk2716636
	for <linux-pm@vger.kernel.org>; Sat, 19 Dec 2026 11:29:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	7zopSfeV5Qhi7W36D7JcUAmCtR+dhGP3HWniH6NwadU=; b=d6K7xRwLlAzlfxrM
	G+pYuYDfyN3kCzIbBgQTDvsvRwlpv3OrKLni1NJv4PjcGbCzL9XQIf8g5OlyGTkC
	9FBG0VjVSyudkxTKCySTZDa0x5TYhxoSj0dTfGGaUiH7PRUfTlodtkG7xg02fU+D
	PSdt3/o4+tSysUQEUNsxIR8lKjOKvVdKitkjDPP/FzKWWJXd4Nrh1lnbOCqjqi+c
	hKe1B926bPGdavum4qLb+dtrXGJsWHXM+34aEoyYCcxWrYoovG74lQJGxCMbN2U4
	6T2vtDlf8fS5FjV14NSg/WCW8zyVQEtxqfIBj1ueoVwkL7jcCKjlFEGTlCWEXfhm
	I/QgHQ==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnjpf8pk4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Sat, 19 Dec 2026 11:29:48 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-92479c6cd5eso574456d6.2
        for <linux-pm@vger.kernel.org>; Sat, 19 Dec 2026 03:29:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797679787; x=1798284587; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7zopSfeV5Qhi7W36D7JcUAmCtR+dhGP3HWniH6NwadU=;
        b=XM/jVtYDqcHVCBtAbduHkyYmmmBXKnSaftlBNF+iavpHh4BTTQeOs7fP78L3dyEEji
         3FomdO0a71KjWHoiOWcvbtWw/HFXyTlXwtADoMbThVlrlmkCbzU+UiD6UsTKxoxOQJSO
         QTmUdapVYomM2CKbiCwCHKPfoKDxgh9ujH9zrIzqDxR1swUOEIGVjjbMqdcLQfKYEhES
         VgJhI7O6/+xtprWuyN2ydohtIbNFX1aEUf/KA+H/moCDck4RR2AE77LslzOE2+YgepWs
         taiUsjThXR8/FPAqv3bhS9w0oeRRDzxNCtuaSmFwsW22UP5km9UHhUPSH5lNF8hML9t6
         UGHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797679787; x=1798284587;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7zopSfeV5Qhi7W36D7JcUAmCtR+dhGP3HWniH6NwadU=;
        b=nIqlOjS/SnnyoRmSNzqSLEzRp/ULlvVj45oL5O7LxHoctLmzB61LWo8zipvRaYKKd+
         LxBttAMwPO2XPErbhgJ+ucyrlLXa6n4c84MUULHq8DMkvdZm8N4swcbrbUnLVWM27Bup
         lEexiHkNWRukN+9Q4QuxU/lwzKp2Wjh96qa3q01Xd8QMxyID9O1kS0zHVjUYIFKv3YX3
         8nQKRc1btbtF7lNjofDuQot6KPvSqKr04Ay5wsXXzdNeGn7L6iX3EdWxph51J0BXtvjv
         8c5gOAXvhtV2XWXYeLk1WZgEhXyjiwi7MAnNTUcklDR7Rd8tv/HK8MC6OpcLmTNWV4Ej
         casQ==
X-Forwarded-Encrypted: i=1; AL+hErGoopLOvgJ4fgCgfderoryi6estai5fvUYOuUY27JqPcRXBMs7BL2QbFVRv7dRqFSPvpPX9BkJxEA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFVLd5xjCnRSBNR23WNpx75E4ITseA+WMk/M1w6f/Ccp2Caki3f
	h0ZTmBvirftmrqh7yint0Q0yn4yu9xqUS3nYJtKI05bHpIaoYCjjAS8QWQHW/TbDXhV/QdCawPE
	cKNrCXkOQ5nWWCgrKSVnu/1BJs+F9Ve/MWro023m5Xut/vnzZHS9eksqFGyEHkw==
X-Gm-Gg: AZFdTZd7v1CBIr0vrU4kAsAaDZmtExldilA1dv8op9fVHAEoec4mgCoFiLYLoQGTTDe
	ZQtfO6nCNLT0LV3gOxXlNgl4qaqXVSEyi69It6NEcnO5TJjcqk6Lo/HHDUpbspJK5BEodVvIJQD
	RVGuU0tDF7lzSNbZqajsbhHLV1FT3I9OYpsFEkt3k4wMLFoZgPJUjdV3+b97f3Gv9w+dVVOnvmB
	e7H1PMuGs2y+8cHtKXFfA9RYSdx0XLh7+v1jgMxjt33s14QW6woG27GYsTIjptkymVIIFfTdmSo
	tyZNeuvE7hBmcE26C1yMZbOirOITDGqXqRma9ebGKBmztqYh8jk8iDn3e6Vbcvco+2PVGg1hIAS
	xBb/3WIgmOfkvMy01oWioAIJckS+5dEJhEbQMBSbLsK8WSjWhrL50UegnG9mbhKLQj5KH3AMXYe
	9iwbUcgg==
X-Received: by 2002:a05:622a:7bc9:b0:55f:fe2c:92ed with SMTP id d75a77b69052e-5606a47afc0mr25096991cf.1.1797679787545;
        Sat, 19 Dec 2026 03:29:47 -0800 (PST)
X-Received: by 2002:a05:622a:7bc9:b0:55f:fe2c:92ed with SMTP id d75a77b69052e-5606a47afc0mr25096311cf.1.1797679786968;
        Sat, 19 Dec 2026 03:29:46 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5ca777sm34411966b.17.2026.12.19.03.29.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 19 Dec 2026 03:29:45 -0800 (PST)
Message-ID: <710a5f9c-caab-452a-96af-f7805d4b47fe@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 12:29:39 +0100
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
Subject: Re: [PATCH v16 18/70] pmdomain: qcom: cpr: Constify the ACC register
 sequences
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
 <20261219-cpr3-gfx-v16-18-34de6f321794@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261219-cpr3-gfx-v16-18-34de6f321794@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: 4tvt-sXt-4N19riNhO3C2gwkgGZUspP4
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NSBTYWx0ZWRfX0WxAClHqLJAZ
 7QISqQ7ymHAPfpJi1/qbNUyUOy9ke3IDCqNS7kddeZLkVTGgHr01/TlvM3a/t1+yvjKOzgxxyy4
 8lzQ66TsVGsu0GXiz5Hse/skUqBmbjU=
X-Proofpoint-GUID: 4tvt-sXt-4N19riNhO3C2gwkgGZUspP4
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NSBTYWx0ZWRfX4otDk0VvejLL
 P/IVaoiL7Wy4tA/NSad3ZCAV88oIjwQvIScNN0sdGn8Y4+PW2rKBkoIRF1dLQAaTYCckL+IM+a9
 s8qZTVfa9lsS36UidLECoKWEr3WFpmBREqudHHd7YDZ9k0vX7V3iLVPDIs044r9KsIb5UEOY+hS
 ChdKb6KwLjidlQavcM5Km6SHo5d+C0M9mAhFEFw+IkiDgyTiFdC/UAVchbUHqeX6wlh050Q8oNo
 FJk/+mf6JOb+pv0LxtF6IgPvVxG8AJYWBt4SIoYTsdeuDgQTcmtlXaRWcvZHbLzv9RDGcoFcs0s
 dRcNOJUPID8UbXFUMqa4TfPxy8NQjM6/UJ2zNAhcGLzuYCmZmIZT+wUYYVNpmzzA9ihx+NHAWFi
 kH7YLbArSzxUUrixUnm6OjCBwB6YKueWeXwQz4M5kX5QKTr9QlR09mW52NtAxWAi2CRCHbgQofr
 5XDpKdQBnuhOvHvoJ6Q==
X-Authority-Analysis: v=2.4 cv=J/o/fwnS c=1 sm=1 tr=0 ts=6b266aac cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=QUhLDBbEkYlL_dhBqScA:9 a=QEXdDO2ut3YA:10
 a=OIgjcC2v60KrkQgK7BGD:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 spamscore=0 bulkscore=0 phishscore=0
 suspectscore=0 lowpriorityscore=0 impostorscore=0 adultscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190045

On 12/19/26 12:11 AM, Dmitry Baryshkov via B4 Relay wrote:
> From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> 
> The ACC settings are static configuration tables that are only ever
> passed to regmap_multi_reg_write(); make them const.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
