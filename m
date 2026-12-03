Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796299733;
	b=PcjSNkn7k9QEo6ahxIHaQszXZiQWsm7fKPstc8bYD+dbSqxN8gBCXCTCZP+BSK8/f7v5
	 XADE5K5KiHv+sUUdoSPiEWbZ8MQJHRaRk2tIS6c+69AIH9tM38sDw6qWnG1+yVIsdkHV8
	 //PRfqOaYVK6DMIS8i6orE3J6sA1QxKGMLatDk2FWwCVd3hs6jPoeJg4YtQsUloxGtvvp
	 Syq6zqjnTwGmrkzCShJWZHXovOvwnk0EEG77oyFTkYHvXRDmspiThzvqdBVmxKmdagw/t
	 p3kiafrii8dfFNHQfyOfdB2Mdwd2LIz3YrERV0tcjMDVE/YXQNKQHqatHvWsS9+D+aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796299733;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=sPM4tLRr3HwMA+oF1YDIC62l3xl3fTBQ4SxXWmAnu3c=;
	b=oCyvlmztA/yenXyA+v3moqL8SGBO9eXlCASDnVSjd2T8IEEpO9WO3YOQdJppMopLX0y5
	 +t+fWRoqGXz1JChgnzEVim/pdYBktDwjs26LwTvNqzzYivWNt7xUk4tE+fraM0VUtqAom
	 vWvzT04XpEV9DBwV7DcAUFP4MpNbmb2xUeuJpCe7z74np2Hp1iPAwgRLvqlOXse8UCUOd
	 UpnhS/NC/rnNP8jmmz4beD7MIA/IdiMgL3QETFwOdtRB6m1wd5LQo3wlqR75wrk1nnvMA
	 gBHIm5ScESpk6YLKgimY5fJSrxsYCeccdfT9zeBJdVQJ1Uu4ib330Xq60QD3S4BAqEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GUCQER6s;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KpRDXgrR;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6358A606AA75
	for <linux-pm@vger.kernel.org>; Thu,  3 Dec 2026 12:08:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6358A606AA75
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GUCQER6s;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KpRDXgrR
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AHVet1092355
	for <linux-pm@vger.kernel.org>; Thu, 3 Dec 2026 12:08:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	sPM4tLRr3HwMA+oF1YDIC62l3xl3fTBQ4SxXWmAnu3c=; b=GUCQER6smnjFmHPj
	uCuicqqoXFJGJXHXu+P1AyxjWPZeet9edamoUkLmt4SsbQ7j9l4UUTg0JiNQ6eA1
	X9JwktTOZa1NDiQtl9kdOaJlqFiqRUj+J9SWmmKfHhRVCcaTyQXniICOW/XMJdS/
	H3GqLeaaEfIhhXf6xhrGJtlLTu1aSBlCdCoASZzlsnV5aSfuASFCfk6N7a18VYSH
	9hYaw5AO7TOK3Msbk0guF3qRXO8o6D6J1i9toTviOd4ZZTYF3gFkLp5Fqdj1s+4l
	pHPU8+wwEuf8npijgV8Bkw2PqcHkiurSp4HbsnY4cpDMct4nEUla1azFNHgEsXam
	0OKBIg==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com [209.85.221.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jayjdtdw2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Thu, 03 Dec 2026 12:08:52 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5ecba171914so778641e0c.3
        for <linux-pm@vger.kernel.org>; Thu, 03 Dec 2026 04:08:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796299732; x=1796904532; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sPM4tLRr3HwMA+oF1YDIC62l3xl3fTBQ4SxXWmAnu3c=;
        b=KpRDXgrRS2uxQ7mdqbj+Z8CoV3w3UvvVgMbUaQ1pPvKGZ6DYHmqGnhCbeEijJsr2me
         jR6wD+fSHEiHXQ+oYHXqoi6M5QbL4BPPrjfx3aMIHgcjTkHybGl66j1IBtjtC0maSht6
         aD6qVb2TdoMkQWZrlWZhZMiXf4Qm1LNH818B9TJeHDKOW2bpM0gDmud1zEC7hg/X7VLB
         lGLVk6wuKPUcn9A0cqRV7RFyALbw3FNBwa/8/AyYzoOmpd70MMxFIxNZzr07oIdNseKg
         PWXt+eUnEw77+9w79UapkUzEH0Z7/UmKnEd2xwMKGtlsSHrYjsyDNlbR93eVQdPgktiR
         grzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796299732; x=1796904532;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sPM4tLRr3HwMA+oF1YDIC62l3xl3fTBQ4SxXWmAnu3c=;
        b=WAPZPjB8SC+Emm2eGcKNa7QF1iZA3wV7xqhTcTMokXWQ3KkRRTnsJnnkD1zOkqEJ7v
         E8EH1aknHAMYqEqGNnBDS8tnxnTVU0NJh1863G5Sr8EoiptOOSWUnQm9J/jrLC/NXysU
         a915odKh2AYUj16Nc+6R2tnqxNPK0QSZxzI8w2w48ctn8jQqQxswzbZv1F5Wav3Zugj6
         6CRGyIANXjmio/TQIlY7vZRJWe1KOsGvvfE6bNbNaDBtJXrkxETM7ODKvsraQ1IvObFK
         qkd/q1yctee0M96INmSIv8xRFbA0Uih+QBsSaoxtMRUFs3YZ2yWZ6oiOc4CtHscu8HIY
         XoXw==
X-Forwarded-Encrypted: i=1; AL+hErEhwuJZXt5x+cW6pnpyTcaqpMdxhppLLQ/unzrI3OWQkYYCmTCplekhbQQ+LIgN/PzPXUHxLKiSpQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z9EH3PASNEQjZCzFThM1E6vwsu2zBcm5kgZPhlvY6zxjTRBTzij
	/Y3N2g6vdIXAKNtUfjfjpC/qjc3lXJHau3AlWpuHJ9N0sIRmjOz/uNo8okWwBFAGxv3g7226uvX
	mVabLxXg2z4WdfuP/W9gciMfKF1giRMxusozF1IIjrHdgORjXHRdAuDi9FtNBTg==
X-Gm-Gg: AZFdTZd8bzNXGqU+RP+0wcZOvX5xSLX6yWrXuxXEe1J9XwtTuqZniySLhbqxb9/mAC1
	TINGeKRMFHz9s1sVhAAkWJemjwz+zcz9l/2OrbfQd5n0ovb+zXobTrLG90xz+yGHOIRzkdZwEwH
	p1DQX8dJP0D3Jx9uwy+1eSUvJ/9E3OzwNE21IkoQTazfrn1iw/41ieMZSxdmwIjA+SXwBc14CVY
	HJgjGmcyvMznzDFj/KHdgr5pw15zeCZvLdogYDWce2xTm8dF1qEO8Cq3t1rcNst/CYLWn+k/8zE
	isaF16gq7m+CpnpDwmjKaGxU6q6maZWOZfg/pK5sS8xViElmM1n21bRdja9uj+hbGuyy4bSRtgP
	zEeGFlzl7IGjd18H2kEYV4q4iCYOlYlI5o1TGGHIAkubAYGDs3/ZUyDPBsaE94zXTnq0B6Q==
X-Received: by 2002:a05:6123:4247:10b0:5ea:a8cc:e6fa with SMTP id 71dfb90a1353d-5f00f8d8989mr701577e0c.4.1796299731476;
        Thu, 03 Dec 2026 04:08:51 -0800 (PST)
X-Received: by 2002:a05:6123:4247:10b0:5ea:a8cc:e6fa with SMTP id 71dfb90a1353d-5f00f8d8989mr701535e0c.4.1796299730870;
        Thu, 03 Dec 2026 04:08:50 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513b001172sm1468003866b.79.2026.12.03.04.08.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 04:08:50 -0800 (PST)
Message-ID: <0b0cf9b3-4c6c-4b98-b62b-2c28072d8bdb@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 13:08:46 +0100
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
Subject: Re: [PATCH RFC 05/16] pmdomain: core: Support subdomains without
 pstate propagation
To: Ulf Hansson <ulf.hansson@oss.qualcomm.com>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Viresh Kumar <vireshk@kernel.org>, Nishanth Menon <nm@ti.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Pavel Machek <pavel@kernel.org>, Len Brown <lenb@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
        Ulf Hansson <ulfh@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Mike Tipton <mike.tipton@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>, linux-clk@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        driver-core@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org
References: <20261014-topic-qc_clk_dvfs-v1-0-3041b788e9f7@oss.qualcomm.com>
 <20261014-topic-qc_clk_dvfs-v1-5-3041b788e9f7@oss.qualcomm.com>
 <CAPx+jO8RgKnZEH=H5vD2PkXU=q6n3iApgQSgDyN8YcG=rvQ1WA@mail.gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <CAPx+jO8RgKnZEH=H5vD2PkXU=q6n3iApgQSgDyN8YcG=rvQ1WA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: w_ayZyPTFlj1Wtx6VGg6K_O9_gdVTcC5
X-Proofpoint-GUID: w_ayZyPTFlj1Wtx6VGg6K_O9_gdVTcC5
X-Authority-Analysis: v=2.4 cv=QpLLTlyd c=1 sm=1 tr=0 ts=6b115bd4 cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=MMziP-9YtKDh5qupjgYA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=vmgOmaN-Xu0dpDh8OwbV:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0OCBTYWx0ZWRfX1VdcANtbULdH
 yuNhtQ8TLCfIMFW+r1kADYOMYQMJmvgGIIKrAolPHbbOwByIVdkBG2K5J89khluhFe21pdyhm8C
 Y1Ht6P+wmxQQSJLtUzJktwboyloISrI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0OCBTYWx0ZWRfX20m+VEP++fLx
 rwUNcvf3ufckVMz41WFvgwaJgxG3urEQD4kBERGcu8gtoxkCDNKrXAWFuO9FRJMFFg1nR1H9zeU
 6DTEi/1ZreJu6Rgphq40tOGjZTaxQm4V2XB5LmaVLMwZi6/i3jSkyBTSCtkH7yYF1duZyVLuJbV
 bsMVW7mp0ezkpjBbR9+yNYm+6A4LyVEbVzvM3QZluDO+/pNIHOWebg9J3YJ6qkcb3acNaCitVwo
 PSH+YVnObLNETNaolASp5Ovrp64BCWbS1Y3a+gND2P7lk1kbriRnlvpTtJ63FOIAiqxHaDA6uq6
 m9TCPhiD2Wliq80o12GObMcLcZmq7nAmHZPrapxNWm2A8rjzNLqpRgB0I3c23VZ6Id7T9wHj4/U
 DBYevOFrf9kow4riDmsOMHA3gum7JdIUtsBNhfGpfRisG7BwRya4B70+WBjfjEyzOcsn2iTwxDv
 gIi8Wj/Ntb5PHspsEFA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 spamscore=0 bulkscore=0 adultscore=0
 phishscore=0 impostorscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030048

On 11/12/26 3:28 PM, Ulf Hansson wrote:
> On Wed, Oct 14, 2026 at 2:21 PM Konrad Dybcio <konradybcio@kernel.org> wrote:
>>
>> From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
>>
>> A subdomain may need its parent to be powered on without requiring its
>> performance state to follow the child's. GenPD currently couples these
>> requirements, so increasing the child's performance state can also
>> raise the parent even when it only needs to remain on.
>>
>> Allow subdomain links to opt out of performance-state propagation while
>> preserving power ordering and active-child accounting.
> 
> I assume it's intentional to do this on a per subdomain link? A per
> genpd flag/bit is not going to be sufficient - or is it?

Right, we have the following topology:

--------          ----------
| PD_A |=========>| device |
--------          ----------
  |     -------------------------     ----------
  |_____| non-propagating child |===> | device |
        -------------------------     ----------

> That said, I guess we may need a corresponding DT property as well, at
> least at some point, right?

I would assume this would be handled in pmdomain provider drivers
as they carry platform specifics anyway

Konrad
