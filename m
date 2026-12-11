Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997992;
	b=h8ivZZEq1f2zygM/EzcljqSsB6NzeMZVqkNd7cJMw9c7c7PAyi1O/1hq0hJBrxUBdYFe
	 ZSxdXuloln/MB8SRmyCiRQNtZYfCzAhZbY5oRoZSFeN/ExnZ8pgMz59Sk/sNqI9I3WbLx
	 hFu6gaQvCtCyh3PCI4YfAUw2l2AaGRVxTurileyL5SxUuLSo4FYLLR8LOzGGCcsYfhsmw
	 7IkozQJilKASdOmIHBdposiATSk0jAoP9jbUzKucX0dfpDXtkKjUW8mn55Liox2NJRS2P
	 zRkKDDlEg2iKIq5sJy1GYBiPmgpRUYVMnQvfURKawn71EUYfTPQr4TI2LzHeoek9XCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997992;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=NydUmxBClrjesmvY1fZt3nk6hzQflPvA8XCdGfVVBTA=;
	b=FSuWSb5h/YAmxOFM2qtL/bZadYNOiERTBmzO/Kw5o/27yIx09Xt+Bn32nbw+reE9/6xe
	 QzmVbmjzYFFuDH2zkB0sNXBwJVu0QDbloP92WGEhB1auQjX8h1I3KJy1m/yYAJwVFyeZE
	 4nhn+UhEeJVkoai57H/rNGWYHvpNfeAfLDlKy1uPb0lFglHOFFRMfnXcQ3e/0j54lMK9T
	 jnhJcrMTPnzgzu2Ul5qQZpL+UP8hZF44TfVdasKo0oHaF0QEQ4HR7dIYkFBJPpnmyvMIr
	 P5Y2cWWhWs+zwHdNlw+BiHsNpK55GD7iD0bEBt8RiBuFsNBEeOi32prQwWtN2/vr0PQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XOE43qOW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=D3aEyhgT;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECDA3606A681
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 14:06:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECDA3606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XOE43qOW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=D3aEyhgT
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pVw73513019
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 14:06:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	NydUmxBClrjesmvY1fZt3nk6hzQflPvA8XCdGfVVBTA=; b=XOE43qOWSY2260nH
	nvF+P8U0oSDIzlNeJ8DKHb2OyeOHzA56AqnU68r3GToYriw4EXs4cKHNb20Z5KqY
	JFrrfOaG8OH5qXwMcZDl4WBbsHHN0dj2xe8/fSfFyZ//Lq967yu+n02hQUaH9LDp
	ANTcnlNCiZ4kouF1uIRxpUo43pUxZZ11j+DHSTpCaJDkIe8PfJ7WMXT15O9P0hPh
	nVKlLsmVbPwFe8shBG5rmMLq0/D5UiirqKz5yITmvZfrPL0iFwV+j0syqluc1VKV
	AGjQj6Zj/JccJAkC6StAZQV6kqq1OHk1JEN+EwYiaYuFc4e1KQk2Au0rFSB6LXyM
	0R/GJQ==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg2hdbhq3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 14:06:21 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b85f5db031so807147a91.3
        for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 06:06:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796997980; x=1797602780; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NydUmxBClrjesmvY1fZt3nk6hzQflPvA8XCdGfVVBTA=;
        b=D3aEyhgTpnsVzU/afSSFDFga/GlMErHxSPITs2deBnyAoaR3f8IpE3pfkiv/E4stj2
         faogCbceplzHTW5Y/CGHSljiFxqTA2UjPNfTfsibEMyq31rOoqmVHxIVPI4MkSWO7WU9
         CV6MU+52VqcaCgqnBVkMBgKieZrg4T+vIkN2QC8e2YpOUaqd0z992jTy3SqA6BDWeSj2
         lhjXFHHGeBre98pAe7jZPGs7HeaaTjPdnaqHVuCx1h4863zdESakW9CJVBfou2BRKl3Q
         W73Wty2uE5pZUHCV0x2uT37IyBOFQSKbjnVsTQc9HQ2dYMlwM8sCR5B3SEw7RFoohIYf
         avtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796997980; x=1797602780;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NydUmxBClrjesmvY1fZt3nk6hzQflPvA8XCdGfVVBTA=;
        b=iVVmpDzuepMQFpIRaubySIPTJM1AmOhujGVlYDAwkgOsVZ7DJ9BuwiR8m5lXSA7pFK
         fm7uaeOFJRlnn5AyidMu3T6rcosPJhdPTnOcV6+vskPiDwLUcu0Rfw4gMi/q4We4K/kg
         GcP3V+ay7oxYxKI8mmndrIHrVBr8Zs2vH0Ztp1DEWLCRcKWMQOLenzxbjeaIywaIYcqi
         2bvxtzpR8B9AqZikN7b66YZLyfOa7npPcAmWc6nxQbH6y6SnUgmHA0MfndD9LV2y3Ehv
         /ILyBJX3PZ0JQZ3+iadKEPgpkfc2oFUV5/AwRFyY4f8ZnAu19FEcKSVyGJ26w6Z7NCCF
         tPTA==
X-Forwarded-Encrypted: i=1; AL+hErGj+UsdF+nnUJqeN879acg2gycCzvUOt4Z44qK7rmsgblLuA0OEcgeABBRsVhmIjyPEyAuwLwGDeQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFZKLl3vSYdM+LdjiLYyCmcCnzbF7EG7iQ95/xRrR7X2OR9MLDp
	dUWaJ7RZJqJzphM9tK6oWnKsVmBdMN3eUL2/Tdgcj2PREFtIIe+RQWD+WZHStlCTPWYOiYg9DyB
	C9zaKU11eIFVvkHnwSfj49R/7pUlKvFoH+ypV3rVqaqFOfbxM1KfP+kst3QDDsA==
X-Gm-Gg: AZFdTZcq81eanmtXFXYXu+R302xxWsmI9OuYHGLfott/Pt2t9RLEcdPp7ZbZ6erZ5md
	DMtoK9GQ+4UTYBcP99mEf+syD0oMyasJ10O7cbh2aquHzHCYxuInQsv1tQublaNDH6CQ+Hu976D
	cxQZW0Ajr/qbU1sCWSbPTgzn1dKHnUORfMWI4oFRbAVxPEI/C5eaV4zFPkP/stIFV8nm30Hj6o6
	g0qLuSqlJB2uvQXiB3CSts3FuTXd2OouWyUedzVc+UOQNom/hiWAFHu+EODqtQrv9YCZPnVudsI
	IWFyA2ovX5/8JVFnG6IffhFkJTmQP33POkEeutDHFuzAnaxwkoEvhnx9YMlXwLnfQ9+tHKtHaTE
	Hzuj5o7ECeX9xC/065dbuRtATtroX9Tv1p2aJrbEzmF9tIDEPfaG9XQMYRss87AsATtbg9B42EV
	V2L/Q5tyk=
X-Received: by 2002:a17:90b:1dc6:b0:3ac:9d26:5532 with SMTP id 98e67ed59e1d1-3b8ba1c35dbmr2268441a91.3.1796997980236;
        Fri, 11 Dec 2026 06:06:20 -0800 (PST)
X-Received: by 2002:a17:90b:1dc6:b0:3ac:9d26:5532 with SMTP id 98e67ed59e1d1-3b8ba1c35dbmr2268301a91.3.1796997977590;
        Fri, 11 Dec 2026 06:06:17 -0800 (PST)
Received: from [10.92.195.53] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf339f31sm3974413a91.1.2026.12.11.06.06.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 06:06:17 -0800 (PST)
Message-ID: <b8e7b590-1a9e-4f50-84f3-62565b7d3af0@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 19:36:12 +0530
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
Subject: Re: [PATCH v4 2/3] powercap: qcom: Add SPEL powercap driver
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org
References: <20261206-qcom_spel_driver_upstream-v4-0-168697736e95@oss.qualcomm.com>
 <20261206-qcom_spel_driver_upstream-v4-2-168697736e95@oss.qualcomm.com>
 <affd5f0a-bac8-43dc-b2cf-a645aa606552@oss.qualcomm.com>
Content-Language: en-US
From: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
In-Reply-To: <affd5f0a-bac8-43dc-b2cf-a645aa606552@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 0lLZYTuXeMMDMIa7orwwv05gXoHnNInF
X-Authority-Analysis: v=2.4 cv=RYUFmFtv c=1 sm=1 tr=0 ts=6b1c035d cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=4ySCbDD2GaTZIS15sFEA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-ORIG-GUID: 0lLZYTuXeMMDMIa7orwwv05gXoHnNInF
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1NiBTYWx0ZWRfX7pX0Fis0m/Fo
 /pzMAMxhjpFpwdldekg5AKvbQTNJR/iFxEKYsox7Oii6yKu77Wzn3zdsQyfrqn8uLpkOn11+6K8
 QoJwkgX3sqoSJT/R4Xo2Afvndd+3H7OCByEvVeeKlqMcPtFsrtuEjw+r17seemaIcSElXWTj4Q6
 uuEIF4ztUhGcbVhznXR3CzQpOGRoncJxBviQJKxX+WcYI6f9wWn3ikFVLhl79GYzClqjR50y7/J
 DgzcpSyZQm91T4Pe0GMjkx6yJKDRyF2RomD14uT78hmsQ0rEtOFoLnMJWIiNrSVkZqJ8mMp9ySt
 zdfyKqyf7tTK9p8nqNqggbq+7CnGtigQ7F9qJ/vfxXzYfZ0Fm5Izn5uQenFkcWwqv4llBAnPaCf
 8NlGsav7FQVLF9eB+ANyV1otxDL3oCu3/2cDTTkY+0paZ10xcf8F0kd/PsoCGrYG5T0r+joV04A
 0LLIgrkjSfqtB8+0N+g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1NiBTYWx0ZWRfX2G6TLr0tuapj
 cgi2IcbjyHZiOKWcd82JCJVp8k22pcBBXLZuIxaIdeVwHAUrjPNumqxvvYsyZ88vqtRQ243dolF
 k2GkdhevxfLH5iHuu6/+seVs5AQhw6Y=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 impostorscore=0 adultscore=0 suspectscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110056

Hi Konrad,

On 12/9/2026 3:55 PM, Konrad Dybcio wrote:
> On 12/6/26 12:56 PM, Manaf Meethalavalappu Pallikunhi wrote:
>> The Qualcomm SoC Power and Electrical Limits (SPEL) provides hardware
>> based power monitoring and limiting capabilities for various power
>> domains including System, SoC, CPU clusters, GPU, and various other
>> subsystems.
>>
>> The driver integrates with the Linux powercap framework, exposing SPEL
>> capabilities through powercap sysfs interfaces.
>>
>> Signed-off-by: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
>> ---
> 
> Sashiko has a number of comments
> 
> https://sashiko.dev/#/patchset/20261206-qcom_spel_driver_upstream-v4-2-168697736e95@oss.qualcomm.com
> 
> [...]
>> +static void spel_system_pm_freeze(struct spel_system *sp)
>> +{
>> +	for (size_t i = 0; i < sp->hierarchy->nr_nodes; i++) {
>> +		struct powercap_zone *zone = sp->hierarchy->nodes[i].zone;
>> +
>> +		if (zone)
>> +			spel_domain_pm_freeze(power_zone_to_spel_domain(zone));
>> +	}
>> +}
>> +
>> +static void spel_system_pm_restore(struct spel_system *sp)
>> +{
>> +	for (size_t i = 0; i < sp->hierarchy->nr_nodes; i++) {
>> +		struct powercap_zone *zone = sp->hierarchy->nodes[i].zone;
>> +
>> +		if (zone)
>> +			spel_domain_pm_restore(power_zone_to_spel_domain(zone));
>> +	}
>> +}
>> +
>> +static int spel_pm_freeze(struct device *dev)
>> +{
>> +	spel_system_pm_freeze(dev_get_drvdata(dev));
> 
> ??? please don't create single-use functions
> 

ACK

Thanks,
Manaf

> But more importantly, you had a driver that was stuck in review
> for a year, and you decided to increase the scope of it for no good
> reason, only delaying it further.. I don't think we want hibernation
> support until we get our feet under us
> 
> Konrad

