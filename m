Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798023371;
	b=ZgqrWMauEHvGvQlI8fbN4ODw9KMnr8D40HM9OhRjUA4YMCFdRou4WReAIC76z/3YE+AZ
	 RKgTv4fHp9SPsZTtEPiXORBNlI5XIbeOVFLBBXZJ5obYRLJWroeHq9PxaDsUTwNNhtM1g
	 MUaftVIDzJ1tpR3oESlKM1RljVj+6++WNVptjBv5H5dwtV2SLtuRxPKco7RcOaHnhlV/n
	 EMXpduTDJar+gIoUazk/0Ck3Sp9zwX8abIqD3FQ62a7Ioku1EWEWl3T44eZ91Tf4ATzZs
	 64rxW9T9HqWms13JRxwRrV4bV3f8wJhCxPMHlWO4fFp5dc88W4SX72LbHP8eWWrfOuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798023371;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=rru1CXM9WkHxtXMbpwv9hREg0AGr0qAHzDKleVMziy0=;
	b=Tmks2H8ZWEQFNx/WRSPe1MysCtOMvpCucl2R9ca7dXeQAhHRP63yNsJq1RKcr+ipv5S0
	 NQMSA+LmhITwZkMebNPkjS6iaFLbbXB+OGzKloRPVsJh+sZPoCOCr+LnahxusrKGAV7fK
	 CA41KoutIzS1TYVirRqKn3kW9ZC7oW2y9y8oCnDVhd2suioffC/RhLZOkv1TamXbCQ1vR
	 Xbq1g7miuwkHeoVU6nfM+5cO/AfclSD35ennVfARG2eizW5IgRW/yhHb1J6cNWKgxiUEI
	 QzWiPrh8cdjfaKgdtbvDrj10R4JM8miAd0kf1uZ6I/F/FP/DiAa8iXJlrmtdzf7SK4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=JQhgYy0O;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3C67C606A31A
	for <linux-pm@vger.kernel.org>; Wed, 23 Dec 2026 10:56:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C67C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=JQhgYy0O
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 445C5152B;
	Wed, 23 Dec 2026 02:56:07 -0800 (PST)
Received: from [10.57.4.8] (unknown [10.57.4.8])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id C605D3FA21;
	Wed, 23 Dec 2026 02:56:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1798023369; bh=dsTDV3J5KS6k0KCOftOZqq98l+TNR8vuH1o7CsqWqlk=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=JQhgYy0OfD9uueXkAXxsG21GBKeD0RKWoNqhCcm9/DWg5eqn8IQ9JyUgoYK0F4jfZ
	 jMBWojGTFN+ICz8WZaFs6qoechwyoYMtvTUu9guEGOp+4h77CpwsaRKH4y7QhYwhUx
	 zZUWtt2k0FGmjHrllI5mNWq9upWt6aqLNvkC6lqU=
Message-ID: <8db60809-7155-4c69-bada-29037bc242c2@arm.com>
Date: Wed, 23 Dec 2026 10:56:06 +0000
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
Subject: Re: [RFC PATCH] cpufreq: Handle tables with only boost frequencies
To: Viresh Kumar <viresh.kumar@linaro.org>,
 Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
Cc: rafael@kernel.org, linux-pm@vger.kernel.org, ananthu.cv@oss.qualcomm.com
References: <ayt6mQZJM2_zsfzl@vireshk-B250M-D3H>
 <20261223090412.1460511-1-jiangtianfeng@linux.alibaba.com>
 <ayuPInW-51t_-h2n@vireshk-B250M-D3H>
From: Christian Loehle <christian.loehle@arm.com>
Content-Language: en-US
In-Reply-To: <ayuPInW-51t_-h2n@vireshk-B250M-D3H>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/23/26 09:06, Viresh Kumar wrote:
> On 23-12-26, 17:04, Jiangtian Feng wrote:
>> You're right. I should have continued the previous discussion instead of
>> resending the same patch. That was my mistake. Sorry.
>>
>> I do not have a confirmed platform where every OPP is marked boost/turbo.
>> The all-boost case is only constructible from the OPP binding and SCMI
>> semantics, so it must not be used to justify the disable semantics.
>>
>> There are two separate issues. The generic helper returns -EINVAL when
>> boost filtering removes every entry, so a fresh policy can fail before
>> boost is enabled. That is different from deciding what a later disable
>> should do.
>>
>> Would you prefer to reject such a table during validation, or keep it
>> boost-only and reject a later disable? The full-range fallback I proposed
>> does not provide a non-boost QoS ceiling and can leave the target
>> unchanged, so it is not sufficient by itself.
>>
>> I can rework or drop the patch after your answer. I will not resend it
>> before that is clear.
> 
> I don't think a boost only table is a use case we need to worry about
> or try to solve.
> 

+1, adding code to handle a platform which doesn't exist is pointless.
AFAICS we already fail policy initialization if there are no usable non-boost
OPPs, which seems reasonable to me?
