Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797252312;
	b=l4ZpSv33K65taOgyf88xTxIaKVggbm5SFJEcwZN0gUvJpGkCQXve2Cu0MDkIJAeVO/oa
	 6i8ybUHsnMbcC8fDZtTL1VPQ4Kl/g3ZHnI0ajn/fJgoeUMpTF7Vo/VJzAbOM/h6vBLbGH
	 Y9qQK84ABqSVtlmWXNtSEwLNawOxN/J2kAF1B6oQwGtyi19Yx8kTouUq2dONLNhBE0tcL
	 s8rTkh2KCLkkFwe+d6UTvF5BeQaAEFBSsDArhxEOBML1l5TZuZlYaRrU5DiTjl0wCUoNd
	 sSLkpJSt2B/wNdDUR1OJGYRwfGcBFIZeO+NmdT9TIpOpLXNXSecnlkTrn+0tubhuR3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797252312;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=pqzT8NqYDhSciSsrVZpGTQ4zsmaA1TEDNOmlp+Nds8I=;
	b=tphMrEtOSvgaHOF85M8gPyrqfCKSIWK3gWM4wlfrpazaeFhf9cDTw3uRSydV1uVGeGzM
	 G9Tx0pbM5w2vKKciZVfO5PAIZPbjFnAhhthqE2hGF/Xxi0A9+nyphmy/KBTcu4ImbpeVZ
	 Zpn90MD8kPQxB6b2NncdIRN4NQgX8H5MU+RVytM8Vh1OKQ8Fc3oNdfACIr+RA6X5Sdswk
	 0pWYUXnwJ5lfNp2GIJioDwMQzLHvpQ+bslXLevpDigwiFPznxHKGQ37Og3vwbRB6Nds4n
	 ycP/lO7DYxWHPbX9TRppdZmRDhkSuwk6EhXz5Gjj/obAQZ0XtdW4cL5TKf/4QgvRjnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m3pgrtnF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ac8RkMWT;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFBC8606A32C
	for <linux-pm@vger.kernel.org>; Mon, 14 Dec 2026 12:45:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFBC8606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m3pgrtnF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ac8RkMWT
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHY0b1966738
	for <linux-pm@vger.kernel.org>; Mon, 14 Dec 2026 12:45:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=pqzT8NqYDhSciSsrVZpGTQ4z
	smaA1TEDNOmlp+Nds8I=; b=m3pgrtnF7tAkTqUKB9HbqrWw1rS4SKk+idllg4BA
	+sDQN6K2yeCIbrIdfoLa7jnemTLVUQx20DLLzlc+Y1fi43Ow8RXV5ASmIVGXJSrA
	9MxOT0Bvs490HyalVFN+Mezo1SAN3iiInUpjvB2ZBXPZl1uttYC5kTxNJBtZmK+r
	2KfvnYVSOZrmvpalUZvo++9gyJ4SO4DhvGCdWRltSNYvPQZNQAN6K7VZC077APSx
	sQTorgvlOvNDVCeB16cR6tklIPMoZ9kQ5FXz1ucfyhidURnjpQCjgvUYG3voidpK
	nTg9ZC8Zxv48gDfsWXWdnKIUE/28pAyQI0GzrypH/mYVZw==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjdnu8re9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Mon, 14 Dec 2026 12:45:10 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-5383d650f2dso67400781cf.0
        for <linux-pm@vger.kernel.org>; Mon, 14 Dec 2026 04:45:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797252310; x=1797857110; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pqzT8NqYDhSciSsrVZpGTQ4zsmaA1TEDNOmlp+Nds8I=;
        b=ac8RkMWTnqhlZ9Dp4QW/wonqlD6rng76rm/IkiTGNAnMfqHYYpI45dT/Wlpb3tupLP
         IYCryE+WoKBg/MxFMlqptbRmL0w38cAOWcSa7a6USGqn0R5W5cyLRcnjlZ1t7wE12mCj
         lm6b7aVne0KJiS7RyD1Zpm9P4kKzWZPcibgTR/Rq8T7NAABXdUtcywUDb8u/5RuA/iye
         jCJHWYri8OKw6GZuwOW0QcpCA8qIBkz3y5kQr2M3gm4Df05OfKJKjJM8EM2TjweN8Uh3
         e/VAOWUdz0zJOs/tqq7hGC36Q54cx6Wf4bBFcM8zAFRYBU2tphLuSCV951dbwHk6cViO
         8vIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797252310; x=1797857110;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pqzT8NqYDhSciSsrVZpGTQ4zsmaA1TEDNOmlp+Nds8I=;
        b=jWgaUfFS1G+nYUzFDCDJ5cJtMXsHjORNRXfftKBKaK9JOCyIH8Qthwk15OdXkFhZsW
         ox/Xn79BsraojpW/0vBmmggBmRyGDewfhBvu9dS5u1Ka2bPn0JICTZ2BTekIpNej6j4G
         KUxicPGddsKYl5L/7kTssHNUw5UXpPp17mkO9NX9vfRKZ1+Cn0NBehLUc9NgD6CCytAV
         LjyaGrGyD1cdj84jS0N7xRzI8nj1u9N0G/vdtr6VgmZSe/KXKkzsZp8p37UQaA5zkgj2
         l7zcKephHcWsDJI+K+wOoroPO1ZagwN0PFoya6/0a1T8XCx1YIu4MjJeCO1XCpxDW6D5
         I67g==
X-Forwarded-Encrypted: i=1; AL+hErGb43EbNBYrsN9NgG0Q88ZBmb9eGme7dGuUoYee3OCU4IYLLNUdmxoNNO/MI6ogW3ZfMO14vsSQgA==@vger.kernel.org
X-Gm-Message-State: APuU4Z8OYiyWH87xxItCQXVuUkiZZxJknuxEwAJYHhfMcY0+ib3S30xC
	6oPXQvQOZSpw7vrTV7prGbZUgK0WUSWX+H3D2E3JaZQZVgdQlxKqei7QovXxfrBkO6St/D7VoN7
	zLTdc65BXqAo07GwYzwqLPUxEjsZ1/oa69hWQL7B/HrsLFI+DemATL1vQmgyExQ==
X-Gm-Gg: AZFdTZe6rfUjiAcPUD1wvhE133HXbA5nd+tTk+XV37qre5n8dOFRjALXXxrfFFodh2v
	xdjgpAo6eu5qMyRe8NpQI8MXEqQjQQG5FN9sMxyiETQs7db6Tc7VhaAHmNuxsF/EfuxkKwuB23P
	tvBOkdz5L7zKvdbaH2/r6FGFMor7PELna4s06nDAFf0v63vqNh93xzUItWOzRJNAdwMkXTQsm02
	6HQOe0mbWQL69I7qdZbmItFBiKJW/dbOQ2sPdsSTtMWdKYwDfWnH0BNzk3Pr+fwLIxIFIWHjT15
	AIuIWlDoqFqLHZ90qvCf5fYJOhvdxXlwNFtMoBhUHje5ZNYIbbg1+3k1Lc7smdhlaMnej6ndHUW
	UTP4QAIeHpQ6Z3/k++elFzj1ddwfb82z7xJW+/9zHzItMF5S4tSuvH9kOWSL1Q/SiUP6Cbsosww
	==
X-Received: by 2002:ac8:5988:0:b0:560:2aa9:f7c6 with SMTP id d75a77b69052e-5602aa9fbafmr8050011cf.32.1797252309747;
        Mon, 14 Dec 2026 04:45:09 -0800 (PST)
X-Received: by 2002:ac8:5988:0:b0:560:2aa9:f7c6 with SMTP id d75a77b69052e-5602aa9fbafmr8049161cf.32.1797252309105;
        Mon, 14 Dec 2026 04:45:09 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd867866a0sm19526245e9.1.2026.12.14.04.45.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:45:08 -0800 (PST)
Date: Mon, 14 Dec 2026 14:45:05 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org
Subject: Re: [PATCH v5 3/3] arm64: dts: qcom: glymur: Add SPEL node
Message-ID: <cj4hteqkoce44iq53zvphpesenf2vurud2ogbfdhjor4l4lsnn@zir3nhn5jfjb>
References: <20261211-qcom_spel_driver_upstream-v5-0-0224cd457550@oss.qualcomm.com>
 <20261211-qcom_spel_driver_upstream-v5-3-0224cd457550@oss.qualcomm.com>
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
In-Reply-To: <20261211-qcom_spel_driver_upstream-v5-3-0224cd457550@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MCBTYWx0ZWRfX7CzJn9rdwY8a
 OMFsGIB7ueR4Q3odg1UwZrT1fhKaGh5tVHAq5eZuFWCCdR2tcQwWdtjl2dIB8xXdXfX7s+nGR6Q
 oLMOcYpTWJuF3wE/ZqFTJ7eBVOrPgGk2nAX/iEIoUt17x44NgNneX2PekCaI/hQcK0WQtHvMsfZ
 MxRe2/GqIoXm58iimw/Y1hDevh71kwFzM3VzFrBs+Bfkvux0pAW4isuHGulF7MYl6UcyEik9tqR
 oPLmJmmBwJrxMmMzVlpDWKuOYkAmmXOWMLKlI6rX0SfbUdDl1Qt93k9B10xltJGqy5584x15pA3
 WvscH/+UgUCDUngA0fkiH+HPHl31SunyHofvSB7W2rZOcPQmAMGK36+pI30YhEGnLBKZgH6wa7q
 nzQiw/aucQ2wO3fbvqDb07Wfpu7oG3slmctQw7bh2IxNyoyV9SQhPl+qGAUB08Itzk1zM8Jd67z
 1/F31660tIer9guG46w==
X-Authority-Analysis: v=2.4 cv=KqzYSmWN c=1 sm=1 tr=0 ts=6b1fe4d6 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=FE4CwWZ96w3AaQtX72EA:9 a=CjuIK1q_8ugA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-ORIG-GUID: VAtHX6eQQodaFmB2PzrpklXBuKDE70nv
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MCBTYWx0ZWRfX5O6NjhNsUXNA
 Z+emqrAnR+8lQDl6Ty9abBE3w64uc1guw3J8u/8b4xa3qJYbIGOdInJSrZ/uLg+0sy3mKxFJCre
 xu2ksWUKOajR9lyWgcuYvZmWgk34rlw=
X-Proofpoint-GUID: VAtHX6eQQodaFmB2PzrpklXBuKDE70nv
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 phishscore=0 impostorscore=0 priorityscore=1501
 bulkscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140050

On 26-12-11 19:48:49, Manaf Meethalavalappu Pallikunhi wrote:
> The Qualcomm SoC Power and Electrical Limits (SPEL) provides hardware
> based power monitoring and limiting capabilities for various power
> domains including System, SoC, CPU clusters, GPU, and various other
> subsystems for glymur.
> 
> Add the power-limits node so the qcom_spel driver can bind to it via
> the qcom,glymur-spel compatible.
> 
> Signed-off-by: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
