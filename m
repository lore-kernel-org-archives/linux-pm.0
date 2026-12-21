Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797830138;
	b=I9+ZqMHU7gsEe4c38peKI0Kp2WDW3Rv+TWjGRvPIWfh2u+VGJU209ulDumt6McOz3ezd
	 UWeG6ctRn9QuT+Y/Sxxw08MZpOJaGblTjIu7FntIauTodXZASeTZ2HVPv5l8ncZf9udoO
	 wiEOl9B37846w4Ib5qGm4bz/aZbhkLJQs7TOPutKyP95iU522XomWzeHJ11UF0OI6YX1D
	 2CRGGJ/Xfam0Dqs/bFeklPQfTtySAOkTrMdfFUjmULhaCvi4cREKFvVp876C/5WkDHm5n
	 Pfb+GLDewdBswmR/ly4zaStuRulWK0XgWCUSFuEWzW/POzHOpi9vY90RE3r3oJNKCSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797830138;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=KT01AQE/dpB7KbiCazZclTltDvAlBfHLdYRtFLhFGy0=;
	b=fanbM5yN3kgRsr1snuamoyZlC0eLlxRS8ye2WEQmnMrbD7QdvCN6H2XIx10VlgPXGref
	 8wfhFrqQ7rxugPdtakiZyMV15W1wvNObOA3KigeeZIabWWfHsrfgiOtg4Mkf/E6q9MOjY
	 Khx3ffekmtDKM2/tszE6X3s+VQtJweMhKCuO90ApDEf/qPSz+CUBEpddNrk0AYnf8kNaW
	 0USkg4B6IINGD+mvGrPgatTY1HfFjwziUypidd/e2RjFuNmAZKO+xFfnLsQq1ZIHqafyL
	 PVWLXuUes0BUgt3IiYjwBXEBJV8v+i08M9WiSwGv6S958+pAw1Bjb0bBme4ohctaL4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ikUFmVXp;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iEpwDETC;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4DD4606A336
	for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 05:15:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4DD4606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ikUFmVXp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iEpwDETC
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL4agMw951548
	for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 05:15:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	KT01AQE/dpB7KbiCazZclTltDvAlBfHLdYRtFLhFGy0=; b=ikUFmVXpKQND5Qq1
	N5j3E4Z8hp01PUMYvE0DsxSffF1zWBYTcUj5uKsMIDtTd2Ld9xFBE7mrkz7eIRhQ
	yHv6FtMYquVhuYN6MRiqQU+jjzG77IOGZuKWTV4gv4eapCx2xl5Cer2UvoCZwMAT
	RPxnRnwAHWuDMe3i+e2qXM1mfpBkqX9zZRnaEyyNp9ZcRcXKvDGcVBWgSB4V3uBj
	FQis4ZkTFpmj4fpe9S33RxZ80XBMFo8OpjDcXAzE7hcHmu3SILD3nUhtBm4g29Dc
	VaatOvcdZiXWLR5MkinxeaId7tY7KTpv8h7O4TgA4rPkE3PqaZcgsUlaNoGK3aaj
	BVV0Wg==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnja8mmg5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 05:15:36 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b49dd1e77cso3187605a91.0
        for <linux-pm@vger.kernel.org>; Sun, 20 Dec 2026 21:15:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797830136; x=1798434936; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KT01AQE/dpB7KbiCazZclTltDvAlBfHLdYRtFLhFGy0=;
        b=iEpwDETClt9QVSssKyPLSjVkbGClIIPjBMTp4BhqTDoGbCaeHSlHyUHkzzgZel5MV1
         ek7C5YidVU3gGAWIMvB2tAf8w2BWCh2OEVMY/X/2RT3EEnaYqZZQfhIl4O8Q97DhfqTs
         rXu2+VZqWBReNmw9/odlFEpFxSudN8TC2OrfKQLHOgSDnHuNDK3XedJmzoLkN4NFm/eX
         tVDZpydm6OyGGEFZ0LS71NN6InhMtQLopNUiPNMmuRyFVCQXfIDzJJ7jvvDEGT/3Qz66
         CKQYHQHoLHENq+WH6ZBi3CYF6u1wi5X+DSFMDlSxqHPjatSyN9xisRfYNswK+AE0TWdN
         lJVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797830136; x=1798434936;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KT01AQE/dpB7KbiCazZclTltDvAlBfHLdYRtFLhFGy0=;
        b=Yns4ImKtSrB6qOYiZFYy+oG9K3usmYzlNKYXygai+rGf5x7RsCjOseNc6//UT/ZSqQ
         o5NKZCY1JVPUwBwqQvs/1g0KtWHUv9uWXyKTa/wm1R/sbxMoOUvzCGamFymRoOpWTpCa
         yPT9KSbyCc8RiCLAw/cWxkTky89D7WaMXW5wQgIu7LN1o3aGUkO9JYlRwCH7rfeW5GKm
         MNzvm9uBXi4Z6heoEj9Qfe+szftfpDdNBLQKBRvIxXrfPrJ9IB8YaNvHCEImx82GF5QD
         SzFupCq79s3ueE9bds1ZgAlncEDnE8sNYj2Pxj/fdhuGYvd6C9g8U326Ppqlp83/b6Ge
         Ud+w==
X-Forwarded-Encrypted: i=1; AL+hErEMS4DWEKrYkOjq9OM4W8O8UhzDC71un56GjeiD8JeQ9FmaLcv98rk2sFJ8Koegvpcpw1vErTXTQQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uExg5+iFLd2809ESI89mnyrRza3/NHyI40FXQ91+NCsnlolXqXQ
	HVlKqJ8yGpYfhx3FugBlvwoMGCWvE8Ishh+MVqsQUUbj2IBYmz+7vkPZUGCrmHLHLqWsnn1OP9T
	VfYgI63fZIATiFOR08fMKWmK40dii/z2CSjlowD2KjvSDuuWCVrO+T8sMYQaDkg==
X-Gm-Gg: AZFdTZdFANmEwDV/Wv6v6p/mWedpBltMikzx2pkKNLjScNVxS7e7MPoNs6MdIiMX/tF
	E4J1owXjGK98+GYLKaauWJ+4PbR4qbWcqZRuAiu4mMrx3wTNWRjj6LDeiva6M4h/VlQOoHu+piW
	2wA6HnGYvPQSePObHNuf5PPzBS7GhSqVTVGEAxP2hLl7962jp9f3bq50DWUeJgkHf21ryVwppbx
	IUtYD3tsq3jly0ofcq4/maeicVe7N/JHVOoqFD1fVwCzkuF4IRay8sw9xHEvzqM6taAu0ZBLK1a
	SLDUbDRvnhNNGM3Z4ybOsFahA/tXdHKhCaY6QWd8iiy4nsHwtjR8NQ1B4DjphTcsXviNHaQS6CD
	WhT7eiUWKZG/fSTSsRRzLENZfIzjl7LDQFIRcaFP+6WoLCl9GRf2YLQ8Ultq5pCdQ6glg+4Cxp3
	bC4WpJ++zyawJQyazA2bdo43zVGJnZw8hDHbeizHQhFHcXZvZ+
X-Received: by 2002:a17:90b:5251:b0:3b0:91ce:672e with SMTP id 98e67ed59e1d1-3b9b690046dmr4160546a91.17.1797830135321;
        Sun, 20 Dec 2026 21:15:35 -0800 (PST)
X-Received: by 2002:a17:90b:5251:b0:3b0:91ce:672e with SMTP id 98e67ed59e1d1-3b9b690046dmr4160510a91.17.1797830134768;
        Sun, 20 Dec 2026 21:15:34 -0800 (PST)
Received: from [10.133.33.172] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9afd23eb2sm9210294a91.1.2026.12.20.21.15.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 21:15:34 -0800 (PST)
Message-ID: <443adcfd-28a7-44d7-b7a3-0bc57ec7cf3a@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 13:15:28 +0800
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
Subject: Re: [PATCH v3 4/4] arm64: dts: qcom: ipq5210: Add NSS clock
 controller node
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, Georgi Djakov <djakov@kernel.org>,
        Philipp Zabel <p.zabel@pengutronix.de>,
        Richard Cochran <richardcochran@gmail.com>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-pm@vger.kernel.org, netdev@vger.kernel.org,
        quic_kkumarcs@quicinc.com, quic_linchen@quicinc.com,
        quic_leiwei@quicinc.com
References: <20261116-qcom_ipq5210_nsscc-v3-0-1eaf92698379@oss.qualcomm.com>
 <20261116-qcom_ipq5210_nsscc-v3-4-1eaf92698379@oss.qualcomm.com>
 <cc9e601e-8574-49b5-bd00-385dc5a77402@oss.qualcomm.com>
Content-Language: en-US
From: Jie Luo <jie.luo@oss.qualcomm.com>
In-Reply-To: <cc9e601e-8574-49b5-bd00-385dc5a77402@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: kn0OxqKLvaAIwaTVgzneFVUGUdzTFOia
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxNCBTYWx0ZWRfX512GVM2N1JgW
 Zg66V4Fzz37gmrCq5lQlNHP7ECklX9T+iqAipUktLsk7Tb2fAAYBc3xLoe0pmNtnZ9wUzpaTuu7
 2ChnIUwTiMdVOTvX692vS7/toUGTZwo=
X-Authority-Analysis: v=2.4 cv=cu4OAF4i c=1 sm=1 tr=0 ts=6b28b5f8 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=le7G2npM_9UIWpD_OBcA:9 a=QEXdDO2ut3YA:10 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-GUID: kn0OxqKLvaAIwaTVgzneFVUGUdzTFOia
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxNCBTYWx0ZWRfX0/E7kL8lXxlC
 Ip9qC0ib+JBy2CEL4N+vVKz/YxyeTsE0ROHbmAjVwvFzU6BFMLucte1U8hGO/26jiPKNmPnCnoq
 2KapGliz0ZROTZ8++mglG93rxUmgyyg36J7/QUBKTPjzgO4d+QnOLMpoEVnto5FB5kv8KnzBr0n
 Q7rWWLYKv9MyV723CrSDTccD6cLP6Ps0QE242llFTvVx4p95Ux8t8B6+wXkhNbTb0PmJjh9bSSW
 LTFzo5aKAsvtL4tJyJ0i50Gz3OF+Ec+DisOdoipgrT7IaOaNHT9mKEkp08ITgI34hAs/gJUnvyx
 7a1QggT9uUk1YU7nz0qDOecT9UYqEUnvJlGsv+4l3fy6eamLsa5+c+De3ZVdJJUpuw/hHZo3QkV
 PlTxuifMqtMlIgmzjJDDX+A/c7uWLfO6UJZXdnksk5fs0/+h7kxrvtWgiPpPj2xF3Egw9Nmc5bb
 W46uuflknT6raLq/yqg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 adultscore=0 suspectscore=0 lowpriorityscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 impostorscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210014



On 12/18/2026 9:25 PM, Konrad Dybcio wrote:
> On 11/16/26 11:19 AM, Luo Jie wrote:
>> NSS clock controller provides the clocks and resets to the networking
>> hardware blocks on the IPQ5210, such as PPE (Packet Process Engine) and
>> the integrated EPHY.
>>
>> Note that the CMN PLL output clock names are reversed with respect to the
>> hardware block they actually feed: IPQ5210_PPE_CLK is wired to the NSS
>> hardware block, and IPQ5210_NSS_CLK is wired to the PPE hardware block.
>> Documentation is added in the DTS file to call this out and avoid
>> confusion.
> 
> But is that a SoC-level confusion, i.e. are the internal connections
> mislabeled, or is that just a mistake in the Linux driver?
> 
> Konrad

It is at the SoC level, not a driver mistake. The CMN PLL clock IDs
(IPQ5210_NSS_CLK, IPQ5210_PPE_CLK) follow the names of the CMN PLL's
output divider registers in the hardware documentation. On IPQ5210,
the SoC integration routes these two outputs crossed: the CMN PLL "PPE"
output feeds the NSS clock input of the NSS hardware block, and the
CMN PLL "NSS" output feeds its PPE clock input.

This cross-connection only exists on IPQ5210. It is corrected on later
SoCs such as IPQ9650.
