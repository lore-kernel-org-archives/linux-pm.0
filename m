Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797004364;
	b=UytN+R8C14Ttjes5YQQmflLbpfbksrcsqKAttoxrtZXCgoazQWZQ02s9k3sgTCVhB0id
	 OfSN1PzEr/+iyrEwCA8+5N3sUbjOHoUVIg6+o4TSDANL0dYTB3hQV+tdBHdoPdnpTbh5o
	 TjqpNH14jPROjfw7qAzDjZvc5ovHUnk88RIcEL861czfAJ5ljvfV7jRlTjPkZ7VaQQtyo
	 2FHS95U6xKSYy26QiMe3uajjKhSrFvAPSJDXpi2Orz6fOdjou57Raa9ch81NByuxHGbXo
	 JDQ8UoBWyhLzJKQjJ2+IAWvlVnT8uQysLksc7ldlDFqlWHmPc1T0MWvgXqM1rpRaWIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797004364;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Pg7nzZThboMVaCCFqpoqdLvVn9xVPLuskB8SGRA/dN0=;
	b=KRknhoaPIPOHKg+ijVOrTTo+bkTBlasc9a7BaBOEuXN3LC7N6LA5mNDd1W6+g4qYtCog
	 0hg7hdLSbgZMWVAdrCTS7o8p2RQkqmNd8lk4ZVW7lJQETm+nfL2thwrdF+JcwyP8RXDll
	 q23iS14FvFOk/3kFSBrL5LFRkZ8Mo9ANwSeMN0uAlQY/jq5OtcLPZEDEeG8ZuHyAP1Jsn
	 VU1OmPxzMIi38afPeBdq7RVU23NM9w5RiFoVNngfhRhKDcncxoDVDmnRMwodsYawq48Lx
	 4eoTq5Hwtl+AoS5Dp1CdisLBG5kqh6Dax5m6n6GSPqaLQZkINoNUvUJb1FikVX+xJWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=V+4kLwGQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XfRWHlFw;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D16E606A31D
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 15:52:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D16E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=V+4kLwGQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XfRWHlFw
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBEvEOp946239
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 15:52:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Pg7nzZThboMVaCCFqpoqdLvVn9xVPLuskB8SGRA/dN0=; b=V+4kLwGQ1IAYzG6b
	rO3VRkKJShgx7yzjEjjU0iPprZtrePV0MEslZ3PgNzuvH1yWbf0VMUjPreFjMPQB
	FvERnpW5+D3Bc7Gi94Qi2sLqLVM4MzyBE1Rwb5PJo0/2Ftd0talBQWwqLpzBISGC
	d2lhBfQj/uW42MxrhWaL1YR1mweT5I2G/CEaN2TOsj2kdzAeP7AjfxTdTQKV3pfb
	s477a7rwLBHJqHHRkDe5yyseGhhFsoYBCOvAXeg2rd8+jHcC4WSmusF0+OZ0JOrz
	PRx5AJhYtsGKk9hBZ3l9HCRvBBnFU9ThJugW6G5LBgIcuGSbMb1s0LdU5aovVHLD
	uzJgsA==
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com [209.85.221.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt8j3ac-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 15:52:42 +0000 (GMT)
Received: by mail-vk1-f198.google.com with SMTP id 71dfb90a1353d-5f1210f6638so28746e0c.0
        for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 07:52:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797004361; x=1797609161; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Pg7nzZThboMVaCCFqpoqdLvVn9xVPLuskB8SGRA/dN0=;
        b=XfRWHlFwcjROhqDDmTXtbwfr9riMDtrBXSAPxWnBsPuu4huw8ydaygIWmWSuW379kQ
         +w6t8/OyTjRqjsGM2rkqAGTEGw9KvrEon45YKloO0ayLlAFCnkse4j4k0FNNWp3Z8Q4m
         ScB+yYF0/f28KkeOW2PFoLYm0Cs7ryHiLOUCaoueIy2oZWBAThKanwTBbP6pUEUlL7f3
         pG4cLitXTMovsi5u5iFgICGnjTNuRjVb8PlOGz/idPBgTVAAnbUASJNqoBV2hJF+vQGr
         CkB//snnFzUp3CGsooVdGbVOjVXhRmCXZ4POYH9SMA2NWiBsMD8t57/Uusp00KpISrni
         X42A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797004361; x=1797609161;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Pg7nzZThboMVaCCFqpoqdLvVn9xVPLuskB8SGRA/dN0=;
        b=AgOIrdx7yFKc1Ux6/XSySVYXE0Z4W5IH1q86GQL42pi8QCo3XqU41K2TfJNaVYu64n
         ulgJDsgZ0eZDt08glI6CPERoyHHmettzbaulJMj5dcARyirVzMB8JLGiKf6nSfp+pQ4W
         b65mSBqvnC/YqKEmK1bL716nWcFdMxJdZWGcW2EuIltrgu24+qDTysKkSyFUSDaf9qTx
         2fhM4RlxcnIIpo1Bapl17aJV147C9182mJSpl+ePTW/3cMey/Os7ms/Ybbc/qI3cKfPL
         LHLB6hGj7/ghwK92JdCif9n94zE4Li730/YRkRExZqBz0+rB/hI1eM9tQoz8SeGTmTqA
         ixdw==
X-Forwarded-Encrypted: i=1; AL+hErEoYgMCNYnzYb1NTw+mqIyr8/jKAWkoTcVAQnaDhY/hSxR4006xBwKX2VYLaBQ4DH1H/VdP/N88hg==@vger.kernel.org
X-Gm-Message-State: AB4q+uE/yF8GqK8mim+WNjkLZuiSbOnOSkua0olfkp3R9I55i/+JSXKf
	oTqjpUYvw49/lBOi5eHwxHiWf4Bfnlk9uYZliisI97hiEbvh9nzWVgYOdOEai8rrMMlQtX7F3kd
	enitZx+gjKjKygcroR+Nw9d+Z7XS7pw3+8PPcg3VDM286XthphI9fA6o+S1ltZA==
X-Gm-Gg: AZFdTZdjNwJ8U1rwSfg729pm7WVJFH/9XJbzNz7HCX61dN+My7GMYqVHgUrNQEKZoEa
	BeKN80r6hh7YqGKPqROzh3KxUbTnb9cYEYx+Dpt2Jg5PHBqP2iiIDNloI85341me6UBaQSxEZYZ
	ae/Fk8MM6wcATtW2BGPRDUD4kY93FAnbIxizB6JMhE4E/oV+uc4aSwwJ7IrIqwoOx2lhFx9j3TP
	oMArYN4Ox/CSJ7HCV2JaxO5H296/c/sXWAknWUjE2t60PFlC8H9RJn8ABjyBmco+Cmvr38JEEH7
	JBrdxU6uAdAaaqYjnUfh0r4kxkOal5sj2GyEmL5Nvk19FR0zygHkAQotkz7apCzUacGiItfSf7P
	Kpl0AJ4V+S3N3VAR36XejZKyrTkSwO3AuINks1QuA0g01Okr6GGL36o5bU0PC5EkWkwzwBjQ=
X-Received: by 2002:a05:6122:6844:20b0:5f0:6027:a2a4 with SMTP id 71dfb90a1353d-5f06c0b0380mr1080697e0c.4.1797004361525;
        Fri, 11 Dec 2026 07:52:41 -0800 (PST)
X-Received: by 2002:a05:6122:6844:20b0:5f0:6027:a2a4 with SMTP id 71dfb90a1353d-5f06c0b0380mr1080670e0c.4.1797004360965;
        Fri, 11 Dec 2026 07:52:40 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0aa9a06sm94267266b.50.2026.12.11.07.52.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 07:52:40 -0800 (PST)
Message-ID: <cb307493-e82c-49b2-b351-31cb4fa23734@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 16:52:36 +0100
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
Subject: Re: [PATCH v2 1/5] usb: typec: ucsi: glink: Handle a restart of the
 remote before the work runs
To: Vladyslav Tymoshchuk <tvlad744@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Sebastian Reichel <sre@kernel.org>,
        Heikki Krogerus <heikki.krogerus@linux.intel.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>,
        Joonhoe Kim <26rote@gmail.com>, linux-arm-msm@vger.kernel.org,
        linux-pm@vger.kernel.org, linux-usb@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261129134442.579-1-tvlad744@gmail.com>
 <20261129134442.579-2-tvlad744@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261129134442.579-2-tvlad744@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA2MyBTYWx0ZWRfXxBnOfRVFG3Yv
 8HQUMVewcIUoJhIGGkDcfY4ExSNgQ3Xlds9/z1A6DkY/qJjmS00aUdJ+7KVQrxidb+kfi3Mb1NP
 EaEz4QTGrbDGSYXDKKrtL77+Q6WYtvcHC7DpFNodj92CGI+X134scivfutMT0epreEep8Wdsmat
 e7XDBsmbh47AznDz3pOVUDCTPGfTph2sqNNuTV5Sun7kTxIiefHxVyDDhj/n5RL1Rb3dOR0laKb
 ozhj36hxEWcGyZ+7rzQn4pZRhH02UE6frsbIRQ9j8cCpdYLuchF3tKaqlmLJlcqGvYlEIId+8ru
 C2fStOuZQ+lW9FjCSndZ6G0uCB8Qo2u8zzl5z6cAsVzpOAbZNFb3Na+HiVYn4zHvy0/v6AJwYpB
 EwBPz5D0cBqUiy6XgixaC0JjF5KpDZCgmuBHCypkQOJEcD6+MiqDzrx61wYfMP3ziN5rSvrzC1D
 CJH87I+ifH1/ptmCrkg==
X-Proofpoint-ORIG-GUID: KLZHUXci_J7ZkScid4_wOqbh6nNJLcTv
X-Proofpoint-GUID: KLZHUXci_J7ZkScid4_wOqbh6nNJLcTv
X-Authority-Analysis: v=2.4 cv=LfOpeTfi c=1 sm=1 tr=0 ts=6b1c1c4a cx=c_pps
 a=1Os3MKEOqt8YzSjcPV0cFA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=8g8cvIIJr64e1QiM:21 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=PPf8kqn2ulLSSKh5dDIA:9 a=QEXdDO2ut3YA:10
 a=hhpmQAJR8DioWGSBphRh:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA2MyBTYWx0ZWRfX2CxurGC8DwHX
 LxImZlcTfByDyu3Nk8DvZJgKja8uGJALZ/98APsRWDrYDbk7PXE4q9iqppYgrgI+O6NfUoV4Mlb
 o2beZ9+oZiNsLxeZ8o4ao/tRZ2E9ajY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 priorityscore=1501 malwarescore=0 bulkscore=0 spamscore=0 impostorscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110063

On 11/29/26 2:44 PM, Vladyslav Tymoshchuk wrote:
> When the remote service goes down and comes back up before the register
> work runs, the work finds the service running and UCSI registered, and
> does nothing. The restarted firmware is then never initialized, and no
> longer reports connector changes.
> 
> Remember that the service went down, and register UCSI anew.
> 
> Fixes: 62b5412b1f4a ("usb: typec: ucsi: add PMIC Glink UCSI driver")
> Signed-off-by: Vladyslav Tymoshchuk <tvlad744@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
