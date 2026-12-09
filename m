Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796840439;
	b=0c7NPDA/APRq0AIeBTr8XF9tNfkmVvGIxohO1CWbNuZUTTum8xjv0ZadZzteIQ7dO6Hb
	 EiDnldRTkpMrt7YpORGxI+DA0/E2JJfknJwHelPHOdw/qT+t62kfhyGdk2Z53SFpU2rda
	 i45iydRmfh4gRd7zO1Ou185vFF1zOhs693DgoNYYmtJa4v78gs1K4M3G4CdqpRt6EWZhC
	 pEEnmqwvXBzswMhiw6gIhspV4RUrDAUHT0uTzkH77J7Vs/KoB/R2eBxCbKcqEKeMBTlTV
	 PPYX5R7+jVrfnwzAoGxOS9/B+KmEv2PUWIWrnfx/FHiB7TyKWKK5ryNvr0+xMD9E4pQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796840439;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=2zJOL2rQc/C8+r1gp1HehvgJOzBG+kFMQJQoc3P9fmk=;
	b=hzWlcW/PXgQypasMVT2DWwEVKy+7/NBSHub9wq8F8i5gyilIuIBRdJ5rgJi+1iyQCV4P
	 jwpnHWPspONpUtoprXtYjEjgpC8/m+lhuvDfGWzJzPuDdX9OKfmoLEl9Y/FRWBDATZWyU
	 kHf5xa15dnsypiavyYchtlFXzjJdjPTdPRj5sJTx2hRtt3O3xjMjr2ejIE5e+PUBIr9Ao
	 8ZJkyB6RR5jm+vZbxYqathL34dW1Yhs07Cz3ukWRgK4hLabAqNDhL/+/a73xvpF+ba4+c
	 c5Yi5cGgG/1YA0eRFA2TBGfuefYzlX8wFPCK8Fw/tUTdq4YdVuQB/KWuRR2ZNqknkqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=M6+FyZ79;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jnGjRhRI;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46164606A31A
	for <linux-pm@vger.kernel.org>; Wed,  9 Dec 2026 18:20:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46164606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=M6+FyZ79;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jnGjRhRI
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9Fsm1v3042646
	for <linux-pm@vger.kernel.org>; Wed, 9 Dec 2026 18:20:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=2zJOL2rQc/C8+r1gp1HehvgJ
	OzBG+kFMQJQoc3P9fmk=; b=M6+FyZ790NWVY0TEyu3d6NR+KnwXt0ahyl1HwyG8
	wvikxHWjXmBFe4BUUn0serbXpec/rxLNEnvb/TY18gKZyqwVgsxbqfcZx7Bzunvp
	H2w4aFXLRox9Olbg4IHL1+YWT2LjsK5OI9v3VrO7JYtIO1jCH2R254s79kUGIrrw
	CH+ur+B1hjmMeL9nnul78Y3Q+CIMtY2Ej/GxoN2qFAb82iRkh0DjPhmlmM0BYTnp
	Z8jYa+qKjsU983nvEqYDE5mWRvtpbw7ks/TdI1qfVCl7VYeC6kM02aNDE90xKP4s
	qDS8ZlX9O9hEDp+efd+4oG7BxNsMNH8T7ng/uKgL3b01Sw==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf2amjw8h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Wed, 09 Dec 2026 18:20:38 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55d846fd50aso30372671cf.0
        for <linux-pm@vger.kernel.org>; Wed, 09 Dec 2026 10:20:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796840437; x=1797445237; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2zJOL2rQc/C8+r1gp1HehvgJOzBG+kFMQJQoc3P9fmk=;
        b=jnGjRhRI+WO1vXvV/SrbBG5GXKHV3CAHv9o4gcEI/do6hwY3K2VtgfNV5U2LzuLVdi
         JdO/CXs3fsRK07/NCdV3TjfHiiiaUi3LFNLJWfmRx+TMjY6xXGmQ+xLk1JDSB47rGRNz
         aw72cbKAh0HvYBZZJeg9ELd3sFFcA9RsFEkw16nr35JgYWKIhbs9+ey+gtYqrflUpjjX
         mUq0aGsFi5jPz52pF7E/EET0QiNHiqoViP479yerJ+qgKvLVeuxjZQ3yQ6Gza3TSoOZW
         MJstvLFcLa4jdIQCC1HLJup2+1fjJCfGZspTB3xCeIDxUYO0P9aH/+RT1rvDN4FBT+Xg
         9KBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796840437; x=1797445237;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2zJOL2rQc/C8+r1gp1HehvgJOzBG+kFMQJQoc3P9fmk=;
        b=caFMLx3M57bxYBVRz89nW8GqpNx5YeZwi1tQUD7BG/+lSLdMQ0cSKPRJuMN0FHNfgZ
         MTJdADGVg9SYakIELmv5JQVZC6pCu8Gu8ru3S0jtBMX8s/SxljzeSMqbmoIx+22Dg6m9
         5pRJ+1tOXuy3aa33RIz5fcLvDLexEntN3TpJsdujizMlZD2t056d72eu58uLnV5amzM3
         +fguicq/yG1EpLjemHPsAygKtZQ84PtPRuLUk7zV+UJ6q9BRjjvLc4wdlmCIvLoAnoWq
         w2/SfDtgwvKOlnl2Etm59pOnWQBVILnxIZD8MUl3hTds/jQkam+XmHxt+G+rBvFq/BHE
         yz+Q==
X-Forwarded-Encrypted: i=1; AL+hErE697h/BANGbgIKtDAgg0xYlKuSA39QZ+K7NfHNSccGJjPnoqfb3EPuummt0QYrVFrUhpq52dyAaw==@vger.kernel.org
X-Gm-Message-State: APuU4Z9zqczJEolZYxahlI3z/GUvPlbZCC8pzlTVVt4v9x1kaW3nPBZM
	IJyNlVvWfNWest4yMiFDcJNy9k/1hIZugqTjgxckB2tcTrRs8yMGJJLkfgWOlUpvqeKA9wRCm4A
	v20/KUNPV+P7Pf0EpnIWRHIXwZSYEQw9Qb7DimpfU9r46ZpEcKM7dOzdtmx/O6w==
X-Gm-Gg: AZFdTZfh6tVoT+GOoaa2qdP9hF+xLHBxjJ0rEQ66F3/MTYugYn8pArvP+bjUeykGXbx
	N3KV+VSohSy3pYijPHnzn06dTxA944OIPuH2e7CD2D3162wEbcCdpLFT/57GndIgXlIibeLu/Ot
	DHyaANnAMCcV0yz+CwYm9/68ntX+1TjJC4KrT2SrYr3+rlnQDojGexui8MjB4UYzcfjZp/NvqTf
	5Dl7cfAZRQXDCj3PsQTe0yftSEqjxau3pI7X2BuxUcaFoUe8PrmSs2HBoaT4/nfccrT9MKAiH6i
	x60k3uWFg3DbHofGQr2S5aqx699cbGR134hefuobWWTXNTHGm1KV0guQnPkD/5pB41Du7VjUVPF
	L6DPw7xNDqoE58FufTkHzK2NWe4bCefqueS/Pwn4UGn9ANI/qi6anEYc1r0LrXo6JatSV
X-Received: by 2002:a05:622a:5a1b:b0:537:a19c:6e5f with SMTP id d75a77b69052e-55e7da4ddabmr49796231cf.28.1796840437550;
        Wed, 09 Dec 2026 10:20:37 -0800 (PST)
X-Received: by 2002:a05:622a:5a1b:b0:537:a19c:6e5f with SMTP id d75a77b69052e-55e7da4ddabmr49795521cf.28.1796840437026;
        Wed, 09 Dec 2026 10:20:37 -0800 (PST)
Received: from mai.linaro.org ([2a05:6e02:1041:c10:7d20:e20f:a77f:4ef7])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a019dfdsm4725445e9.8.2026.12.09.10.20.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 10:20:36 -0800 (PST)
Date: Wed, 9 Dec 2026 19:20:34 +0100
From: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
To: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>,
        Pengutronix Kernel Team <kernel@pengutronix.de>,
        Fabio Estevam <festevam@gmail.com>, Anson Huang <Anson.Huang@nxp.com>,
        linux-pm@vger.kernel.org, imx@lists.linux.dev,
        linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH] thermal/drivers/imx8mm: Keep the clock on until the
 zones are unregistered
Message-ID: <axmb8kAjxZyZnas4@mai.linaro.org>
References: <20261129-s2p-d97-v1-1-c47a189e6e64@mbzuai.ac.ae>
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
In-Reply-To: <20261129-s2p-d97-v1-1-c47a189e6e64@mbzuai.ac.ae>
X-Proofpoint-ORIG-GUID: 5-Ra1y5QGPbsHO-nLT-1S5nF01s4e22_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA2OSBTYWx0ZWRfXyl29itxgbosK
 rgox9JiQrrBE3LQKQKkxuj+OkIi7+/dU3ej/EM6yCcl5MEV/8R2NUpAvRbAZrsVULGFIZZ97l73
 blNpDgs1cWASvOAWQcgQt6FPc18S4QyYpiqjtgcFwxTVm9n6uNRkgFMkFq0LC6+PTiF2C0FeSfu
 S9FSVn7nvWdSDg/Z8gey616ix/MAFzC8vxLZdJJN1x9AzVlk9A2X7aaRahLVNXyWZclUxSyrxH2
 uYdSNL8Ncs6v/7L9I5L6URw/EwIAigBCgabj6CW5AXwdqhNBJjKgJJ7yIErU/69aCZRUR7edUeU
 atpbbtUNFci49N/PSM1u3CRQMOrQDpeDmSoxWCRuai316+XLzlLgY4CYZcdKYLdVIWGZLMnC7a9
 QYDk6Tz7psTZjR3aFd4+ZTbXtLbMSoue33YL/d8fv7MzKyrM6ZlIYbaEagFpnPQ5Ry84TWDtjk6
 FUrl6stMjldErnaCe6g==
X-Authority-Analysis: v=2.4 cv=QYTzLcbv c=1 sm=1 tr=0 ts=6b199bf6 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=2dsKMHFgGmlpokZS:21 a=xqWC_Br6kY4A:10
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=Wbf5JI4BniaHpRA3yckA:9 a=CjuIK1q_8ugA:10 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-GUID: 5-Ra1y5QGPbsHO-nLT-1S5nF01s4e22_
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA2OSBTYWx0ZWRfX7HzqrgOp3c0R
 DNOx60DEyiL4/w3NEeqA/RM4/8J8SW52eG5apbrRHOLkOqOUHFbbnI29LJuruiWQyl7LFlPCat6
 fTSNHNzoX+on3WR4wM2H0zU6V57pwZE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 impostorscore=0 spamscore=0 clxscore=1015
 priorityscore=1501 bulkscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090069

On Sun, Nov 29, 2026 at 11:31:13AM +0400, Arina Kharlamova wrote:
> The thermal zones are registered with devm_thermal_of_zone_register(),
> but the TMU clock is enabled by hand and disabled in remove(). devres
> unregisters the zones only after remove() has returned, so in that
> window the polling work or a sysfs read of the temperature can still
> call tmu_get_temp() and read TRITSR with the clock gated. The same
> happens on the probe error path after the zones are registered.
> 
> Get the clock with devm_clk_get_enabled(). It is acquired before the
> zones, so devres disables it after they are gone, and the manual
> disables in remove() and on the error path can go.
> 
> Fixes: 5eed800a6811 ("thermal: imx8mm: Add support for i.MX8MM thermal monitoring unit")
> Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
> ---
> Found by checks derived from the spec2patch kernel API specifications,
> with the help of an AI coding assistant (Claude); I reviewed the
> analysis and the fix.
> ---

Applied, thanks
