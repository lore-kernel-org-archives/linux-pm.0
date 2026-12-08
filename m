Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796734715;
	b=UEyykIxV+/zUjh8z/VYN01CFZWpy8Lf/9Yghd6K4VJc60fbl53y0fBWECiEHlUx1wbwU
	 LTNkG9KxOX/XkNpkQuAY82bJeqZwptN1B7j0gkyFZ7t89cnknocbF3ZfljpsBjod/Y1zf
	 fXUBHV9smdViqAd+NdOG5sLaDLjix8zmBqYQzI8zZEFA+sc2j8b+tjXDuxwqzKqbSkTj+
	 UDUavj9gFzxPcLv2t9aofDbJ+cr3s1Vzf+5XY8pgICW0ceyFxGXqUJFUqT06znUVCY5Hh
	 ySWdENXd7bT7ifKOLx08AUHTga563SqKtEza8r1XJ1+DeymAS8WDO6IH9yxI6f8cvCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796734715;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=zJGGBVrzb97jQcMzJIciQ1JEqJL5hRpix7UPnViIeps=;
	b=2mtbzfXkqKNnQ0YiH/2ccTp9z/wvmHqcsVEObJM2FN8LBDMEKyRvgEyRQHHyoJ+imQwq
	 xUifHnWmNJNiHdlVYi9jvxQJhibK/uz8EIolWwM4++FFU2eWSkn5PVEQCn3uRZhZU/HST
	 l6gS6H1Rd+evTJt1op5E/2u0GTsUdi6Z2SGMyKlVvCJc1ixsif5qcP3b753tJGvqsWYl7
	 t+QZ8ymBrla2pTBa1n0eSJIhJm1zbdwQ9TZv9mR98/TauWsMTTN8PCrPrjO+gX5ZJ6v9g
	 HeBvUSRu9hgrLJBFkkLulK+lx3GlbcW1Wekr+u7uxB99XVJ/VsEmPifkYNejHUjLKng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b5QcqRjT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CmbMhIn5;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DB33606A684
	for <linux-pm@vger.kernel.org>; Tue,  8 Dec 2026 12:58:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DB33606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b5QcqRjT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CmbMhIn5
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8Cbh8a3575331
	for <linux-pm@vger.kernel.org>; Tue, 8 Dec 2026 12:58:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=zJGGBVrzb97jQcMzJIciQ1JE
	qJL5hRpix7UPnViIeps=; b=b5QcqRjTmIhmMWdyRfeYwtHDlKnsME/jsZ9CU39Q
	IBSwmCEawuDzAPgMQfVCK540g6iz22F40kUNCvVRLMa9oTJIIDa925Q0meHPj4fW
	rRw35jnTMipzwyZ+pCdylDYwew+7zIkU/Ez+lpSPVG9cKuA/mHBy8YrDfZWDg4uk
	eEy3PqO4yYM//1jRSpHmUZusE0XIrLtQzCXAjqzryyiOanpdSk1l5p2QxCBFkSWf
	xpZO5fqiliXtVBIOZH3jWiLAcIf5R+JzgVqG1e3SWZC8NcYqI1ToJyueYMI0sNEZ
	OXF3G77SS77cBuAX5Hw4ekpn3Ojas24DdRxhikB0z3uvBg==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jej2j02ar-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Tue, 08 Dec 2026 12:58:33 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7db39149cc5so44001137.1
        for <linux-pm@vger.kernel.org>; Tue, 08 Dec 2026 04:58:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796734711; x=1797339511; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zJGGBVrzb97jQcMzJIciQ1JEqJL5hRpix7UPnViIeps=;
        b=CmbMhIn5lnXM2sOdW9MoPsqmhrigzIkPAkCbCm9eHI4doWdOTrS8mT0BxeUFM3FF50
         bv0ih+iNRrZHb/r1euQy1vhPqV0CENQjZQlRzph/xLrk5znUxOz/hyZfZZLqGNANvktU
         0w31MAdODuzv8Y9QTIftuis8/l97nuz3quDPPPKMQlfCwOzeoQW0M0LomqJ3zY6lW40N
         BCmFvXMJE5cHNI1CYGi3OmWWzdmDtmVLiQcObKek7nxqCaRMQPiNXnD6mwwMqrzDetSf
         lqMvzDZaiWGLbUvymiFLWk++y4b/dHRQFVlLuyyECM9/RQuiGpFpjtqH+y17mCmyYa6g
         aIPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796734711; x=1797339511;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zJGGBVrzb97jQcMzJIciQ1JEqJL5hRpix7UPnViIeps=;
        b=ybKp2XppyxmWCNSgyqa2isfqxw9XuXHEiaZ1cyUaSEx8tdSEkwK3V9SLqC5bCfGqMe
         N479L9hjGuw2bzzJhtiXTchzulGz/oEeZxMz3CxJROmB7ppCV1ArNxdFiWANhC3WVh+f
         ljdPe2MzLO80Zx4IT+M2Cc3axRNvw1WeOdWCbwJ+bDbIN8NpomdkvxS97WjxlYc7plhN
         E5y0snfcWMWiM3cKOAmfmy6vx6w0RXXgFoaJl6g7JtS1IjZuFtPuhi9J5q+29Wv+F4Zb
         896+EA+vcXRl4LgKq86snQZcndNZGznRwLT2qghqArDqzlzglz+5eP1o2C5V1Ubti2Cz
         RBDQ==
X-Forwarded-Encrypted: i=1; AL+hErHMxbfF7E3HQ6Vxzmn/gA7oI6lLQecyeVuAUkj8CCbSF09dO1sre/RJmHOWPGkcX6FUNv04MxyV4Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uFm9lIHNsjxsQq7Cp5YDHowNsTj8DEJmsGBzJLe8OwgDr5a4bC4
	qasdMp+z9LreqUnXE0l1Njrl8GI7Jp6Fy0EdAthgkvxuKAcCZpZM6uhz/vq4GqbUY9tCmHXttTK
	1x/9C/3MepxHzXPz+15kJnFAxp2ReXalOF6rvzcKOQrXBJBxdQt7x0JT+E2RBzA==
X-Gm-Gg: AZFdTZfNi7Lk1W+rhJwHjsfJvhroDSkBKd1Zfg3NucvcyiL7rRFxsDLUmMukxz4KuBy
	sNJyGXiurXMx4GoL6aDhN5wG+AvTufOvFGybf50ykpvUSLUQyWcdW4GbOlc2Ls0RopiXRz0kNYt
	8I9ErLpQebo7b7iM/QQQuB01d4FoiUJ6RCXoHB2RcyW4Z+4NL0Ygo0U74jcPs6JaB+j+oxiHWaF
	Gefo40SH2kDq8YqZzhU4O2CstFMBZBcTrxUEb4QrrHJ/0W/HGvZafI91hJ+ihDpDCnoabCzQCv/
	34Cm8AHnhbsZcce2y6gVJ1ScjwLUqwZlDmTxLEPwZ57ZXaD63eSwXTldc5mFHfuOksSGOMM6VT1
	PCWzzwNTOlm1TOTWQBnNC44gF0zZezgZfipm+kV2rAeZIsVodpo7E+TTFYyrJ
X-Received: by 2002:a05:6102:5804:b0:7c3:9daf:f949 with SMTP id ada2fe7eead31-7daec840391mr10998701137.30.1796734711280;
        Tue, 08 Dec 2026 04:58:31 -0800 (PST)
X-Received: by 2002:a05:6102:5804:b0:7c3:9daf:f949 with SMTP id ada2fe7eead31-7daec840391mr10998689137.30.1796734710614;
        Tue, 08 Dec 2026 04:58:30 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad3a5sm39787731f8f.9.2026.12.08.04.58.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 04:58:29 -0800 (PST)
Date: Tue, 8 Dec 2026 14:58:27 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: manivannan.sadhasivam@oss.qualcomm.com
Cc: "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Rob Herring <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, linux-pm@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-pci@vger.kernel.org, devicetree@vger.kernel.org
Subject: Re: [PATCH 4/4] arm64: dts: qcom: glymur: Describe the PCIe thermal
 inputs
Message-ID: <ll4whotyxsawsq5fcypcjg5m7sbpg33grl6uglexeiqyqhvg4t@oduphhhtefj5>
References: <20261125-glymur-thermal-fix-v1-0-b93a9feae156@oss.qualcomm.com>
 <20261125-glymur-thermal-fix-v1-4-b93a9feae156@oss.qualcomm.com>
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
In-Reply-To: <20261125-glymur-thermal-fix-v1-4-b93a9feae156@oss.qualcomm.com>
X-Proofpoint-ORIG-GUID: gvIna9pDMqnXq89J1oTQbbGgfogKIEsA
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA0NCBTYWx0ZWRfX2YB05A1r/2ip
 QYmWWeit3ber6+R/2wr11G1TMTixnyxMAD3lVFNNTTJiVtQLe0z49hT/LtuiFq7BT5LUQVxJkMM
 KL+9XkqPMPFffxCiNH+CrMxk1V0bAgAbJfMjZkRwMmGkaKPSM5KGaBo8HMnzn7KkBcx1tOh8yno
 b4y9AjXA2FLABfngUZZ3Ge4iSm1vHEOvrOpx+4/7K3+d5xm6XtAER2O1QVLFqKrpu8AyN8nbiHY
 MRyQIlGhb9St8pmC07mYgvqvIjlhghWKK74u7FFdVKHqPTgLeFCltCjeJ/fgoV52KuQiSQg0NIi
 qjE5I+R/4793JSF2H0r7DifcFoY3i/NftLEtr8PLyShzRRQIr+iF/MJzpCwStZre5C6WiAEeEjd
 cdeO0tV5hpP0FAlBdz303T2YTLDw+ryl/2OGd2iNh5QfUTPCL2YokyrGHsk6/OEk6jRxir2Tx3I
 Gd0bzINM0tQfMveyIrQ==
X-Authority-Analysis: v=2.4 cv=XI+l2ghE c=1 sm=1 tr=0 ts=6b17fef9 cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=TtJGJgRM3qr-9yLlEbAA:9 a=CjuIK1q_8ugA:10
 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-GUID: gvIna9pDMqnXq89J1oTQbbGgfogKIEsA
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA0NCBTYWx0ZWRfX7NVZ9yOzUkmW
 FW6pP4fAXkBppTFkTvLHeRrNfyZMGVNoBaKTqc3EafhAKyQOKayj9KEo4si2XGyymdqKJpjze9n
 1m23DkXnCjwz7bZSVVsiRY/g1NCi9Eg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 phishscore=0 lowpriorityscore=0 suspectscore=0
 impostorscore=0 malwarescore=0 adultscore=0 clxscore=1015 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080044

On 26-11-25 11:17:44, Manivannan Sadhasivam via B4 Relay wrote:
> From: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
> 
> Some PCIe PHY instances on Glymur benefit from periodic recalibration to
> compensate for temperature-related drift and maintain stable link
> operation. The controller driver triggers the recalibration with a link
> speed switch once the temperature change on a polled sensor exceeds the
> defined threshold, but for that it needs to know which sensors track the
> PHY temperature and the drift temperature.
> 
> So add a property to identify the relevant temperature sensors,
> 'qcom,pcie-recalibration-thermal-zones', to PCIe domain 5 pointing at the
> aoss-6 zone and to PCIe domain 7 pointing at the nsphmx-0 zone, as those
> are the zones whose sensors track the respective PHY temperature. Both
> zones are allowed a drift temperature of 25 degC.
> 
> Signed-off-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
> ---
>  arch/arm64/boot/dts/qcom/glymur.dtsi | 4 ++++
>  1 file changed, 4 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/glymur.dtsi b/arch/arm64/boot/dts/qcom/glymur.dtsi
> index 65a398c0a992..6fb254abf81a 100644
> --- a/arch/arm64/boot/dts/qcom/glymur.dtsi
> +++ b/arch/arm64/boot/dts/qcom/glymur.dtsi
> @@ -3127,6 +3127,8 @@ pcie5: pcie@1b40000 {
>  
>  			operating-points-v2 = <&pcie5_opp_table>;
>  
> +			qcom,pcie-recalibration-thermal-zones = <&thermal_aoss_6 25000>;

Mahua dtsi removes the thermal_aoss_6. Do we need to use a different
zone on Mahua then?

The rest looks good to me, so:
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
