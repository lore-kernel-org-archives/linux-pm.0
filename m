Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797337946;
	b=vUe0ojrEu4NwhAauu6v6r/WfkcadGzYU9SW/XXyeKuZx/d31kOQj5/+MDk78cwNT/pGm
	 jXr005DD+Gzhp8/CyqzcfiLJmFKgghNxKhwKPdYE9BJUTnK33v8xTdwB0f3yhGm2hwTs6
	 c7na5MYZrqhItq1Ap/2bq4bnjydiJg3BLDA8QbvnLqJpCJ2NSMb8UNqgLLbQu6A5u/xGO
	 eJUBa7zqvOPA5Th7Y0wJNQTZLcTBU8P9bm7XgrPozmqPhzx1wPfDqUb4mQb6xKo9YQLPv
	 Tof5vRL3f2s8ZoB+8eVyJbxLMT3h93zJgAMiHfpDjiLl854itSVgFpxSZwtkMpQHq0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797337946;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=jisOBsymOmWfueR91NVJcgK2g9PGVKffGZMmZe1GsZQ=;
	b=xDgmfmHZZi68Luf+0Fc8lEts94EdsNLmcdBKcUy6hxYkSbHk9AzWQ5Cs+2F9pm8rX3cn
	 q8c7Nn906UJbMM/fc88fyIlaJ9ASCGWkM5i+g+fANA/2mSClpLhDydmZ95iHGObT33Cdq
	 RLy7azlxVNwIzIoVdb/OXWRwR/n/pGLi71U8aB5s/QtApmGvMcru1ZRYwo5+SxaVYxnB6
	 kHuemhkKfqQ/QFuxvrPjXb3Ekerh2VDI9xgTGQtUEzG8fpqA3CJVcgSHasrdtwct9W7/a
	 fP8mUkchZC/K0rWQoPTbV2UTSCAf3OzZtDJW4RjEFPEdGOHbpSPNzN8j/B46v4BuRag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MkBtM9K1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aQCk4eQ1;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07635606A322
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 12:32:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07635606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MkBtM9K1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aQCk4eQ1
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFAPTU04029736
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 12:32:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=jisOBsymOmWfueR91NVJcgK2
	g9PGVKffGZMmZe1GsZQ=; b=MkBtM9K1HN0KwcIaIOhts5wpl44vDRmZIzbpOdfN
	sOlP8dHuvCH5W5KQhbzR+Fu74qr33UAe3ieZPr6fLvwfJyhHqTc3tK1btIg1zWL6
	adqZr/8tdJvw1XJPLBta9g0ipxCcoymxkuo7YRg3xGDSM2/iVMp18ZCul9OQyxcG
	qlFqF8F+BT9FBliK4qpnzwzfDFEii72or4KZuUYVuMr3QT11L8E+M1I0mXEdzDlp
	6+6DoM6N/3VRdAX/Ir2vTVnZhwGlHLsz8g+5Rvx9HCXv9CBQuLMO3wMVTi6bN/L9
	M5VMvGpKXCD5NLL4OAqwXJGrn4R9+XIn+PM0ew4hQzOppA==
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com [209.85.221.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjyh09uj2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 12:32:25 +0000 (GMT)
Received: by mail-vk1-f197.google.com with SMTP id 71dfb90a1353d-5f02305c383so173303e0c.2
        for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 04:32:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797337944; x=1797942744; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jisOBsymOmWfueR91NVJcgK2g9PGVKffGZMmZe1GsZQ=;
        b=aQCk4eQ1DPUWt4CR4nNMJF7BjL/2rz8lyk4jtB2EO3NEIHZ/x/V/rlFKBxC4Rwc3BE
         Iukb21gly2aosFyh5b9Lt7NuXIGc7xo/pC0ZZp80eRYxwoUYJ2zjOc2JDUaKprfGJ0VD
         lPwpp/L8HmpvBORJsOn3Oz+PFGBMohH//F2VZ3YHnOmiCHjY+wXrfovp3p1IrF0v7mqf
         N7s/9N3rTRJjC4iilU9JezjQGFpHczA5/OKBUAbCKxMv2YpZZEDVVTahCSORonMvbK2/
         o2KhdfgncYJFWSzrjQDLYjwJ5aYtETAT0Jt+VSqWeYz3bqBZ36CxttZTbVwCAeY/S6LO
         LS+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797337944; x=1797942744;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jisOBsymOmWfueR91NVJcgK2g9PGVKffGZMmZe1GsZQ=;
        b=2viaAFiRssyWHaFUaIeJ+e9yQi9Ip+tbxzdf+h/Wi+/XAePHDzIv0eiFOpLdoOHlA5
         KguHLKPx79LR8gzuBJsaGkpq4guKXlNd+iYnHkCC6Aa7VM8TMSdu2IUW6Eiuemnvwl4E
         A3Gd/hYw+N3i5GcaDuy6YgUVAk4rE88xCBUSlZ02E4YG8yiP21S45qV//eRtupjPNTXr
         589yx0TEFJXhe/A2xKlqF6PUZyIaDGmGzcB6b/A75QTGfer80LWrCv51CJGM/+ftAbyB
         n6TQhZmjaMwbQsbdiCwU6Cy0tjI5LFgRJlVS9dBZPX8SlzZGUX/5Wkh5QNT28JELNXok
         FZiA==
X-Forwarded-Encrypted: i=1; AL+hErGY2MAy6bX8bQXqPXMfYomCK2nL0iuU21pbG1EaBgTh0N9pl04fvsOKaZgfrkPxU/PhCnsaLTqneA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEFfyGbChgmcX1m1FOTYks4Yc3sGF38yoP+HSX8QljietVfKt9F
	wxQ7eVuGs/iP4e7fpfzzAgqoNe+dUnItRWPEsBHX9GvjBML9aJdV2+TK1TuDz3ncSyZ4WT+CwUq
	y4/x3POPJ8zfMfQFkyW2aBw9bkUoqP9z2BIeiZ0k+9NNOmvABp+rCtOW9jmd9zA==
X-Gm-Gg: AZFdTZfuj3cMiphtqGr8CI3RKosvWnYqA7CXz8rYr9UU3g7WTnvBieqoXWs0LcqUaPe
	INzLDsPTdw2f62Z+SDCdWFMi6Wo5zo1/Sk5j+USv+L/kxZ53+A1bgxjwbFWaKPgZjZtgTFDup6q
	8AF4a1Sl5TXExQjmAPF1an4RRNcmBcnKHMQuPjIyqE7jSzZlRbuEQH5qBsI6VrTmBt3FVPhIghg
	JAguhKGofJ1kDhOD/tBnV/yr46c73lQx9biUdGnIi64/42uMr+sqnUMva3PjECUeMdbRBYKnfKW
	hfLk6XuWYbhrTbQtbKv64kDMX4SW0zyXK9Z82lgzuJKiDEttvCCHwdODD5Xxhrl8e/CJ4vDeiOo
	tPTvrydyh8gAXrxw/94qi4LynQ0HmdPB4Tg7V7pxLUcMWeHu1QH1lGrX8cGE1+DWrLYZ82o5lpA
	==
X-Received: by 2002:a05:6122:50c:b0:5c8:46e3:ec57 with SMTP id 71dfb90a1353d-5f1800a4f62mr4152252e0c.1.1797337944084;
        Tue, 15 Dec 2026 04:32:24 -0800 (PST)
X-Received: by 2002:a05:6122:50c:b0:5c8:46e3:ec57 with SMTP id 71dfb90a1353d-5f1800a4f62mr4152226e0c.1.1797337943508;
        Tue, 15 Dec 2026 04:32:23 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e429b17sm3695339f8f.10.2026.12.15.04.32.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:32:22 -0800 (PST)
Date: Tue, 15 Dec 2026 14:32:19 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Aditya Choudhury <mail@inferno0230.in>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>,
        Radu Rendec <radu@rendec.net>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Jassi Brar <jassisinghbrar@gmail.com>,
        Srinivas Kandagatla <srini@kernel.org>,
        Amit Kucheria <amitk@kernel.org>,
        Thara Gopinath <thara.gopinath@gmail.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Herbert Xu <herbert@gondor.apana.org.au>,
        "David S. Miller" <davem@davemloft.net>,
        Robert Marko <robimarko@gmail.com>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Viresh Kumar <viresh.kumar@linaro.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Wesley Cheng <quic_wcheng@quicinc.com>, Frank Li <Frank.Li@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Krzysztof Kozlowski <krzk@kernel.org>,
        Georgi Djakov <djakov@kernel.org>, Ulf Hansson <ulfh@kernel.org>,
        linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        linux-pm@vger.kernel.org, linux-crypto@vger.kernel.org,
        linux-usb@vger.kernel.org, dmaengine@vger.kernel.org,
        linux-mmc@vger.kernel.org
Subject: Re: [PATCH v2 02/22] soc: qcom: pd-mapper: Add support for Camano
Message-ID: <njofoi5kfadenksoiz3bfov7qjsy42fsjmxsdywivtpneilpjc@oqbbersdvuef>
References: <20261214-sm7550-soc-id-v1-v2-0-05cf157bf454@inferno0230.in>
 <20261214-sm7550-soc-id-v1-v2-2-05cf157bf454@inferno0230.in>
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
In-Reply-To: <20261214-sm7550-soc-id-v1-v2-2-05cf157bf454@inferno0230.in>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0OSBTYWx0ZWRfXxXwoiJWkzG0D
 yHf5ye1xv3Azicz7f7fTFS3+ls2R+HVi0vEHzyzD1nml3uxRl6mblwm+fxXBkKhvVMeRC2KAh7e
 DwPhmAtkc4llsR4fXH/0r41T6iihR2TJaqPBRumLlnpegK5qvhtKzX1xqRQcerSJv9gl7O0AEbK
 YIREXkBY4WrjFWtw5rUG27o6fioOhX+sq7Nx0+29NmoRt1Gi2c53cWAOnekaXVzPK9dARbUG3Qi
 tRsXKlLef1A+xntnqFUrS0jIECHrZU+J4ovm3n7XhPLfcSU4JTxiDCELqAUQbYNMsMBJ9AEblD/
 4PKhVksSPB1Fphp17/m8US9LMnblp4ToMUwSydQA8NT3cY6+gxtjCqJC767w5B+leWZQ1fouL0a
 Qi3DFjDJTmDJ7LcYfrSCGp34R1FylUnxi9jhe83bNkC6P8zb/MZrWcQ/jHiIYRGMVebjbDRpaGf
 o2gL2KjwnSBG0ZhynrQ==
X-Authority-Analysis: v=2.4 cv=TdwDJhQh c=1 sm=1 tr=0 ts=6b213359 cx=c_pps
 a=JIY1xp/sjQ9K5JH4t62bdg==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=pcp_vEgg3rxU9ewbONEA:9 a=CjuIK1q_8ugA:10
 a=tNoRWFLymzeba-QzToBc:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0OSBTYWx0ZWRfXyJRBQJvnQ4jQ
 VLaCpw2Dsa+4aMOEHi0FthdjlKmZh8HVcL7DI20wcgG7w8ZV8VosksVpaitszeP5UmZ6YlYf8Kl
 rD1UU0fVAn31Pfitbk+iMW/+JvNTvnc=
X-Proofpoint-ORIG-GUID: UGELRlKiPdLkevSPxBZY4rHbn89IvgpF
X-Proofpoint-GUID: UGELRlKiPdLkevSPxBZY4rHbn89IvgpF
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 impostorscore=0 clxscore=1015 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150049

On 26-12-14 11:06:20, Aditya Choudhury wrote:
> Add support for the Qualcomm Camano SoC to the protection domain mapper.
> 
> It has the same exact protection domain configuration as SM8550 SoC,
> so reuse that.
> 
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
