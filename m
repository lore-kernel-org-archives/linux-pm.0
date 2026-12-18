Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797590258;
	b=XY/3ko+pC5vby1LId+1dfkQMXmDWTxrwla/6RNyBfm5g2EG3NWMhsV3mR9//cdY2LdIY
	 8aL68/0ZS1YblXcYyeHXru0UxrmJnHr3uTufqNHm+LsdVsP9yDQUb1CXK9iqYvvH5z+Di
	 2C9SoCfMkCF3hsOrLPssQdfjQjHqOvhNPwc8ZgXlySLVeP7mAuGqZZdXX4WtJXuuFw14u
	 FOcafzVe6h0FVGQcdgdqo+mWhaUoPLIb55rTNl+Y0nToPxkMQluc98d0EY6Pxx9tAl8oS
	 AVDa9zPGU8ShPWJl2OvMhVgqOl0gI3omoPMzIhwIXEnwdYs7BgVpbFZHF56LXDJ8xnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797590258;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=soFXvMsqJSfQshWMJ3itZrb7BCzesD+QBUxKlHIY04s=;
	b=l7vJLsTKTQGGDRyXQoCeYx5S2vH7Yj+NcZJZWRYN7yTkq/9g+Ox5+NSr1CJeR0D3LxyA
	 vFNUzMWBYO/FadTk0PNKb7LPkKhuZQFeplPZtohmJiRMgUXnVqMUO7UstL2E6VHKiNwh0
	 5WztKhR4jith69ivrruS8mxIkXdIJgDjgbbeSODQ7Wik4LD7WsxI4mxENwgte5I3lRyIW
	 Is11O/h7507KGAlRIjbiUWXk/MGYul+JuiBH50Pwi5SZiMzR7IjOgHO/rxi2Zxg0I8wzE
	 IxcVCH0I6t0gxVDbf4Y0vOzaV12idSjN50jOiyVHY8lQHR3hSLBR9xugonnevsYsBEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SU2pMz7q;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Vl0wUvjH;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80BFF606A32F
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 10:37:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80BFF606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SU2pMz7q;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Vl0wUvjH
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QRTL926045
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 10:37:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	soFXvMsqJSfQshWMJ3itZrb7BCzesD+QBUxKlHIY04s=; b=SU2pMz7qEZoMMWEZ
	bOtba31LuEERgSlAfQliq8HnwAcGyRtOYXzo8cGcIxdIxaU0to6k3GBnIJimVxd0
	jBb/JtwC52cflP5/EeXBTOnBXWzMXlSWv1XbNQWSufOHilErLWvDdsGl3omMcCYI
	3/n585vGm1zoeOcm8bSoKracvQzD/GJPJk8KIA0qPUuga7KMKtbp65Ren0+mxyfd
	J+u6qq4iC5d9c98FuadNL2ZyCHLhsy8kLQgG1HvzDTSD8eAi+7oHQRsi/otC6HLA
	5QsqA6hWYRCJdr9V5jr17l9lgdRK4iOequyYrMo0Ov3YbgIjg+7dmYN4tEEW9GBF
	rpKPew==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp5hu68b-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 10:37:36 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94cb06009daso31454385a.1
        for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 02:37:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797590256; x=1798195056; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=soFXvMsqJSfQshWMJ3itZrb7BCzesD+QBUxKlHIY04s=;
        b=Vl0wUvjHfINEORCJMiOPpus6G2K61yNnAtaaNSx8ocvYTHMIty6gEr7PcM/RU10LFX
         EQLHHL1/RyGRNQay4g+X4skSWjUaF71fAK1u0O6JUkqTjuZ29sBlsPKBbd6Ra/gD2XfP
         BC3ghb0mcY4NPa6sbO+6+n8L57GFdDTDwIaLSpPrU5vxjvY/yLJgUnR9zcpPgyJ9tDiZ
         lgtCFriT29TTWcnMAtM8mONfN612uXQy9Qai5bl7dYqXcDquoiNAlHZA+vJdOYOTcwHr
         HybP6q+i07xFNSG6o944o9LU4EUZo8sGLw2jKW0++pAuVFk5X46GYKxDKILwk8sTjjdV
         FkCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797590256; x=1798195056;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=soFXvMsqJSfQshWMJ3itZrb7BCzesD+QBUxKlHIY04s=;
        b=IKjxvyt0K10pdQsWXiBy4woOUQVB3kViI6tNp7O9wry22bFRb14GllC5BTv0voanG7
         ymjd5WTNbbxMcCZKZrVutm7e993iojGIJDn4rv+0YELGsB7C5q2Qh2YibHqLwVw/KRS7
         YTFXXlceUu0/Fs/Vn9bHB8zgiTZGYWbK0N7FaO+Ip4jGKwbBReg6F1wnWRRYkVvxeGcM
         nttgA1lvixND9lSPFTUjvO7RMU1YTvcxLA2Jvl/E0zvDgOATpK7z2RnYLI8mZgytoeSx
         1y47wRZ+D6+6ILTDvlxct22jEAsRmpSUk2eaqPQ+ynSDvu/TaP7HGkO0UwbA5twaIt89
         Nekg==
X-Forwarded-Encrypted: i=1; AL+hErErCUtWN3/KKLNAK5OgGQG1dHW0FwCRLEfcR7JObr0ZU8gDv1XlCQH3O6qMI2Ey4dc39Kmsgnyhyg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGlfG27boR750pXOnXicz123LqSS35je2UfOi0nMRL8wjPqHTw6
	JkPG/e9kopHPIVAFFR37pML50x1rGoMXljLbD17lTRJkkpkgDahepxmfke8OpZsp83oCev4xvcB
	AlQpwD666qpOKr1GjU+G2iIgjN/x7YuQZtW180LEb7NZ3i2bMXUDHSLQTcfrsxw==
X-Gm-Gg: AZFdTZf5DHoHHlLy432z9XT5oYsLgZJuYOn7TCKTvG6SmHx2p4C6scf/H/hvnFM9wCZ
	gFbH9oiSdSvXpAlB9QfcTvO/QEHzG11IWTtrPoGcIdOHYvgPP2muuoH0Tw8oJ4TapsgpIEphtu5
	E4HrmfK3+lvi0Bw/DIwz3Omy4hftymAelCXJpIfwmjUCQB6D8GgVhtSyT/dJeJPIy8pHnXjaDYl
	H7yJy0wvOzs+fWw/5gwpRsJKkm42zGK9ZcAWMW+HGcYSGyt9Cm9zXAxM8wfw8ZnnYsA8kZtXiA/
	3J3nnua3c0wPRwAUNXW87B2Nnc4dbX9KK+l0wcFwJ5X2IwSB/g6XDXXlyXKLEoXDLyOCjr/sPYc
	ICICjYgNftXGM6noT5N3kKTz5qufScbH/0h7yTlplqpE2xUmXs59F84JW5nuQIrur79C7nGCGC2
	ypjSlsdQ==
X-Received: by 2002:a05:620a:170d:b0:94c:9538:2f0d with SMTP id af79cd13be357-94f12f86843mr1110667585a.4.1797590255741;
        Fri, 18 Dec 2026 02:37:35 -0800 (PST)
X-Received: by 2002:a05:620a:170d:b0:94c:9538:2f0d with SMTP id af79cd13be357-94f12f86843mr1110664285a.4.1797590255259;
        Fri, 18 Dec 2026 02:37:35 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6cb4305f290sm1553922a12.28.2026.12.18.02.37.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 02:37:34 -0800 (PST)
Message-ID: <b12e6efb-2e47-4e7a-8449-5042e2f7d462@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 11:37:31 +0100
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
Subject: Re: [PATCH v2 1/2] pmdomain: core: Add devm_pm_genpd_init()
To: Jesse Casco <jesse.casco@gmail.com>, Ulf Hansson <ulfh@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: Abel Vesa <abelvesa@kernel.org>, "Rafael J . Wysocki"
 <rafael@kernel.org>,
        Herman van Hazendonk <github.com@herrie.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        linux-pm@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261217204223.54227-1-jesse.casco@gmail.com>
 <20261217204223.54227-2-jesse.casco@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261217204223.54227-2-jesse.casco@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=L/2I0OT8 c=1 sm=1 tr=0 ts=6b250cf0 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=6_NylIQNqh7gXqHMozwA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: UwQ6cKdgm91PYVXCknNgBDrIeCOy2QnO
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MiBTYWx0ZWRfX/WmkM1tLoiMu
 Jgke6JS8tc0w3LLlbO0xNbSi2JZt8mrC8rjWnme1mZnWhtjLt1skxTUtN9PcmMwN4Kr5zXLnFl3
 2Qc6OaQLRSJtDEDzi8Py2lR1fSxv4Mo1NBo706b8hO1PJlKXgX4suGYi+OKgYbyVxrpxBFtKM10
 VkuD61LO64lTQ5N0KB+Dh4VlsjxAgyQgs0MYORMt9KqHRIuPmyv4H1x925KER+l5solZz6WFa7P
 tansGZoFr68zQej40oZXXNTpFPqs81B6c2m69P9FZZhrwDtTOEdat0yq7Bq1MZEmY7NX09J8Ptr
 IDHlaeHyiWFiZZ3GiyJJg002v8D2YEy4SCsq2PUHksgtJG5LCEZb4vOaR59/5a+L4syD4ZKEhr5
 16lxNeBBuF/6mYM7+Ku6jsjzEo7txo2JWbxRzlUtfFzGaUxg0iWPAhHQGcdGDtKBZkIwWsH6WUp
 W7WrOg0LDyvS/324NpQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MiBTYWx0ZWRfX+BpgDPFuTW0V
 6oiJbdVpbQKqmP8mlq5EOb5z2YGJfL1/r7E5DEqU4JqJdaur2TcE7MDkRmIrWmsU2umTPgOh19u
 ej/4qxeB2kYE+wRbxLuql9tIVGzapIQ=
X-Proofpoint-GUID: UwQ6cKdgm91PYVXCknNgBDrIeCOy2QnO
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 suspectscore=0 malwarescore=0 lowpriorityscore=0 adultscore=0
 clxscore=1015 bulkscore=0 priorityscore=1501 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180042

On 12/17/26 9:42 PM, Jesse Casco wrote:
> Drivers that register several PM domains have to call pm_genpd_remove() on
> each of them when probe fails, and again on unbind. Add a resource-managed
> variant of pm_genpd_init() to take care of both.
> 
> Suggested-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> Assisted-by: Claude:claude-opus-5-5

Note: this tag has been deprecated for a while

> Signed-off-by: Jesse Casco <jesse.casco@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
