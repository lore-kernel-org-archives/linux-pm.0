Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796120160;
	b=q99nfSoIZUI8a6ZI2lmik3Rxp8gXsuAVrWmjivoiFnaRNkeyFdglfekKc57rB8jmID3e
	 XMRS4sMVC/oagMOYTLIwOyjuNjSQcHbj0KllqcorNJuUglHYcNX62oVsgTh9h0R+Z7jze
	 AbCgu09ioZeoeFsdfvQyMmFocqmvZZtXyDjzcBeIZZuwQrb9rr7USzJ5iWVCugIrLOEPY
	 5rvzAbo4SJtdYYadRK6+DdR9unk9ZiZEJ70WH8vCeD2QaFWAtPEQspmnZoZPuynZ2Jf00
	 9sf48RmKNd9DHQ2nyM5cksuhgAK6nm522XuYeJahOZnOXDR9XGlbbCnyP6pnq6Bs6zQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796120160;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=B6p7ZqmmzUZVmAUADGof2zAC2eqPT9ToS9H/N0+xSV0=;
	b=clvOSrwF6JP3Fm1gHLcK/q+9Y4qwjGHn6pfK7FudJlt6tA0ULqwNTTEfCbgC7nYrcwZo
	 naoardEFvR5Y3tb+ZrztxhtO6RjAXjZ38EZWQjS586+tNGdtBSxdWzDlpDY7is0knZeYI
	 iTXug2BDZWYgpcu0vhuJt7QZSkcsKD5Z4MolIdaTLx1GASaVWuPohq5nl9bdq8X2Ja/LQ
	 SPI/nUGsc6nzv/QB9KB+H3a7c/Cw5pMlEGme0x+Q2hDoyl+w2VJ3m1B2cjtWYhmPmEOHs
	 R4iMM/R8hqM+PH0FQ68E1VnHQvKUkUtWLAQZU9I3yvGCiEfgvIvU3MX3YFrbrLBbNHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F3RAvRIK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cxAiDFS2;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FF66606A325
	for <linux-pm@vger.kernel.org>; Tue,  1 Dec 2026 10:16:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FF66606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F3RAvRIK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cxAiDFS2
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B18UxRp306036
	for <linux-pm@vger.kernel.org>; Tue, 1 Dec 2026 10:16:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	B6p7ZqmmzUZVmAUADGof2zAC2eqPT9ToS9H/N0+xSV0=; b=F3RAvRIKMNaPAroL
	0PdbOJXYL6cadE2mlfKPDvKmYwmtgDUph9DMOlwB9/0SNCYD4pVTEicrlb/7L/gq
	xpBSJTOSHcALMs4hf6Px4pzsng+M3Jbv3RMPcZ5GLHh58gHFMDSh6VaSaDueFKcY
	+qOeLQ3KHG3bORZnj2DRW+bA5w/NIU8DX8/T18ndLs+tEa1d6ZnFSrLv4yJYAdD4
	7bG/TuhybpG7a7tkBT6tRMFBF73Dyle/hnuTEWGLOVtoys4j9ASxhA7DfnwZGr2a
	+jMh7aU9GVWhMrzC5k4/ML1FNlt0Y9feqJ802DLoioGL0iVV6mbjf33tYyXvmV8h
	wYFPYg==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com [209.85.221.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9gnbjr41-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Tue, 01 Dec 2026 10:15:59 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5ecba171914so585514e0c.3
        for <linux-pm@vger.kernel.org>; Tue, 01 Dec 2026 02:15:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796120159; x=1796724959; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=B6p7ZqmmzUZVmAUADGof2zAC2eqPT9ToS9H/N0+xSV0=;
        b=cxAiDFS2yTz8K13MsiFFMxt6fp1ij1UX0tnzO5lXvO/Q9euokoxvdQyQPcrBxjmvbX
         Kbodrz8Y0Quxyt6s1lsBXMD0Zr8wT41mpuQDBWcuUNidIi4xfNd6PiDePdqOYXFm7hD0
         pnZZ3626PFJY9pkh/yuRZSk6FM1stfATEC7NQ4xmMwSXjOplGaJWCkWThMPBg3XtqG3s
         JQcUTgkZU8+zrl8gGkHVRPAdSORn3Rgw2caUEEE+uX2MHdwYdl4c2svj+Sn1GDlOGpZA
         XFL57upcXJu2lU/opYI3OWQ0g02KDCHIyQjFyYYF+RmalMu8IIFSQgyHJEfoZJuXWZuu
         k5Nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796120159; x=1796724959;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B6p7ZqmmzUZVmAUADGof2zAC2eqPT9ToS9H/N0+xSV0=;
        b=zzmuacqUoC1uOlr/yYDB7sYUv457haFsrErM5j7PJvLjvT0YgDMs5HPZvuLnDTzVQJ
         g+YpRDM5oHnq5v9JiNZm7UBt/AGhNb0kOFpLAdImeQwRthKNpBHbV9qo6Oaxfd0Bt3yI
         AL3h4SP4BVCJ3KuDy86yhTDF2HEnDLSpfUsD6PByt8OzBBlja/q8EbEpEUfvPNAhLw7G
         N8IsuwdrBE5FelxeWJrbSamV7is1Lt6wIPm7FIMvNH8EsJW68jDhtF+PEtNv67PwOmcY
         taAOOVMvWO/L6e5Rn3Z+AhNFtMLWC0ObPesVZpF8AeoDBEXK8Q5HinQU2UvY4iTTgRMH
         RT7w==
X-Forwarded-Encrypted: i=1; AL+hErFly4cAg/EFo/6xPtM5Z3xatDdgE8KohwwtlXcDw8Slv1Y8TPf0osfMgGtAVvs06/EXFcvu0Tj2fQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z/W/FLjlvvm1Wo5c1K4yz9k39FP2Ng/E2vcpW+pSYT4GLBK3CnZ
	3gqE1PHDOhoMvB0/JKh517eeMjSxfuYK1nfrckdjYq7QwPTeZcaJQIKE+7SvCpIJx1lNVvd7q11
	olTCP+7K7GE/9gC86pX99JEE4US0AhogNnMod1bnkalqpyII5FRDR77GJVPJGgA==
X-Gm-Gg: AZFdTZdYdBKIZS7NWKUG11OOS7JlHF3eU5Qcdvsssiq72vS5ChdZFhLneSDFFmuwCPp
	iv/9fNyEscFdmQ5XVnTIyG4Kms4MEjF62pLsJVqRryKP+Ut3Pt4h8dTIbYMfcYIrkcfBX2B0MGk
	o6KfBtVIMbgTImG+olv9lJW3V0Dsu1/+OWxmWNMwdfGzipMJqlzZghr9ndlx91FD76PRtPr4to8
	+pEJGXc+KjAZ2y7MHQAsoDWChAV5ezy4YKsY1zDVNhZxIhV/y6dluFyIpF5FYAH4tb7o4XkKJVX
	wkVFIypgph6Xi87cRCG3frnr+dfjBsIHQ2Y+us6OQk7Ehm2R4RIN+HtYG8K/EiN3mGiWOFhgPO3
	VR1GgH+SE93iVeeFjThajVc2lYGwoJjwuG3rnSP8tYIqiyfUT8PL20Kc=
X-Received: by 2002:a05:6122:3a19:b0:5ea:c3bc:c584 with SMTP id 71dfb90a1353d-5ee8ade9b2bmr32496161e0c.1.1796120158245;
        Tue, 01 Dec 2026 02:15:58 -0800 (PST)
X-Received: by 2002:a05:6122:3a19:b0:5ea:c3bc:c584 with SMTP id 71dfb90a1353d-5ee8ade9b2bmr32496130e0c.1.1796120157710;
        Tue, 01 Dec 2026 02:15:57 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bb1b93a8efsm8307759a12.7.2026.12.01.02.15.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 02:15:56 -0800 (PST)
Message-ID: <e6a3b908-3387-4fe2-bfc6-f762ef8a9ca0@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 11:15:53 +0100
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
Subject: Re: [PATCH v15 3/8] thermal/qcom/lmh: Switch to match data for SoC
 CPU-to-node mappings
To: Sreeshankar K <sreeshankar0910@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Amit Kucheria <amitk@kernel.org>,
        Thara Gopinath <thara.gopinath@gmail.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Robert Marko <robimarko@gmail.com>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Viresh Kumar <viresh.kumar@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-pm@vger.kernel.org
References: <20261116-sm7250-v15-0-6acbb232fef8@gmail.com>
 <20261116-sm7250-v15-3-6acbb232fef8@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261116-sm7250-v15-3-6acbb232fef8@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Y9BtIReN c=1 sm=1 tr=0 ts=6b0e9e5f cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=IHLTdnNS0O4C5h_P0CcA:9 a=QEXdDO2ut3YA:10 a=XD7yVLdPMpWraOa8Un9W:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA0MCBTYWx0ZWRfX6dF8N/DKtI7c
 eU2XJRoHxY+DZwn3hBxvl0xJGyDZ4BmtbYGHLoC8B94zYBBF025ALyXMt6/BjEf3Km4VJBpGgQ6
 WVA9+Dn+pnwvuNjJC8W5dIpV3viaecs=
X-Proofpoint-GUID: PfCiBbieoz6wu0ZVvoa_ksgnAdHYbhbq
X-Proofpoint-ORIG-GUID: PfCiBbieoz6wu0ZVvoa_ksgnAdHYbhbq
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA0MCBTYWx0ZWRfX5hFDt1fifHJ/
 e27EqYey9Dfb81MAKeJs11PJhA7wNFu8lZIceDVFl7PTD0ztwCKXDrjJL+l0M/96+hiDxhZU1X/
 OwlcGUZjmRfQtUdtHG9PaDgi7JfN2FaRax6/QtwHOGZIcHn9UOobCRTWmrGeE/AMsWQAoj7ZZ80
 pTNHaCT2Z9XlJRfjfOBoHaGouEJjrJ6sHQEsFfOtqw/8wYRphOqsn8y3DLz948+LYNIQqPKQ8qh
 mvsKCVcNCXYRmalV/Zu2Wj+7q0/IgLaVRNRYFXOiRmFwcvEVSOLUHsMaGC+rrLq9T2Up/+Htbb/
 L6gVh9dkEsL2HP4TckHddkGmNmJDNsZQSRaGnKsSDXu1V2cbJGDrX0wiN9zsW8FK5rmJRsVgXuB
 NHrIqlU0rezWlR3L9RVwpAvU7v4YStuqh+UgOZrDzxJAnLMmUJWfnbBBBnsKxlymuqHSnb3ujpo
 oi3AeeXruub96D5953w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 adultscore=0 malwarescore=0
 clxscore=1015 lowpriorityscore=0 priorityscore=1501 impostorscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010040

On 11/16/26 6:33 AM, Sreeshankar K wrote:
> lmh_probe() hardcodes the mapping of logical CPU IDs to LMh
> hardware cluster node IDs: CPU 0 maps to LMH_CLUSTER0_NODE_ID, and CPU 4
> maps to LMH_CLUSTER1_NODE_ID.
> 
> This assumption only holds true for 4+4 big.LITTLE architectures like
> SDM845 and SM8150. On platforms with asymmetric cluster layouts, such as
> the 6+2 topology on SM7250 where the big cluster starts at logical CPU 6,
> lmh_probe() fails with -EINVAL. Consequently, the second LMh node does
> not register its interrupt domain, which in turn causes dependent drivers
> like qcom-cpufreq-hw to fail or indefinitely defer probing via fw_devlink.
> 
> Address this by introducing a SoC descriptor structure (struct qcom_lmh_soc_data)
> and an explicit mapping table (struct qcom_lmh_node_map) associated with of_device_id
> match data. This encapsulates both the algorithm enable flags and the CPU-to-node
> mappings per compatible string.

Please re-wrap the commit messages at 72 chars.

The struct names you mentioned in there don't match the diff.

[...]

> +struct lmh_soc_data {
> +	uintptr_t flags;

This should be an unsigned int, since we need to carry a bitmask
and no longer need to make sure that it's compatible with the
match table's .data (which is a voidptr)


> +	const struct lmh_soc_map *map;
> +	size_t num_nodes;
> +};
> +
> +static const struct lmh_soc_map sdm845_map[] = {
> +	{ .cpu_id = 0, .node_id = LMH_CLUSTER0_NODE_ID },
> +	{ .cpu_id = 4, .node_id = LMH_CLUSTER1_NODE_ID },
> +};

Let's do "cluster_cpu04_map" or something like this

Konrad
