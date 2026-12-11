Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796987649;
	b=28m8l2VGcxQqQ1+VEDzW3kp3QNK80iwvNWSs3ym+MP7UjBM6Pp+RwKPHEhdqTeKT6ZDN
	 Pnp77HLVOV9hNa9pfgH95keDrWPwUDjrF1m1DbzzgEb2aWTPJAm/xtLtqqmpF88vQqXuq
	 /0myc+mcy7YqCcWzNAf59ahzKUD9Fuj4zx4IcAlX/YFfU8WLS0SNuSspO1rLrZpnVEneS
	 DFyWNfBpTzM/dRhfdzKXdV06up3CHG6/OnacD9MsP+5s+HRYR6J+IWMydTgJf79ZhisDN
	 rykJf3AYJ5uMDKAoodPyEwzNrfgqIPuR9lKqMMpCBNj9Ru3XBxtprI57ldvSyrECevw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796987649;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=TpTJf94NqVdn5n3uLcaTV/sXYLTzCvQKMri2RHhQuhA=;
	b=XjnRajud8oeLYV1Q1KxyRU38X289/jd4beIwEutDeOSQk/8twrF7kE904NoqUam95Mbt
	 NeWOSJcPN1vGBkvE/uYXtstRdfFc/4aymd4YxX+T6+dkDkKRviI71jEA0+IV8mMVrdXaU
	 XaNbkrFxCE6kGIzNLK9zRPLPOOPODRskKGmuxA7qAVcYZ8nN4HQlN4PJGHefDSnZY1peZ
	 uoq5R2mqA+dj7vmju/LZRlxA98MV+JN6BUu3mF0Z9qX8SNnJjZJxTrmG0+ZOrf2ZpgLkx
	 g7ec3HgUaWqaqX8FnnHcF8atlGKIU8HL0OujamavEUK/O7q7MJnPitvxqcyzbwued/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jq3W8auE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4850D606A329;
	Fri, 11 Dec 2026 11:14:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jq3W8auE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D4DB41F0092B;
	Fri, 11 Dec 2026 11:14:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796987648;
	bh=TpTJf94NqVdn5n3uLcaTV/sXYLTzCvQKMri2RHhQuhA=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=jq3W8auE1nqJQFSbtA/eIdTGzrHKzPhubjJqvRwhxpEb8y9JIASaOw32By6jcmxXf
	 Ykaf7FncIvX0gR25lXSnx01LVT08R7uGu1DV6o5mtomeYgeRN6M3gCgx/OVwi26Ix7
	 D/VjZVV9FGFng6yMnmO2hE4gLYck01vZu9XcbRzD90gaMoiL9vY3RrCQ93kmqwWXx+
	 tiF9Io54r2Sio980ZMp+ftjcanzSSDsgPfKA0BWoHgUoSRPxlMBrnuCgZSZ+eStAd9
	 bRnEiYaGuanUDSwXhY8/R1aG9qHtLFMmEW8M9bctL7JYUt6U3eJ01AJyIK0lgg+9ls
	 fCEhYIz/mPllw==
Message-ID: <2a230259-ff1e-4fda-9f50-09255431aba5@kernel.org>
Date: Fri, 11 Dec 2026 13:14:02 +0200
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
To: "Gjorgji Rosikopulos (Consultant)"
 <gjorgji.rosikopulos@oss.qualcomm.com>,
 Atanas Filipov <atanas.filipov@oss.qualcomm.com>, bod@kernel.org,
 linux-pm@vger.kernel.org, linux-media@vger.kernel.org
Cc: mchehab@kernel.org, andersson@kernel.org, konradybcio@kernel.org,
 abelvesa@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, loic.poulain@oss.qualcomm.com,
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org,
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
 Prashant Shrotriya <pshrotri@qti.qualcomm.com>,
 Vikram Sharma <vikram.sharma@oss.qualcomm.com>
References: <20261204075339.4077387-1-atanas.filipov@oss.qualcomm.com>
 <20261204075339.4077387-5-atanas.filipov@oss.qualcomm.com>
 <bf1acd88-83bf-4c33-aa81-d38ac66285b8@kernel.org>
 <e91858b1-0282-4165-8f51-b9e9e60ba1a8@oss.qualcomm.com>
 <271b316f-d99e-4030-b2f7-f5bef880cae0@kernel.org>
 <72dee93a-ee97-41bd-93aa-a6a423e322bd@oss.qualcomm.com>
From: Georgi Djakov <djakov@kernel.org>
Content-Language: en-US
In-Reply-To: <72dee93a-ee97-41bd-93aa-a6a423e322bd@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/11/26 11:31 AM, Gjorgji Rosikopulos (Consultant) wrote:
> Hi Georgi,
> 
> On 12/11/2026 11:12 AM, Georgi Djakov wrote:
>> On 12/10/26 3:33 PM, Atanas Filipov wrote:
>>> On 12/4/2026 2:25 PM, Georgi Djakov wrote:
>>>> Hi Atanas,
>>>>
>>>> On 12/4/26 9:53 AM, Atanas Filipov wrote:
>>>>> Add an interconnect provider for the Titan camera NoC. CAMSS blocks
>>>>> vote bandwidth on their camera NoC port to DDR and on the camera AHB
>>>>> path. The driver sets the camera NoC AXI and AHB clock rates from the
>>>>> aggregated votes, and the rail level through an OPP table.
>>>>>
>>>>> On every runtime resume the driver writes the static QoS settings and
>>>>> enables the camera NoC error interrupt.
>>>>>
>>>>> Signed-off-by: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
>> [..]
>>>>> +
>>>>> +static int qcom_cam_icc_set_axi_rate(struct qcom_cam_icc *camnoc, u64 rate)
>>>>> +{
>>>>> +    unsigned long freq = min_t(u64, rate, ULONG_MAX);
>>>>> +    struct dev_pm_opp *opp;
>>>>> +    int ret;
>>>>> +
>>>>> +    if (!rate) {
>>>>> +        ret = clk_set_min_rate(camnoc->axi_clk, 0);
>>>>> +        if (ret)
>>>>> +            return ret;
>>>>> +
>>>>> +        ret = clk_set_rate(camnoc->axi_clk, 0);
>>>>> +        if (ret)
>>>>> +            return ret;
>>>>> +
>>>>> +        return dev_pm_opp_set_opp(camnoc->dev, NULL);
>>>>> +    }
>>>>> +
>>>>> +    opp = dev_pm_opp_find_freq_ceil(camnoc->dev, &freq);
>>>>> +    if (IS_ERR(opp))
>>>>> +        opp = dev_pm_opp_find_freq_floor(camnoc->dev, &freq);
>>>>> +    if (IS_ERR(opp))
>>>>> +        return PTR_ERR(opp);
>>>>> +
>>>>> +    ret = dev_pm_opp_set_opp(camnoc->dev, opp);
>>>>> +    dev_pm_opp_put(opp);
>>>>> +
>>>>> +    return ret;
>>>>> +}
>>>>
>>>> Have you tried to run this with a real client and PROVE_LOCKING enabled?
>>>>
>>>
>>> Thanks, good point. With PROVE_LOCKING on RB3 Gen2 (SC7280) and CAMSS
>>> as the client, lockdep reports this chain:
>>> icc_bw_lock -> prepare_lock (clock calls in set()),
>>> prepare_lock -> fs_reclaim (clock registration),
>>> fs_reclaim -> icc_bw_lock (icc_init()).
>>
>> Right, this is what i am expecting. And there is also an OPP call that makes it
>> wider than just the clock lock. The dev_pm_opp_set_opp() under icc_bw_lock also
>> takes the OPP table and genpd locks for the rail performance state etc.
>>
>> Probably the best would be a commit step in the core, outside the icc_bw_lock,
>> if all this can't be handled in the OPP layer. But actually can it?
> 
> It seems we have more general issue :/
> The camnoc is real hw block within the camera subsystem and as such it
> shares gdsc, axi and ahb clocks with other camss cores.
> So per my understanding it holds the requirements for an interconnect
> provider.

Yes

> However with the current icc framework and the things you have mentioned
> it seems we have an architecture issue.
> 
> Maybe the main question to be answered is:
> 
> Can we have icc provider with his own clocks and his own opp as of today.

Functionally yes, but it's not very clean because of the above issue and
a possible recursion - the provider in theory can have it's own OPP table that
itself also has opp-peak-kBps which will be picked by the OPP core etc. So
today it is possible but might be fragile as it trips lockdep and depends on
what's there in the DT.

> And the next question will be: shall we support such an internal interconnects
> in the ICC framework.

I think yes, but we need to address also the issue in icc-clk.

Thanks,
Georgi

> ~Gjorgji
>>
>> Thanks,
>> Georgi
>>
>>> In v3 set() will only store the target rates and queue a work on a
>>> kthread worker with SCHED_FIFO. The worker will set the clock rates
>>> and the OPP outside of icc_bw_lock.
>>>
>>
> 

