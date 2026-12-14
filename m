Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797261122;
	b=wkJTKneOqnYV8v69iilX0alPe0AC7PbqinE9bx7Ci1KaZpanYbqjdjeChul7hNYt8ssO
	 CQQlKTmw/AyUqCjls2bYR29bzBItodNY3uOSA9OjC5Hya5Iaiew7iV+4TrZJZNhrwaeQJ
	 ZCCPWAI49WeHIoTKBiP/bHpaFLWLLjItVtGFTog9ehrlKzOQBlQMtyc1hEtQfdXYV3wNB
	 A39xUtlIagUc08UwsDGQ/MrR5vbv8rPdQLpeiBR43ysCk2D7aVxzi0qEjA2xVyvVwpii3
	 2vQeGVcPtmRmpkK69n4YySXvBi2YKgqgqD+/tS/FJ8FoVybNq9a2Zf/ZH27OXoJo50w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797261122;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=2wYVkuq/h9jR16IQW5gFygbiolSqvmHd5w2AKMW+vzk=;
	b=V9UxX/Ypy9P8tqofj7flJM6R/Hu7RJM4oRWvS/6qtlgA7Xdo1eh+Oux4CA2lXK/WSQx9
	 mU37GD4cKNv8DQrtLDJT8xse03nfoTN7uBBcCb8PPywjIwdN28DKOJzw9IKBXlCUG2Ny2
	 gVNEaOjf7oVAyxUuTzvARQmueenOjeW3S4luY5k3JGx/Wdc1zJAZxsKcTEZJovyWfALr/
	 wT3nwZECY9KlShcxpcnqia/YHBrmo6ueax93CGFzKwqKxAZK9A6l+6fuVYiTAkJbj+Md0
	 +X5fXJw+5SdMTH8qmvYZGBHpbCEnwEvT/S0+FtIItL8e1VmhO7n53tGE6/7DJ1IbHzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jfycPcZz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A3nxmkiL;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FDF1606A327
	for <linux-pm@vger.kernel.org>; Mon, 14 Dec 2026 15:12:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FDF1606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jfycPcZz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A3nxmkiL
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDk1Lm1919362
	for <linux-pm@vger.kernel.org>; Mon, 14 Dec 2026 15:12:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2wYVkuq/h9jR16IQW5gFygbiolSqvmHd5w2AKMW+vzk=; b=jfycPcZzma6PZvNL
	HYcnq1CVKbLEXYi5AcKlsavOh2apIuCqwqtFdTd/eByVnL/2wxfA6H1qaVy93Pyk
	3QreTHZd9Lm9XRPyTencpGSAboP/QM+fvce6KFfAWEPzjDmdOyfJ+s0UpKjzjfAQ
	0JIeKfnqQH06v2lB6nO1eD6JS6fCk0Kfi3tCPMp3Grs2lcur3NHCTSQcQPJdanYk
	ZdXust+vTA5pHr+D5J5UiVXy5h9OAJtfahyZdX5WMC/crJPNW2fAA1uEfYpua6Yq
	NRZc6ZEWC83eXcUWtd+eBNNSId+zJSkdwDGrTh12xGXCTYmlZ4GUibfyHn3EBsMt
	mlqRRQ==
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com [209.85.221.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jje98952u-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Mon, 14 Dec 2026 15:12:00 +0000 (GMT)
Received: by mail-vk1-f197.google.com with SMTP id 71dfb90a1353d-5f01662579cso177234e0c.1
        for <linux-pm@vger.kernel.org>; Mon, 14 Dec 2026 07:12:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797261119; x=1797865919; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2wYVkuq/h9jR16IQW5gFygbiolSqvmHd5w2AKMW+vzk=;
        b=A3nxmkiL6afWdTM7qn4P1rTAXxPY3xLykpyxydVPJB1ofFLrwDGWHe5r6pKhUhDDBP
         bRAY9q3A/XFcmKtDXKZr3e/IZUkulIPDRNUkS5ALht/7OhmMsnFwIFuLshs9ArNVDclx
         7IJG0nTTmRlIFUcrEBg/cRJ2dNSklJ4LoGbSp1wbO1ngh1BqinxaflrB79iyPoQaa+dM
         DGAVHcV6ynkMj+0KKYq5I/4OVwkIDHkACXKrVKuje4kv0FTROwqJaiYLC04IgFCzhH3n
         d7WhCYb68Y7MbmGs2ZhDtwr9f0IyB+yUoRadUK0DFwl5t6qNVer+ZvhS67zUrg5Yugqq
         pZug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797261119; x=1797865919;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2wYVkuq/h9jR16IQW5gFygbiolSqvmHd5w2AKMW+vzk=;
        b=SHRfd0psEL6hgwh0fk04M5Dusb4mEQooZ2RYXvFGCA2rcPA5O0ZJtnG53amwgM77xJ
         yVPDw/SnSvUxUpxo+54zGrRdOQpgMe52yYEVaw5b7yy9e+9CJYamS8WQ5PE9EEwp8aQj
         ahqowuHu1aif31y94qOcRybpxqS6idqH7nWQoiLBq1Z+KUra2sbf35eMgZUYafxPx3cW
         sMHqnud3JhP4UhI5FHytfn1sv/buZHoDUZOaMgaWubbrgn/C93Xt0x25S0OyN+3R9LaD
         4RjaV2KVItnm5F+kAlkWJPGbLypuOCVHhgUK1Js4+aN5Ji5ENefWg89GmJnCV+RTQRRu
         e6FA==
X-Forwarded-Encrypted: i=1; AL+hErH3IDZ23Zk3qJ10A6Vf1t4a7SVOB1mq5zWBCV9ch1ASdDE8iNlLvxoknv44HcYr59C09nHwN/HnHw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGloIYeqUvcUUk0KokgpEU3g9pp6v9oPXKCe4ahXDy78o1e80mw
	Vz74lohTwUevpFr8+kjYJNHUU49z58yqSYUlB8W75jk2UihrFu2UEfmYqlnDDxRD20JlY6Ui8Bx
	Ln0cqTcDCGESSov6e+nCvJOqmjbkT4FBi368VT8khSnMYDekqWmXcARNEfaffXw==
X-Gm-Gg: AZFdTZdOvOashrb5ZjAuairclUj29Ltj1KDEm1bCb9DNzNayXwkbue5KuZcGQmc1JAV
	6uQtQCzJCCirGk0EPM8VIFrjmpohNCFikUSgYf4ldeG2r66NguCafXzHHdzCHKM4B7HWpP1/hCH
	4Z5iPnuNi2wHvqqXqbUi9qpDbFJKJ/M/+7Ji5uOyHshr292+N4PtZ6H0/k9l9YoskrBExzi7teq
	6N10CeggaGbR2zxjUeCzlYpuJZrUbXZjuPjRlmMpGquNpRcLcRbwnFsYIGW65RVSeNLXfSAOcE+
	FjN7RCZ5+oC3G+Hhz4MwhmlluXxuwn2/dobWg46ZyWisxsL4ct9swjru0RXiyFKHYaq5fR0sQpG
	XR4YKC+nUvikDWVgPiwsYTsquvLDNTHJ6joWlVwQEtxxJj7bMgACmWfBQIHDgQsQTSfdCm/w=
X-Received: by 2002:a05:6122:28:b0:5ea:b7b5:454 with SMTP id 71dfb90a1353d-5f06bfb35bfmr5146668e0c.1.1797261119437;
        Mon, 14 Dec 2026 07:11:59 -0800 (PST)
X-Received: by 2002:a05:6122:28:b0:5ea:b7b5:454 with SMTP id 71dfb90a1353d-5f06bfb35bfmr5146610e0c.1.1797261118851;
        Mon, 14 Dec 2026 07:11:58 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5601788eacsm191210466b.27.2026.12.14.07.11.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 07:11:58 -0800 (PST)
Message-ID: <45dc50c6-cde9-4b66-ac9d-a0c73100426a@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 16:11:54 +0100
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
Subject: Re: [PATCH v3 3/7] usb: typec: ucsi: glink: Handle a restart of the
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
        Joonhoe Kim <26rote@gmail.com>, Zhendong Liu <yzddmr6@gmail.com>,
        Jameson Thies <jthies@google.com>,
        Ivan Ezequiel Rodriguez <ivanrwcm25@gmail.com>,
        linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261211161608.1773-1-tvlad744@gmail.com>
 <20261211161608.1773-4-tvlad744@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261211161608.1773-4-tvlad744@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=b9gncdGx c=1 sm=1 tr=0 ts=6b200740 cx=c_pps
 a=JIY1xp/sjQ9K5JH4t62bdg==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=8g8cvIIJr64e1QiM:21 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=_PGWNOzAHssHZ3qkpO4A:9 a=QEXdDO2ut3YA:10
 a=tNoRWFLymzeba-QzToBc:22
X-Proofpoint-GUID: jKBBj4njFk-8KEOXblNtjSLpzbdVgyXQ
X-Proofpoint-ORIG-GUID: jKBBj4njFk-8KEOXblNtjSLpzbdVgyXQ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2MCBTYWx0ZWRfX0i7IKWB0k4cO
 UznSsZoHWcRmY9y7dUIuYJ4TQhTjrNt01vNrRTB2syOb3N+8JdHhoMSFeJwvnIRI1L2T/J4e88d
 G6+CNJ3ZIYtHSKn4mMVimPzj01Y9ZhzjW52mb9JtA8nykWE3YEyav9FxJGJ7xcuhh9AG/+FugKh
 8X/HCanmQol/xha5rD2cPTu2OdQj+qU/M60LqL+F9NozccWl6QmaiDsBEx5soJPU/C83AEXbzK5
 MpoOdhDBKNgn2bvv4RK8DqbwX+m3DRMxtBekhOTNcCwAsouN+DFiIKW3KErltnsCkLfnbT7Wgon
 tgXbmcLAzroBzq0WM2pUBGALtAr20qOcbHcOazwzvZn+qQWdubNXWHlVHz4LFbco53SLyLkio0J
 P9IrE2FQUTQfAPZzg1fOtEsVKKm/nrhm1XpHvhnryn7ac/j0M8ONi+kbd/LBxrW7J+uIwC56fWt
 oJ1eksYjuP5JQZJi2AA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2MCBTYWx0ZWRfX+3z8AIf7mxrZ
 yG6P6fjd6k/qKLVCSQewgRavo5HO0qUIFwnPku0JMwqlY0Bkk165INOPC7YPzA4sEbSyqTGc6YY
 /7K6/K/b6aXSwdi//1UosoKqrmXlROg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 bulkscore=0 spamscore=0 clxscore=1015
 lowpriorityscore=0 malwarescore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140060

On 12/11/26 5:16 PM, Vladyslav Tymoshchuk wrote:
> When the remote service goes down and comes back up before
> register_work runs, the work sees the service running and UCSI already
> registered, and does nothing, leaving the restarted firmware
> uninitialized.
> 
> Record that the service went down so register_work unregisters and
> registers UCSI anew. Re-read the service state and clear pd_restarted
> after ucsi_unregister(), and only mark UCSI registered if
> ucsi_register() succeeds.
> 
> Fixes: 11bb2ffb6793 ("usb: typec: ucsi: Move unregister out of atomic section")
> Signed-off-by: Vladyslav Tymoshchuk <tvlad744@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
