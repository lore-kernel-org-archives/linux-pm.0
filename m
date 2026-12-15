Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797337980;
	b=JoBQzXb718b6PGIc0MHrQM0IAxzAw3Tvxd86+kwT+XhYx2szZxpmZ96LqbgJhsERh+1p
	 ihb4vZlcKJG4TkqWiKNQnQnm0nRkfGy9+LiUSjoTYZt/HPXZVGti5VUNynV7oUKDo1XpD
	 NrQ8q9F+LsBVSoKApMrXb0eorckc2Bb6jvm4PEF9n+spP4KcvBHwhEgoZ0Fqhgzth+VVD
	 AXdNxZg98M1Fnkr8ajmk7EeJ2i9Bw1C1F+J9/xZsqzG/HvUqePBki2SORqC1JIDyDXNm3
	 RI66C+JKpzNaAWiE7V+o1/Rs7l0655A5rmsnck/wQOW3jXIujUmqOvSI50dGn44g/2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797337980;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=+O8fHpVASKETdW7FIUqRngjLgFYD6K/LjrtATzwU24g=;
	b=JKGksRgN4OYv8qwFebCFUcqB7Y3x8I3rGUm5wbwov+V28o8XtCAESzlPIFH4yhl8Kok1
	 Cip2/DyqGRUYDK7aUoie5nS+3BYqzUUay8/yXHLUWyDHEuyAkN9FlGVb/NG2PpK2JVyIR
	 Nsc4/z+C7EMTpDwHYM4yLZzs3z7mCbOXBu5DeXg5FNS7ADzWvpNOj3thLrhhtTjKj2iLm
	 K0Hn6RcTattUXJrtrCQYTdhb9fCIA8MtbAObgrGPB7jzvy7eVRcT372w/eRQOa4+Hlkdc
	 LW17ekllrblWJNQKzT7gAipmmiEx1I5JxWdpYff0s5YD5bkLhuIIY305NrLE8EhcT/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="H23YTIR/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MQT3Q0Tq;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8D88606A32C
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 12:32:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8D88606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=H23YTIR/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MQT3Q0Tq
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFA6oHr144741
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 12:32:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=+O8fHpVASKETdW7FIUqRngjL
	gFYD6K/LjrtATzwU24g=; b=H23YTIR/AzLel2hHTrmIpVEs9HGo+FPlnJv5cWip
	mg5Xia53RBFGIR23sdYDzhGnATdZT/XB9ThQ/6w+tOTwX81ALtSjzrA0tWls7s7n
	gDArSF6JwlrguP8jY3bWzeI6WuYz8L0oNI/aT/IezKDcpe1LA11DatR0ZElOMk5D
	2q4WkWKejUfTz0nPIExw7CBglQsmAbW8zuJ89lzZaey0QhDxNQGEGUXueCv+eWlC
	CDB17qAzSsNTkXiMkS3GBF8axsbhau7ycapFcGKnXdlkCdow/FrBHwQwSsrODp14
	ImguY1q1XtbDPjE7uamZqVmHebvrkRv6CgKLSIU3Ewnspg==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjy2mhx11-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 12:32:58 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7cc36b97a77so95434137.0
        for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 04:32:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797337978; x=1797942778; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+O8fHpVASKETdW7FIUqRngjLgFYD6K/LjrtATzwU24g=;
        b=MQT3Q0TqGqypxYEdXjUWXyzHTjNp6mCveDgkMEpjI7vMWzY7xrO2yss+nX/yshviMe
         RrnMRc8oTtAlKfOFm2vAd2lM4Q6D2Czcz/4tSFsvhYi7NLSaM8GWKjluOo16JJIWCZVN
         /flif5UvGw7lrb8YPLq7Wrj8kPLoC7s5TEpnzTryyrp6LkQyKbYBEzYng2omW77uK7sF
         kJul2+tyHTpZN3Mr9n+pFHN4VJSs5Fg+nP2+ZAYqTFfW/J7XiKmOmtjm65ODrpW3IU1r
         Qs/CkB8IQS1jSDmn+gq2KSixNvxrW6J9+UuUG3mtr5QnCRsO9oLZ590m+ozSiyUpQ3w2
         8PHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797337978; x=1797942778;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+O8fHpVASKETdW7FIUqRngjLgFYD6K/LjrtATzwU24g=;
        b=Q+4D/9h8eqooYI9rPsFLBd48QpmsuQbQ7yAiI6029MQ4+rV+60SIR3OnTbIox90rPt
         BjhwLhqilKHC7q13ssfWOsOqAG0WNNVXW+gahq4g3wwC9C4bBw6O/+irHN/iuzuMTCMi
         NMcEdvvi/I9It/OqjB9n7hTIuM2qlGpX1490c+jpQTyF2vUk5VvSHUwO0eRkV6kCa4Wk
         ww1+EbOtopmXuM27p9TFAIYWTS7wwtexUf94W7+W1BLc/my6sd5Z0L5uEO+2S4thBZD7
         bBk9NxlB0r+EvBoUNdVaZAEguPY3iw/CWapI11h6HWGc274k9attynXEiIpcR6foFDBk
         bvhQ==
X-Forwarded-Encrypted: i=1; AL+hErGuetKXQL9EbRyHnyq9Pb149c+PEg9WkrSHnY3TJoNv75qTkweQtVYrVdd7KtkgBmWwXxlT2/wxtQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGIMtNNggcnCBIxoW1wb9xOS5Y30BeDqNkPpWSlPaVGgW3hlvgC
	yERgqkVojlgmB7/Dc9WAnC4qzQD0IrJBM6bAcKXr4mDr3I9YFbHrG/pttLko1OEzR/telGwAWsX
	408au7ZgU8+zdIUUfJ6iuXO4lpwYwtHRHKdJEnkqgxmyBBKjI/LCE8nLXEJYGGg==
X-Gm-Gg: AZFdTZf5DtFGUNxg5uoK3TFz464IcPYOyUlT+7mtRDgPQev93WganEsnVaISrwDwviQ
	lkEYLpP7j4ccqr5f5B1406eBCwSo9PwvG9WD88WOW0CMA2v8zhSMls9DbChDOlyVrFbVUTSzvOf
	QphGsrE/ts4088o/SY4qav1gjLxtKQpLCjPXRel95GHAf13M6ICoHfiYwYp4aVAqABa9Ysj+1s1
	wm8c/Rnp7jFiPYGMGf2YPIFysTRJoPuhM8IciU/jXb+vjh+Lq6T1zyI9OWL+z4ktS3WtCrLIbhn
	bCf5ZxXqh0o84FimARefyU5wjfiIF7l98V0SWBFQU2f4xSn16DJKsFX9Gil9UOsj5enUG7FYu5j
	TJZ9kMsLl6U1gQ1PADqFe61k2Teng+CQdGH8L8IbvVnC7pOW5IHQitqN3ZN1XgHpgfQWdtdegJA
	==
X-Received: by 2002:a05:6102:578c:b0:7cc:95ed:3147 with SMTP id ada2fe7eead31-7db8e181b37mr4454355137.34.1797337977790;
        Tue, 15 Dec 2026 04:32:57 -0800 (PST)
X-Received: by 2002:a05:6102:578c:b0:7cc:95ed:3147 with SMTP id ada2fe7eead31-7db8e181b37mr4454323137.34.1797337977181;
        Tue, 15 Dec 2026 04:32:57 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e8f5815sm3299426f8f.24.2026.12.15.04.32.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:32:56 -0800 (PST)
Date: Tue, 15 Dec 2026 14:32:54 +0200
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
Subject: Re: [PATCH v2 01/22] soc: qcom: socinfo: Add SoC ID for SM7550
Message-ID: <gknv6okhmi5cxkaghinwfzbqhhp3q4zob6vxjskm23c2qgutpl@3d3zn5uksqau>
References: <20261214-sm7550-soc-id-v1-v2-0-05cf157bf454@inferno0230.in>
 <20261214-sm7550-soc-id-v1-v2-1-05cf157bf454@inferno0230.in>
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
In-Reply-To: <20261214-sm7550-soc-id-v1-v2-1-05cf157bf454@inferno0230.in>
X-Proofpoint-GUID: RhuOL1jrGumaH2hm-DK6PHcD_n12WQfB
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0OSBTYWx0ZWRfX0udT3AKpXkQX
 XhcMn6i3KY+E98h2K/JA6uNoXx80htmMZOQF9ZH8V9yE/8OYJnVsI/Z844rl4r7NEKjHJ0y6Uvp
 L5NOEYoIuJc6hTWTeeIkyrL6VMg03u81ZlQ3n+k3e7z09NJeCFS3lQp7Bp6XP1NyLfSuQimKV/e
 OVeL1QU1B8vgIVNV8tNJh1DHbljBf4gEtTZv1DR7tGree0hsFXX+llgQSrsaYVzWSpih+b9gSwV
 x5s/Jnco/SnhuFI/tNMAxDBdwGrS/nFSazIzz8D7AadjLIYJ5EFNyhCB3i+7zwA/7KzfKXdNZOe
 5gB+YBHlFvQWKGaEUwlrOL0vXnICWhvNw73tMYcHXvugNVF6/BBEJgbGTDu1P1ZQ5v5FTzZU0Lw
 Z9H+4paKgOL6feXdE59LgNFqhbQudEJQoh1qJgmRjD/1vgO3qHeRFsZtm4nsN0nIaz7imgnmzkp
 XEClcR//TvP6TkjFwVw==
X-Proofpoint-ORIG-GUID: RhuOL1jrGumaH2hm-DK6PHcD_n12WQfB
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0OSBTYWx0ZWRfX4TnCrJLDyEGR
 Cj3R6vRhG3y33xFQoHw0wRemc1O1761z6+8+EWP0KJUNXOk2FXR9LU7VqzOI1g4L7bACLIggUDu
 HySVQU7eHmz8P9vfxmpqglHKzHBbOKI=
X-Authority-Analysis: v=2.4 cv=BZlNQbt2 c=1 sm=1 tr=0 ts=6b21337a cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=e_63XvbMukAsnnsCD6UA:9 a=CjuIK1q_8ugA:10
 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 clxscore=1015 adultscore=0 spamscore=0
 suspectscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150049

On 26-12-14 11:06:19, Aditya Choudhury wrote:
> Add SoC ID for Qualcomm SM7550 which represents the Camano platform.
> 
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
