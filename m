Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796986916;
	b=SDiS3/d0aPHhX/lMKbu1F3ZV6IlWn5s4sOcmToJQJi2D7z6kwJ6IWqwzo+fkCRxcdsSQ
	 ydg2MRxd2OR9oYrt+LUbKxLfbenp3p/9jeg7/3TRnMskJsU55hocgxZEmBaPCrcufAL1l
	 tBnUU2MR9QMV0bsPV5TRoQqFTPPx4LGlbgxL5UqdluJuah6dUqvEfoLkpkhZM9Av4BpjM
	 EN6w/BA6U1rlgLAHlIaGg+CN7mt8PGxCO9eOu56tZqDRjMfNqDAD53OmR94ImwZwV9+aq
	 ILWHZgrF8xmJCp1RMqZolOod6H7UXPmto6Ttxjjne9EvahEwhZ18JmkBSpdXA5ccRKw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796986916;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=D2QFSrF4aHEbhjwhMnL3jfeeGPpr+iRrPtt88uzU8kA=;
	b=3EnH+KuJnfVb7f+4FN1Qu0S0EO6wuEjz0zpEl83MW7/8qCuhPiJ090tb0g189JJAdEi2
	 L8+FwgjfAakzcd/dZ+xFRm2phkolXx4Q1rvTeWKE6fR8nDjO6GgpVfnT59ts9+EWiv7/9
	 HEqqh26hPDqKKB62mUOGJC9XkmP4GplFHKT24D+qJbXSe1UMtDp3AvVofNQLnXOHIwiYL
	 yP2KPLEAcnFhbKezJJv06HOOLxD5LaQbChn5hebchojt/Gl46qtqtHgckDnwWuvXXqo8/
	 nKZEzarG0DbahNdRGsXPBT7bILCjPiesWVVBla1psUhixCWMBKG6Xqg9uKFxOA39WQQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PzMHNrH6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=J5R9YHrV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 355F0606A31D
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 11:01:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 355F0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PzMHNrH6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=J5R9YHrV
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pBCM2380285
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 11:01:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	D2QFSrF4aHEbhjwhMnL3jfeeGPpr+iRrPtt88uzU8kA=; b=PzMHNrH6jD4ZAmRF
	EkOTqZsnbFNMKeBYxaxnJOfMVwa5Uu5u3qZ2J12PC6KRXq49SCRCXUbn6ZKTXk3d
	4i+EtCBi1iRAGhbr6w5ONMPYkhgxJJjWzjb2n2/UyGDjeTt067juQtIY8YkRVLGH
	WDo3edCOXjb54JJ/sLsFIweLQ6GvxRbllCoS9RxkWdJpavPWqd3eP/5r4FoXTvFq
	i2cI2VGAHTu388O2B525f7U3321XgrJw80Gnv6WefWJrHh3ViQIj7r2LwacZDki9
	WOBIAx+V3Lqzz8mTs3FruLj9jwo7QKRMthmoe4ABXQqBgRiUHliWf3n/im5tzu3L
	QslC4g==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg6fba3f0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 11:01:55 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b427e5a37dso795424a91.2
        for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 03:01:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796986915; cv=none;
        d=google.com; s=arc-20260327;
        b=gUcWzbjbV/HvfiS52DZnSiihO8gT+1z2sJ1DUTd876dO02nvW/fWX4kru3cjpWp+Go
         nKPobkKyeIf/ICOxm6q8EHXh6SvaUjLpKr0eDOE4YHZANFwhKOrHApzHoVfw6Cs+OScb
         QZMrMnhTYfwhQemIzMocHhWZZXQvE5YQ121G4GG6upB18sFIaR7c7lxlR8ot0FeqIPfn
         4bEOjllURYkifCLCjVAqk4F9fwketUCn77slnXKcbBZ9VOElQuV8ma3bK2fGjBJ9ZTGz
         FVH02l4N78/82iE3QR2g/sBCrvnCfJ4rFJbklPeFaoOOrtLPrdBqCiav0ryAoSUjGhd/
         gfjQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=D2QFSrF4aHEbhjwhMnL3jfeeGPpr+iRrPtt88uzU8kA=;
        fh=BLSosJUHWi0r2e3Uyo3T3YrixWdPTmXjE8k2cYFJM8A=;
        b=bUaQCi1ubmwM4U3aIsei2R2D94O8mHYwlP6jhnZM96SBbyTAbCk9bbRnTeZsp4cDZf
         w3K3DA0mJNJeZaIRrEzubGvj/c9ckUL9zkOqU86SMVY3gnfTx/ixz7QuvndLCfSPKUML
         BYy2SsYf9BeozjdvPOua9aUd3atgP5TCUa9ZhVX32OH2wRysYHPwHsSEKUckjFnhazcn
         2od4hLYXYCRpuTMzxOsptC9EqhSNPNNw7/4TzZE3zQUbb3DAfp9FB1BejpR5jDMe3E8Q
         nYoJV/HzH7JosMOb8WcJ5KpYww5600rnqRMSWGzVUm4GDk6e2ZBaYjSbiO2gaC9iNwTx
         NnlA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796986915; x=1797591715; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=D2QFSrF4aHEbhjwhMnL3jfeeGPpr+iRrPtt88uzU8kA=;
        b=J5R9YHrVRuM0I+LJ5SCyukdMDbucBlbaJ9etwFzFeMOYxz28wBR2TnuqnG/Qg+lH3K
         hB6hQw6E9FtcsZuqAsv3IxZk89QRkgbkUh3GZe8Fu11KK4rIt705w0xs/8FC8/c7CCh6
         X87iqLWPj2uDnons5OxFzvSQuZheFRpIRhmPIg73xzEGY7ImazOd6BaGC6fyrTlh80Xl
         zzlUvmyi1yNeAWJKBUYfZgzq5jjbp24t4Heup919JNvEhLC1g//LM2Rs38G4cVsiqCIK
         hAC9odTRnBX9DYnQZ9q92M9/Glj65Soc7kaolij/5HpgwqN4hpmVV3YdAxZFq/QvMaY5
         4rig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796986915; x=1797591715;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=D2QFSrF4aHEbhjwhMnL3jfeeGPpr+iRrPtt88uzU8kA=;
        b=2iC0Wzh6w4dNRq9KOXklgqRYohHR4Yc6bk+b6j77wsoxC/FiQOrMjSITrb2VH5bjrh
         z9oMCvDBRAFSseOPiGKnlSN7aJO96qg4Po1mPp40/2RrbaTRkOX40INCRhyrlsGQTYQE
         gsY+1CbCq77s/isNLO7idnmNhF+Lyrc0UylRJpV3Od+VqLliRoCigEVE1r26GMAEfMMU
         GGR34IgK0i1gqarBsv0QiZPNQm5EMYyKFUS+eEPl49+J9dKex9+PaMy5bZo+qUSDe87A
         uymR/Dsh0nkHS3kh6/2D9PGOPIbCRV+ypaRwxs4A/JAAuDJcGTgz/Kl/+HLHp7QaVJF8
         AabQ==
X-Gm-Message-State: AB4q+uGb4nT6yuVB6Tk3JJy0JAoI2TcSD1hBqSF91X+HOEWR+QLVJX2Y
	lxZyq1DquzENVW8pNnNjsv9eP75kD04+bMZMdJnB2C6iIlAND9tDo2LRRtR7G08etQU2FeWoBh1
	U6aBiEJTnBD3nVswWKrkPja0NAxvL2j4NRHlKoKEawTtV7BQ1OsV79KFlHTKxCRUA3/nUBtdsfU
	XQoHmx1LLQ1V1xRQ2FN0oB3idAKVEkodae/rnN
X-Gm-Gg: AZFdTZdjYQYoTAUtqFNkSnqwAKaQSPML2msDnYk02PZGzqLPC7/FJAP2jjDeQrIjSyw
	0vIrJQeFM78lYOR45/c0sZYlH2H8uezJalaHQTRNNm/u97hyX4IBM3plL3pQNSxqlNF25INCvpr
	CfMV8bduSfyr5v+q6S8ITaN6wK2riZxx2HWpPmC1ssAplkCCsGjVWLJvImdPcCUbGMXG25
X-Received: by 2002:a17:90b:4e87:b0:3a4:6f38:f2a2 with SMTP id 98e67ed59e1d1-3b8ba6ac7e1mr1842981a91.25.1796986914440;
        Fri, 11 Dec 2026 03:01:54 -0800 (PST)
X-Received: by 2002:a17:90b:4e87:b0:3a4:6f38:f2a2 with SMTP id
 98e67ed59e1d1-3b8ba6ac7e1mr1842948a91.25.1796986913939; Fri, 11 Dec 2026
 03:01:53 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAJh9TS+k9P7bpa5gW+XV_da6JvA6TOGFJEdmsEmAULNAiZTBaQ@mail.gmail.com>
 <CAJh9TSJWr8eLG=9_UjwdOqwUqfsCxaAJb8NUUJ9NKjnmPcLSPA@mail.gmail.com>
 <CAPx+jO9x304geo422e6PGNGPNsgSPAKcqUUyX244jOwy7fNw3w@mail.gmail.com>
 <CAJh9TSK0CJPWGFQYFcWmA4TqcZuDTdrmOduBzZHVgSQVomCZeg@mail.gmail.com>
 <CAPx+jO89BqvJuoYUddKvbgsuOeJEft5cFp8HnS=04-Y6uASi3g@mail.gmail.com> <CAJh9TSKsMf7FGkCvX9riuLWHo+uqLpg_1Z5aX5spE+euLz3USw@mail.gmail.com>
In-Reply-To: <CAJh9TSKsMf7FGkCvX9riuLWHo+uqLpg_1Z5aX5spE+euLz3USw@mail.gmail.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 12:01:42 +0100
X-Gm-Features: Aa3M54qdEo0wb6wrnYzVKvu_y8TWUrnfNF_5kkk_8QxWxG6EL-4c-uvRoE0mPJ4
Message-ID: <CAPx+jO-FsSPYOWSjGC8q9ADmnPiW237m-UZpOjxd7nc13G9S5g@mail.gmail.com>
Subject: Re: RISC-V genpd race in OSI mode (genpd domain power_off vs firmware
 suspend call)
To: Jimmy Ho <jimmy.ho@sifive.com>
Cc: linux-pm@vger.kernel.org, linux-riscv@lists.infradead.org,
        Anup Patel <anup@brainfault.org>, rafael@kernel.org,
        daniel.lezcano@linaro.org, Paul Walmsley <pjw@kernel.org>,
        Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>,
        Alexandre Ghiti <alex@ghiti.fr>,
        Samuel Holland <samuel.holland@sifive.com>,
        Nick Hu <nick.hu@sifive.com>, ulfh@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0MyBTYWx0ZWRfXxHYFtdhIwW2s
 zuGNr7VeSrgEk3vBXvBUccuCQvCLDy9mdjT791A8uKgC7vC2J4yK7s5wQ8o2t1uShn0OxQsu8cQ
 aWTtfebJaVYk6aTOEXLulw9i9b6IwPw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0MyBTYWx0ZWRfX0ixfyzo3OAK3
 m5HHPpFvTdopyys+dU+UAfaz34FvRNTGnYtI18SHz/1RCs4hd2vESY/putAwprvL7Wc335ufdje
 Ihc4JahZR+2ekfZgvzYiyXWBS/Dxyva5+xHFPOAAHlDqcaL3ykzAWZsAMeWiV8dhqqBFXHlmsC0
 XTBYOx9ByZLU/C8mUjlYPE5h73fElW4LEqeAmxv9KuQ1ZJ134+XgZig/JZk0W+39ZTp8DTDrj5z
 u1WwyBNKZm9mDyqMOTqOij8cK5kRZlBPgAgUsapib3PpySv0r5xvdswpME30hJFCS0D6z7l82Wp
 TvcLA8sNe6Q2dskADwpQVErE50alrf3QE3FgqNxa7oT/5aJg4PsuEoNRDsRQUcxFcJeyyJ8l3W6
 +bpiFTHROKBPAqzYeKbqPP1x7wA50aXeEvucSuQaH5wtvJGYakASZZIHOxKYKdP2+LDnDWZ25aC
 Lc5WJivTbb8JShPpCTQ==
X-Proofpoint-ORIG-GUID: 0RGrCmAOCp8EmNEXG_aUWNsysYhGlujU
X-Proofpoint-GUID: 0RGrCmAOCp8EmNEXG_aUWNsysYhGlujU
X-Authority-Analysis: v=2.4 cv=BvoIUoX5 c=1 sm=1 tr=0 ts=6b1bd823 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=YMgV9FUhrdKAYTUUvYB2:22 a=pFyQfRViAAAA:8 a=nInmj4XLgnY5iREbJNEA:9
 a=QEXdDO2ut3YA:10 a=rl5im9kqc5Lf4LNbBjHf:22 a=oJz5jJLG1JtSoe7EL652:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 impostorscore=0 lowpriorityscore=0 adultscore=0
 malwarescore=0 suspectscore=0 clxscore=1015 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110043

On Fri, Dec 11, 2026 at 4:23=E2=80=AFAM Jimmy Ho <jimmy.ho@sifive.com> wrot=
e:
>
> I'm confused about "the FW knows about this and should prevent the initia=
l
> core from being suspended."
> Can you give me an example of how the FW can prevent that?
> system suspend is issued in linux, how can fw know "core1 wakeup ->
> core1 hart suspend is happen after  core0 issuing system suspend"
> e.g.
> the case will not cause race condition : core0 issue system suspend ->
> core1 wake up -> core0 fw detect core1 wakeup and reject core0 system
> suspend
> race condition case:  core0 issue system suspend -> core1 wake up ->
> core1 hart suspend although system level genpd remaining on -> core0
> fw don't know there is a core wakeup and suspend after core0 issue
> system suspend
> Kind regards

Sorry, but I don't have the bandwidth at the moment to explain this in
more detail.

I suggest you have a closer look at the implementation of PSCI OSI
mode support in the Arm Trusted Firmware code. It should have support
for this scenario, I believe.

[...]

Kind regards
Uffe
