Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798405860;
	b=L9pR6BDqrFoix7mItbYb+08dzxuxyoiOZ8McFlJw/UBOAfg8aJi2dgmgY6B+tIvlsQQj
	 NqYT8TNBeYXdOuLEZt2lNG9uCsH3wc3SoEPMWpiodP2W4Au5hsHZNWkLtzehLOHQCj4B8
	 GOGtLyVhV8Cz4U+NDNxml40znLw/XBpL4ODRWeveolPhmwrnZRqGjrsaa/BRGbpTDFXxZ
	 lSQry9Hjpbb0Qx4kqLIPoshnOupXMLA8NRyK9C0/UdzprAgZYoK4G7sQpP8WT7Ihc378J
	 9WHU5ip1LbFUJe8tarp2tps1We3P5CGoMeF51qlPKnmHPdFAB5XBUBUh+gToiv+SUKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798405860;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ieXNGnyNszck9ADIFRbvSDXfFbtgA3pdpo9ruj7bm3g=;
	b=lNCNNvdYLp+WLXocGPDbu+UHi/CqIxtSKM5OOPNkrOodECVTPjv9Rvov2nIq1uUCttI8
	 KQNQNQ9m38+SN0sdexEd46SXqFJK6CbDPwgx6wqWdm5fLGDtTLvU7PaYbISG3fRWQI5Sl
	 CBNc9nE28iFL4YMhEPQYbjhOj6tAMeVpI4bV2A8ZZyNF7vwo+CymxzaDB2ec2Fy2eOUJk
	 G2LKFox98L51/StIum5ONDwfNwhLadVLKhNfo0gY4J17nhNAzAw5/BDqhPIiMe/QQgShf
	 4U7oAcQjCzliLgDa4Q4LmL/Rrt0DhbLSL3YNcZf8yCidH0ds3Wm0qdLOViYrIxdDqfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y4ymvPgv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aRfuHZYs;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BCD3606A32A
	for <linux-pm@vger.kernel.org>; Sun, 27 Dec 2026 21:10:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BCD3606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y4ymvPgv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aRfuHZYs
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BRK1OFm1725952
	for <linux-pm@vger.kernel.org>; Sun, 27 Dec 2026 21:10:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=ieXNGnyNszck9ADIFRbvSDXf
	FbtgA3pdpo9ruj7bm3g=; b=Y4ymvPgvwngZqugXUfi+DWZZRl6lRHv8JgPGVAxv
	MAU2YfrB4d/rhBmXI0fk9DeLMpsrDTDENvA1TPdU54OaULv72/B822ztSiWNIxX5
	5CKCL4+fCnmYeubEuXNu8cL9TFkqrA+XSo+szhgflVcDetBG9ISOVk91iVyLva+3
	me33OokXEns1Y3tYjXadJmloNK0Y+QeQqzXfzM+to2arQjuqMA0shu8/eqkzsqhU
	UtnPEFSfkzCH3g+e849wxHqgNk2n/tK8qM6i8FacJRPGXYm0lV8isdqTBkUdSXua
	mAmj6hfIqcgECJm4IbATQt+jozObWR3bcYcRgJTGMxkQrg==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt4hrk997-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Sun, 27 Dec 2026 21:10:58 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-92499e7d218so82957666d6.2
        for <linux-pm@vger.kernel.org>; Sun, 27 Dec 2026 13:10:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798405858; x=1799010658; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ieXNGnyNszck9ADIFRbvSDXfFbtgA3pdpo9ruj7bm3g=;
        b=aRfuHZYsM+eQHcMV8pXIQqdadrO26ywuoDgns8ykL6Bx1g4CIE6EQL+DDz8uhi3UTy
         6et27h5MroT1pfUY8i4oMQVu4jj5yYREyxFNUvv+8rLP+enY0cg5CFHJ/W3cLzvN98UX
         rpTDLXcuuwpwxkSqlqWW2IUSodBEW9cPTqzUUaHhcXfwSkrNy2qr1kWVDxiVVF4DnlYI
         uW5QSSdy2bHbSDLv8ffuGCB9p8SxSFXtYoJ6iN+bgCK2WV9ZgqZZON3/HLgiW2PkGGUl
         pmUAKJqwaGq10WFrIvQuwvpeZuXSG7P8mBpmmSYq/1RrdI3tWus7r9+ogXAbRMga4wgi
         uRNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798405858; x=1799010658;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ieXNGnyNszck9ADIFRbvSDXfFbtgA3pdpo9ruj7bm3g=;
        b=Fe6SMhJZjK05MMvpXcH0LyDrjZrdQL49yRVgsbmP1F2NEL+uZuTe7JxnUTCL6dXeIi
         otBOYzVTxYDYIoWDYoYF7BWt0ROkrmNYg3mrq0MzWsyL/6hMeBid2V6pEdb9GBv8oyTC
         M30nc29G2e8vz34TfklGXWXrL2vMpV+MshCDCzA37MqblW3PBOsV8pcb6YC04oL7sYwy
         +zYV/X7jC4bSy7OeUYDmEgHMxobXBQDZ4aWYNcKLqbeLXxIG5X+VcifMzbun3ApQLlNZ
         oxXI+TrLDG/QgjxD2j7g6jyB3IRBiCCvMVLdk9MMq+NI2TSpHbET07NBU+2Jq4krDUoH
         PJbQ==
X-Forwarded-Encrypted: i=1; AL+hErGuSmfLUSr7zVVGTQuzZS3VC2PH7l5XCIlvN/lVovGJAk1kyiMl3xqmqofuZ/0NUFpdPayUvvcnog==@vger.kernel.org
X-Gm-Message-State: AB4q+uEGKZXcnDu1ewEZqtDFHxAupbNxx3D8/AMHzWC25eSV1vQKdWfi
	6MSLQ7COV4XIjjlTsYxlfudRafSq1ZeHUGNL01GsGzUwnfrfJ1kZB6iLx9j1gN7wNBgGKbQRjSN
	ypBJoRuijsoLscnNaSfiTSJ3POgxjIIUIxI0hMWGKZJHDkUoZjZKz3yIMKVXMEw==
X-Gm-Gg: AZFdTZcMLJfNwgPbYxXl57vxUlK7sRfQ3Xvgflc/2o5Gb4ldn6n6Twmmwo5tzQ8V4B6
	BVrm8gSawUErGDK6y5UpePc1HTP3jNLjNL7eLW17H1WgcsqjpKIl8V4/njHYUGd29JIsZ0Cuj/C
	v13MekcM4V/tYmMgyecUS3dNHQWzoEmo2rORK7dkZ4D9Tl3r0pgRHe/+k/T+G3fVej789flD/2S
	lCc/QGcdchtIyiPLM92MWwiPnrvdhDB77iZ5DrN4wY+WU/Ut+OEbjGRt+auQUDszbln7uDjiEP1
	MO5/CfSzCysdUA4W7P+uvyQFHfAQz6VaQP5u3klfAuj3pPKmO9pdV//5VkT9bxabqSwZbkoCqgG
	0J1Fe67WtD7h6mfOGr+DlTzCkDyWDm/pa7aF/vpbzKcEU/9SIIX2vljaE/KsQfQ5WYhSDUku3TM
	XRS4F5Ka4nPHM/2OKJ7pjqOvF4ZZOKqo2P2B1U9KQtNOs+1jLRmc6OEqnvT+A1CKQPWwTBBuAN
X-Received: by 2002:a05:6214:d4c:b0:924:991a:f8f6 with SMTP id 6a1803df08f44-9249fc8afb3mr348481916d6.31.1798405857566;
        Sun, 27 Dec 2026 13:10:57 -0800 (PST)
X-Received: by 2002:a05:6214:d4c:b0:924:991a:f8f6 with SMTP id 6a1803df08f44-9249fc8afb3mr348481406d6.31.1798405856996;
        Sun, 27 Dec 2026 13:10:56 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57ea0a4absm4869355e87.50.2026.12.27.13.10.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 13:10:55 -0800 (PST)
Date: Sun, 27 Dec 2026 23:10:53 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Xilin Wu <sophon@radxa.com>
Cc: Georgi Djakov <djakov@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Manivannan Sadhasivam <mani@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-pm@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] interconnect: qcom: sc8280xp: Keep the PCI0 BCM alive
Message-ID: <vir3dubtow26paleqh4k54zxjcuadv4e6sd5zqs7rhdpye4tab@lhv7laumnf6y>
References: <20261227-x13s-reset-v1-1-a27450b61f62@oss.qualcomm.com>
 <764927FE16AEC66F+56b855f6-2180-42ae-a469-06e8f87f1f6d@radxa.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <764927FE16AEC66F+56b855f6-2180-42ae-a469-06e8f87f1f6d@radxa.com>
X-Authority-Analysis: v=2.4 cv=OfoNnRTY c=1 sm=1 tr=0 ts=6b317ee2 cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=VwQbUJbxAAAA:8
 a=ksxQWNrZAAAA:8 a=EUspDBNiAAAA:8 a=si3SlpV4wafkLxlEM7gA:9 a=CjuIK1q_8ugA:10
 a=1HOtulTD9v-eNWfpl4qZ:22 a=l7WU34MJF0Z5EO9KEJC3:22
X-Proofpoint-GUID: CSBLJ0UgrmJohi4w115hdwnlL6_7Ss_s
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDA4NCBTYWx0ZWRfX5RDtPcsqo9A/
 ufzYfB4D95I2vRtuDxK2MDO7JcVIJ2I7Usk3b1o6OFvKM/iMYQpvo0o0T7V6WrPYQDZJvzvtOhe
 u0lvWxFAy5qF7ZO7Z9g76CK61FqnrWw=
X-Proofpoint-ORIG-GUID: CSBLJ0UgrmJohi4w115hdwnlL6_7Ss_s
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDA4NCBTYWx0ZWRfXz9xdg1qMwQh6
 fwGLE1PSQyg8u9jQ64GEgmyjQPMEpOOGjrFSe3+iBzXgX78IaTxH1lzEYYTNNDYhBW7xHcVPeKK
 xpj7tp8a1o5uVb+pw0XAeBRA4dchOEyvZTchs8S5yQwRJaim6Bi7q33dTdIw8mYPdS4n2ZlRViq
 9RB2w0OThw5Pv0qGz56oCGkuIQ/Y+gtV4UI/j8LkP83BfKo4bIfDVUGvErr5TOmTyO3EsD5vrnl
 Bmv3yxRBQHoWzXVcp/Upoiy8IAXev3N/i49baYczYZDHqqpIiBuGHpwkpnwsN2HiyZLFY+CXpIi
 uRBH37xy25EgGNVqfC+0iXudYkeT5vGAGanFSIBPDYYIFChTVfrqPo3C3CZeBZjh6HIxniJav2o
 Qu+5oxkUQl/Z5zCSutzguLWEqMBQi/ins7pgajWEDCul8E2lT7CQXQChZ3RPMD1vEbxW9N2BBcZ
 v0xQPFZsl4MQlWq550A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-27_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 impostorscore=0 spamscore=0 adultscore=0
 malwarescore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612270084

On Sun, Dec 27, 2026 at 11:12:24PM +0800, Xilin Wu wrote:
> On 12/27/2026 11:53 AM, Dmitry Baryshkov wrote:
> > The Lenovo ThinkPad X13s resets when resuming from s2idle once the
> > interconnect sync_state callbacks have run. Since commit 2cc0e7454c78
> > ("PCI: qcom: Add D3cold support") the PCIe controllers drop their votes
> > when the links enter D3cold. That leaves the PCI0 BCM without any vote,
> > and the platform does not survive waking up with it off.
> > 
> > The problem stays hidden for as long as any interconnect consumer
> > remains unbound, because the interconnect core then keeps its boot-time
> > votes on all nodes. On the X13s it shows up as soon as a driver binds to
> > the video codec.
> > 
> > Mark the BCM as keepalive, which provides necessary votes and still
> > allows PCI0 to be turned off while the SoC sleeps.
> > 
> > Fixes: f29dabda7917 ("interconnect: qcom: Add SC8280XP interconnect provider")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> > ---
> 
> Hi Dmitry,
> 
> Thanks for looking into this! I posted a patch addressing the same resume
> issue earlier this month [1], which includes the same PCI0 keepalive change
> and also marks CN1 as keepalive. It received Tested-by tags from Jens, Eric
> and Clark on the X13s.

Excuse me, I missed your patch.

> 
> Have you found that keeping PCI0 alive alone is sufficient, without CN1?

Yes, in my tests having a vote on PCI0 was enough. But there might be a
difference since I'm using X13s with NVMe (while I guess you developed
your patch on Q8B).

> 
> [1] https://lore.kernel.org/r/20261205-sc8280xp-icc-d3cold-v1-1-931b141891f5@radxa.com

-- 
With best wishes
Dmitry
