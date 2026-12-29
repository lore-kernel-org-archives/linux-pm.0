Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798543495;
	b=Hx9lefxw3pkMZqbCrhlXOZIEUlTKKRL1bPNkI4u8YO3ci0Fqsqz72Mb2bv9vmtilHjYG
	 S6euFknz+MYP3HWywXclNQai8/qtcyhBSk9jtp0ea4tMVPfAo2GnisxWy1J3GlHhUaTxa
	 4fkEQ9lSgwd4+eqLKjpX3FDh+MDg7mIF02y3EtSs4thaVz7r+4aFInxDunUCg0WYKxxjw
	 yhUBZoV7AGM2FyJipB6eEQ/019oCkI7V5tTpWEwTaxdcQdUIFFM6adoD6GUiiQbeGbEbI
	 27ZWjr6RDme6rOjgfyQNrWYITQa5zLuj8ElGl908KC53vAQcNK3g815C62REdqK93ZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798543495;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=C3ymEVXH5fkViVx6mob5NPdZrPk/Z9Lt8fwVpnhTegE=;
	b=cFDmiCnMwZv9BLN1EPG3f8EHKho4Pd8HYEQE4LYvwufzi/aLW9uP5mWCpIxz9hcw8Lre
	 8lUKp/8YP8rV5N0mFRT+ZmNJ6EYCj6Wld8lbszOtmYvcvicPf87Q5UfJ4M0V6ioCu8/Ek
	 Y7eFsnMW3GK8VVaK6JAimdtzipJLoXs/M5SoTb+/bROl8WftBJi91vJog08jTCWkf8oZo
	 Rf1jvISBOn1ILkXC6Ko0DjBBgq+9DO/u1Y3F7YSTlXJwXFPY9xzgnZIfkMPMSj/VH7OiO
	 MTu2OLio6k/TgVXrHBEzOQdPUd5loQYkC1Suacz//CiUyLhJTEb6+Vf2BZ+XFmt4OOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LXPXgL2g;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hIJ7Lb0j;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46005606A69B
	for <linux-pm@vger.kernel.org>; Tue, 29 Dec 2026 11:24:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46005606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LXPXgL2g;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hIJ7Lb0j
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTBMgQq021836
	for <linux-pm@vger.kernel.org>; Tue, 29 Dec 2026 11:24:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	C3ymEVXH5fkViVx6mob5NPdZrPk/Z9Lt8fwVpnhTegE=; b=LXPXgL2gaD9drRiM
	+lmBex//9meZNGN4oh6Hej6cvJmD7b9jAIqArEWB/0buiQ5GgpWBGg8mAOHMhVji
	QXY+50bJU6b+FqvyKLBX1hHwWG7wgfZ3cGY3KXEYE9sawRIia5XbGCJPuxqOTBan
	i9FLtBmh5s1VfHYY8Kp49uS+lIojobZYn9f+gDh9mQOkMaOnbuBq09djTfAEdY0V
	SJsOV73VSALPTDtwZGKWtQ9JZOo0p/LzOFD/hp+bgSy5EbVy5O/3V8Z1W1F7yQ+Y
	IJl1MPLmJX1SOvU0ahmXEA0WnIztVU8Xkedvrk8Yn1eHWgaiB0V0F0UyTyI16Prq
	ffSu0Q==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jupgn3qs5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Tue, 29 Dec 2026 11:24:53 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3bc6bf3c93bso1964208a91.2
        for <linux-pm@vger.kernel.org>; Tue, 29 Dec 2026 03:24:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798543492; x=1799148292; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C3ymEVXH5fkViVx6mob5NPdZrPk/Z9Lt8fwVpnhTegE=;
        b=hIJ7Lb0jiPihMikJBtiInWhOgJRiZ/npv40d7jDBE5oDe4T4ye6/51aAMRTwcw3MNS
         GXInurb25Zs/GmcjvOGRGcQvU2RNUvhn9uPoO+mZ46b//XhQdTqqbQeNkNXqc533U4x4
         iPIU5fQS8giic92aP2bPeoNP5XKIA3mN6KLl6R0SXFKa2yDx5eIus+KNYSKbMWR36ipY
         2Mj2mkEFYPHg8peWyaB5Uh0fHHt1rrL5/mBo6tzzMVPJs+ZsSSZNsyyUTH0sM2Bv7/CC
         eOoBv9UU+zKnWSnWRC9sm0oUffdEHkqavzi+QFzYZq7RZcJNlFBj2kmUTPro5w5LmkBH
         ntaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798543492; x=1799148292;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C3ymEVXH5fkViVx6mob5NPdZrPk/Z9Lt8fwVpnhTegE=;
        b=E1qZMHQNR86dM3Cn2u3mX1P3GZiemd3uPP9r2SwmOSLftvFy1uLDWne4X+3tYkThCB
         AJKzU4wa8M1ynqTG2VxMA2KLIFW2R4JP3ZB1n5CIViIgBktkwex28NMx3ehk6nbHyBzP
         XnZUqU6t0SawGUhNE/a0A2NlzpGR6IlyJl/wDXNTSuTcK4N02PxJtty4tG4uGCPb+XNN
         OY906mPMqrz9F5PF9PCP3t7Wme2MSUyMnylaqhzhJMdkG3d9yYBz+ohncNYDPv6oDUp5
         SFsngLo05eMDV4CyBp0xP2AB7FZCbGYZ1q+seaEvn7b0f2Xze2iONqdJpTHkK/GVcKsN
         0Q9A==
X-Forwarded-Encrypted: i=1; AL+hErE+uXTSHdSvNg+TpF1bDKMi9M7DolbTINTtL6/Pkn2zsgUhnTZn9GoAH+F9Q9m8l+Rvr0VWa2BR1w==@vger.kernel.org
X-Gm-Message-State: AB4q+uFn3X36Dmjh9Br+cCo4VtOc/MqiXtdyUD/1lj7HYvt9PITzLQjw
	dmWPtt8fCV3Zmeq5NoRyW3BCg/G5r2gMBMeCmaB/g85GB8h5FIzqeENz2Ci/BqQ1WyepORq0lBw
	3NUuJTrFU21v2mZCSdZ5o+vLrtzJHk0Ml2Ccx069VaaV33CtDSPtFLb35y+kNqg==
X-Gm-Gg: AZFdTZfQmYlPcOJo7iFEoqSaHEdQp9kMSZ3xiuJyStZtAoQrwnaNm/lEhJR2zXJhL1b
	QjQER3ozkhxsPIqLiU4pduABRopMjGJoUmqXMIBfwhqmyZ98iifA4OiLi5m8wc4r0ZyycDL4GoS
	j/MHepwNlz5hlq4R2YojyJ/YyHDK2cWYuDxecL1Rq75gH+agpwRA/6Spkf5y3n9URi/cyvPMHWL
	agkZURy6IhyxKzeidA8MeFLzv9V5YU2au9t5lt7eSV/9qb1K0kRto1R+dmjmQ67ICzKq7q8Gbsu
	UECEVDAIf42xmUvsBkpZJwEJqhedKp/ls0zGQH8zTEriTOsVWhGihkYl+j07aAD84DvgZUS8I2U
	Qljuu3uIs4B5K2O/WPloPRixrevRzW7pfBxNOD/j9C/PqkEu5TCBWd5Va5dXl9z5RV2kob1q5bo
	p7eBD5+4rBoTDv3Q==
X-Received: by 2002:a17:90a:149:b0:3bb:f479:e26a with SMTP id 98e67ed59e1d1-3bbf479e3b1mr10100825a91.11.1798543492047;
        Tue, 29 Dec 2026 03:24:52 -0800 (PST)
X-Received: by 2002:a17:90a:149:b0:3bb:f479:e26a with SMTP id 98e67ed59e1d1-3bbf479e3b1mr10100804a91.11.1798543491541;
        Tue, 29 Dec 2026 03:24:51 -0800 (PST)
Received: from [10.239.133.197] ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2460987basm22034846b3a.3.2026.12.29.03.24.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 03:24:51 -0800 (PST)
Message-ID: <6fb5bc9b-aa3c-4bf8-b38f-37591378c5ce@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 19:24:42 +0800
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
Subject: Re: [PATCH 04/14] cpufreq: qcom-cpufreq-hw: don't report boost
 fallbacks as HW pressure
To: dmitry.baryshkov@oss.qualcomm.com,
        "Rafael J. Wysocki"
 <rafael@kernel.org>,
        Viresh Kumar <viresh.kumar@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        devicetree@vger.kernel.org,
        Vivek Aknurwar
 <vivek.aknurwar@oss.qualcomm.com>,
        Mike Tipton
 <mike.tipton@oss.qualcomm.com>,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
References: <20261223-qcom-cpufreq-hw-fixes-v1-0-5ac11efbcc23@oss.qualcomm.com>
 <20261223-qcom-cpufreq-hw-fixes-v1-4-5ac11efbcc23@oss.qualcomm.com>
Content-Language: en-US
From: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
In-Reply-To: <20261223-qcom-cpufreq-hw-fixes-v1-4-5ac11efbcc23@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA0NSBTYWx0ZWRfX+F16BL2v05wX
 G+iRNpkQJ3iQ8OOlSKwwwara8dQmsUFKemlYVfvzGz/fsbZ/xEYDosNfcLc6wqB84ZX3Tx/Tmm4
 usYS2hphZMz4yt86tzPS7ggB6G+U7hfg0P+AKGncV/GlFtETkM2I0Ar6BMBtVQ99MbtoZex18Us
 3jXWEA1djlhUWjzibOopfZ3D3BG0cJAhD/rIrkb0N7XAuwJbBtzacQJ1zthzKYWRxPBf+ozX1VV
 XK4EBKksNg0vDNVt70/IrOPRJAS2wT7EJqR0s1KLHOlNFe7h4iRYXUGIOStfPDTm9g/5QrrUAV4
 f+7rxl5bKkU71oGF/2fDSaw3INf/B3ohVEHrTqWnuuZHnOg5RfbIU6YquDYCnPNOF1JIO4s3ich
 dDcSJ6pF75lLFWtIxRYDWHOAmE4gLNxwREt+p/jXdjj/rviJDWUSwUQWhNTnlSJEzS7qvjoCfeF
 5m+9aHzh+8cIkMwCPtw==
X-Proofpoint-GUID: pKYWK1970089j8BDT0eBcEBezxm4NVFi
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA0NSBTYWx0ZWRfX8Ic9C8y6US3l
 H5G0tmIhcvImM+h6e4sUX7Nq4shiX0/Pwy3Yy10mBGHvCHYWkEUl+6vceZ9ETVEoU94ptMTTzi0
 agFi+gWWYsvwmQuMx/ytVQKUO6plG28=
X-Proofpoint-ORIG-GUID: pKYWK1970089j8BDT0eBcEBezxm4NVFi
X-Authority-Analysis: v=2.4 cv=W96txhWk c=1 sm=1 tr=0 ts=6b339885 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=DlOzDobEmnzWI167SCEA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 lowpriorityscore=0 bulkscore=0 spamscore=0 suspectscore=0
 clxscore=1015 priorityscore=1501 phishscore=0 malwarescore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290045

On 12/23/2026 8:18 AM, Dmitry Baryshkov via B4 Relay wrote:
> From: Vivek Aknurwar <vivek.aknurwar@oss.qualcomm.com>
> 
> The hardware grants boost frequencies only while their core-count
> conditions hold: on Qualcomm SM8550, CPU7 runs its 3187.2 MHz row only
> while CPUs 3-6 are idle and falls back to 2956.8 MHz otherwise. With
> boost enabled, the LMh polling loop treats such a fallback as
> throttling: it keeps polling and reports HW pressure, reducing the
> scheduler's view of the CPU capacity although nothing is thermally
> constrained.

Does this depend on Ananthu's "seed capacity_freq_ref with highest
available freq"[1]? Without it, capacity_freq_ref is the highest non
boost frequency, so topology_update_hw_pressure() already reports zero
pressure for the fallback.

[1] 
https://lore.kernel.org/all/20261224-schedutil-boost-frequency-handling-v6-2-25e79e59ffb1@oss.qualcomm.com/

> 
> Apply HW pressure only when the frequency drops below the highest
> non-boost frequency.
> 
>   drivers/cpufreq/qcom-cpufreq-hw.c | 12 +++++++++++-
>   1 file changed, 11 insertions(+), 1 deletion(-)
> 

> @@ -387,6 +394,9 @@ static void qcom_lmh_dcvs_notify(struct qcom_cpufreq_data *data)
>   		throttled_freq = policy->cpuinfo.max_freq;
>   		enable_irq(data->throttle_irq);
>   	} else {
> +		if (throttled_freq >= data->last_non_boost_freq)
> +			throttled_freq = policy->cpuinfo.max_freq;
> +
>   		mod_delayed_work(system_highpri_wq, &data->throttle_work,
>   				 msecs_to_jiffies(10));
>   	}

Shouldn't this also stop the 10 ms poll? Otherwise a multi-core load
keeps polling at 100 Hz for nothing, right?

It seems a real LMh cap at or above last_non_boost_freq looks the same
and gets hidden too. Does EPSS report the LMh limit separately?

> 


-- 
Thx and BRs,
Zhongqiu Han
