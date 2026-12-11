Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796980336;
	b=As76cGSEF4kkVIechD0zbHZ+ZhUzLQZTkoKSRV2OZd24ziUKSOrHsFgE6IBXDjDshn28
	 navV0EfkVmtM3TrkiKg3OmyLa/k1Q6eUgXAroo2RSC54T8pBX23l+yiuAYtxMdExIEs4M
	 UA6dgmFkS16qeooSd88k3YhQaCt0F5tT1MeTXdJiwne0zc1HTbUski93xecPh3G4H6B0z
	 pMX6vNJ/twYJUIBMpSlmUDzwq7UlYsBZnA0lNUKPDcPwXdxgIEp5fUiAmVOR+C4OBXfE7
	 0e2idhJNZxWm+mahgCwS+Wg5HnY/RqEjKE5WW1vP4zJIj7ExRgo0yM5j021WzjIPH2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796980336;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=nL0kIDz3f9fwmoX8c3EwqrC97CGMBJcZNCmoV63N7qE=;
	b=md2hs7wYunOcEoo4sSTYND5PFyNABPX2zrcs/H1i8QuLUaeDxnM3FRan34Z0msxG84La
	 baug46lqWUABJXkJKqGb1JXt32rg7tgqrVSzpavWEoz1GukK0ge/dCvQ006dryLpAPkIs
	 ITJsgySEo4rmhs8JodPNIV0LbWVQuEIv4zuQL3XQCYzTl1J9VZBLs1vvvQBaJlM/2GhAY
	 cotTUsVgTqgYwI1QS8vtLpCk5X65ib0UgW6rwfzr+KmEM5KREYKKSnIiuW6lQ9UuIqVqq
	 ZoL4iHKdCErMUBf+dTsuB370ren07RRo4EQG/1xUkgNFPKPgFB9uxYs4xLnkJHX5Jvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TIplwCkF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A579E606A31A;
	Fri, 11 Dec 2026 09:12:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TIplwCkF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E2F71F00A04;
	Fri, 11 Dec 2026 09:12:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796980336;
	bh=nL0kIDz3f9fwmoX8c3EwqrC97CGMBJcZNCmoV63N7qE=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=TIplwCkFZj4Ed9UIQwrWLwuTSrgLK0peweMVEYaW4BdUzRfoIGFPiMJj1VyyIMQUU
	 OM8PEUuakhJUggKk7ZHrVQdSylYX4Gy5+DrFFPQWhq0rePKiy76mkUXuAa3fZ8bOSM
	 fmHPOVeG2ifHTWQRPQOed1MQmvX86OmN59EmFvt+LYyGZPNcemWgVmCWZnlJ++tInk
	 7lc439VtDHq6G3NMzrTIvNP6vJJ3Qe7VYRdBvDdXyOOio71MOw7JeAMOYfui8i8Xrp
	 iJxsGZkYKCn8mbLIYaFdz2ualfUkfWKPpELV7CRmks5mKp2Y+ZBaQCC8+6bKq/ZbU0
	 fB7saI+tvOvgg==
Message-ID: <271b316f-d99e-4030-b2f7-f5bef880cae0@kernel.org>
Date: Fri, 11 Dec 2026 11:12:09 +0200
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
Subject: Re: [PATCH v2 04/10] media: qcom: cam-icc: add the Titan camera NoC
 driver
To: Atanas Filipov <atanas.filipov@oss.qualcomm.com>, bod@kernel.org,
 linux-pm@vger.kernel.org, linux-media@vger.kernel.org
Cc: mchehab@kernel.org, andersson@kernel.org, konradybcio@kernel.org,
 abelvesa@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, loic.poulain@oss.qualcomm.com,
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org,
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
 Prashant Shrotriya <pshrotri@qti.qualcomm.com>,
 Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
 Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>
References: <20261204075339.4077387-1-atanas.filipov@oss.qualcomm.com>
 <20261204075339.4077387-5-atanas.filipov@oss.qualcomm.com>
 <bf1acd88-83bf-4c33-aa81-d38ac66285b8@kernel.org>
 <e91858b1-0282-4165-8f51-b9e9e60ba1a8@oss.qualcomm.com>
From: Georgi Djakov <djakov@kernel.org>
Content-Language: en-US
In-Reply-To: <e91858b1-0282-4165-8f51-b9e9e60ba1a8@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/10/26 3:33 PM, Atanas Filipov wrote:
> On 12/4/2026 2:25 PM, Georgi Djakov wrote:
>> Hi Atanas,
>>
>> On 12/4/26 9:53 AM, Atanas Filipov wrote:
>>> Add an interconnect provider for the Titan camera NoC. CAMSS blocks
>>> vote bandwidth on their camera NoC port to DDR and on the camera AHB
>>> path. The driver sets the camera NoC AXI and AHB clock rates from the
>>> aggregated votes, and the rail level through an OPP table.
>>>
>>> On every runtime resume the driver writes the static QoS settings and
>>> enables the camera NoC error interrupt.
>>>
>>> Signed-off-by: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
[..]
>>> +
>>> +static int qcom_cam_icc_set_axi_rate(struct qcom_cam_icc *camnoc, u64 rate)
>>> +{
>>> +    unsigned long freq = min_t(u64, rate, ULONG_MAX);
>>> +    struct dev_pm_opp *opp;
>>> +    int ret;
>>> +
>>> +    if (!rate) {
>>> +        ret = clk_set_min_rate(camnoc->axi_clk, 0);
>>> +        if (ret)
>>> +            return ret;
>>> +
>>> +        ret = clk_set_rate(camnoc->axi_clk, 0);
>>> +        if (ret)
>>> +            return ret;
>>> +
>>> +        return dev_pm_opp_set_opp(camnoc->dev, NULL);
>>> +    }
>>> +
>>> +    opp = dev_pm_opp_find_freq_ceil(camnoc->dev, &freq);
>>> +    if (IS_ERR(opp))
>>> +        opp = dev_pm_opp_find_freq_floor(camnoc->dev, &freq);
>>> +    if (IS_ERR(opp))
>>> +        return PTR_ERR(opp);
>>> +
>>> +    ret = dev_pm_opp_set_opp(camnoc->dev, opp);
>>> +    dev_pm_opp_put(opp);
>>> +
>>> +    return ret;
>>> +}
>>
>> Have you tried to run this with a real client and PROVE_LOCKING enabled?
>>
> 
> Thanks, good point. With PROVE_LOCKING on RB3 Gen2 (SC7280) and CAMSS
> as the client, lockdep reports this chain:
> icc_bw_lock -> prepare_lock (clock calls in set()),
> prepare_lock -> fs_reclaim (clock registration),
> fs_reclaim -> icc_bw_lock (icc_init()).

Right, this is what i am expecting. And there is also an OPP call that makes it
wider than just the clock lock. The dev_pm_opp_set_opp() under icc_bw_lock also
takes the OPP table and genpd locks for the rail performance state etc.

Probably the best would be a commit step in the core, outside the icc_bw_lock,
if all this can't be handled in the OPP layer. But actually can it?

Thanks,
Georgi

> In v3 set() will only store the target rates and queue a work on a
> kthread worker with SCHED_FIFO. The worker will set the clock rates
> and the OPP outside of icc_bw_lock.
> 

