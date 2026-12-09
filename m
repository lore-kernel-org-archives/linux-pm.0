Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796833812;
	b=Dy8qiy1nEwPER2kCS1FSXrBkW6Y3cC4PiLRQolg9h3Lq8e/ZE5irR6xi6PsD0c+8Qc87
	 41O7BukKYXK+KoJoD0pnErZkf1vhBmGga2IPOpqnYzB6vFYWfazt8l3EgJoEbnbEbJ/w4
	 QQLy5cvpdRjiRNaqR8jeYIdxLrOwjEIikVgInzRaUH5ftEM3s972PSFxGAm5AKedD68yy
	 PVQFgfZb0MxPh7AGkWlCyPk7Jy9P9xbe5VN9j9EJftxU2U7VwycJGdhH2r/WtXVLzO0+h
	 +qeHCGfyvVrMODdZt1kOI1iMSMNvxXHlRYaMCZ6JGEZjZPykdnzDcTET/8dABJjPi8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796833812;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=3bQlxaJK7tbzcjei5slJ7PBtbSX5mqDGF5M5nzRss+M=;
	b=ZIWnFxNXULRHINn0+C1HewvJSf8ojQ7mBS0l3g1JXSdjjc3ffuConbkHl+0+FEw8hBW/
	 BrAawoo8YBubq9nkdaHbdSzUpnBdDhzWD9ux3CvGSJB35ijAoenl4G8RRtIF5bxlaPzcq
	 mtaku9XqL1Q5xUfRmdQjUEkvAgdOFQuC5iHXxsj8ECFOrU5naOojLBWkZZGE8vfx6ExuY
	 8gwQNgjiYpPjI51nAODyWKoIRgnd7rao+39TSdNpiSjhRWj8x7cbee6a6IzWEuvMvkHW7
	 B2cANZoX7V/iH6uC95rxKcr+5vRpYGemeBk0yQVFwh6oXcoTaT05pl9h5tj+vbdDRaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="PQb86/C5";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hBLToEZL;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60F2D606A698
	for <linux-pm@vger.kernel.org>; Wed,  9 Dec 2026 16:30:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60F2D606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PQb86/C5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hBLToEZL
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9FtFpG237506
	for <linux-pm@vger.kernel.org>; Wed, 9 Dec 2026 16:30:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	3bQlxaJK7tbzcjei5slJ7PBtbSX5mqDGF5M5nzRss+M=; b=PQb86/C5gZgFcGbL
	I/G398FD46qrO+Iqv7YlUoJIIkpRaJHU8OkRB4fNpQMqI8V/w/eRghxHx882mDHi
	1gE/ve9KpUfzA57PwkViK/MFQ7zw/Rw6au+5yiDtWmaVsKNDuL5UBBRDRQgO4I+O
	On6V/zFGh5InX3Obbr9RXhcJWvPRmUGdwf2LUp7ub1F1bi6YMP+RJjoYYf8jEWaG
	imOgOTCSNEZi1wJav2IusDfOnngcT2rS/PuDC1GPyXcWlhrWWOwhKMDBb0JuHMTF
	6hPC2w3RQn1X5tItZpAa5BsPrHAeCzYRm3cFyxn2Ahwr2Gc2IawtTSh8uBcJvKBs
	kenNPw==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8pqgffh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Wed, 09 Dec 2026 16:30:07 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7db0636d859so57909137.3
        for <linux-pm@vger.kernel.org>; Wed, 09 Dec 2026 08:30:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796833806; x=1797438606; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3bQlxaJK7tbzcjei5slJ7PBtbSX5mqDGF5M5nzRss+M=;
        b=hBLToEZLsKvpJY2RCBcuTa2bGCyPT2S1GgReFIbwS5SGAV2vY31EoECvSJdwISsSXh
         Wq0+SkQBfvJHSJLVlbDFA4fA4aYabcr5LJkNQz0weD/9pX7po4N7VRb/BEJU1wFJJHsP
         QRJPSf6GqU+twLELw7xVXWXeFML+JuZiYk11us8zLsb9YKIGrBhVg9GcwOg7TrejKBg1
         y9j4MAXAfnhhoMpXB7PEyAZbNw8i+SXrTUA6pmbqdkZ6/WKMiA3MdmelQI/i5Z6xjK+I
         a2uT4mkxa+g8IjA5oWJuRe2UjmThg0QmCXRVUOQYZTcNg1262+lCbQX/IwOb5rMLsGgF
         uIKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796833806; x=1797438606;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3bQlxaJK7tbzcjei5slJ7PBtbSX5mqDGF5M5nzRss+M=;
        b=TKK7LPLib7vbQmCGccm8eLMfxb3E/9cLxxs3HC/+pebFfTpl8xxeTlzGt28PuB+1AJ
         fUzlEdUnPgjdzdrlwNoOOKevytklRO+4+OHOLHdJTwS8gqY74LMoCDVpcX7Sfqu/Lgkx
         ZrvLnY+aVj5gUtTJHvcw0NkPgElFtA2TGtpqeqmQsnpk/zZ5MB2VIjBFhJLRd8pLZ2ke
         AfRJZLt9OGhntbGIIFqHnIx5JUec4uRBKPYtuOXozyCbhCt4bHLRFtC4TNDUxyGuwJlP
         6yTSyLablWCSM5uV3FIVaEC2YEFFgpWzJCn7ah6a4Wdocd8y60bC3kxdtWyOYD17/9po
         1dgg==
X-Gm-Message-State: AB4q+uEk05CJfuWINB85Mksl9nAc/P3rY1iyfFcPX71giom+Wr8BC+rt
	cJluz9iNnpc4sA+e3cnIPn1p8deZ/dlFDyIo0VEqus0s7fd1jBDWubjxaAG99OMhnvW6LEpVCHL
	vVsklTJB/JR0L7Ub3qjpW3LmVdI8Uj1u4TcQgsbKkp4xFhUs3n5ZB102TuSXWZw==
X-Gm-Gg: AZFdTZeviGWWapBwuXkk++T2kqm6UtVCYuj2KB+l5ZDZ3tkRwNz6D8IJbLVTl1HTu2y
	olkCdKbwz5tWdP8fwMObGINGIHbxO7rxljewhJi6p3eyePX1j9S2x3aid4NPSUNRruxlvP62Tth
	XBOZZX02F8KAL/oY8L4oTy21H9H6sG3xiSPxdvQxwCW4QKMH2ypeZfSzqRkZulMSfpSRs1L3mZz
	kCG9XplE5PCnR602EwGyHHRuppvcfcNrEfEgmwVYEwjeschpI39NdIfUPHXN8LKOJVFsU5Jd7dQ
	fIDid+O+EuK4qwlzmLfNMbXPn1s9lcl6ReYTJHuKPD0PksB3+DbjYa5uj1TSF/1KcOGYtuyO9DU
	o1LaQUZthcNTlTsfnHUGruonGsQibWM4ifVh6VnFru6fF1ChrMRxDjh9XXzF22iGb8FfUaA==
X-Received: by 2002:a05:6122:290e:b0:5f0:4bdf:8088 with SMTP id 71dfb90a1353d-5f0566112bbmr1188283e0c.2.1796833806310;
        Wed, 09 Dec 2026 08:30:06 -0800 (PST)
X-Received: by 2002:a05:6122:290e:b0:5f0:4bdf:8088 with SMTP id 71dfb90a1353d-5f0566112bbmr1188251e0c.2.1796833805903;
        Wed, 09 Dec 2026 08:30:05 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bf7e82sm93382866b.38.2026.12.09.08.30.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 08:30:05 -0800 (PST)
Message-ID: <ae7229d7-4ba3-4bf9-a0cd-cede853ececa@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 17:30:02 +0100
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
Subject: Re: [PATCH v2 2/2] power: supply: qcom_smbx: Add PM4125 SMBLite
 charger support
To: Raj Aryan <raj.aryan@oss.qualcomm.com>,
        Sebastian Reichel
 <sre@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Casey Connolly <casey.connolly@linaro.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Lee Jones <lee@kernel.org>, Stephen Boyd <sboyd@kernel.org>
Cc: linux-pm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        mfd@lists.linux.dev, Rakesh Kota <rakesh.kota@oss.qualcomm.com>
References: <20261126-smblite-charger-for-pm4125-v2-0-20656509518b@oss.qualcomm.com>
 <20261126-smblite-charger-for-pm4125-v2-2-20656509518b@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261126-smblite-charger-for-pm4125-v2-2-20656509518b@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=N+68hG9B c=1 sm=1 tr=0 ts=6b19820f cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=8NlciCWQKlyw1jTXcS8A:9 a=QEXdDO2ut3YA:10
 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-GUID: fvMX4G9_93h7Q3VbdRxovi3yTe39ILxI
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA2MSBTYWx0ZWRfX4hSnxnLk9B8f
 japGzeJEz+vKLcQVF7AJ9HaNqmyTcxUFfDjf6xwruzEnnFkXGpojtyw0shMx6zOGztgHyuMQzb3
 Cz7et2oJkZWYWJYDhSzog3yCJZQTC7c=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA2MSBTYWx0ZWRfX1E5eg0PPG35/
 KVqhV9PJSXeC4JX5LLQLUfyP0lwFmiE3dXBLj9M5xRs5OlUmA9gc1G9M7WebqFnQdKu6SQy1arl
 eOlWsSuPdqmV0GiM244qO04TJNewLfOiuTTKypn5rMHIrBbH0jqhiWwnzF0nvc3H6vLncFYQLLm
 jCf1vi2fyilqlpMvxhqtsgwlsqWXIA+9LVMmMBsvaSBfz9FNXQzxiKk4XFOqyX7j9ffAaZl4Zjp
 b/OaGnAG1P0ZD0OmsL2fEyzZ0Mt34SpBTOGoL7TXsiCw3yW4Srw1A6DHm1IA8J7kRQSuWsiEvW0
 Fn8ZqNfq72L1lGgyF3bEjIuDIAlqx8TWhBWZDfWqqb3v1ZGL4W6srY6pWLkptrS/pVBEKwl5tU2
 Sz3comzbv+j0JRTDyel9ulcrB4vNk7W3c2q4Ylr7htfQdMcs2l6Kx3iTEGTpsDpYwvKDtxHFhKm
 6egNd7MTnaWYrJ2yFog==
X-Proofpoint-ORIG-GUID: fvMX4G9_93h7Q3VbdRxovi3yTe39ILxI
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 adultscore=0 phishscore=0 bulkscore=0
 spamscore=0 clxscore=1015 malwarescore=0 priorityscore=1501 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090061

On 11/26/26 12:00 PM, Raj Aryan wrote:
> PM4125 uses the SMBLite charger IP, a reduced-feature variant of SMB2.
> While both use the same SPMI bus and driver model, they differ in register
> layout, status reporting, recharge mode and JEITA configuration. Extend
> qcom_smbx to handle these differences so PM4125 can use the existing
> charger driver. Select register bases and handling based on chip->type,
> allowing SMB2 and SMBLite to share one driver and power-supply class
> device.
> 
> Signed-off-by: Raj Aryan <raj.aryan@oss.qualcomm.com>
> Signed-off-by: Rakesh Kota <rakesh.kota@oss.qualcomm.com>

This tag chain is invalid - are you missing a co-developed-by
(signifying pair programming)?

Your (sender's) s-o-b should additionally be last in the chain

[...]


> +/* PMIC IP types */
> +enum smb_type {
> +	SMB2,		/* PMI8998, PM660 - SMB2 IP */
> +	SMBLITE,	/* PM4125 - SMBLite IP */

Avoid tabs other than for indentation, please

[...]

> +/* ================================================================
> + * SMBLite specific registers and base addresses
> + * Source: downstream smblite-reg.h (qpnp-smblite driver)
> + * ================================================================
> + */

Please follow the kernel coding style.

> +/* SMBLite peripheral base addresses (PM4125) */



> +#define SMBLITE_CHGR_BASE			0x1000
> +#define SMBLITE_DCDC_BASE			0x1100
> +#define SMBLITE_BATIF_BASE			0x1200
> +#define SMBLITE_USBIN_BASE			0x1300
> +/* 0x1500 (typec) belongs to the qcom,pm4125-typec peripheral, not this driver */
> +#define SMBLITE_MISC_BASE			0x1600

Do not hardcode silicon-specific bases into the driver

[...]

> +/*
> + * chg_base + 0x60 = CHGR_TERM_CFG_REG (termination current config).
> + * SMBLite has NO pre-charge current register at this offset.
> + * Do NOT write pre-charge current to 0x60.

The last line is at best unnecessary

[...]
> +	/*
> +	 * SMBLite vendor bring-up register writes.
> +	 * These are undocumented initialisation values derived from the
> +	 * downstream qpnp-smblite driver.  They are SMBLITE-only.
> +	 *
> +	 * Float voltage is NOT written here: smb_probe() programs it from
> +	 * the battery-info (or leaves the hardware default untouched if no
> +	 * battery info is available), so an unconditional write here would
> +	 * clobber that "preserve hardware setting" fallback.
> +	 *
> +	 * Charging is NOT enabled here either: smb_probe() enables it only
> +	 * after the float voltage step above has run, matching the
> +	 * downstream qpnp-smblite ordering (fv_votable before clearing
> +	 * chg_disable_votable).
> +	 *
> +	 * IBAT_STATUS/VFLT_STATUS (chg_base + 0x0A/0x0B) are read-only
> +	 * hardware status registers downstream -- there is nothing to
> +	 * configure there, so they are not written.
> +	 */

Use AI responsibly, no one is going to review this mess

[...]
> +	if (strcmp(pmic_name, "pm4125") == 0) {

Huge "no", use match data

Please analyze whether keeping smblite in a separate driver would
be better, there's a huge amount of diffs here

Konrad
