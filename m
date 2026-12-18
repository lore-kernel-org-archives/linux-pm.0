Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797600313;
	b=vhai85tVu4dnkca+scQDiLc5XGuFAsm/HpLo7OhTN65TX8Zx19boBaYpLNkPxf2C1jw5
	 coUVjegk7sfZEfQaQyZ2pabC2bhuPHSM/mOhj7YNpBhqHnI2jIRXlgVwj9vVrhJ2qp4TZ
	 iGQjM9YWNOOOkpxlGH91H/r8NO56H60tO2bbh6R/ZXcDmkeKtDKhZ7kSH+c+UHB3semMU
	 BscgV8TMDowrc+0M/TZq6McrWwslDWQehi4fpsjrML+G7CnSHoScGEZvhUJ56yAcyucWt
	 wouMyrS/Rhet4cEr4qUwsQkkuKM/ESlZ4tPkNLltb9F4TkysYfH1URuck7rCoeNKROg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797600313;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=zLKruGfSCkrILoZNxTzei2NMO9RrcTiEL19v7DGkWO4=;
	b=O7/3NpncpJ0g8CUdQv1zKKGQshtvoWmQx0FhpyrKMNTI2429+PvU77ovOLMssDbCJv3C
	 IrqPBjtERikh9VHpnQd8ZmNZQQgzp4UyZhqn5Pyx3uruNp2KZh2yN8z1ZMqQBcyuVA0OJ
	 le5aed8WVLWqlyK1kUlUsn+mk+YjJhoyBSfa00QMednwI5ALG2E/kjDHwYFgOaRHS5v8K
	 JGIrc6HfRBypwf2VC4b5cGN0csqRh1E8ghW7EhsuWlszNMNwOtJTkpl3A0UXXNXZKdbbF
	 lWXMOybCAK1A/uimZgJ/esiNjFfwvUD0sfYiDh1cD4VztW4xELtLUKmUM2j6E2hccZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AVUvFPUu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YgqkRooh;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99FA8606A331
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 13:25:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99FA8606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AVUvFPUu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YgqkRooh
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BICbFGf303303
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 13:25:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	zLKruGfSCkrILoZNxTzei2NMO9RrcTiEL19v7DGkWO4=; b=AVUvFPUuGUA4ZFU7
	M49xngMcD4A0XbqKnpPDfq+Fj2i6zuYOKHfBbUrdNQd308LJz7oL/zuWahYQG54V
	nMjMs/K7bN0TF1wChCdvZDjMh/2CRPR3fGsgS7ygBGxkm5hTNT41on3QBuB5V1PA
	6Okb6hIpX+sxi/STrnI2/WtntuH9aKc/svJtKWH9NtF87w/GS3YSVaKmJXsq5Whz
	T5KBJsdJ8OthYKXSUef0smysblkZFNryi1Ji7H/rh4pPzqhAtDfO06Jp3KPsqkP1
	z886luKz4poIr3XGMNg4Qiai03WO8ypZ+DrCZgzLJwzqaej0Y+qvClB2lov/beci
	D9ZSpw==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn50e05v1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 13:25:11 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7dd741db23cso34124137.2
        for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 05:25:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797600310; x=1798205110; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zLKruGfSCkrILoZNxTzei2NMO9RrcTiEL19v7DGkWO4=;
        b=YgqkRoohAedwx2q+cH9GctxaUzhKP8MJS1NTxlvAXU/61jYGvvUoMGhE7F1pkPITnw
         /0gOgspFn5RD8iSj7PpufR9r+8ktik2Ig+D1q9nDs6ntRQ+PRQ4EPuraEUl8DszfQ20o
         syY6zsBjwIgfYVxXkOt0rfua7uqZ+9e1oM7wXvC265uq1iIrCi6GxyFaQKgicjz4Ks3U
         4Bq3zhFcrLPfGLGe1EsDlAxQwh8EKkCgpwZEtHNDtgtdZ0jBg+IuwUIEGyv7XhYv6Szx
         2e2zngNg2NsE28pjHKSKOLqXbmbAel7EfTd8i/M0tT8M+1+Q3mZ3dwhnq9/vcjeoQvzT
         /Cfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797600310; x=1798205110;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zLKruGfSCkrILoZNxTzei2NMO9RrcTiEL19v7DGkWO4=;
        b=rak5c7xBEwxCRXcEMZg0Sz3DNTQotmyCD6bSids1/stk0T87glC4R83Tx8KnWK2hU6
         FuJUKpoQaEZLSP+9osi5jm7ZJkYKTody4kd4R5DeyX/ofyUsF+7IFQBvRRXgZIgNf+XF
         gKN5rJhqNIRKr2+vuIXW2kMJuwyk/i1DkUuwYyPfS1RfbZbo0CEQWa+PjEUl4HN6EVUA
         n4V2WO5HT5MOtp8LObWLxPzWKnoiBL96VJgBb+r6FUHnK2+u1+MS3vPoYdvmRo9XLi4I
         9en87bhlNDwUlxxej9XFev55Q1Czz40pTyk7QWM2TbBtQ3rnVAkbCL6E1iTYM0mOMPE4
         5J+Q==
X-Forwarded-Encrypted: i=1; AL+hErHexffpiUr0U+YLmrLrZWKERZZUN0Kjkl/1vnCmSpijzd1ZQ6pMOZg2P8VBa8+Qn4h54GawQNeMtA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGm2EniOu8jf9kQmVAoi2WMBWLEp9FZnZpW1DU6AD5Ci7c3Klxm
	nP1vg4FD9d6MdS9m0eKk/ypH+hU8x7lKOfPsbLkZRBpAt5LEEo5VlUnJKUgUXxjue5OAEzMq+C7
	BxOyneRZo1yG3g3cVfzBNBOxSpkwEs+RI68oQRzNF0QokxympTopJwnz7BEUoedBlpireAw==
X-Gm-Gg: AZFdTZcSPehx73OWsJ61Ki/h+jNi3GvLvBwjBBq7EQ6ckRxFdhV/VLMLjEBQ0joqruw
	kO2AcFUYNsYBkWmv3KVuU2NTKFD/OSsnJn6FbcPvzTNTPpk/pm0o2QddScIp0srYn0yoHIBxBh3
	PYJa1nSAgaLNRl/6a4KtVVEHS50o7+7W8aGBAotvvOm3PCw5IO73egnlyw1uu32CdQgUj7JgcCZ
	ONC8O6hIkUNh+f6kEcStb4G85snRRmkl2VUHz0pdduwmKdMnTruHE99PzK1MO1rYkTNnux+NWvY
	wvxVQlXc9yULQ/dPU4e+GktNE+f55nLtIT+n+ZdfbfXNeCJqTuPgSsrHGACLUdAxc8yxC7cRO0z
	uxdrPjywh5A92dmcXscK3NUdI4AaXnZnZZEY3Td7c+uYFIbVT0gVyOgMXLoV6ioaRSQ9VZq115x
	ZVr19MYw==
X-Received: by 2002:a67:eb5a:0:b0:7db:1a6d:5b2a with SMTP id ada2fe7eead31-7dd6bd400e7mr2809721137.0.1797600307795;
        Fri, 18 Dec 2026 05:25:07 -0800 (PST)
X-Received: by 2002:a67:eb5a:0:b0:7db:1a6d:5b2a with SMTP id ada2fe7eead31-7dd6bd400e7mr2809683137.0.1797600307334;
        Fri, 18 Dec 2026 05:25:07 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6cb55f0f2adsm1620486a12.32.2026.12.18.05.25.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 05:25:05 -0800 (PST)
Message-ID: <cc9e601e-8574-49b5-bd00-385dc5a77402@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 14:25:01 +0100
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
To: Luo Jie <jie.luo@oss.qualcomm.com>,
        Bjorn Andersson
 <andersson@kernel.org>,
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
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261116-qcom_ipq5210_nsscc-v3-4-1eaf92698379@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=DbaCOftW c=1 sm=1 tr=0 ts=6b253437 cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=ZWAtO4WHPcvey9G0lJUA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-GUID: 8kd_6WBHFISE3yoAtLaI5XcGJlhewx11
X-Proofpoint-ORIG-GUID: 8kd_6WBHFISE3yoAtLaI5XcGJlhewx11
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1MyBTYWx0ZWRfX54P7iLsw71ZA
 zpjyQXSFuqP3IQ4XxtHRk7l8ccnru48QipqRoirszpU+6ScJC8YFtFiM7j/Ow1mqZuRc2C/7PN7
 9E79tSN2ifbKeML+QLdKHOIYp2gu6FI3pV3aljdYqBrEqXnb505p6PgV7D4ijNCR1w0j59NU5Pe
 91Ddq5tBD6O3BzqvRRgM8AC89/VTwsjJqy0x5L7b3RyaOCADMjyQgDZz4YvBJnMpkJSKJhjSl0r
 LPXfMgSDTbkrTPQy2IA8le5rlS7Q2NHqV0zLFxlEi9+fJcso4Cxx6yXOMHTvqh2sg1e8BEwOIfV
 NqaWFFzLi7EEueqYy94E20EfNaFf7Trg7opsF4wcBc+V+2lOHAaZNI0bHu3VROJblVRgIUWlq0J
 PxsYnYKudVH1mwcK+VaWQ0evP78RSyN0rKtLNz7T8JhrDGDhE4/9kjEV3u2V3LE0zvyFPOlfwPC
 8V7xHOM/yLyUrFks3HA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1MyBTYWx0ZWRfX37VeZS/FbJOJ
 sWl1Df4Js3L9fylxx7d5yBOjTvWos0ESbig8eCyGkoWjrmN+n+eze15Sio8czlpDbqGOr+1bCy2
 IRZnDS8Xg4vgoC/e8gKKhIQKcqYyM/M=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 suspectscore=0 phishscore=0 bulkscore=0
 priorityscore=1501 impostorscore=0 spamscore=0 lowpriorityscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180053

On 11/16/26 11:19 AM, Luo Jie wrote:
> NSS clock controller provides the clocks and resets to the networking
> hardware blocks on the IPQ5210, such as PPE (Packet Process Engine) and
> the integrated EPHY.
> 
> Note that the CMN PLL output clock names are reversed with respect to the
> hardware block they actually feed: IPQ5210_PPE_CLK is wired to the NSS
> hardware block, and IPQ5210_NSS_CLK is wired to the PPE hardware block.
> Documentation is added in the DTS file to call this out and avoid
> confusion.

But is that a SoC-level confusion, i.e. are the internal connections
mislabeled, or is that just a mistake in the Linux driver?

Konrad
