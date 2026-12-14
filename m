Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239349;
	b=eAwuYRa2JkY6rwiXd7F6WPvCcNWRB95ls133vtvdOp+h2B0l+mUIvtk873CcZs3Oijud
	 aD61H9T/o4RjAnlXAZWxYbSA9j39sUaRCcmn+IzYOb9EsfS/5x+ul9RSt5TasAsNgyJvr
	 Q8uoddVfrWo2/tsaImWpu1SEJEtkHhzbZKFHlNBFVmD46aVStLT8u4CtWHA+uMSRBht7x
	 fL/yVlWKCFmHDXplH+0eDuURjJFN8aoqvojh+ODT/8/dc506aOzbE0OCJeSBEobpyKdnm
	 6GhLoOlMAHSL5A/dXLEOXpGxne8Vshtg23O9Csu0o0KZHC/QlVmUBYJpSHxPgax2Pcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239349;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=RxvGEyjPvtT1v/7lTD18xBA5IMpareHMW/K/b7Xu1l4=;
	b=3GF9hor+I9ijhoGh3l5brm04CBaYjAQkTS1EwfKBN6QzMOCPYBk39D8xffzAhU4lUWeU
	 D2snHYNe/PTIfZ2rXtTXhY5Wf5kLbP2+TzRgLYKHxfZuB4vbb1rrT7yIS4huF5zNWlGnw
	 lMKIy/uHyQvvZOc4yuXtmDee/AWuP2HhKPwIfpMuGJaWqv9oV7q/g8AavTMCJzn1Sp9d2
	 6y8Y0XjRQH0O2PG8egoKpj8V365lLXlRDH5gcERcMP5oJEjlecgKpkJSQtvB9FMLUsqIG
	 41mFMBsIdeAU/tHkZh4FxlFKrgvY1e2GqT8nZUR9nXJgJZrVH6PMpm8R32WTq03xFpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fhVCAmbN;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XefGaIrz;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7BFF606F0CF
	for <linux-pm@vger.kernel.org>; Mon, 14 Dec 2026 09:09:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7BFF606F0CF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fhVCAmbN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XefGaIrz
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE7VAgv115328
	for <linux-pm@vger.kernel.org>; Mon, 14 Dec 2026 09:09:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	RxvGEyjPvtT1v/7lTD18xBA5IMpareHMW/K/b7Xu1l4=; b=fhVCAmbNDxrH/mZw
	qHuKpKGTkn8+/cgYR4tMhaohTcbB6QzvZwWMbckbv1VPgwf7TOJ3oJO+JdM93bhg
	2Z8gd8TTZ45zmuQtSkePP+EXw+riCLP3Fus5wVfCzmel4KHal98yGvLEE8hVb7Zf
	AD6/mSKHnLBbzsnF7AICc0r2WKR6SaoDA95uD7Cjg0tKFkkUZ2YDhHLd8GvL5LLi
	Xkkc07OXEnE6EE5CwDL93tkaSEtvXYvECrAk1AcxWdYePXAk1EkbLbqRt+eCFy1Y
	Ykv0DyPNghFC08Sc/g2Yv9SmyWiCwlSbyZVsu2jppmI6AJzVikM0kO0YBoA52thR
	CngEww==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jj5vshe8h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Mon, 14 Dec 2026 09:09:07 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-ce1ba3fb3d7so525847a12.0
        for <linux-pm@vger.kernel.org>; Mon, 14 Dec 2026 01:09:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797239346; x=1797844146; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RxvGEyjPvtT1v/7lTD18xBA5IMpareHMW/K/b7Xu1l4=;
        b=XefGaIrzSyKJKtN1hbo5OyyhuVww81lDK1zp9/VAmlcr9nuIP3xl2NNyaToCtv+8I3
         3nP1HIYFBZmDfzWEbSz3kMA8saELmJOVDfPYDqPluHpJajqSUOZ0qM4N2XZ270eDUukP
         5QaqatTF+GPRVcW8OLIHq/g9sIYHI1OYYyGTjpMiyqWo80L1tgSObhfq6hLkDZmW8VZP
         uiEIFQ1RSv0uTmwFB9KBkDExguD0QGmv5JM0buJB/xSbhIYm7VShnunsVNI97p7mYm6/
         BNo60edpeILSdsd6GUuGYjPROshkYzyo94tT9VpnyA4u1Lar7u0dMWDCTM0WAfrVDY1N
         /Tgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797239346; x=1797844146;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RxvGEyjPvtT1v/7lTD18xBA5IMpareHMW/K/b7Xu1l4=;
        b=IyDzXj7x/nhpHBq8ARzJ+ZdzsKS/BBZQcptcQZa61Ud1NxpR+gz01T7y+6nAVLG7PW
         LutULB2jHbRENUjq4JmTeykixvkmHeUxIRCQEbcndz/nck+rVgtWNnDQaoocjLI7Tzgp
         qIWEuLXurbzZoj5D1vppOnrFukoeLIjJSrqn/0L0V24Qkolpy+L1Rmv7wpgH0s0AbcZv
         hAfhT9tIgIZ/ELYCxth+6U7gQC87Mh7NGYggrdqQeCrxFuEnmqSDIeInCUgjGKoNsH/g
         qVg9cwLG8guWmclA71lm4g5Dvq5ejNyJglGta+333lw0DGOJKp5KkNZJ7zaghVoAFetQ
         6wqw==
X-Forwarded-Encrypted: i=1; AL+hErHiszDvxXROIQsRincUJOsrrYq2hIE3T4qXKASxpmmlmit9c42s5oSvzAikdFsxk/6Rcu11+4AmDQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFgNvC90cn3REFv+tVktz2Gug4S9IDOxVnjOs2lwHfGjOIOECjZ
	EAP6RaIK+iPzyMKPIg59fHO3WWa/8+zJG1h59G0pIMuAeWin62r9TpQomyHTixywvBSuif5lhxI
	IqeX9DvFrL7VCVZyrqi6xTWgn8FL7mqoD/BzqxS/ayn9AZCWh46g3d86wW9cAuw==
X-Gm-Gg: AZFdTZf6PFsdl81LVm7417VxXEcErzY+x5y5P7KWyb6fAixbfhYtFq3ZnLDOXg71e/0
	Lmi7Opbi1UV9HeDDFJHpMGj6t3RljzPtKp8mV4KvMdb9i2UCgtnAL5irxG6ZEGDuOfhUvIsEuGl
	it0c1CC3oUC64tvlL4a89We9gtq36Z2f16YXrSb3IUwykRDA1CumEt6/AFggpUenNVlZFAagHH0
	xEPVU0+nPwSkOaSeIYwEK+XFBragVpizRc5x89tbrPNfzXOY6/gLEQVIYxVCBIJH1PIFrnMJpJZ
	CSb8oksc4dDoCiDwuy+pflYxaZhmsgp39OlKWC2VdoMaRQuNqnHuyMgzYAPi0qP5YNbKP3zcheI
	noQSfoI7vBI2rYbXN5a0sOcorz/2LETs3ZM3CwjlyTIJEpk91mcScILhbSvWiDsEZux3G+eJCBF
	FpJXomul0b6qKTdIJ4hXp1PNOixSMo3z/lvIJWAIJuGAKKbyCL/bpUOOR1yznV3HtiRQ==
X-Received: by 2002:a17:903:32c9:b0:2f0:b599:8c98 with SMTP id d9443c01a7336-2f4a92dae09mr43055735ad.42.1797239346430;
        Mon, 14 Dec 2026 01:09:06 -0800 (PST)
X-Received: by 2002:a17:903:32c9:b0:2f0:b599:8c98 with SMTP id d9443c01a7336-2f4a92dae09mr43055565ad.42.1797239345971;
        Mon, 14 Dec 2026 01:09:05 -0800 (PST)
Received: from [10.79.117.95] (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3b9d22fsm36586255ad.67.2026.12.14.01.09.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 01:09:05 -0800 (PST)
Message-ID: <5399f875-287a-4562-8cbb-6c1856315f27@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 14:39:01 +0530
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
Subject: Re: [PATCH v2] dt-bindings: interconnect: qcom,bwmon: document the
 Seca CPU BWMON
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzk@kernel.org>,
        Georgi Djakov <djakov@kernel.org>, Rob Herring <robh@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        devicetree@vger.kernel.org
References: <20261214-seca-bwmon-v2-1-ca0ee4ee690c@oss.qualcomm.com>
Content-Language: en-US
From: Pankaj Patil <pankaj.patil@oss.qualcomm.com>
In-Reply-To: <20261214-seca-bwmon-v2-1-ca0ee4ee690c@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAzNiBTYWx0ZWRfXw0OOtykLY4NA
 wFNg9Gj0Gznu+Up5zzJG3YYj4eY6KkJdGniPOkQqeDpCQ7PuSp6UpPnh/oWuZURgZ1SWgPuMLEJ
 Lji/ShrZJ2gq7euBBoDnNwYeSCkCFds=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAzNiBTYWx0ZWRfX/GrQwqpb6B2g
 kKWWCyiyO6DNypB1DountvRkYTqaoFTo5neuA7X4U0i1eBft2gHKe2T3aeaPyn22yN8rNvUikbF
 x/sU/rFkmBE1R+kfF7G/q6tOiJIeFQaGBkumSk5ii6q65ll7NKOnIfvMc/MPgvy8zii6ayjUjSG
 34Vu7LJYjo2dCL95ujv7wrUbrXZLqqMF0yRPAAAwbUCLCxmXHalHmAgf2lLKyScnYFOGjXUO2S8
 ffDRavDNPc1IEULrgB6njlBDeEi0RQUptAm1kocjpW5o2tJSAWpLwXmN2H6ny3SmUELQfwXBHri
 rqje40VITKzYYZk3Ram3Zw2i/Mdbl5An5/TyDCd2U/xcYQFNE7vxQXGdMMFqg1b51PFDKNnyooo
 rQtQRXDnERQ6TZdNobBHQJY1aRCc+NJTnO+CGfN2Osn5vEBLETV19DPcz443bFnkwjOfDJuzwjI
 HTAa/R9txk6u1MP/kmw==
X-Authority-Analysis: v=2.4 cv=CI2/zhrD c=1 sm=1 tr=0 ts=6b1fb233 cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=7v0wRLa3ajwo43ibRJ0A:9 a=QEXdDO2ut3YA:10
 a=3WC7DwWrALyhR5TkjVHa:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-ORIG-GUID: vn6tcS1m8FF6swVyJ_v29oR85IqKaghI
X-Proofpoint-GUID: vn6tcS1m8FF6swVyJ_v29oR85IqKaghI
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 spamscore=0 clxscore=1015 malwarescore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140036

On 12/14/2026 2:37 PM, Bartosz Golaszewski wrote:
> Document the CPU bandwidth monitors on the Qualcomm Seca platform.
> 
> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> ---
> Changes in v2:
> - Put the new compatible in correct alphabetical order
> - Link to v1: https://patch.msgid.link/20261211-seca-bwmon-v1-1-e9e55c837148@oss.qualcomm.com
> ---
>  Documentation/devicetree/bindings/interconnect/qcom,msm8998-bwmon.yaml | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/Documentation/devicetree/bindings/interconnect/qcom,msm8998-bwmon.yaml b/Documentation/devicetree/bindings/interconnect/qcom,msm8998-bwmon.yaml
> index 0f7f512fd66debeff999daae9ae20af571c24e5d..49edaedb5720bfea0364f1c5de90f00fea8e0727 100644
> --- a/Documentation/devicetree/bindings/interconnect/qcom,msm8998-bwmon.yaml
> +++ b/Documentation/devicetree/bindings/interconnect/qcom,msm8998-bwmon.yaml
> @@ -39,6 +39,7 @@ properties:
>                - qcom,sc7280-cpu-bwmon
>                - qcom,sc8280xp-cpu-bwmon
>                - qcom,sdm845-cpu-bwmon
> +              - qcom,seca-cpu-bwmon
>                - qcom,sm6115-cpu-bwmon
>                - qcom,sm6350-llcc-bwmon
>                - qcom,sm8250-cpu-bwmon
> 
> ---
> base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
> change-id: 20261211-seca-bwmon-6b5584fc3065
> 
> Best regards,

Reviewed-by: Pankaj Patil <pankaj.patil@oss.qualcomm.com>
