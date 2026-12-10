Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796899055;
	b=0t9g5uY/I9bA25iecXLexfqAi7UVrVM66uLgjb3ktc8jYCTCb87mZLgX/vOzZ7u8yt38
	 OBPmC8Ks8sqwxD7qw0nTAxZzNE8tXy4YQ7B54YS/kTy0Z+MsHV3wRfGU6B1ZabRetSfjJ
	 NrFyzYey0PEodf0s7fELn7Z6WMknChH99ETweAOG1dwCth3B5MC/PB004Yi4v19+xrADZ
	 rsKZOSPbOPlBF9WgDIIjPn8vA7A8hNYuDtDOWvZ/dv6Ns60w05LShCI6xfqxg5N1wUBUY
	 R7yPfL5bUq5P7oMJjFWCK3G7fr+OajT4PgrV13Rn8bcfaNUEl6LxNfoxejkiNalhl0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796899055;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=zmf9qqjFgp5UZ2AtjY+2AKW6YH8ZKsz+YoQd64bGypo=;
	b=I+ylANCchI2KFrAcI6lAx4QpeFxAMqzIGjUMZcJxt47dPltr1OE2PIx46LnHdp7Y28Bv
	 Ff6Q/mWkffBPYpfzJn+rXNB6Tl7ZZPEbq1pd4sWAPk7t+50Vq6Q2fZ287uSIg4nepxz0E
	 9TIY1muk2/DRaB9DyJ2FxRIlaUwygMnJnsXqY57YCYUxIvZxH9mzx0+Llj5r+CVnpyL3D
	 QPueVCny42VVTQ0zhT2u2ZiHeB1sLxEbVsDbSeFxFAEHnANf1EJh7uJN1DICsInB6oKyw
	 QkGOrlL8r+FaDwjtpyCknJhI1aIBtHzAcJZo+IKuSedZ9nmg/m8290d69JuNnaSPoOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Pqmvz8hP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HV6VPn0A;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EF2A606A699
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 10:37:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EF2A606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Pqmvz8hP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HV6VPn0A
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA6SBwZ3135541
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 10:37:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=zmf9qqjFgp5UZ2AtjY+2AKW6
	YH8ZKsz+YoQd64bGypo=; b=Pqmvz8hPEE5z6JQ9Ym4MEmmzUQnM9y/ZxEmOMlVN
	ttpmFsU3hEhltkMr2txS0BWLgYcmt7DGHN6Ukxgp5e0iaE6fBN0fGX2y4dgkfRbL
	pjwl3wxvUpGRVhv/+PDYMxWumkZV0iRB/Eosfgs4dGA18yDOOHdhvv9kxPC8HOr6
	saZsAgybEAvlCHXoA1lJlKHdDLqF4PHYFeI6f+bIHGCcoEAzgw0S4R6qGhGPusIZ
	sbbkToYNIMy9cZNXnKfa2+UG6+sprrHEYNneCpnUiN4siGRhJ0cyoSzdIXVA0/gB
	3GPwp6WZLomG6K2LVc8xEEZizLndpH/Z84ocs6vfgqjR5A==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfb523r7e-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 10:37:30 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-990c957f129so783373241.1
        for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 02:37:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796899050; x=1797503850; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zmf9qqjFgp5UZ2AtjY+2AKW6YH8ZKsz+YoQd64bGypo=;
        b=HV6VPn0AhepvZAA81/G7Ga3S/PnCTESQNTkFPII/glyozfhOSJeUZeRoJkU/8rw3/c
         EdFYHNJvnoJ6MgX21HziUwyYRYKoA4YdNRzS9SEbvuCbwp1HZdppC1g785jkWpaSJvUX
         TFbwJOwYYNg2pcYzH3seHqo7LBlsYYpH3QZj0k94tY+6WLNKTBQ+wDjJXOcN1bNuUYig
         aGjsUbv0sunXacAum8GVLv+hYMRnCYMbPjb7W2Vat72z0+z1uyX9NTQ060EpakApSHil
         qYcEc/U4wbmeaEeS2ZXefko1VhtF9nZJMv5+Q/63jeSpn9VksB/lDAJ7w2bIpLM2LzN1
         BRSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796899050; x=1797503850;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zmf9qqjFgp5UZ2AtjY+2AKW6YH8ZKsz+YoQd64bGypo=;
        b=pQZe5F8qVwlQW5w+xk2t/8EGuj8lDrfJPEwAF6nKtN2sVOPLy83hdrgzed4NPLYAj4
         ydb9Ysrru9qSa5B3tlT0+wBqZ2jEnK+n+7HXZSCTPWHRQB12aUaQ3iJenHrpMY988gIa
         FBl2TiPyB990+5Cn5hGE6J1t0x8fpjrj34oTRYvoeiV63LyxtVyOjFrRnFoYvReKIJlY
         Y4iUIqun04kGzkdrc/6WZ6ZZVhyTrEYR77z8X1hpbkiGFVTJeZdbW1C7TdDKVfa6vIaV
         MmpW2UznsxQ/sKmo/cHEEbonMJFcx2FdkZ1oQpolS+S3mgJj4t6Cec5mmlfOpx17n6Hi
         uxeg==
X-Forwarded-Encrypted: i=1; AL+hErFHmPnuvat88ZdXPDa+yVXMN3jXpSVWZ1KT+1oxy6GcZ7Rf/Hdpr22kP49H6vi8aAXFsjWceco+PQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHzis5RabHyuCpBdI/Yp3UQWtuc0hDWH15j7XU+YoVoPRydM/+D
	LpPGc6/tLRyaSB6FDlhjuM+HKNeNPAwgFnx4SamauE/tfLQYdF3afsHdFu2kZXP3t+370s3aBee
	TGXTynlJFZIf+KUoxMAie59eHm97hh2b917gp/VwzBSsnBWBLwh2FJn085/xl1Q==
X-Gm-Gg: AZFdTZdnXz3OwpcAKK9eh6cXuJtWCa2eCAW3gWVEX/UT73bpcHscBdlPokLs574+G9b
	HeHIB6GuHZYqF2SwBVEHN1Gof7BotINOzbyUTqgjpzXH5j7a5ySTjCvbwrdSpA8wi/ok3lOkzWr
	4UGksQ1tP2Zh+B8Jind9VPLwEwHOxOpgp/fgj/A3MaYIthG9UK+6NIFTOo1JOjxkoNCObcxz3/z
	4zScrw1qxi38tE2VuqvC8fz26pCVHJvPBiKW0NVcBprlIWFp9lZQ+mHwuveKAYgDrJW4h73Cu5j
	1leHlie5ps/PLE7A7cctNzsw+n8CqrdF5RdfDdOAwrRrcXXUsHNoQzTZfwOx1CHqeBI2ftlio6B
	wqy1XVwq/H276lFVWMPRco0OEIXuPaBZzXAo1wxgwDMqOMowVYRjtatMVwnnXIrKHlE3cPw==
X-Received: by 2002:a05:6102:14aa:b0:7d2:ed1c:da62 with SMTP id ada2fe7eead31-7db5ba3bc65mr1093716137.28.1796899050179;
        Thu, 10 Dec 2026 02:37:30 -0800 (PST)
X-Received: by 2002:a05:6102:14aa:b0:7d2:ed1c:da62 with SMTP id ada2fe7eead31-7db5ba3bc65mr1093702137.28.1796899049752;
        Thu, 10 Dec 2026 02:37:29 -0800 (PST)
Received: from mai.linaro.org ([2a05:6e02:1041:c10:7d20:e20f:a77f:4ef7])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be5a66sm12751186f8f.10.2026.12.10.02.37.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:37:29 -0800 (PST)
Date: Thu, 10 Dec 2026 11:37:27 +0100
From: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
To: Lee Jones <lee@kernel.org>
Cc: Amit Kucheria <amitk@kernel.org>,
        Thara Gopinath <thara.gopinath@gmail.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Rob Herring <robh@kernel.org>, Eduardo Valentin <edubezval@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org
Subject: Re: [PATCH 05/10] thermal/drivers/qcom/tsens: Bound sensor
 initialisation by num_sensors
Message-ID: <axqA5yT2ik7M4qk-@mai.linaro.org>
References: <20261203195529.3063246-1-lee@kernel.org>
 <20261203195529.3063246-6-lee@kernel.org>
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
In-Reply-To: <20261203195529.3063246-6-lee@kernel.org>
X-Proofpoint-GUID: UNCxd0ntbZH3dsAmCvuRlADAjdg4Scmx
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0MiBTYWx0ZWRfXwwPGFJFmqWsW
 RzcLdAZLh/iWxVoFEqvXxLNKncNLcwA+Ib0YEQZ/kDT/9FKZabkf7aSYSVePQnbIuViscCPJQCb
 wA/Yv5IgRodIU3z8sQ+h5UtbLf8ZbEJHWH/sSJKQQC0RcQWe/64YSyfQrQwu5Sfk0M9xC0rabTN
 oNd1OgDzsD7Ei1M7p9X4shXzAzN+5dkvriS3yPwmlCuUCg4lfGR4NDMeaEA9macFoCJ6iSOGhnS
 FjlBS9w9RieUVQk1DKtRdS46bTGh0Lrvc/Vwp4XZv3CT+/sRGqklyaolrc97RNPvbz9uA0eS943
 yOVyJir86184/SNbmn/7SvcgVHm3mOijo2RdpboE9tuGB6VkshvzIemFIhBEm1aSPoxy4mVytA/
 KMx3fl1AZnfEp37LFY5o8KM3CoNnQCzEdK1G6vpNqwyYpaf01IjNqHfgc+f4TTkvf+TyFLEccXs
 qgFIB0fl6i+dM7GduEA==
X-Proofpoint-ORIG-GUID: UNCxd0ntbZH3dsAmCvuRlADAjdg4Scmx
X-Authority-Analysis: v=2.4 cv=GZSCDgXL c=1 sm=1 tr=0 ts=6b1a80ea cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=c92rfblmAAAA:8
 a=VwQbUJbxAAAA:8 a=kNgu-x6N-_1K-_LttJUA:9 a=CjuIK1q_8ugA:10
 a=TOPH6uDL9cOC6tEoww4z:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0MiBTYWx0ZWRfX5smLoEGTBXe/
 aZx4NxqNmaQi5X5iVH15elsekYzyuzl5DszzwvBTA9k/ADFg0B4KIYewv7MASJhryiqI9DQh7Gc
 WQQ/Nd1Bf5Nbp2NnqNyytfyEwxi6f8k=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 malwarescore=0 spamscore=0
 clxscore=1015 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100042

On Thu, Dec 03, 2026 at 07:54:16PM +0000, Lee Jones wrote:
> tsens_probe() allocates priv->sensor[] with priv->num_sensors entries,
> which may be smaller than the SoC default when #qcom,sensors is set in
> Device Tree.  The per-SoC init helpers for 8226, 8909, 8939, 9607,
> 8952, and 8956 index priv->sensor[] with hardcoded constants up to the
> SoC maximum, writing past the end of the heap allocation when fewer
> sensors are configured.
> 
> Replace the hardcoded assignments with static lookup tables and bound
> each loop by priv->num_sensors.
> 
> Fixes: 6d7c70d1cd65 ("thermal: qcom: tsens: Allow number of sensors to come from DT")
> Closes: https://sashiko.dev/#/bug/linux-f4750172-f8d0-40d4-94de-1c800cb4cc51
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
> ---
>  drivers/thermal/qcom/tsens-v0_1.c | 67 ++++++++++++-------------------
>  drivers/thermal/qcom/tsens-v1.c   | 49 +++++++---------------
>  2 files changed, 41 insertions(+), 75 deletions(-)
> 
> diff --git a/drivers/thermal/qcom/tsens-v0_1.c b/drivers/thermal/qcom/tsens-v0_1.c
> index 32d2d3e33287..468da9e513e2 100644
> --- a/drivers/thermal/qcom/tsens-v0_1.c
> +++ b/drivers/thermal/qcom/tsens-v0_1.c
> @@ -209,69 +209,54 @@ static int calibrate_8974(struct tsens_priv *priv)
>  
>  static int __init init_8226(struct tsens_priv *priv)
>  {
> -	priv->sensor[0].slope = 2901;
> -	priv->sensor[1].slope = 2846;
> -	priv->sensor[2].slope = 3038;
> -	priv->sensor[3].slope = 2955;
> -	priv->sensor[4].slope = 2901;
> -	priv->sensor[5].slope = 2846;
> +	static const u32 slopes[] = { 2901, 2846, 3038, 2955, 2901, 2846 };

Why static ?

