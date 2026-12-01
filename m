Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796123352;
	b=zf6KiFCCzylf5nypLpu9QJOIvs4/SItACKF536aIBsPl800H8z9fPGbl2DsT5xLEOxON
	 fJmkOxiCR56oEsXN0RyXQPAA6jjjNZKmtmnJYjBY+lgjP2UaI0Hol6w85QyRe7kvSr/MW
	 2PIHZEQ2LaKxdnfUnhp+5mh2YyaQN57j++0p9fAscLKG5SwJlHlR8wfvapN8QSfEe/3oo
	 BBP8iNnJjoDAGvJqUb/Is8t2eCy/tdOGB4uWvgXV49Sc8vsDUkVsjkxz76M1Pvtdw/R8/
	 7rdZxyyB105LEhlIXNRwcDAMbXC6PPCuGO1nBb1ZOCrxyScaXHq/7r/OIfHfF1YZgqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796123352;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=wxwgkjz0Af4gY7/S9VP+PXKf4Ty+I6HDYp8SeETwA3k=;
	b=Tt+/reo06xjYxDFLlLVpMgK344F8AfKVC2j/IE/otVBnpr5wmCEl6Po9wkKKhF2d1L77
	 l+YkpIyhZdzk6MW1J7/1DItXeDvlhi5Flx9RgeFXs1bwHY3UPzNKbQ1Sj7KkXbQ29A0Ch
	 PaHw1X5Efm9fsGUTP3YJsbmWHOBmPPQHxPe719TNrP7gAelxhNL97bug+RrliDFmfPnmJ
	 QeRsInuc6+L5phN6E3llOcK9TtM+77yVSTbCCx25QNUBgEN6Ic56q+0n9vpSI+2TfxMYc
	 /yf+jUK778wuZDokrfdEFSjrq/J/zo9X4o4wfJxUx+G8MSaDSyf4vf9NU+bdSUeL1WQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dEF6ic2x;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WSMdt5n+;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF3D1606A331
	for <linux-pm@vger.kernel.org>; Tue,  1 Dec 2026 11:09:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF3D1606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dEF6ic2x;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WSMdt5n+
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1AQDGA455694
	for <linux-pm@vger.kernel.org>; Tue, 1 Dec 2026 11:09:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	wxwgkjz0Af4gY7/S9VP+PXKf4Ty+I6HDYp8SeETwA3k=; b=dEF6ic2xP0wf4gEz
	CzOE8RgP9ypCksyEsqV3qfUcd/3O690jxr6Y5/G9TWNCcuDrbQELQTbQPNhIB+Hl
	T/80uxsScnIMlOw44iNmW7yT22UfapEt+8jaUNSeS/boFKKv4eGyUEU6vSxKdjI/
	N9nGvEmKiOF8yCxK9cBazyNuBuNsyh+4f+8An2rHnmUj1rbHClgqSFL6DoVZLIPg
	2+QLgl8E8zKlBJhDywj7P0sE6ISChWmnbI8mQHOSXIjZ4pTM2sCtFsuqxQRkGCtN
	XAw/RIIlyn326rq1OYowJam7ZqyQdA8Mp5lSoRqKggT6R37Q8A6M5vmRQRXe4azL
	fkrqBw==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9qth1g9m-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Tue, 01 Dec 2026 11:09:10 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-9495f7e03b9so110227285a.2
        for <linux-pm@vger.kernel.org>; Tue, 01 Dec 2026 03:09:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796123349; x=1796728149; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wxwgkjz0Af4gY7/S9VP+PXKf4Ty+I6HDYp8SeETwA3k=;
        b=WSMdt5n+4eRvb2mYzaWuD9ojlBbnawx2km5sPd7m+bm9iGLorN4Em+znOJaswtRgGZ
         5NmTnnESkB2KQzlX4chRp1VRwE41rlUkjsNUO23P+zgkl7ZEEMjF/EOHdk3UZaYBPIoc
         dp8eQN3HmVo6Sll9AYLNm8V9Te8HYUwT8ZYN3jJGjBykxYZIjMtKaKNAwNYJvWLkwwkg
         UQOkhW5wzm9OyfT3RdgOlImsvnBvosUd04t006jGxyATBZBI8oPugAInscyWUS8HQmPs
         QNL5ym6RsrAdBeqM05GTtMhh5BpPVfessYeYMN1UGZzdsjPQokO2ah08G9N5wJgKN2C7
         7EkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796123349; x=1796728149;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wxwgkjz0Af4gY7/S9VP+PXKf4Ty+I6HDYp8SeETwA3k=;
        b=OpA4CWvGH09OOGx6Nrm9dEOeEKAKMglHF6PbOnnnJ6nYMveJW78W1c0nCmPJE/T9n0
         UL3ufPhNZp4Wfo4P04mY3Rkx99l9RhAX6Jq3KLdtRblJi4PgKgdEZPL509G11vZVKTDw
         fiXEifScA1GbY0YtwOozIQ8V7slYsAqjg/80SfMfEAIIKMrRX7ZfRgref5SkEEmxMglV
         vWSIjeA55ZnLaD5hl7I6KUj2vNVE/M3oZGIhpZi9hv5gosg02fjBKp0SkZX97AXwkE+Z
         bRJ/e/+lcEzqffGq100g0zbpE9HOB11fk1xBHgz1dVvtYwntJasV3fgH9qzQtcEEvRhR
         9Zrg==
X-Forwarded-Encrypted: i=1; AL+hErGZijwSPl9OvVSjqVmXAFFWAKornYhFY0wsY9N8NPdNgnp5p0htWBRXJ6unSmUTrFHf5rD8mAEOUg==@vger.kernel.org
X-Gm-Message-State: APuU4Z/+pJqAE3hUEeiemRYUiEYmCOVrWTaiBgGvnXx9WF0A7MHg/t7v
	5vS5McRn8CqtzeOqK9tKl/vzv1n4RzmYNr+XWLc84YdBkmNHDq9u11uq9b9tqilAYLF7nTVSvkX
	ORB8I6ZlzpaAqB2r7cCDgZfMBXyhHneCXiOKT4DNWFcUVT9fOigBtUSboyj6oUA==
X-Gm-Gg: AZFdTZfp4d3aQl5jHBZKbGyAPAZ8bMbYWrLb2Fpbe3EV+Q8/xUseFt/N5QpLi651gNL
	6s7iGDFhxja6G7qqFF8pqyGCflxftUUBXP6URbehSXZ1BerjB4kOKW5BIToII7BZTTsuIGopRvG
	TaoC6Tm2wp4eHaUcLt768aF59qReSD9VX6edKFbDAOjnNjx/yWf8C1Xv4BlaOH2pI6ud6cp/0a3
	0nWEhIfDcs5lE1VWeHceZW2dUxyxTMZD+dgq7L3nnD4Y1w/9Ngyk5ygJzcEUs9PiV/lPSwwBZQK
	fbsIFblnKhnKOcGUZAB0FvRIFbxq9gYmQ4YBB/fadtAPshhZmUxGoWf9q7fiuxxJa8dZ5N6U0yU
	h+8A7PT6fzs9TSVBspki+l57y3dc94KXiPJD2qCCuglFoTooIq8tN9l7XpjRR9pOcRJM2FQ==
X-Received: by 2002:a05:620a:219b:b0:949:aa1b:1243 with SMTP id af79cd13be357-949bab2c992mr7022602585a.5.1796123349066;
        Tue, 01 Dec 2026 03:09:09 -0800 (PST)
X-Received: by 2002:a05:620a:219b:b0:949:aa1b:1243 with SMTP id af79cd13be357-949bab2c992mr7022598885a.5.1796123348671;
        Tue, 01 Dec 2026 03:09:08 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afc73d3sm1240050066b.64.2026.12.01.03.09.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 03:09:07 -0800 (PST)
Message-ID: <ce316693-ce9e-4b7d-add5-f220ae1d8e37@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 12:09:05 +0100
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
Subject: Re: [PATCH 2/2] power: supply: qcom_battmgr: Don't limit the input
 current of chargers
To: venkat.yadlapati@yahoo.com, Sebastian Reichel <sre@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        linux-kernel@vger.kernel.org, Joonhoe Kim <26rote@gmail.com>
References: <20261116-vantage-battmgr-v1-0-7b59157377b7@yahoo.com>
 <20261116-vantage-battmgr-v1-2-7b59157377b7@yahoo.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261116-vantage-battmgr-v1-2-7b59157377b7@yahoo.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: MsdaOWhw50Wfnc8rQR44pEkoZnnKMmTB
X-Proofpoint-GUID: MsdaOWhw50Wfnc8rQR44pEkoZnnKMmTB
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA0NCBTYWx0ZWRfXxER71es4+4ru
 WscFazmVvSwf40yfb0AnemXGRfw4H7SHRmXrwXlXVlguUVSsnSgs0cJshV3wLkDgYRPc3f+XROZ
 1rxjUxF3XKeVvUc+8nwu4Azi0NeaFLA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA0NCBTYWx0ZWRfX2qSTwYs1AnjF
 x1GBlS70SZTh0VQbitWLj03w330bAfXzYUVCZp9Zl5PEjiq4xp49CorcmcUwedjZuNkcU2k2ikr
 LXG7UBcWvWnB394TdRwMNuoSD1jpaqRW+b7fh2ThsO4z3EnXxauOlHv2WEXK9ZUHDAfUnwjEdzL
 gRLj2t9WUAIWg2yfDgZZxnoXkSxqaYBu+GiuGJXjqTH+YYxnnSgktuEMd6OmMeNJPxwX/Y/f3+6
 E1RDokUrUjHkuVOgOeUd5UnaikqGgIt5S3QdmbMGY2EDkCrMzpepM+b6GBDd3NqeVVbxXu91sXp
 YiDzgzYDLQogXl6CqPNIjcBPKe+OXODCJFhseaQnowAioqxBmYc4LNVLfU9tP1JVCyF9WwXF9qp
 iuGABvjRC8su2I27FHTIFiQ6Pr4PsxoL5UQfhLjQSjFYmDoBU1nGcPhZ/POxQsZ8wS5HS8sS7F1
 U7nYgMH2JisQnvn6vpQ==
X-Authority-Analysis: v=2.4 cv=MLn1C8Zl c=1 sm=1 tr=0 ts=6b0eaad6 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=CjxXgO3LAAAA:8 a=TWAdF1c_HcVIY_oOpawA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 suspectscore=0 clxscore=1015 malwarescore=0
 impostorscore=0 spamscore=0 lowpriorityscore=0 priorityscore=1501
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010044

On 11/15/26 9:20 PM, Venkat Yadlapati via B4 Relay wrote:
> From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> 
> The input current limit of the USB power supply is meant for the current
> a USB host grants, e.g. after enumeration. Like the downstream driver,
> only apply it to SDP, CDP and USB PD ports, so that a dedicated charger
> is never throttled to what a USB controller reports.
> 
> Assisted-by: LLM
> Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> ---
>  drivers/power/supply/qcom_battmgr.c | 18 ++++++++++++++++++
>  1 file changed, 18 insertions(+)
> 
> diff --git a/drivers/power/supply/qcom_battmgr.c b/drivers/power/supply/qcom_battmgr.c
> index fde9704d0acd..db117cb64a17 100644
> --- a/drivers/power/supply/qcom_battmgr.c
> +++ b/drivers/power/supply/qcom_battmgr.c
> @@ -1152,6 +1152,24 @@ static int qcom_battmgr_usb_set_icl(struct qcom_battmgr *battmgr, u32 icl)
>  {
>  	int ret;
>  
> +	ret = qcom_battmgr_usb_sm8350_update(battmgr, POWER_SUPPLY_PROP_USB_TYPE);
> +	if (ret)
> +		return ret;
> +
> +	/*
> +	 * The limit is meant for the current a USB host grants, e.g. after
> +	 * enumeration, like the downstream driver don't let it throttle
> +	 * dedicated chargers.
> +	 */
> +	switch (battmgr->usb.usb_type) {
> +	case POWER_SUPPLY_USB_TYPE_SDP:
> +	case POWER_SUPPLY_USB_TYPE_CDP:
> +	case POWER_SUPPLY_USB_TYPE_PD:
> +		break;
> +	default:
> +		return -EINVAL;

msm-5.10 doesn't allow SDP here. What's your downstream tree?

It also has a provision to reset this limit whenever the psy
type changes

Konrad
