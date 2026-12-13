Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797170706;
	b=pDh4NLatODgZ3DC2MtoRUUOPlbttJi5pfOedfen1oTcw3ym/pDBCHs2KYHLdYnYWP2CO
	 NSGRUCN8XcxwmcGL32/fUEjnAIqQaSuvAUkRzvP9qX86EACvHQScjzOo+YkIAF8ZnG8GX
	 5C93LeRjOkoleqRcKj9fzUIM6FyScQisQZK0dk+x0z6v/MbLQa0hWAd1oGDSyy72ih91e
	 LdF/b3Gr1agHGaCCBwPpBxqU6n9Dc1FrrcTDJ3VHmwXMfOpwjWwOx3NRSePkGQdfcO05o
	 9LdHawzpD0H9oMiCl90GR8cHYXPSEPDyMQYcA2/nwyIDmSg5LmVMbmXOLQJLWzNV0Qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797170706;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=x8UGDaM5jidxX3W4kYqSJOWdgccBSA4B30VFJEU9exQ=;
	b=zDhN4fgLd013JUjoWnBK67Gyz7Kmao6cV3p0c+wldtXB24ZIIUBgzb++xMDkl1H9S1+q
	 6i2AGvPcNRQ0O3mQQZ2Y2qcQD017t++Q/Hd6XLe8rUItB3CdtnyJ/vsEeqVqHcEcG/GIX
	 hrkR6qlKldnjXXqoOcPGprhyx7pN6h3frpSnxPn9q911h7iPmQ393w4xxL9peM0ltU5r7
	 /e5F0l7ZVaavopWa4PZwtOBnR6//28RnIrXw9L4vjlGRpQ5UAcP9QPx6NRcRGTJBs3XXT
	 beS7N4fWSVMFi7dIzgWZPBhu1P0YIxY3o/PrfgNZ26IViHU9+BI9lTYh745Ttooy9vA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OU5FrwkO;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WujZBGrg;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CFA9606A327
	for <linux-pm@vger.kernel.org>; Sun, 13 Dec 2026 14:05:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CFA9606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OU5FrwkO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WujZBGrg
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCLj2Pc140470
	for <linux-pm@vger.kernel.org>; Sun, 13 Dec 2026 14:05:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	x8UGDaM5jidxX3W4kYqSJOWdgccBSA4B30VFJEU9exQ=; b=OU5FrwkOyQIAkOSm
	VW3pawCePlpX3FuGj4ZLiM4RgYse5wOSHLexpH0Suz/i+xXuLN3lZX28vmRdEL+N
	NUPQ15LF8HgXsQ1J886chWQp+WtZTg5P2U6tmb3VU1v7jpEurk505ysvP3PdchKH
	sfVZEOwCo8DGBmkx97r0M7X+T/MGu265I51VPw8A+PHUzGDbJ2ZXUOZdZu4I7G0B
	CnGfvSVd6DAk2JtzCQt6q6cizXIJtj2gjrJEDjoZP1QB67OGsFV+zJVm3zWBVHzr
	du1ZwOvSbzLpn6iY1wHNifscyqbNvp4dvJuaGegSDsrOuvVjmdFvBAiibwAfYLC5
	UjE/zQ==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgygdarxu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Sun, 13 Dec 2026 14:05:04 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f1a5506329so15484035ad.0
        for <linux-pm@vger.kernel.org>; Sun, 13 Dec 2026 06:05:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797170703; x=1797775503; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x8UGDaM5jidxX3W4kYqSJOWdgccBSA4B30VFJEU9exQ=;
        b=WujZBGrgrOeE5tKGGMLl3c7NTui6aocwVIhbaji3N89xDeM8XoIriqovWfxCraOkMm
         v/BqnLuZGeMlVhjIJ5ZT5pTFewzEbGnvznnCBHGUJQQZQqOLVNAAopexsz1lehV/VFw7
         cLkiDAnDeNXdVaPSJgAHnfh0LYjeHq7y95n4FHIuBlHTEqCA6tOWaRqrKLPmyJ8OTHau
         /1DlRagRrSAuns1wLlvkveW7DPuI6/QUgNJKhNy83PSgOhp9wGHdxutQfX+hpSR55FLt
         zjgIrcBscAbinfrL5Rnc1BugtP5f/FnnIP7XqMLPFMYz4cv7hde848e613JxAvTzsJPx
         yEMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797170703; x=1797775503;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x8UGDaM5jidxX3W4kYqSJOWdgccBSA4B30VFJEU9exQ=;
        b=jjc30JDkOnooUpLAA8P78w6P0YBwMyA06Huj9IZ4q0f5eU2EeZZZy5PrqbjK1wonEv
         lD90EUAVSzM+r3NAGrgPymmv+mBZjw5aT9T0ANf9FV+HLtsjjkSicK/rYh5HuNOY4xGr
         t8tAUiiip/TVJ38mKCQcI2tu8mIsa+XO2fRjgOtgUNg5YiaVhQj0esXbcav/gciviHz0
         ftt5BJKHzUVII+3/+9O1Kp05HSNWJG0yxI6Na9AncaJxUAPs8Bw4rgwgw4nb1d/qs/0w
         r1u7yb9qTqKVobHY0RubrRi6MdxgDki8jWommaNi925JiBXGEbRqolAs/gmj5Tk6Oyvt
         S6Yg==
X-Gm-Message-State: AB4q+uGXEvR9a7/NrvFFPP7oeMQtoqfmUA4pRRw37ouRMhDmqPWvYM7N
	paC3mYBP/p1mEUVZFCsrBIf6JAlI+gZ0cgTXHDINScI2EcpRb8KHl7eXYaGclFeZB8CQT+7g4sX
	6cMVibJJ49iHPQjZ7RtAnLdsUnVFpGkV7uKc/zRpVMPG3jilWBOqTbYADxGz1Lw==
X-Gm-Gg: AZFdTZex1Ux+TD3dwdZvVfG0ew1ks/f4q2MqIOcCae1Th+z6lWefWZTLQfAhkzhpfKS
	n3QsOQNZPw6zqC8IoKyymJM+kMUo2le/wYCIrn+U+GaZE+FJoCiDpWjLsVJE6qCKaCi4MaoBQHU
	wPm7ytsS3L3DcTEj1w5mMPhyDbN076KUhH9IyGInfuc6dzUic6w7PPTDhWre5uQeghluCuRUxq5
	X21on84uaC1OFAeAbl/6KDwcB+63U315mCyEVVvodNey0tFM3d/GAUO79bglvoMKyZ2DCRSbllY
	UVfJhvxhg0g7OiKiivkUkjDzGBQM66cCWp1DJucgd+EQGNpDZJOMx4GJr+9dr5LGqEPXUHf41Ep
	vg1B0MvoIt8dSPYvU4iLtCEylzD8kOPhz1wzvPd8IQHRLtmi5wQfWyJiR2r/4XkSaOFzpmx8YyB
	GhIYifinaljUvI58+Km4TTHEOhHS9EoDg=
X-Received: by 2002:a17:90b:528e:b0:3ac:36c7:c144 with SMTP id 98e67ed59e1d1-3b8dd7821b3mr2639318a91.28.1797170703207;
        Sun, 13 Dec 2026 06:05:03 -0800 (PST)
X-Received: by 2002:a17:90b:528e:b0:3ac:36c7:c144 with SMTP id 98e67ed59e1d1-3b8dd7821b3mr2639293a91.28.1797170702723;
        Sun, 13 Dec 2026 06:05:02 -0800 (PST)
Received: from [10.133.33.27] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc40ce49sm7225011a91.3.2026.12.13.06.04.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 13 Dec 2026 06:05:02 -0800 (PST)
Message-ID: <0b7991b8-cfb0-4c90-8cb1-65c4b379bcb5@oss.qualcomm.com>
Date: Sun, 13 Dec 2026 22:04:56 +0800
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
Subject: Re: [PATCH] dt-bindings: cpufreq: mediatek-hw: Allow three
 performance domains
To: venkat.yadlapati@yahoo.com, "Rafael J. Wysocki" <rafael@kernel.org>,
        Viresh Kumar <viresh.kumar@linaro.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Matthias Brugger <matthias.bgg@gmail.com>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
        Hector Yuan <hector.yuan@mediatek.com>
Cc: linux-pm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-mediatek@lists.infradead.org, phone-devel@vger.kernel.org,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
References: <20261213-aries-cpufreq-v1-1-301f6418863a@yahoo.com>
Content-Language: en-US
From: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
In-Reply-To: <20261213-aries-cpufreq-v1-1-301f6418863a@yahoo.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDA1NCBTYWx0ZWRfX5yETVdWFFCkh
 oJrH70wvVEns0BJ6CUjbtyNNaoUz9+pIPQNK07iaO9yZkT+Xd/rwT1afpycRrGKiANmi8gtmZtE
 /YwYl576wbifG7k6x41Krzo+rx8JhtG72O1k5jnsditwsijL3S/jVAYVa377OeAmiiweHfTUSxH
 i2FqxVP14PAy7rYtOp57AbaPgA8I07ixxhFbYcdtT6ebgHxDESjg9lhnbco0WXtU8e99CmDrK4F
 DEYbTTdM4K0pvdhW9cYZt4bwFSWU6g05Ez8l5pbrmILR/Z9YL/zHbXZY7sB99p5jHjQSbM1GfOi
 JHdKVnJ3/Ip1exQDHStUyk+cma7Em5wN6F4N3cldJEwyDcsnq7v1FKU13IsSrDHc0cdcfVRgYD1
 tz63lL7bjK0D0375cMnaRwkdui6BFDjTTzs8QrhQGGWoDHoRdupY34FTcE+WUz8oizSzETh/xar
 hkgv0QP/pB7Upq4INcw==
X-Proofpoint-ORIG-GUID: KrRfBITO_HJJIg6TWZvfxD7Rxlcy0GRZ
X-Proofpoint-GUID: KrRfBITO_HJJIg6TWZvfxD7Rxlcy0GRZ
X-Authority-Analysis: v=2.4 cv=FYCiV5+6 c=1 sm=1 tr=0 ts=6b1ea610 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=c92rfblmAAAA:8 a=CjxXgO3LAAAA:8 a=z_KsGiDwOmaPx3t-o38A:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDA1NCBTYWx0ZWRfX2mK6OFUU6OIE
 VKIEMJDiI5q3fAOyG30kSRJk6/esPvd+rF6L/S7PrMea5eiL1hA5isIZMQqxjHhvR4EiZw2iaLV
 e3dxVScbnkzykX6DB+1XHlMg6juf9x4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 lowpriorityscore=0 suspectscore=0
 bulkscore=0 malwarescore=0 phishscore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612130054

On 12/13/2026 4:33 PM, Venkat Yadlapati via B4 Relay wrote:
> From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> 
> The MT6983 (Dimensity 9000) has three CPU clusters, Cortex-A510,
> Cortex-A710 and Cortex-X2, each with its own frequency domain and its
> own register range in the CPUFREQ hardware.
> 
> Raise the maximum number of register ranges to three.
> 
> Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> ---
>   Documentation/devicetree/bindings/cpufreq/cpufreq-mediatek-hw.yaml | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/Documentation/devicetree/bindings/cpufreq/cpufreq-mediatek-hw.yaml b/Documentation/devicetree/bindings/cpufreq/cpufreq-mediatek-hw.yaml
> index d0aecde2b89b..3cb32c1a84b8 100644
> --- a/Documentation/devicetree/bindings/cpufreq/cpufreq-mediatek-hw.yaml
> +++ b/Documentation/devicetree/bindings/cpufreq/cpufreq-mediatek-hw.yaml
> @@ -20,7 +20,7 @@ properties:
>   
>     reg:
>       minItems: 1
> -    maxItems: 2
> +    maxItems: 3

Sashiko's comment on the compatible makes sense to me; could you
please take a look?

https://sashiko.dev/#/patchset/20261213-aries-cpufreq-v1-1-301f6418863a%40yahoo.com


>       description:
>         Addresses and sizes for the memory of the HW bases in
>         each frequency domain. Each entry corresponds to
> 
> ---
> base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
> change-id: 20261213-aries-cpufreq-f682ba45381c
> 
> Best regards,
> --
> Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> 
> 


-- 
Thx and BRs,
Zhongqiu Han
